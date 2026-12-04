import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/commwiz_conversation_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_composer_state.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/commwiz_event.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/commwiz_event_stream.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

enum ConversationScreenState { loading, showData, error }

/// Drives one chat thread.
///
/// The whole thread is fetched in a single call — **no pagination**. The server
/// default returns the full history for effectively every conversation, and
/// everything after that arrives over SSE. The cursor params on the endpoint
/// stay unused.
///
/// Live updates arrive on two paths that are deliberately redundant. Message
/// events carry an id, so they are applied in place and show immediately —
/// that is what makes a sent message appear at once and the composer unlock the
/// instant a reply lands. `conversation_updated` carries no detail, so it
/// triggers a debounced [load], which both catches whatever the event did not
/// describe and repairs anything a dropped SSE frame missed.
class ConversationViewModel extends ChangeNotifier {
  ConversationViewModel({
    required this.api,
    required this.analytics,
    required this.conversationId,
    this.targetMessageId,
    this.onRecipientNameChanged,
    CommwizEventStream? eventStream,
  }) : _eventStream = eventStream ?? CommwizEventStream.shared;

  final RestClient api;
  final Analytics analytics;
  final String conversationId;

  /// Called after a successful name PATCH so the list pane can update in place.
  final void Function(String conversationId, String name)? onRecipientNameChanged;

  /// `message_hits[].message_id` from a search result — the message to land on.
  ///
  /// The thread is still fetched whole, so no `around_id` windowing is needed;
  /// the target is already in the loaded list and the screen just scrolls to it.
  final String? targetMessageId;

  final CommwizEventStream _eventStream;
  StreamSubscription<CommwizEvent>? _eventSubscription;

  ConversationScreenState _state = ConversationScreenState.loading;
  ConversationScreenState get state => _state;

  MessagesData? _data;
  MessagesData? get data => _data;

  final List<MessageDto> _messages = [];

  /// Ascending by `sent_at` — oldest first, matching the API.
  List<MessageDto> get messages => List.unmodifiable(_messages);

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isSending = false;
  bool get isSending => _isSending;

  MessageDto? _replyTarget;
  MessageDto? get replyTarget => _replyTarget;

  /// One-line preview shown in the composer while a reply is armed.
  String? get replySnippet {
    final MessageDto? target = _replyTarget;
    if (target == null) return null;
    final String? body = target.message?.trim();
    if (body != null && body.isNotEmpty) return body;
    final String? button = target.buttonText?.trim();
    if (button != null && button.isNotEmpty) return button;
    final String? caption = target.caption?.trim();
    if (caption != null && caption.isNotEmpty) return caption;
    final String? filename = target.mediaFilename?.trim();
    if (filename != null && filename.isNotEmpty) return filename;
    return target.messageTypeRaw;
  }

  void setReply(MessageDto message) {
    _replyTarget = message;
    _safeNotify();
  }

  void clearReply() {
    if (_replyTarget == null) return;
    _replyTarget = null;
    _safeNotify();
  }

  /// Ticks the header's window ring and the "window closed" state, both of
  /// which are time-derived and would otherwise go stale on an open screen.
  final ValueNotifier<DateTime> clock = ValueNotifier(DateTime.now());
  Timer? _clockTimer;

  bool _disposed = false;
  bool _hasLoggedConversationOpened = false;

  /// Set after a load that used [anchorMessageId], consumed once by the screen
  /// to scroll. Cleared so a rebuild or a live event doesn't re-scroll and yank
  /// the user away from where they have since scrolled to.
  /// TRIAL FLAG — apply message events in place, or let the refetch do it all.
  ///
  /// `false` is the experiment: message events are dropped and everything
  /// arrives via the debounced [load] on `conversation_updated`. Watch for
  /// (a) messages appearing ~2–3s late, (b) the composer staying locked for
  /// that long after an inbound reply, and (c) anything not appearing at all,
  /// which would mean the server does not emit `conversation_updated` for every
  /// message and the fast path is load-bearing rather than just faster.
  ///
  /// Deliberately `final`, not `const` — a `const false` makes the analyzer
  /// report the other branch as dead code.
  // ignore: prefer_const_declarations
  static final bool _applyMessageEventsInPlace = false;

