import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_media_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_message_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_text_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_upload_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_media_bytes_resolver.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_messages_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_uploads_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/commwiz_share_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_send_failure.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_upload_file_info.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';

enum ShareSendPhase { idle, uploadingMedia, preparingMessage, uploadFailed, messageFailed, success }

/// Orchestrates uploads POST → S3 PUT → messages POST for Send on WhatsApp.
class ShareSendViewModel extends ChangeNotifier {
  ShareSendViewModel({
    required ShareUploadsRepository uploadsRepository,
    required ShareMessagesRepository messagesRepository,
    ShareMediaBytesResolver? bytesResolver,
  }) : _uploadsRepository = uploadsRepository,
       _messagesRepository = messagesRepository,
       _bytesResolver = bytesResolver ?? HttpShareMediaBytesResolver();

  final ShareUploadsRepository _uploadsRepository;
  final ShareMessagesRepository _messagesRepository;
  final ShareMediaBytesResolver _bytesResolver;

  ShareSendPhase _phase = ShareSendPhase.idle;
  double _progress = 0;
  bool _cancelled = false;

  /// Bumped on [start], [retry], [cancel], and [reset].
  ///
  /// Each in-flight run captures the value at launch and passes it through
  /// [_throwIfStale] so a cancelled or superseded send cannot mutate UI.
  int _generation = 0;

  ShareTemplate? _template;
  CommwizShareContent? _content;
  ShareRecipient? _recipient;
  bool _consentConfirmed = false;
  Uint8List? _bytes;
  String? _cdnUrl;
  bool _freeFormWindowOpen = false;
  String? _conversationId;
  bool _templateMessageSent = false;
  bool _freeformMessageSent = false;

  ShareSendPhase get phase => _phase;
  double get progress => _progress;
  int get progressPercent => (_progress * 100).round().clamp(0, 100);
  bool get isActive => _phase != ShareSendPhase.idle;

  /// Conversation created or reused by `POST /pyapi/commwiz/messages`.
  String? get conversationId {
    final String? id = _conversationId?.trim();
    if (id == null || id.isEmpty) return null;
    return id;
  }

  bool get isInFlight =>
      _phase == ShareSendPhase.uploadingMedia || _phase == ShareSendPhase.preparingMessage;
  bool get showFreeFormBanner => _freeFormWindowOpen;
  ShareRecipient? get recipient => _recipient;

  /// Footer "Try again" is only for HTTP 500 or a dropped connection
  /// (including mid-upload). 422 and other API errors are not retryable.
  bool get canRetry {
    if (_phase != ShareSendPhase.uploadFailed && _phase != ShareSendPhase.messageFailed) {
      return false;
    }
    if (_lastErrorIsNetwork) return true;
    return _lastErrorCode == '500';
  }

  /// Messages/uploads 422 — configuration/validation, not retryable.
  bool get isConfigurationError => _lastErrorCode == '422';

  String get recipientFirstName {
    final String name = (_recipient?.name ?? '').trim();
    if (name.isEmpty) return 'this customer';
    return name.split(RegExp(r'\s+')).first;
  }

  /// Video is already hosted by the plugin (e.g. marketing collateral).
  bool get _hasParentVideoUrl {
    if (_content?.contentType != CommwizShareContentType.video) return false;
    return (_parentContentUrl ?? '').isNotEmpty;
  }

  String? get _parentContentUrl {
    final String url = (_content?.contentTypeUrl ?? '').trim();
    return url.isEmpty ? null : url;
  }

  bool get _needsContentUpload {
    switch (_content?.contentType) {
      case CommwizShareContentType.image:
      case CommwizShareContentType.document:
        return true;
      case CommwizShareContentType.video:
      case CommwizShareContentType.text:
      case null:
        return false;
    }
  }

  bool _shouldUploadMedia() {
    if (_hasParentVideoUrl) return false;
    return _needsContentUpload;
  }

  String get _parentShareText {
    final String raw = (_content?.shareText ?? '').trim();
    if (raw.isEmpty) return raw;
    final ShareRecipient? recipient = _recipient;
    if (recipient == null) return raw;
    return StringHelper.replaceProspectPlaceholders(
      raw,
      prospectName: recipient.name.trim(),
      prospectNumber: recipient.phoneNumber.trim(),
    );
  }

