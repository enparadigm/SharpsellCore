import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/commwiz_conversation_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_search.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/commwiz_event.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_match.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/commwiz_event_stream.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

enum ConversationsScreenState { loading, showData, empty, error }

/// Drives the Commwiz conversation list.
///
/// Owns three concerns that interact: the [ConversationKind] filter chips,
/// debounced search, and offset pagination. Any change to the filter or the
/// search term resets pagination back to the first page.
class ConversationsViewModel extends ChangeNotifier {
  ConversationsViewModel({
    required this.api,
    required this.analytics,
    CommwizEventStream? eventStream,
  }) : _eventStream = eventStream ?? CommwizEventStream.shared;

  final RestClient api;
  final Analytics analytics;

  final CommwizEventStream _eventStream;
  StreamSubscription<CommwizEvent>? _eventSubscription;

  /// Live-connection state, for diagnostics and for surfacing an offline or
  /// "session expired" affordance on the screen.
  ValueListenable<CommwizStreamStatus> get streamStatus => _eventStream.status;

  static const int pageSize = 10;

  /// How long after an in-place row update a `conversation_updated` is treated
  /// as that message's echo rather than an independent change.
  static const Duration _messageEventGrace = Duration(seconds: 3);

  DateTime? _lastAppliedMessageAt;

  /// Events that can't be applied in place are coalesced into one refresh
  /// rather than firing a request per event — `message_status_updated` alone
  /// fires four times per outbound message (queued → sent → delivered → read).
  static const Duration liveRefreshDebounce = Duration(seconds: 2);

  /// How long to wait after the last keystroke before hitting the API. Search
  /// is a server round trip on every term, so this keeps typing from firing a
  /// request per character.
  static const Duration searchDebounce = Duration(milliseconds: 350);

  ConversationsScreenState _state = ConversationsScreenState.loading;
  ConversationsScreenState get state => _state;

  ConversationKind _kind = ConversationKind.all;
  ConversationKind get kind => _kind;

  String _query = '';
  String get query => _query;

  final List<ConversationDto> _conversations = [];
  List<ConversationDto> get conversations => List.unmodifiable(_conversations);

  /// Cached copy of the route `:conversationId` (two-pane selected thread).
  ///
  /// Synced from the shell via [setActiveConversationId]. SSE handlers have no
  /// BuildContext, so they use this to avoid bumping unread on the open chat.
  String? _activeConversationId;

  /// Mirrors the path-param selection into this VM and clears the badge for
  /// that row immediately so we do not wait for a server `unread_count: 0`.
  void setActiveConversationId(String? id) {
    if (_disposed) return;
    if (_activeConversationId == id) return;
    _activeConversationId = id;

    if (id == null) return;

    final int index = _conversations.indexWhere(
      (ConversationDto c) => c.conversationId == id,
    );
    if (index == -1) return;

    final ConversationDto current = _conversations[index];
    if (current.unreadCount <= 0) return;

    _conversations[index] = current.copyWith(unreadCount: 0);
    _safeNotify();
  }

  /// Drives the free-form-window rings and the row timestamps.
  ///
  /// Both are time-derived, so with nothing cached locally they would silently
  /// go stale on a screen left open. One shared ticker rebuilds only the avatar
  /// and timestamp subtrees rather than notifying the whole list every minute.
  final ValueNotifier<DateTime> clock = ValueNotifier(DateTime.now());
  Timer? _clockTimer;

  /// Whether the seller can still send a free-form reply.
  ///
  /// The server flag alone is not enough: it is a snapshot from fetch time, so
  /// a window that expires while the screen is open would leave the row stuck
  /// in "Reply directly" until the next refetch. Combining it with the ticking
  /// clock makes membership expire on its own — the same derivation the avatar
  /// ring uses, so the ring reaching zero and the row changing section always
  /// happen together.
  static bool isWindowOpen(ConversationDto conversation, DateTime now) {
    if (!conversation.isFreeFormWindowOpen) return false;
    if (conversation.recipientIsDeleted) return false;
    return ConversationFormatters.windowRemaining(
          conversation.lastRecipientMessageAt,
          now: now,
        ) !=
        null;
  }

