import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_media_placeholder.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/contact_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/document_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/document_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/image_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/image_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/location_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/reactions_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/template_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/template_button_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/text_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/unsupported_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/video_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/video_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/voice_bubble_using_sharpsell_audio_player.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

/// Adapts a live [MessageDto] onto the Figma bubble kit.
///
/// Bubbles stay dumb (URLs, labels, reactions, callbacks). This widget owns
/// the `message_type` switch and the shared chrome mapping.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    required this.message,
    super.key,
    this.recipientName,
    this.repliedTo,
    this.isHighlighted = false,
    this.menuActions = const [],
    this.onRemoveReaction,
    this.onQuoteTap,
    this.highlightQuery = '',
  });

  final MessageDto message;

  /// Thread `recipient_name` — inbound header and inbound reaction names.
  final String? recipientName;

  /// Parent of a quoted reply, resolved from the loaded thread.
  final MessageDto? repliedTo;

  /// Outer search-hit tint for the current match / jump target.
  final bool isHighlighted;

  /// In-chat search needle. Empty when search is closed.
  final String highlightQuery;

  final List<BubbleMenuOption> menuActions;
  final VoidCallback? onRemoveReaction;
  final VoidCallback? onQuoteTap;

  static final DateFormat _timeFormat = DateFormat('hh:mm a');

  /// Clipboard payload: body, then caption, then filename.
  static String copyText(MessageDto message) {
    final String? body = message.message?.trim();
    if (body != null && body.isNotEmpty) return body;
    final String? button = message.buttonText?.trim();
    if (button != null && button.isNotEmpty) return button;
    final String? caption = message.caption?.trim();
    if (caption != null && caption.isNotEmpty) return caption;
    final String? filename = message.mediaFilename?.trim();
    if (filename != null && filename.isNotEmpty) return filename;
    final String? placeName = message.location?.name?.trim();
    if (placeName != null && placeName.isNotEmpty) return placeName;
    final String? placeAddress = message.location?.address?.trim();
    if (placeAddress != null && placeAddress.isNotEmpty) return placeAddress;
    return '';
  }

  /// One-line preview used for chrome quotes and the composer reply chip.
  static String quoteText(MessageDto message) {
    final String? body = message.message?.trim();
    if (body != null && body.isNotEmpty) return body;
    final String? button = message.buttonText?.trim();
    if (button != null && button.isNotEmpty) return button;
    final String? caption = message.caption?.trim();
    if (caption != null && caption.isNotEmpty) return caption;
    final String? placeName = message.location?.name?.trim();
    if (placeName != null && placeName.isNotEmpty) return placeName;
    final String? placeAddress = message.location?.address?.trim();
    if (placeAddress != null && placeAddress.isNotEmpty) return placeAddress;
    return _typeLabel(message.messageType);
  }

  static String quoteName(MessageDto parent, String recipientName) {
    if (parent.direction.isOutbound) return 'You';
    final String name = recipientName.trim();
    return name.isEmpty ? 'Them' : name;
  }

  @override
  Widget build(BuildContext context) {
    final Widget bubble = _buildTyped(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      color: isHighlighted
          ? BrandColors.brandSecondaryLight.withValues(alpha: 0.12)
          : Colors.transparent,
      child: bubble,
    );
  }

  Widget _buildTyped(BuildContext context) {
    final _Chrome chrome = _chromeOf(context);

    if (message.isRevoked) {
      return UnsupportedBubble(
        direction: chrome.direction,
        timeLabel: chrome.timeLabel,
        message: 'This message was deleted',
        status: chrome.status,
        showFailedLabel: chrome.showFailedLabel,
        reactions: chrome.reactions,
        quotedName: chrome.quotedName,
        quotedText: chrome.quotedText,
        onQuoteTap: chrome.onQuoteTap,
      );
    }

    switch (message.messageType) {
      case CommwizMessageType.text:
        return TextBubble(
          text: message.message ?? '',
          direction: chrome.direction,
          timeLabel: chrome.timeLabel,
          status: chrome.status,
          showFailedLabel: chrome.showFailedLabel,
          reactions: chrome.reactions,
          onReactionTap: chrome.onReactionTap,
          menuActions: menuActions,
          quotedName: chrome.quotedName,
          quotedText: chrome.quotedText,
          onQuoteTap: chrome.onQuoteTap,
          highlightQuery: highlightQuery,
        );

      case CommwizMessageType.button:
        return TextBubble(
          text: message.buttonText ?? '',
          direction: chrome.direction,
          timeLabel: chrome.timeLabel,
          status: chrome.status,
          showFailedLabel: chrome.showFailedLabel,
          reactions: chrome.reactions,
          onReactionTap: chrome.onReactionTap,
          menuActions: menuActions,
          quotedName: chrome.quotedName,
          quotedText: chrome.quotedText,
          onQuoteTap: chrome.onQuoteTap,
          highlightQuery: highlightQuery,
        );

      case CommwizMessageType.image:
      case CommwizMessageType.sticker:
        return _imageBubble(chrome);

      case CommwizMessageType.video:
      case CommwizMessageType.gif:
        return _videoBubble(chrome);

      case CommwizMessageType.document:
        return _documentBubble(chrome);

      case CommwizMessageType.audio:
      case CommwizMessageType.voiceNote:
        return _voiceBubble(chrome);

      case CommwizMessageType.location:
        return LocationBubble(
          direction: chrome.direction,
          timeLabel: chrome.timeLabel,
          address: message.location?.address,
          name: message.location?.name,
          mapImageUrl: null,
          status: chrome.status,
          showFailedLabel: chrome.showFailedLabel,
          reactions: chrome.reactions,
          onReactionTap: chrome.onReactionTap,
          menuActions: menuActions,
          quotedName: chrome.quotedName,
          quotedText: chrome.quotedText,
          onQuoteTap: chrome.onQuoteTap,
          onTap: () => _openLocation(context),
        );

      case CommwizMessageType.contacts:
        final String name = message.contacts.isEmpty
            ? 'Contact'
            : (message.contacts.first.displayName ?? 'Contact');
        return ContactBubble(
          direction: chrome.direction,
          timeLabel: chrome.timeLabel,
          contactName: name,
          status: chrome.status,
          showFailedLabel: chrome.showFailedLabel,
          reactions: chrome.reactions,
          onReactionTap: chrome.onReactionTap,
          menuActions: menuActions,
          quotedName: chrome.quotedName,
          quotedText: chrome.quotedText,
          onQuoteTap: chrome.onQuoteTap,
          onSaveContact: () => _saveContact(context),
        );

      case CommwizMessageType.template:
        return _templateBubble(chrome);

      case CommwizMessageType.unsupported:
      case CommwizMessageType.unknown:
        final String? text = message.message?.trim();
        if (text != null && text.isNotEmpty) {
          return TextBubble(
            text: text,
            direction: chrome.direction,
            timeLabel: chrome.timeLabel,
            status: chrome.status,
            showFailedLabel: chrome.showFailedLabel,
            reactions: chrome.reactions,
            onReactionTap: chrome.onReactionTap,
            menuActions: menuActions,
            quotedName: chrome.quotedName,
            quotedText: chrome.quotedText,
            onQuoteTap: chrome.onQuoteTap,
            highlightQuery: highlightQuery,
          );
        }
        return UnsupportedBubble(
          direction: chrome.direction,
          timeLabel: chrome.timeLabel,
          status: chrome.status,
          showFailedLabel: chrome.showFailedLabel,
          reactions: chrome.reactions,
          onReactionTap: chrome.onReactionTap,
          quotedName: chrome.quotedName,
          quotedText: chrome.quotedText,
          onQuoteTap: chrome.onQuoteTap,
        );
    }
  }

  Widget _imageBubble(_Chrome chrome) {
    final String? previewUrl = _readyPreviewUrl;
    final bool isSticker = message.messageType == CommwizMessageType.sticker;

    return ImageBubble(
      direction: chrome.direction,
      timeLabel: chrome.timeLabel,
      imageUrl: previewUrl,
      mediaUrl: _readyMediaUrl ?? previewUrl,
      image: previewUrl == null
          ? BubbleMediaPlaceholder(
              height: _mediaHeight(),
              label: _mediaPlaceholderLabel,
            )
          : null,
      caption: message.caption,
      highlightQuery: highlightQuery,
      mediaHeight: _mediaHeight(),
      fit: isSticker ? BoxFit.contain : BoxFit.cover,
      status: chrome.status,
      showFailedLabel: chrome.showFailedLabel,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
    );
  }

  Widget _videoBubble(_Chrome chrome) {
    final String? thumbnailUrl = _readyThumbnailUrl;
    return VideoBubble(
      direction: chrome.direction,
      timeLabel: chrome.timeLabel,
      thumbnailUrl: thumbnailUrl,
      thumbnail: thumbnailUrl == null
          ? BubbleMediaPlaceholder(
              height: _mediaHeight(fallback: 200),
              label: _mediaPlaceholderLabel,
            )
          : null,
      videoUrl: _readyMediaUrl,
      caption: message.caption,
      highlightQuery: highlightQuery,
      durationLabel: _durationLabel(message.mediaDurationSeconds) ?? '0:00',
      mediaHeight: _mediaHeight(fallback: 200),
      status: chrome.status,
      showFailedLabel: chrome.showFailedLabel,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
      onPlay: _readyMediaUrl == null ? () {} : null,
    );
  }

  Widget _documentBubble(_Chrome chrome) {
    final String title =
        (message.mediaFilename ?? '').trim().isEmpty ? 'Document' : message.mediaFilename!.trim();
    final String extension = _fileExtension(message);
    final String? size = _sizeLabel(message.mediaSizeBytes);
    final String metaLabel = [
      if (size != null) size,
      extension,
    ].join(' • ');
    final String? thumbnailUrl = _readyThumbnailUrl;

    return DocumentBubble(
      direction: chrome.direction,
      timeLabel: chrome.timeLabel,
      title: title,
      metaLabel: metaLabel,
      fileExtension: extension,
      documentUrl: _readyMediaUrl,
      caption: message.caption,
      highlightQuery: highlightQuery,
      previewImageUrl: thumbnailUrl,
      preview: thumbnailUrl == null
          ? BubbleMediaPlaceholder(
              height: 95,
              label: _mediaPlaceholderLabel,
            )
          : null,
      status: chrome.status,
      showFailedLabel: chrome.showFailedLabel,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
      onOpen: _readyMediaUrl == null ? () {} : null,
    );
  }

  Widget _voiceBubble(_Chrome chrome) {
    final String? url = _readyMediaUrl;
    if (url == null || url.trim().isEmpty) {
      return _PendingMediaChrome(
        chrome: chrome,
        menuActions: menuActions,
        child: BubbleMediaPlaceholder(
          height: 56,
          label: _mediaPlaceholderLabel ?? 'Voice note',
        ),
      );
    }

    final bool outbound = chrome.direction.isOutbound;
    final String initial =
        outbound ? 'Y' : ((recipientName ?? '').trim().isEmpty ? 'A' : recipientName!.trim());

    return VoiceBubbleUsingSharpsellAudioPlayer(
      direction: chrome.direction,
      timeLabel: chrome.timeLabel,
      audioUrl: url,
      avatarInitial: initial,
      status: chrome.status,
      showFailedLabel: chrome.showFailedLabel,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
    );
  }

  Widget _templateBubble(_Chrome chrome) {
    final MessageTemplateDto? template = message.template;
    final TemplateComponentDto? header = template?.header;
    final String format = (header?.format ?? '').toUpperCase();

    Widget? headerMedia;
    String? bodyText = message.template?.body?.text ?? '';

    if (format == 'IMAGE') {
      final String? url = _readyThumbnailUrl ?? _readyMediaUrl;
      headerMedia = ImageMediaPreview(
        imageUrl: url,
        mediaUrl: _readyMediaUrl,
        placeholder: url == null
            ? BubbleMediaPlaceholder(
                height: 138,
                label: _mediaPlaceholderLabel,
              )
            : null,
        mediaHeight: 138,
      );
    } else if (format == 'VIDEO') {
      final String? thumbUrl = _readyThumbnailUrl;
      headerMedia = VideoMediaPreview(
        thumbnailUrl: thumbUrl,
        thumbnail: thumbUrl == null
            ? BubbleMediaPlaceholder(
                height: 138,
                label: _mediaPlaceholderLabel,
              )
            : null,
        videoUrl: _readyMediaUrl,
        durationLabel: _durationLabel(message.mediaDurationSeconds) ?? '0:00',
        mediaHeight: 138,
        onPlay: _readyMediaUrl == null ? () {} : null,
      );
    } else if (format == 'DOCUMENT') {
      final String title =
          (message.mediaFilename ?? '').trim().isEmpty ? 'Document' : message.mediaFilename!.trim();
      final String extension = _fileExtension(message);
      final String? size = _sizeLabel(message.mediaSizeBytes);
      final String metaLabel = [
        if (size != null) size,
        extension,
      ].join(' • ');
      final String? thumbUrl = _readyThumbnailUrl;

      headerMedia = DocumentMediaPreview(
        title: title,
        metaLabel: metaLabel,
        fileExtension: extension,
        documentUrl: _readyMediaUrl,
        previewImageUrl: thumbUrl,
        preview: thumbUrl == null
            ? BubbleMediaPlaceholder(
                height: 93,
                label: _mediaPlaceholderLabel,
              )
            : null,
        onOpen: _readyMediaUrl == null ? () {} : null,
      );
    } else if (format == 'TEXT' || (format.isEmpty && (header?.text?.trim().isNotEmpty ?? false))) {
      final String? headerText = header?.text?.trim();
      if (headerText != null && headerText.isNotEmpty) {
        headerMedia = Padding(
          padding: EdgeInsets.only(
              left: AppSpacing.spacing6, right: AppSpacing.spacing6, top: AppSpacing.spacing4),
          child: Text(
            headerText,
            style: BrandTypography.p2Mob,
          ),
        );
      }
    }

    return TemplateBubble(
      direction: chrome.direction,
      timeLabel: chrome.timeLabel,
      body: bodyText,
      highlightQuery: highlightQuery,
      headerMedia: headerMedia,
      footerText: template?.footer?.text,
      buttons: _templateButtons(template),
      status: chrome.status,
      showFailedLabel: chrome.showFailedLabel,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
    );
  }

  _Chrome _chromeOf(BuildContext context) {
    final List<ChatReaction> reactions = _mapReactions();
    return _Chrome(
      direction: message.direction,
      timeLabel: message.sentAt == null ? '' : _timeFormat.format(message.sentAt!.toLocal()),
      status: message.direction.isOutbound ? message.status : CommwizMessageStatus.none,
      showFailedLabel:
          message.direction.isOutbound && message.status == CommwizMessageStatus.failed,
      reactions: reactions,
      quotedName: repliedTo == null ? null : quoteName(repliedTo!, recipientName ?? ''),
      quotedText: repliedTo == null ? null : quoteText(repliedTo!),
      onQuoteTap: onQuoteTap,
      onReactionTap: reactions.isEmpty
          ? null
          : () {
              ReactionsBottomSheet.show(
                context: context,
                reactions: reactions,
                onRemove: onRemoveReaction == null ? null : (_) => onRemoveReaction!(),
              );
            },
    );
  }

  List<ChatReaction> _mapReactions() {
    final String inboundName =
        (recipientName ?? '').trim().isEmpty ? 'Them' : recipientName!.trim();
    return [
      for (final MessageReactionDto reaction in message.reactions)
        if ((reaction.emoji ?? '').trim().isNotEmpty)
          ChatReaction(
            emoji: reaction.emoji!.trim(),
            isMine: reaction.direction.isOutbound,
            reactorName: reaction.direction.isOutbound ? 'You' : inboundName,
            timeLabel:
                reaction.reactedAt == null ? '' : _timeFormat.format(reaction.reactedAt!.toLocal()),
          ),
    ];
  }

  /// Thumbnail when the server minted one (`media_thumbnail_status` READY).
  String? get _readyThumbnailUrl {
    if (!message.mediaThumbnailStatus.isReady) return null;
    final String? url = message.mediaThumbnailUrl?.trim();
    if (url == null || url.isEmpty) return null;
    return url;
  }

  /// In-bubble image: thumbnail if present, else the full asset.
  ///
  /// Photos prefer the thumbnail so the thread does not download the original.
  /// Stickers (and outbound images) often have none — only `media_url`, a
  /// presigned S3 object with no `.webp` / `.jpg` suffix.
  String? get _readyPreviewUrl => _readyThumbnailUrl ?? _readyMediaUrl;

  /// Full asset for viewers / players.
  String? get _readyMediaUrl {
    if (!message.mediaStatus.isReady) return null;
    final String? url = message.mediaUrl?.trim();
    if (url == null || url.isEmpty) return null;
    return url;
  }

  String? get _mediaPlaceholderLabel {
    if (message.mediaThumbnailStatus == CommwizMediaStatus.failed ||
        message.mediaStatus == CommwizMediaStatus.failed) {
      final String? reason = message.mediaFailureReason?.trim();
      return (reason != null && reason.isNotEmpty) ? reason : 'Could not load';
    }
    if (message.mediaThumbnailStatus == CommwizMediaStatus.pending ||
        message.mediaStatus == CommwizMediaStatus.pending) {
      return 'Loading…';
    }
    return null;
  }

  double _mediaHeight({double fallback = 150}) {
    final double? aspect = message.mediaAspectRatio;
    if (aspect == null || aspect <= 0) return fallback;
    const double width = BubbleChrome.maxBubbleWidth - 8;
    return (width / aspect).clamp(80.0, 280.0);
  }

  static List<TemplateButtonAction> _templateButtons(
    MessageTemplateDto? template,
  ) {
    if (template == null) return const [];
    final List<TemplateButtonAction> buttons = [];
    for (final TemplateComponentDto component in template.components) {
      final String type = (component.type ?? '').toUpperCase();
      if (type != 'BUTTONS' && type != 'BUTTON') continue;
      final String? text = component.text?.trim();
      if (text != null && text.isNotEmpty) {
        buttons.add(TemplateButtonAction(label: text));
      }
      for (final TemplateNestedButtonDto nested in component.buttons) {
        final String? label = nested.text?.trim();
        if (label != null && label.isNotEmpty) {
          buttons.add(TemplateButtonAction(label: label));
        }
      }
    }
    return buttons;
  }

  static String? _durationLabel(int? seconds) {
    if (seconds == null) return null;
    final int m = seconds ~/ 60;
    final int s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  static String? _sizeLabel(int? bytes) {
    if (bytes == null) return null;
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).round()} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  static String _fileExtension(MessageDto message) {
    final String name = message.mediaFilename ?? '';
    final int dot = name.lastIndexOf('.');
    if (dot >= 0 && dot < name.length - 1) {
      return name.substring(dot + 1).toLowerCase();
    }
    final String mime = message.mediaMimeType ?? '';
    if (mime.contains('/')) return mime.split('/').last.toLowerCase();
    return 'file';
  }

  static String _typeLabel(CommwizMessageType type) {
    switch (type) {
      case CommwizMessageType.image:
        return 'Photo';
      case CommwizMessageType.video:
        return 'Video';
      case CommwizMessageType.gif:
        return 'GIF';
      case CommwizMessageType.audio:
        return 'Audio';
      case CommwizMessageType.voiceNote:
        return 'Voice note';
      case CommwizMessageType.document:
        return 'Document';
      case CommwizMessageType.location:
        return 'Location';
      case CommwizMessageType.contacts:
        return 'Contact';
      case CommwizMessageType.sticker:
        return 'Sticker';
      case CommwizMessageType.template:
        return 'Template';
      case CommwizMessageType.button:
        return 'Button';
      case CommwizMessageType.unsupported:
      case CommwizMessageType.unknown:
        return 'Unsupported message type';
      case CommwizMessageType.text:
        return '';
    }
  }

  /// Opens Google Maps at the location's lat/lng.
  Future<void> _openLocation(BuildContext context) async {
    const String missingError = 'Location is not available';
    final double? lat = message.location?.latitude;
    final double? lng = message.location?.longitude;
    if (lat == null || lng == null) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(missingError)),
      );
      return;
    }

    final Uri uri = Uri.https(
      'www.google.com',
      '/maps/search/',
      <String, String>{
        'api': '1',
        'query': '$lat,$lng',
      },
    );
    await ActionIntent.openUrl(context: context, url: uri.toString());
  }

  /// Decodes the API vCard and opens it. Native writes a temp `.vcf`; web
  /// downloads the file because `dart:io` / `open_file` are unavailable.
  Future<void> _saveContact(BuildContext context) async {
    const String missingError = 'Contact details are not available';
    const String genericError = 'Something went wrong. Please try again!!';

    final String? encoded = message.contacts.isEmpty ? null : message.contacts.first.vcard?.trim();
    if (encoded == null || encoded.isEmpty) {
      if (!context.mounted) return;
      Toast.show(context: context, text: missingError);
      return;
    }

    try {
      final Uint8List bytes = _vcardBytes(encoded);
      final String name = message.contacts.first.displayName?.trim() ?? 'contact';
      final String safe = name.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
      final String fileName = '$safe.vcf';
      if (UniversalPlatform.isWeb) {
        await ActionIntent.downloadBytesForWeb(
          bytes: bytes,
          fileName: fileName,
          mimeType: 'text/vcard',
        );
        return;
      }
      final Directory dir = await getTemporaryDirectory();
      final File file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes, flush: true);
      await ActionIntent.openFile(filePath: file.path, type: 'text/vcard');
    } catch (e, stackTrace) {
      reportCommwizFailure('saveContact', e, stackTrace);
      if (!context.mounted) return;
      Toast.show(context: context, text: genericError);
    }
  }

  /// API sends base64; some payloads already look like a raw vCard.
  static Uint8List _vcardBytes(String raw) {
    if (raw.startsWith('BEGIN:VCARD')) {
      return Uint8List.fromList(utf8.encode(raw));
    }
    return base64Decode(raw.replaceAll(RegExp(r'\s'), ''));
  }
}