  /// Skip templates whenever the 24h window is open. Share copy is
  /// optional — empty caption still sends media alone.
  bool get _shouldSendFreeformDirectly {
    return _freeFormWindowOpen;
  }

  /// Hosted image / document / video file. YouTube is sent as text only.
  String? get _freeformMediaType {
    final CommwizShareContent content = _content ?? CommwizShareContent.empty;
    switch (content.contentType) {
      case CommwizShareContentType.video:
        if (content.isYoutubeVideo || content.shareVideoAsLink) return null;
        return 'video';
      case CommwizShareContentType.image:
        return 'image';
      case CommwizShareContentType.document:
        return 'document';
      case CommwizShareContentType.text:
        return null;
    }
  }

  bool get _hasSendableFreeformMedia {
    final String? mediaType = _freeformMediaType;
    if (mediaType == null) return false;
    return (_mediaUrlFor() ?? '').isNotEmpty;
  }

  /// CDN after upload, or the parent share URL (video / existing link).
  ///
  /// Sent for every template type, including text.
  String? _mediaUrlFor() {
    if (_hasParentVideoUrl || _content?.contentType == CommwizShareContentType.video) {
      return _parentContentUrl;
    }
    if ((_cdnUrl ?? '').isNotEmpty) return _cdnUrl;
    return _parentContentUrl;
  }

  CommwizShareAnalytics? _analytics;
  CommwizShareEntry? _entry;
  String _lastErrorCode = '0';
  String _lastErrorReason = '';
  bool _lastErrorIsNetwork = false;

  /// Same share-config `source_key` as the templates API (`lms`, `manual`, …).
  ///
  /// Manual entry prefers the recipient API source; other entries stay
  /// as passed. See [CommwizShareProspectContext.effectiveSourceKey].
  String? get _sourceKey {
    return CommwizShareProspectContext.effectiveSourceKey(
      entrySource: _entry?.prospect.source,
      recipientSourceType: _recipient?.sourceType,
    );
  }

  void setAnalytics(CommwizShareAnalytics analytics) {
    _analytics = analytics;
  }

  void setEntry(CommwizShareEntry? entry) {
    _entry = entry;
  }

  Future<void> start({
    required CommwizShareContent content,
    required ShareRecipient? recipient,
    required bool consentConfirmed,
    ShareTemplate? template,
  }) async {
    if (_phase != ShareSendPhase.idle) return;
    _template = template;
    _content = content;
    _recipient = recipient;
    _consentConfirmed = consentConfirmed;
    _lastErrorCode = '0';
    _lastErrorReason = '';
    _lastErrorIsNetwork = false;
    _cancelled = false;
    _cdnUrl = null;
    _bytes = null;
    _conversationId = null;
    _templateMessageSent = false;
    _freeformMessageSent = false;
    _freeFormWindowOpen = recipient?.isFreeformWindowOpen == true;
    final int generation = ++_generation;

    if (_shouldUploadMedia()) {
      await _runMediaThenMessage(generation);
    } else {
      await _runMessageOnly(generation);
    }
  }

  Future<void> retry() async {
    if (_phase != ShareSendPhase.uploadFailed && _phase != ShareSendPhase.messageFailed) {
      return;
    }
    _cancelled = false;
    final int generation = ++_generation;

    if (_phase == ShareSendPhase.messageFailed && _hasReusableCdn()) {
      await _sendMessage(generation);
      return;
    }

    if (_shouldUploadMedia()) {
      await _runMediaThenMessage(generation, reuseBytes: true);
    } else {
      await _runMessageOnly(generation);
    }
  }

  /// Cancels in-flight work. Does not pop the sheet — the caller does.
  void cancel() {
    _cancelled = true;
    _generation++;
  }

  void reset() {
    _cancelled = true;
    _generation++;
    _phase = ShareSendPhase.idle;
    _progress = 0;
    _bytes = null;
    _cdnUrl = null;
    _conversationId = null;
    _templateMessageSent = false;
    _freeformMessageSent = false;
    notifyListeners();
  }

  bool _hasReusableCdn() {
    return _shouldUploadMedia() && (_cdnUrl ?? '').isNotEmpty;
  }