  /// Conversations whose 24h free-form reply window is still open.
  ///
  /// NOTE: this split is client-side over a flat, offset-paginated list, so
  /// neither group is ever known-complete — rows can join either group as
  /// further pages load. Backend has been asked to keep groups contiguous or
  /// expose a `group` field; see docs/commwiz-conversation-list-plan.md §7.3.
  List<ConversationDto> replyDirectly(DateTime now) =>
      _conversations.where((ConversationDto c) => isWindowOpen(c, now)).toList(growable: false);

  /// Conversations that can only be reached with an approved WABA template.
  List<ConversationDto> templateOnly(DateTime now) =>
      _conversations.where((ConversationDto c) => !isWindowOpen(c, now)).toList(growable: false);

  /// Section headers appear only when both groups have rows. A single group
  /// renders as a plain flat list with no header.
  bool showSectionHeaders(DateTime now) =>
      replyDirectly(now).isNotEmpty && templateOnly(now).isNotEmpty;

  /// Rows for the search results' **Chats** section.
  ///
  /// Merges existing threads with contact matches. See
  /// [ChatMatch.fromSearchResults] — `conversations` is a superset that also
  /// includes message-hit parents, so those are filtered out here rather than
  /// dropping the list entirely. Number search in particular puts matching
  /// threads in `conversations` and only a subset in `recipients`.
  List<ChatMatch> get chatMatches => ChatMatch.fromSearchResults(
        conversations: _conversations,
        recipients: _recipients,
        messageHits: _messageHits,
        query: _query,
      );

  /// Chip labels for `ChipBarSettings`, in design order.
  List<String> get kindLabels =>
      ConversationKind.visible.map((ConversationKind k) => k.label).toList();

  String get selectedKindLabel => _kind.label;

  /// Contacts whose **name or number** matched the query. Only populated while
  /// searching. Each may or may not already have a thread — the API now returns
  /// `conversation_id` when it does.
  List<RecipientMatchDto> _recipients = [];
  List<RecipientMatchDto> get recipients => List.unmodifiable(_recipients);

  /// Message-body matches. Only populated while searching. Server-capped at 50
  /// and independent of conversation pagination, so this never grows on
  /// [loadMore].
  List<MessageHitDto> _messageHits = [];
  List<MessageHitDto> get messageHits => List.unmodifiable(_messageHits);

  int _conversationCount = 0;
  int get conversationCount => _conversationCount;

  int get recipientCount => _recipients.length;
  int get messageHitCount => _messageHits.length;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  /// True once the server has no further pages for the current filter/query.
  bool get hasMore => _conversations.length < _conversationCount;

  bool get isSearching => _query.trim().isNotEmpty;

  /// Something is typed, but not yet enough of it to run — see [CommwizSearch].
  ///
  /// While this is true the screen shows [CommwizSearch.tooShortMessage] instead
  /// of results, and no request is made.
  bool get isQueryTooShort => CommwizSearch.isTooShort(_query);

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Timer? _debounceTimer;

  /// Monotonic token used to discard stale responses. Without it, a slow
  /// request for an earlier search term can land after a faster later one and
  /// overwrite the correct results.
  int _requestId = 0;

  bool _disposed = false;
  bool _hasLoggedListOpened = false;

  // region Public API

  /// Set when a live event arrived that could not be applied in place and the
  /// list is too deeply paginated to silently reset. The screen can surface a
  /// "new messages" affordance; pull-to-refresh also clears it.
  bool _hasPendingUpdates = false;
  bool get hasPendingUpdates => _hasPendingUpdates;

  Timer? _liveRefreshTimer;

  Future<void> init() {
    if (!_hasLoggedListOpened) {
      _hasLoggedListOpened = true;
      CommwizConversationAnalytics.fireConversationListOpened();
    }
    _startClock();
    _startEventStream();
    return _fetchFirstPage();
  }

  // region Live updates (SSE)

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