class _Chrome {
  const _Chrome({
    required this.direction,
    required this.timeLabel,
    required this.status,
    required this.showFailedLabel,
    required this.reactions,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    this.onReactionTap,
  });

  final CommwizDirection direction;
  final String timeLabel;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final List<ChatReaction> reactions;
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;
  final VoidCallback? onReactionTap;
}

/// Shared chrome around a pending / failed media placeholder (voice).
class _PendingMediaChrome extends StatelessWidget {
  const _PendingMediaChrome({
    required this.chrome,
    required this.child,
    this.menuActions = const [],
  });

  final _Chrome chrome;
  final Widget child;
  final List<BubbleMenuOption> menuActions;

  @override
  Widget build(BuildContext context) {
    return BubbleChrome(
      direction: chrome.direction,
      reactions: chrome.reactions,
      onReactionTap: chrome.onReactionTap,
      menuActions: menuActions,
      quotedName: chrome.quotedName,
      quotedText: chrome.quotedText,
      onQuoteTap: chrome.onQuoteTap,
      clipContent: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: child,
          ),
          SizedBox(height: AppSpacing.spacing4),
          BubbleMetaRow(
            timeLabel: chrome.timeLabel,
            direction: chrome.direction,
            status: chrome.status,
            showFailedLabel: chrome.showFailedLabel,
          ),
        ],
      ),
    );
  }
}