  /// Coalesces the several `conversation_updated` events a single send
  /// produces into one refetch.
  static const Duration _conversationUpdateDebounce = Duration(milliseconds: 500);

  Timer? _conversationUpdateTimer;

  bool _hasScrolledToTarget = false;

  // region In-chat search
  //
  // Entirely client-side: the thread is fetched whole, so every message is
  // already in memory and there is no per-conversation search endpoint to call.
  // A thread longer than the server's default page would only match what was
  // loaded — the same limit the rest of the screen already has.

  bool _isSearching = false;
  bool get isSearching => _isSearching;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  /// Matching message ids, **newest first** — the design numbers the most
  /// recent match as "1 of N".
  List<String> _matchIds = const [];
  List<String> get matchIds => _matchIds;

  int _currentMatch = 0;

  int get matchCount => _matchIds.length;

  /// 1-based position shown in "N of M matches"; 0 when there are none.
  int get currentMatchNumber => _matchIds.isEmpty ? 0 : _currentMatch + 1;

  String? get currentMatchId => _matchIds.isEmpty ? null : _matchIds[_currentMatch];

  bool get hasMatches => _matchIds.isNotEmpty;

  void openSearch() {
    if (_isSearching) return;
    _isSearching = true;
    _safeNotify();
  }

  void closeSearch() {
    if (!_isSearching) return;
    _isSearching = false;
    _searchQuery = '';
    _matchIds = const [];
    _currentMatch = 0;
    _safeNotify();
  }

  void onSearchQueryChanged(String value) {
    _searchQuery = value;
    _recomputeMatches();
    _safeNotify();
  }

  /// Steps toward older matches (down chevron).
  void nextMatch() {
    if (_matchIds.isEmpty) return;
    _currentMatch = (_currentMatch + 1) % _matchIds.length;
    _safeNotify();
  }

  /// Steps back toward newer matches (up chevron).
  void previousMatch() {
    if (_matchIds.isEmpty) return;
    _currentMatch = (_currentMatch - 1 + _matchIds.length) % _matchIds.length;
    _safeNotify();
  }

  /// Matches the body, caption, and button payload — the fields that carry
  /// user-visible text. Template bodies are covered because the server sends
  /// the filled body in `message`.
  void _recomputeMatches() {
    final String needle = _searchQuery.trim().toLowerCase();
    if (needle.isEmpty) {
      _matchIds = const [];
      _currentMatch = 0;
      return;
    }

    final List<String> ids = [];
    for (final MessageDto m in _messages) {
      final String? id = m.id;
      if (id == null || m.isRevoked) continue;
      final String haystack =
          '${m.message ?? ''} ${m.caption ?? ''} ${m.buttonText ?? ''}'.toLowerCase();
      if (haystack.contains(needle)) ids.add(id);
    }

    // `_messages` is oldest-first; the design counts from the newest match.
    _matchIds = ids.reversed.toList(growable: false);
    _currentMatch = 0;
  }

  // endregion In-chat search

  String? _pendingScrollToMessageId;
  String? get pendingScrollToMessageId => _pendingScrollToMessageId;

  void consumePendingScroll() => _pendingScrollToMessageId = null;

  /// Scrolls to [id] in the loaded thread (quote-strip tap; same path as search).
  void scrollToMessage(String id) {
    if (id.isEmpty) return;
    if (!_messages.any((MessageDto m) => m.id == id)) return;
    _pendingScrollToMessageId = id;
    _startHighlight(id);
    _safeNotify();
  }

  /// Message to tint briefly so the search hit is findable once scrolled to.
  String? _highlightedMessageId;
  String? get highlightedMessageId => _highlightedMessageId;

  Timer? _highlightTimer;

  /// Humanised — the server sends `DELETED_RECIPIENT` as a sentinel.
  String get recipientName => _data?.displayRecipientName ?? '';

  String? get phoneNumber => _data?.displayPhoneNumber;

  String? get recipientId => _data?.recipientId;