  void _onEvent(CommwizEvent event) {
    if (_disposed) return;

    switch (event.type) {
      case CommwizEventType.messageArrived:
        // The one event worth applying optimistically — a new message must show
        // up instantly, and the payload has everything the row renders.
        if (!_applyMessageArrived(event)) _markPendingUpdate();

      case CommwizEventType.messageUpdated:
        // A revoke is thin (ids only) and turns the preview into a tombstone,
        // so it always matters. A rich update only matters if it touches
        // something the row actually renders.
        if (event.isRevoke || _affectsListRow(event.rawMessage)) {
          _markPendingUpdate();
        }

      case CommwizEventType.messageStatusUpdated:
        // `last_message` carries no message id, so there is no way to tell
        // whether the changed message is the one this row is previewing.
        // Refetching is the only correct option. See §7b of the plan doc.
        _markPendingUpdate();

      case CommwizEventType.conversationUpdated:
        // Two steps, both wanted. The in-place patch makes the badge clear
        // immediately; the refetch behind it is the backup that also picks up
        // whatever else the event meant — a block, an opt-out, a rename — none
        // of which the payload spells out.
        final bool patched = _applyConversationUpdate(event);

        // A payload carrying `unread_count` always gets the backup fetch, even
        // inside the echo window: read-state is the one thing no other
        // mechanism recovers, so it must not be swallowed by the message-echo
        // guard.
        if (patched) {
          _markPendingUpdate();
          break;
        }

        // Otherwise it is a generic "something changed". The server publishes
        // one after **every** message, so treating those as independent would
        // refetch once per message and undo the in-place row update that just
        // happened. An update landing right after a message we already applied
        // is its echo and is skipped.
        if (_lastAppliedMessageAt == null ||
            DateTime.now().difference(_lastAppliedMessageAt!) >= _messageEventGrace) {
          _markPendingUpdate();
        }

      case CommwizEventType.resync:
        _markPendingUpdate();

      case CommwizEventType.unknown:
        break;
    }
  }

  /// Whether a `message_updated` payload can change anything this screen draws.
  ///
  /// A list row renders the preview text, its type glyph and the delivery tick
  /// — nothing else. `message_updated` payloads are partial, so the common
  /// `media_status: pending → ready` carries only media fields, which the list
  /// has no thumbnails for. Refetching the whole page for those is pure waste;
  /// they matter to the chat view, not here.
  static bool _affectsListRow(Map<String, dynamic>? rawMessage) {
    if (rawMessage == null) return true; // unknown shape — refetch to be safe
    // Keyed off what the server actually sent, so a media-only payload
    // (`media_status: pending → ready`) is correctly seen as irrelevant here.
    return rawMessage.containsKey('message') ||
        rawMessage.containsKey('caption') ||
        rawMessage.containsKey('status');
  }

  /// Applies a `conversation_updated` that carries `unread_count`.
  ///
  /// Returns false when the payload has no count (nothing to apply) or the
  /// conversation isn't in the loaded pages, so the caller can fall back to a
  /// refetch. The row keeps its position — reading a thread shouldn't reorder
  /// the list under the user.
  bool _applyConversationUpdate(CommwizEvent event) {
    final String? conversationId = event.conversationId;
    final int? unreadCount = event.unreadCount;
    if (conversationId == null || unreadCount == null) return false;

    final int index = _conversations.indexWhere(
      (ConversationDto c) => c.conversationId == conversationId,
    );
    if (index == -1) return false;

    // While the thread is open in the detail pane, never show a non-zero badge.
    final int effectiveUnread =
        conversationId == _activeConversationId && unreadCount > 0 ? 0 : unreadCount;

    final ConversationDto current = _conversations[index];
    if (current.unreadCount == effectiveUnread) return true; // already correct

    _conversations[index] = current.copyWith(unreadCount: effectiveUnread);
    _safeNotify();
    return true;
  }

  /// Patches the matching row in place and floats it to the top of its group.
  /// Returns false when the conversation is not in the loaded pages, in which
  /// case the caller falls back to a refetch.
  bool _applyMessageArrived(CommwizEvent event) {
    final String? conversationId = event.conversationId;
    final MessageDto? message = event.message;
    if (conversationId == null || message == null) return false;

    final int index = _conversations.indexWhere(
      (ConversationDto c) => c.conversationId == conversationId,
    );
    if (index == -1) return false;

    final ConversationDto current = _conversations[index];
    final bool inbound = !message.direction.isOutbound;

    // When the message landed. The message's own `sent_at` first, then the event
    // envelope's `ts`, then now — the last only so the row never falls back to a
    // stale time.
    final DateTime arrivedAt = message.sentAt ??
        (event.ts != null ? DateTime.fromMillisecondsSinceEpoch(event.ts! * 1000) : DateTime.now());

    // Only an inbound message bumps unread — and never for the open thread.
    final bool bumpUnread = inbound && conversationId != _activeConversationId;

    final ConversationDto updated = current.copyWith(
      lastMessage: LastMessageDto.fromEventMessage(
        message: message.message,
        caption: message.caption,
        mediaFilename: message.mediaFilename,
        messageTypeRaw: message.messageTypeRaw,
        messageStatusRaw: message.statusRaw,
        // Set for both directions: this drives the row's timestamp, and our own
        // send is just as much "last activity" as theirs.
        lastMessageAt: arrivedAt,
      ),
      unreadCount: bumpUnread ? current.unreadCount + 1 : current.unreadCount,
      lastRecipientMessageAt: inbound ? arrivedAt : current.lastRecipientMessageAt,
      isFreeFormWindowOpen: inbound ? true : current.isFreeFormWindowOpen,
    );

    // The list is sorted by recency, so the touched thread moves to the front.
    _conversations
      ..removeAt(index)
      ..insert(0, updated);

    _lastAppliedMessageAt = DateTime.now();
    _safeNotify();
    return true;
  }