  /// Media send pipeline. Progress is split across four stages:
  /// 0 → 0.16 bytes, 0.16 → 0.33 presign, 0.33 → 0.66 S3 PUT, 0.66 → 1 message.
  Future<void> _runMediaThenMessage(int generation, {bool reuseBytes = false}) async {
    _setPhase(ShareSendPhase.uploadingMedia, progress: 0);
    try {
      if (!reuseBytes || _bytes == null || _bytes!.isEmpty) {
        _throwIfStale(generation);
        _bytes = await _bytesResolver.resolve(_content ?? CommwizShareContent.empty);
      }
      // Halfway through the first third: file is in memory (fetched or reused).
      _setProgress(0.16);

      _throwIfStale(generation);
      final ShareUploadFileInfo fileInfo = ShareUploadFileInfo.fromContent(
        _content ?? CommwizShareContent.empty,
      );
      final SharePresignResult presign = await _uploadsRepository.presign(
        ShareUploadRequest(
          fileName: fileInfo.fileName,
          fileType: fileInfo.fileType,
          plugin: _content?.pluginName,
        ),
      );
      _cdnUrl = presign.cdnUrl;
      // First third complete. PUT owns the next third (0.33 → 0.66).
      _setProgress(0.33);

      _throwIfStale(generation);
      final Uint8List bytes = _bytes!;
      await _uploadsRepository.putToPresignedUrl(
        presignedUrl: presign.presignedUrl,
        bytes: bytes,
        contentType: presign.contentType,
        isCancelled: () => _cancelled || generation != _generation,
        onProgress: (int sent, int total) {
          if (generation != _generation) return;
          final double fraction = total == 0 ? 1 : sent / total;
          _setProgress(0.33 + (fraction * 0.33));
        },
      );
      // Middle third complete. Last third is the messages POST.
      _setProgress(0.66);
      await _sendMessage(generation);
    } on ShareSendCancelledException {
      return;
    } catch (e, stackTrace) {
      if (generation != _generation || _cancelled) return;
      _extractError(e);
      _phase = ShareSendPhase.uploadFailed;
      reportCommwizFailure('shareSendUpload', e, stackTrace);
      _fireFailedShareEvent();
      notifyListeners();
    }
  }

  Future<void> _runMessageOnly(int generation) async {
    _setPhase(ShareSendPhase.preparingMessage, progress: 0);
    await _sendMessage(generation, textOnly: true);
  }

  /// Last third of the media bar (`0.66` → `1`), or a full `0` → `1` for
  /// text-only sends that skip upload.
  Future<void> _sendMessage(int generation, {bool textOnly = false}) async {
    final ShareTemplate? template = _template;
    _setPhase(ShareSendPhase.preparingMessage, progress: textOnly ? 0 : 0.66);
    try {
      _throwIfStale(generation);
      if (_shouldSendFreeformDirectly) {
        await _sendFreeform(generation);
      } else if (!_templateMessageSent) {
        final ShareSendMessageResult result = await _messagesRepository.send(
          SendShareMessageRequest.fromRecipient(
            recipient: _recipient,
            templateId: template?.id,
            consentConfirmed: _consentConfirmed,
            sourceKey: _sourceKey,
            mediaUrl: _mediaUrlFor(),
            thumbnailUrl: _content?.thumbnailUrl,
          ),
        );
        _throwIfStale(generation);
        _conversationId = result.conversationId;
        _templateMessageSent = true;
      }
      _throwIfStale(generation);
      _phase = ShareSendPhase.success;
      _progress = 1;
      _fireSuccessEvents();
      notifyListeners();
    } on ShareSendCancelledException {
      return;
    } catch (e, stackTrace) {
      if (generation != _generation || _cancelled) return;
      _extractError(e);
      _phase = ShareSendPhase.messageFailed;
      reportCommwizFailure(_freeformSendFailureOperation, e, stackTrace);
      _fireFailedShareEvent();
      notifyListeners();
    }
  }

  String get _freeformSendFailureOperation {
    if (!_shouldSendFreeformDirectly) return 'shareSendMessage';
    if (_hasSendableFreeformMedia) return 'shareSendFreeformMedia';
    return 'shareSendFreeformText';
  }