  /// Share-config `source_key` for this thread. Empty / missing → null.
  String? get sourceKey {
    final String? value = _data?.sourceKey?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// Display name from cached share-config (`source_name`).
  ///
  /// Unmatched / empty key → null so Recipient Detail hides the tag instead of
  /// showing a raw key like `lms`.
  String? get source {
    final String? key = sourceKey;
    if (key == null) return null;
    final String? name = CommwizShareConfigHelper.findExternalSource(key)?.sourceName?.trim();
    return (name == null || name.isEmpty) ? null : name;
  }

  /// Whether the seller may edit the recipient alias for this thread's source.
  ///
  /// Unmatched / empty source stays editable (same as share Confirm).
  bool get canEditRecipientName => CommwizShareConfigHelper.isAliasEditableForSource(sourceKey);

  /// Whether a free-form reply is allowed right now.
  ///
  /// Server flag AND remaining time, for the same reason the list derives it:
  /// the flag is a snapshot from fetch time and the window can lapse while the
  /// screen is open, at which point sending would start returning `422`.
  bool isWindowOpen(DateTime now) {
    if (!(_data?.isFreeFormWindowOpen ?? false)) return false;
    return ConversationFormatters.windowRemaining(
          _data?.lastRecipientMessageAt,
          now: now,
        ) !=
        null;
  }

  /// Whether the composer is usable, and if not, why.
  ///
  /// Permanent blocks (deleted recipient, opt-out, changed business number)
  /// take precedence over the temporary 24h window — see
  /// [CommwizComposerState].
  CommwizComposerState composerState(DateTime now) =>
      CommwizComposerState.from(_data, isWindowOpen: isWindowOpen(now));

  /// The thread that superseded this one after a business-number change.
  ///
  /// Selects which of the two `businessNumberChanged` notices to show, and is
  /// the target of its "View Conversation" link.
  String? get nextConversationId {
    final String? id = _data?.nextConversationId?.trim();
    return (id == null || id.isEmpty) ? null : id;
  }

  /// The earlier thread this conversation replaced after a business-number
  /// change. When set, Recipient Detail shows the previous-conversation alert.
  String? get previousConversationId {
    final String? id = _data?.previousConversationId?.trim();
    return (id == null || id.isEmpty) ? null : id;
  }

  Duration? windowRemaining(DateTime now) => (_data?.isFreeFormWindowOpen ?? false)
      ? ConversationFormatters.windowRemaining(
          _data?.lastRecipientMessageAt,
          now: now,
        )
      : null;

  // region Lifecycle

  Future<void> init() {
    _startClock();
    _startEventStream();
    return load();
  }

  Future<void> load() async {
    _state = _messages.isEmpty ? ConversationScreenState.loading : _state;
    _errorMessage = null;
    _safeNotify();

    try {
      // Deliberately no `limit` and no cursor — the server default returns the
      // whole thread, which is also why a search hit needs no `around_id`.
      final MessagesResponse response = await api.getCommwizMessages(
        conversationId: conversationId,
      );
      if (_disposed) return;

      final MessagesData? data = response.data;
      _data = data;
      _messages
        ..clear()
        ..addAll(data?.messages ?? const []);
      _state = ConversationScreenState.showData;

      if (!_hasLoggedConversationOpened) {
        _hasLoggedConversationOpened = true;
        CommwizConversationAnalytics.fireConversationOpened(
          conversationId: conversationId,
          data: data,
        );
      }

      // Only on the first load — a later resync must not yank the user back to
      // the search hit after they have scrolled away.
      final String? target = targetMessageId;
      if (!_hasScrolledToTarget &&
          target != null &&
          _messages.any((MessageDto m) => m.id == target)) {
        _hasScrolledToTarget = true;
        _pendingScrollToMessageId = target;
        _startHighlight(target);
      }

      _safeNotify();
    } catch (e, stackTrace) {
      if (_disposed) return;
      if (!await SharpsellApiService().isInternetConnected()) {
        _errorMessage = "Please check your internet connection or connect to wifi";
      } else {
        _errorMessage = 'Something went wrong. Please try again later.';
      }
      _state = ConversationScreenState.error;
      _report('loadMessages', e, stackTrace);
      _safeNotify();
    }
  }

  /// Tints the anchored bubble long enough to spot it, then clears itself.
  void _startHighlight(String messageId) {
    _highlightTimer?.cancel();
    _highlightedMessageId = messageId;
    _highlightTimer = Timer(const Duration(seconds: 2), () {
      if (_disposed) return;
      _highlightedMessageId = null;
      _safeNotify();
    });
  }

  void _startClock() {
    _clockTimer?.cancel();
    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_disposed) return;
      clock.value = DateTime.now();
    });
  }

  void onAppResumed() {
    if (_disposed) return;
    _startClock();
    clock.value = DateTime.now();
    _retainStream();
  }

  void onAppPaused() {
    if (_disposed) return;
    _clockTimer?.cancel();
    _clockTimer = null;
    _releaseStream();
  }

  // endregion Lifecycle

  // region Live updates

  /// Whether this view model currently holds a reference to the shared stream.
  ///
  /// `retain`/`release` must be balanced per holder. Without this guard a
  /// `resumed` lifecycle event with no preceding `paused` (which the OS does
  /// emit, e.g. after a transient `inactive` at startup) would retain twice and
  /// the count would never reach zero — the socket would then stay open after
  /// the screen was gone.
  bool _holdsStream = false;

  void _retainStream() {
    if (_holdsStream) return;
    _holdsStream = true;
    _eventStream.retain();
  }

  void _releaseStream() {
    if (!_holdsStream) return;
    _holdsStream = false;
    unawaited(_eventStream.release());
  }

  void _startEventStream() {
    _eventSubscription?.cancel();
    _eventSubscription = _eventStream.events.listen(
      _onEvent,
      onError: (Object error, StackTrace stackTrace) => _report('eventStream', error, stackTrace),
    );
    _retainStream();
  }

  Future<void> _resyncIfOnline() async {
    if (_disposed) return;
    if (!await SharpsellApiService().isInternetConnected()) return;
    if (_disposed) return;
    await load();
  }

  void _onEvent(CommwizEvent event) {
    if (_disposed) return;

    // `resync` carries no conversation id and means we may have missed events.
    if (event.type == CommwizEventType.resync) {
      unawaited(_resyncIfOnline());
      return;
    }

    // Everything else is scoped to a thread — ignore other conversations.
    if (event.conversationId != conversationId) return;

    // TRIAL: with this false, message events are ignored and the debounced
    // refetch on `conversation_updated` is the only way anything reaches the
    // screen. Flip it back to true to restore the in-place fast path. Once the
    // question is settled, delete the flag and whichever branch lost.
    if (!_applyMessageEventsInPlace && event.type != CommwizEventType.conversationUpdated) {
      return;
    }

    switch (event.type) {
      case CommwizEventType.messageArrived:
        _upsertFromEvent(event);
        _applyWindowFromMessage(event);

      case CommwizEventType.messageUpdated:
        if (event.isRevoke) {
          _markRevoked(event.messageId);
        } else {
          _upsertFromEvent(event);
        }

      case CommwizEventType.messageStatusUpdated:
        _applyStatus(event);

      case CommwizEventType.conversationUpdated:
        _onConversationUpdated();

      case CommwizEventType.resync:
      case CommwizEventType.unknown:
        break;
    }
  }

  /// The frame carries only `{conversation_id, ts, unread_count}` — it does not
  /// say *what* changed. So a status flip (blocked, opted out, business number
  /// changed) is indistinguishable from the echo that follows every message, and
  /// asking the server is the only way to find out.
  ///
  /// Skipping the fetch when a message event had just landed used to drop real
  /// status changes, leaving a stale notice until the screen was reopened — so
  /// this now always refetches. [load] reuses the thread already on screen
  /// rather than resetting it: no loading state, message elements keyed by id,
  /// and the one-shot scroll-to-target guarded by `_hasScrolledToTarget`.
  ///
  /// Debounced, because one send emits several of these. `unread_count` is
  /// ignored — the badge lives on the list, not here.
  void _onConversationUpdated() {
    _conversationUpdateTimer?.cancel();
    _conversationUpdateTimer = Timer(_conversationUpdateDebounce, () {
      if (_disposed) return;
      unawaited(load());
    });
  }

  /// An inbound message reopens the 24h window and moves
  /// `last_recipient_message_at` — both derivable without a refetch.
  void _applyWindowFromMessage(CommwizEvent event) {
    final MessageDto? message = event.message;
    final MessagesData? data = _data;
    if (message == null || data == null || message.direction.isOutbound) {
      return;
    }

    _data = data.copyWith(
      isFreeFormWindowOpen: true,
      lastRecipientMessageAt:
          event.ts != null ? DateTime.fromMillisecondsSinceEpoch(event.ts! * 1000) : DateTime.now(),
    );
    // The event stamp is set in [_onEvent] for every message event; this method
    // is only about the window, which reopens on inbound messages alone.
    _safeNotify();
  }

  /// Inserts or merges a message from a content event.
  ///
  /// `message_updated` payloads are **partial** — a media-ready event carries
  /// only the media fields — so an existing message is merged field-by-field
  /// rather than replaced, or the body would be blanked.
  void _upsertFromEvent(CommwizEvent event) {
    final MessageDto? incoming = event.message;
    final String? id = event.messageId ?? incoming?.id;
    if (incoming == null || id == null) return;
    _upsertMessage(incoming, id: id, raw: event.rawMessage);
  }

  /// Adds [incoming] by [id], or merges [raw] onto an existing row.
  ///
  /// Used for SSE content events and for appending a message returned from the
  /// send API. When [raw] is null and the id is already present, [incoming]
  /// replaces the row (full object from send response).
  void _upsertMessage(
    MessageDto incoming, {
    required String id,
    Map<String, dynamic>? raw,
  }) {
    final int index = _messages.indexWhere((MessageDto m) => m.id == id);

    if (index == -1) {
      _messages.add(incoming);
      _sortBySentAt();
    } else if (raw != null) {
      _messages[index] = _merge(_messages[index], raw);
    } else {
      _messages[index] = incoming;
    }
    if (_isSearching) _recomputeMatches();
    _safeNotify();
  }

  /// Applies a partial `message_updated` payload onto an existing message.
  ///
  /// Overlays the raw JSON keys the server actually sent onto the existing
  /// message's own JSON and re-parses. That covers all ~25 fields without
  /// enumerating them, and — crucially — leaves fields the payload omitted
  /// untouched, so a media-ready event cannot blank the body.
  MessageDto _merge(MessageDto existing, Map<String, dynamic>? incomingRaw) {
    if (incomingRaw == null || incomingRaw.isEmpty) return existing;
    return MessageDto.fromJson(<String, dynamic>{
      ...existing.toJson(),
      ...incomingRaw,
    });
  }

  void _markRevoked(String? id) {
    if (id == null) return;
    final int index = _messages.indexWhere((MessageDto m) => m.id == id);
    if (index == -1) return;
    final MessageDto current = _messages[index];
    _messages[index] = MessageDto(
      id: current.id,
      directionRaw: current.directionRaw,
      statusRaw: current.statusRaw,
      sentAt: current.sentAt,
      messageTypeRaw: current.messageTypeRaw,
      isRevoked: true,
    );
    _safeNotify();
  }

  void _applyStatus(CommwizEvent event) {
    final String? id = event.messageId;
    final CommwizMessageStatus? status = event.status;
    if (id == null || status == null) return;

    final int index = _messages.indexWhere((MessageDto m) => m.id == id);
    if (index == -1) return;

    // Only the delivery fields — the event carries no message body.
    _messages[index] = _merge(_messages[index], <String, dynamic>{
      'status': event.statusRaw,
      if (event.sentAt != null) 'sent_at': event.sentAt!.toIso8601String(),
    });
    _safeNotify();
  }

  void _sortBySentAt() {
    _messages.sort((MessageDto a, MessageDto b) {
      final DateTime? x = a.sentAt;
      final DateTime? y = b.sentAt;
      if (x == null || y == null) return 0;
      return x.compareTo(y);
    });
  }

  // endregion Live updates

  /// Sends a free-form text message.
  ///
  /// Sends a free-form text message.
  ///
  /// On 200, [SendCommwizMessageResponse.sentMessage] is appended immediately.
  /// Later SSE `message_arrived` / `message_status_updated` merge onto the same
  /// id (ticks), and inbound messages still arrive only via SSE.
  Future<bool> sendText(String text) async {
    final String body = text.trim();
    if (body.isEmpty || _isSending) return false;

    _isSending = true;
    _safeNotify();

    try {
      final String? replyId = _replyTarget?.id;
      final SendCommwizMessageResponse response = await api.sendCommwizMessage({
        'conversation_id': conversationId,
        'type': 'text',
        if (replyId != null) 'reply_to_message_id': replyId,
        'body': <String, dynamic>{
          'message': body,
        },
      });
      if (_disposed) return true;

      final MessageDto? sent = response.sentMessage;
      if (!response.isSuccess || sent == null || sent.id == null) {
        _isSending = false;
        _safeNotify();
        return false;
      }

      _upsertMessage(sent, id: sent.id!);
      _isSending = false;
      _replyTarget = null;
      CommwizConversationAnalytics.fireFreeformMessageSent(
        conversationId: conversationId,
        data: _data,
      );
      _safeNotify();
      return true;
    } catch (e, stackTrace) {
      if (_disposed) return false;
      _isSending = false;
      _report('sendText', e, stackTrace);
      _safeNotify();
      return false;
    }
  }

  /// Patches the seller-assigned recipient alias.
  Future<({bool success, String? message})> updateRecipientName(
    String name,
  ) async {
    final String trimmed = name.trim();
    final String? id = recipientId;
    if (trimmed.isEmpty || id == null || id.isEmpty || !canEditRecipientName) {
      return (success: false, message: 'Could not update the recipient name');
    }

    final String oldName = _data?.recipientName ?? '';
    try {
      final CommonValidationErrorResponse response = await api.updateCommwizRecipient(
        recipientId: id,
        body: <String, dynamic>{'name': trimmed},
      );
      if (_disposed) return (success: false, message: response.message);
      if (!response.isSuccess) {
        return (
          success: false,
          message: response.message ?? 'Could not update the recipient name',
        );
      }

      final MessagesData? data = _data;
      if (data != null) {
        _data = data.copyWith(recipientName: trimmed);
      }
      onRecipientNameChanged?.call(conversationId, trimmed);
      CommwizConversationAnalytics.fireRecipientConversationNameEdited(
        conversationId: conversationId,
        oldName: oldName,
        newName: trimmed,
        data: _data,
      );
      _safeNotify();
      return (success: true, message: response.message);
    } catch (e, stackTrace) {
      _report('updateRecipientName', e, stackTrace);
      return (success: false, message: 'Could not update the recipient name');
    }
  }

  /// Adds a reaction to [messageId]. The chip appears when SSE `message_updated`
  /// lands — the send response has no message object.
  Future<void> sendReaction(String messageId, String emoji) async {
    final String trimmed = emoji.trim();
    if (messageId.isEmpty || trimmed.isEmpty) return;
    try {
      await api.sendCommwizMessage({
        'conversation_id': conversationId,
        'reply_to_message_id': messageId,
        'type': 'reaction',
        'body': <String, dynamic>{
          'emoji': trimmed,
        },
      });
    } catch (e, stackTrace) {
      if (_disposed) return;
      _report('sendReaction', e, stackTrace);
    }
  }

  /// Removes our reaction from [messageId]. Only the seller's own reaction can
  /// be removed; the sheet already hides Remove on inbound rows.
  Future<void> removeReaction(String messageId) async {
    if (messageId.isEmpty) return;
    try {
      await api.sendCommwizMessage({
        'conversation_id': conversationId,
        'reply_to_message_id': messageId,
        'type': 'remove_reaction',
        'body': <String, dynamic>{},
      });
    } catch (e, stackTrace) {
      if (_disposed) return;
      _report('removeReaction', e, stackTrace);
    }
  }

  void _report(String operation, Object error, StackTrace stackTrace) {
    Log.e('Sharpsell - Commwiz: $operation failed', error, stackTrace);
    unawaited(
      SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.commwiz,
        extra: {'operation': operation, 'conversation_id': conversationId},
      ),
    );
  }

  void _safeNotify() {
    if (_disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _clockTimer?.cancel();
    _highlightTimer?.cancel();
    _conversationUpdateTimer?.cancel();
    unawaited(_eventSubscription?.cancel());
    _releaseStream();
    clock.dispose();
    super.dispose();
  }
}