  void _markPendingUpdate() {
    // Resetting to page 1 under someone mid-scroll is worse than a slightly
    // stale row, so only auto-refresh while the first page is what's shown.
    final bool isOnFirstPage = _conversations.length <= pageSize;
    if (!isOnFirstPage || _isLoadingMore) {
      if (!_hasPendingUpdates) {
        _hasPendingUpdates = true;
        _safeNotify();
      }
      return;
    }

    _liveRefreshTimer?.cancel();
    _liveRefreshTimer = Timer(liveRefreshDebounce, () {
      if (_disposed) return;
      unawaited(_fetchFirstPage(showLoader: false));
    });
  }

  /// App returned to the foreground.
  ///
  /// Restarting the stream is enough to resync: the service emits a synthetic
  /// `resync` on every reconnect, which lands in [_onEvent] and schedules the
  /// refetch. No explicit fetch here, or we would fire two.
  void onAppResumed() {
    if (_disposed) return;
    _startClock();
    // The clock is only ticked once a minute, so timestamps and window rings
    // are stale by up to a minute after a long background.
    clock.value = DateTime.now();
    _retainStream();
  }

  /// App went to the background. Holding a socket open there wastes battery and
  /// the OS may kill it anyway; a reconnect on resume resyncs cleanly.
  void onAppPaused() {
    if (_disposed) return;
    _clockTimer?.cancel();
    _clockTimer = null;
    _releaseStream();
  }

  // endregion Live updates (SSE)