  /// One messages POST: media + optional `caption`, or text-only when
  /// there is no file (YouTube). No template.
  Future<void> _sendFreeform(int generation) async {
    if (_freeformMessageSent) return;
    _conversationId ??= _recipient?.id?.trim();
    if ((_conversationId ?? '').isEmpty) _conversationId = null;
    _throwIfStale(generation);

    if (_hasSendableFreeformMedia) {
      final String mediaType = _freeformMediaType ?? '';
      final String mediaUrl = _mediaUrlFor() ?? '';
      final ShareUploadFileInfo fileInfo = ShareUploadFileInfo.fromContent(
        _content ?? CommwizShareContent.empty,
      );
      final ShareSendMessageResult result = await _messagesRepository.sendMedia(
        SendShareMediaRequest.fromShare(
          recipient: _recipient,
          conversationId: conversationId,
          mediaType: mediaType,
          mediaUrl: mediaUrl,
          filename: fileInfo.fileName,
          caption: _parentShareText,
        ),
      );
      _throwIfStale(generation);
      _rememberConversationId(result.conversationId);
      _freeformMessageSent = true;
      return;
    }

    if (_parentShareText.isEmpty) {
      _freeformMessageSent = true;
      return;
    }

    final ShareSendMessageResult result = await _messagesRepository.sendText(
      SendShareTextRequest.fromShare(
        recipient: _recipient,
        conversationId: conversationId,
        message: _parentShareText,
      ),
    );
    _throwIfStale(generation);
    _rememberConversationId(result.conversationId);
    _freeformMessageSent = true;
  }

  void _rememberConversationId(String? fromApi) {
    final String? id = fromApi?.trim();
    if (id != null && id.isNotEmpty) {
      _conversationId = id;
    }
  }

  /// Sets [phase] and [progress] together (e.g. entering upload vs message).
  void _setPhase(ShareSendPhase phase, {required double progress}) {
    _phase = phase;
    _progress = progress.clamp(0, 1);
    notifyListeners();
  }

  /// Updates the determinate bar without changing [phase].
  void _setProgress(double progress) {
    _progress = progress.clamp(0, 1);
    notifyListeners();
  }

  /// Aborts this run if [cancel]/[reset] ran, or a newer [start]/[retry]
  /// superseded it. Throw is caught as a silent no-op, not a failure.
  void _throwIfStale(int generation) {
    if (_cancelled || generation != _generation) {
      throw const ShareSendCancelledException();
    }
  }

  void _extractError(Object error) {
    if (error is DioException) {
      _lastErrorCode = (error.response?.statusCode ?? 0).toString();
      _lastErrorIsNetwork = isShareSendNetworkFailure(error);
      _lastErrorReason = _lastErrorIsNetwork ? 'no_internet' : error.message ?? error.toString();
      return;
    }
    if (error is ShareSendMessageException) {
      _lastErrorCode = (error.statusCode ?? 0).toString();
      _lastErrorIsNetwork = error.isNetworkFailure;
      _lastErrorReason = _lastErrorIsNetwork ? 'no_internet' : error.message;
      return;
    }
    if (error is ShareUploadException) {
      _lastErrorCode = (error.statusCode ?? 0).toString();
      _lastErrorIsNetwork = error.isNetworkFailure;
      _lastErrorReason = _lastErrorIsNetwork ? 'no_internet' : error.message;
      return;
    }
    _lastErrorCode = '0';
    _lastErrorIsNetwork = false;
    _lastErrorReason = error.toString();
  }

  void _fireSuccessEvents() {
    if (_analytics == null) return;
    _analytics!.fireShare(recipient: _recipient, entry: _entry, template: _template);
    if (_consentConfirmed) {
      _analytics!.fireSellerConfirmedConsent(
        recipient: _recipient,
        entry: _entry,
        template: _template,
      );
    }
  }

  void _fireFailedShareEvent() {
    _analytics?.fireFailedShare(
      recipient: _recipient,
      entry: _entry,
      template: _template,
      errorCode: _lastErrorCode,
      errorReason: _lastErrorReason,
    );
  }

  @override
  void dispose() {
    cancel();
    super.dispose();
  }
}