  void _startClock() {
    _clockTimer?.cancel();
    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_disposed) return;
      clock.value = DateTime.now();
    });
  }

  /// Chip taps arrive from `ChipBarSettings.sectionClicked` as an index into
  /// [kindLabels].
  void onKindIndexChanged(int index) {
    if (index < 0 || index >= ConversationKind.visible.length) return;
    onKindChanged(ConversationKind.visible[index]);
  }

  /// Pull-to-refresh and error retry.
  Future<void> refresh() => _fetchFirstPage(showLoader: false);

  /// Re-runs the current filter and query from the first page.
  ///
  /// Unlike [refresh] this shows the loader: it is called from the error and
  /// empty views, where there is nothing on screen worth preserving, and
  /// swapping to a spinner is the only feedback that the tap registered.
  Future<void> retry() => _fetchFirstPage();

  /// Patches the visible row after a successful recipient-name save.
  void updateRecipientName({
    required String conversationId,
    required String name,
  }) {
    final int index = _conversations.indexWhere(
      (ConversationDto c) => c.conversationId == conversationId,
    );
    if (index == -1) return;
    _conversations[index] = _conversations[index].copyWith(recipientName: name);
    _safeNotify();
  }

  void onKindChanged(ConversationKind kind) {
    if (_kind == kind) return;
    _kind = kind;
    notifyListeners();
    _debounceTimer?.cancel();
    _fetchFirstPage();
  }

  /// Call on every keystroke — debouncing happens here, not in the widget.
  void onQueryChanged(String value) {
    if (_query == value) return;
    _query = value;

    _debounceTimer?.cancel();

    // Handled immediately rather than after [searchDebounce]: the previous
    // query's results are now known to be wrong, so leaving them on screen for
    // another 350ms would show hits that don't match what's in the box.
    if (isQueryTooShort) {
      _applyTooShortState();
      return;
    }

    notifyListeners();
    _debounceTimer = Timer(searchDebounce, _fetchFirstPage);
  }

  void clearQuery() {
    if (_query.isEmpty) return;
    _query = '';
    notifyListeners();
    _debounceTimer?.cancel();
    _fetchFirstPage();
  }

  /// Appends the next page. Safe to call repeatedly from a scroll listener —
  /// it no-ops while a page is already in flight or when the list is complete.
  Future<void> loadMore() async {
    if (_isLoadingMore || !hasMore) return;
    if (_state == ConversationsScreenState.loading) return;

    _isLoadingMore = true;
    notifyListeners();

    final int requestId = ++_requestId;
    try {
      final ConversationsResponse response = await _get(
        offset: _conversations.length,
      );
      if (_disposed || requestId != _requestId) return;

      final ConversationsData? data = response.data;
      if (data != null) {
        _conversations.addAll(data.conversations);
        _conversationCount = data.conversationCount;
      }
      _isLoadingMore = false;
      _safeNotify();
    } catch (e, stackTrace) {
      if (_disposed || requestId != _requestId) return;
      _isLoadingMore = false;
      // A failed page-append keeps the existing list on screen rather than
      // dropping the user into a full-screen error.
      _report('loadMore', e, stackTrace);
      _safeNotify();
    }
  }

  // endregion Public API

  /// Empties the list and parks the screen on the "keep typing" message.
  ///
  /// [_requestId] is bumped so an in-flight response for the longer query it
  /// replaced is discarded on arrival instead of repopulating the list.
  void _applyTooShortState() {
    ++_requestId;
    _debounceTimer?.cancel();
    _conversations.clear();
    _recipients = const [];
    _messageHits = const [];
    _conversationCount = 0;
    _errorMessage = null;
    _hasPendingUpdates = false;
    _state = ConversationsScreenState.empty;
    _safeNotify();
  }

  Future<void> _fetchFirstPage({bool showLoader = true}) async {
    // Backstop for the paths that reach here without going through
    // [onQueryChanged] — pull-to-refresh, a chip change, the post-detail resync.
    if (isQueryTooShort) {
      _applyTooShortState();
      return;
    }

    final int requestId = ++_requestId;

    if (showLoader) {
      _state = ConversationsScreenState.loading;
      _errorMessage = null;
      _safeNotify();
    }

    try {
      final ConversationsResponse response = await _get(offset: 0);
      if (_disposed || requestId != _requestId) return;

      final ConversationsData? data = response.data;
      _conversations
        ..clear()
        ..addAll(data?.conversations ?? const []);
      _recipients = data?.recipients ?? const [];
      _messageHits = data?.messageHits ?? const [];
      _conversationCount = data?.conversationCount ?? 0;
      _errorMessage = null;
      _hasPendingUpdates = false;

      // This call succeeded with the current token, so a stream that a 401
      // killed can be brought back — the refresh interceptor has done its job.
      if (_eventStream.status.value == CommwizStreamStatus.unauthorized) {
        Log.d('Sharpsell - Commwiz: token valid again, reviving SSE');
        _eventStream.restart();
      }

      final bool isEmpty = data?.isEmpty ?? true;
      _state = isEmpty ? ConversationsScreenState.empty : ConversationsScreenState.showData;
      _safeNotify();
    } catch (e, stackTrace) {
      if (_disposed || requestId != _requestId) return;
      if (!await SharpsellApiService().isInternetConnected()) {
        _errorMessage = "Please check your internet connection or connect to wifi";
      } else {
        _errorMessage = 'Something went wrong. Please try again later.';
      }
      _state = ConversationsScreenState.error;
      _report('fetchConversations', e, stackTrace);
      _safeNotify();
    }
  }

  Future<ConversationsResponse> _get({required int offset}) {
    final String trimmed = _query.trim();
    return api.getCommwizConversations(
      limit: pageSize,
      offset: offset,
      // Null omits the parameter. The `All` tab must not send `kind` at all.
      kind: _kind.queryValue,
      query: trimmed.isEmpty ? null : trimmed,
    );
  }

  void _report(String operation, Object error, StackTrace stackTrace) {
    Log.e('Sharpsell - Commwiz: $operation failed', error, stackTrace);
    unawaited(
      SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.commwiz,
        extra: {'operation': operation},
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
    _debounceTimer?.cancel();
    _clockTimer?.cancel();
    _liveRefreshTimer?.cancel();
    unawaited(_eventSubscription?.cancel());
    _releaseStream();
    clock.dispose();
    super.dispose();
  }
}
