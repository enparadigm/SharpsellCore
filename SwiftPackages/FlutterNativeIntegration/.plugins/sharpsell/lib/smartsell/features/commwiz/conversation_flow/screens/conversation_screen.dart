import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_screen.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_shell.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/view_models/conversation_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/chat_date_separator.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/chat_header.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/chat_search_header.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_action_menu.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/chat_composer.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/emoji_picker_sheet.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/recipient_detail_sheet.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/message_bubble.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Commwiz chat thread.
///
/// Figma `3514:50460`. The whole thread loads in one call — no pagination —
/// and stays live over SSE. See docs/commwiz-conversation-detail-plan.md.
class ConversationScreen extends StatefulWidget {
  const ConversationScreen({
    super.key,
    this.useMobileAppBar = true,
    this.showBack = false,
    this.onViewConversation,
  });

  /// True only at `BreakPoint.mobile`, where the thread is a pushed route and
  /// gets a `StandardMobileAppBar` like every other mobile screen. Larger
  /// breakpoints render [ChatHeader] as a panel inside `StandardLayout`.
  final bool useMobileAppBar;

  /// Tablet portrait one-pane: the list is not on screen, so [ChatHeader]
  /// shows a back control. Two-pane leaves this false — the list is visible.
  final bool showBack;

  /// Opens another thread from a "View Conversation" link — the superseded
  /// thread (`next_conversation_id`) or its predecessor
  /// (`previous_conversation_id`). Supplied by the two-pane shell so the link
  /// swaps the detail pane instead of pushing a route; when null this pushes,
  /// which is what the one-pane mobile route wants.
  final ValueChanged<String>? onViewConversation;
  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> with WidgetsBindingObserver {
  static const double _scrollToLatestThreshold = 100;

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool _showScrollToLatest = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scrollController.addListener(_onThreadScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ConversationViewModel>().init().then(
        (value) {
          ConversationViewModel model = context.read<ConversationViewModel>();
          if ((model.previousConversationId ?? '').isNotEmpty && model.data?.messages.length == 1) {
            ToastNew.show(
                context: context,
                title: 'Previous conversation available',
                message:
                    'This recipient has an earlier conversation from a different business number',
                linkMessage: 'View Conversation',
                onLinkClick: () {
                  _openConversation(model.previousConversationId ?? '');
                },
                type: ToastType.grey);
          }
        },
      );
      _onThreadScroll();
    });
  }

  /// Opens another thread from a "View Conversation" link (next or previous).
  void _openConversation(String id) {
    final ValueChanged<String>? swapPane = widget.onViewConversation;
    if (swapPane != null) {
      swapPane(id);
      return;
    }
    openCommwizConversation(context, conversationId: id);
  }

  void _openNextConversation(ConversationViewModel vm) {
    final String? id = vm.nextConversationId;
    if (id == null) return;
    _openConversation(id);
  }

  void _openPreviousConversation(ConversationViewModel vm) {
    final String? id = vm.previousConversationId;
    if (id == null) return;
    _openConversation(id);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final ConversationViewModel vm = context.read<ConversationViewModel>();
    switch (state) {
      case AppLifecycleState.resumed:
        vm.onAppResumed();
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        vm.onAppPaused();
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _onThreadScroll() {
    if (!_scrollController.hasClients) return;
    final bool show = _scrollController.offset > _scrollToLatestThreshold;
    if (show == _showScrollToLatest) return;
    setState(() => _showScrollToLatest = show);
  }

  Future<void> _scrollToLatest() async {
    if (!_scrollController.hasClients) return;
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController
      ..removeListener(_onThreadScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ConversationViewModel vm = context.watch<ConversationViewModel>();

    void openSearch() => vm.openSearch();

    void openRecipientDetail() {
      if (!(vm.data?.recipientIsDeleted ?? false)) {
        RecipientDetailSheet.show(
          context: context,
          recipientName: vm.recipientName,
          phoneNumber: vm.phoneNumber,
          source: vm.source,
          canEditName: vm.canEditRecipientName,
          onSave: vm.updateRecipientName,
          previousConversationId: vm.previousConversationId,
          onViewPreviousConversation:
              vm.previousConversationId == null ? null : () => _openPreviousConversation(vm),
        );
      }
    }

    void closeSearch() {
      _searchController.clear();
      vm.closeSearch();
    }

    // Replaces the recipient row while searching, per the design.
    Widget searchHeader() => ChatSearchHeader(
          controller: _searchController,
          onQueryChanged: vm.onSearchQueryChanged,
          onClose: closeSearch,
          matchCount: vm.matchCount,
          currentMatchNumber: vm.currentMatchNumber,
          onPrevious: vm.previousMatch,
          onNext: vm.nextMatch,
        );

    void onBack() {
      if (vm.isSearching) {
        closeSearch();
        return;
      }
      ConversationsShell.popOutOfConversations(context);
    }

    final Widget threadAndComposer = ValueListenableBuilder<DateTime>(
      valueListenable: vm.clock,
      builder: (BuildContext context, DateTime now, _) {
        return Column(
          children: [
            // Larger breakpoints render the header inline; on mobile it lives
            // in the app bar's customWidget slot instead.
            if (!widget.useMobileAppBar)
              if (vm.isSearching)
                searchHeader()
              else
                ChatHeader(
                  name: vm.recipientName,
                  phoneNumber: vm.phoneNumber,
                  windowRemaining: vm.windowRemaining(now),
                  showBack: widget.showBack,
                  onBack: onBack,
                  onSearch: openSearch,
                  onAvatarTap: openRecipientDetail,
                ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/commwiz/conversation_background.png',
                    package: 'sharpsell',
                    repeat: ImageRepeat.repeat,
                  ),
                  _Body(vm: vm, scrollController: _scrollController, now: now),
                  if (_showScrollToLatest &&
                      !vm.isSearching &&
                      vm.state == ConversationScreenState.showData &&
                      vm.messages.isNotEmpty)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.spacing16),
                        child: _ScrollToLatestButton(onPressed: _scrollToLatest),
                      ),
                    ),
                ],
              ),
            ),
            if (![ConversationScreenState.error, ConversationScreenState.loading]
                .contains(vm.state))
              ChatComposer(
                state: vm.composerState(now),
                isSending: vm.isSending,
                replySnippet: vm.replySnippet,
                onCancelReply: vm.clearReply,
                onSend: vm.sendText,
                hasNextConversation: vm.nextConversationId != null,
                onViewConversation: () => _openNextConversation(vm),
              ),
          ],
        );
      },
    );

    final Widget body = widget.useMobileAppBar
        ? Scaffold(
            backgroundColor: context.theme.lightGrey,
            appBar: StandardMobileAppBar(
              title: '',
              showBackButton: true,
              onPressBack: onBack,
              customWidget: vm.isSearching
                  ? Padding(
                      padding: EdgeInsets.only(right: AppSpacing.spacing16),
                      child: AppSearchBar(
                        hintText: 'Search in this conversation',
                        controller: _searchController,
                        onTextChanged: vm.onSearchQueryChanged,
                      ),
                    )
                  : ValueListenableBuilder<DateTime>(
                      valueListenable: vm.clock,
                      builder: (BuildContext context, DateTime now, _) {
                        return ChatHeader(
                          name: vm.recipientName,
                          phoneNumber: vm.phoneNumber,
                          windowRemaining: vm.windowRemaining(now),
                          bare: true,
                          onSearch: openSearch,
                          onAvatarTap: openRecipientDetail,
                        );
                      },
                    ),
              customBottomWidgetSettings: vm.isSearching && vm.searchQuery.trim().isNotEmpty
                  ? CustomBottomWidgetSettings(
                      widgetHeight: ChatSearchMatchBar.height,
                      widget: ChatSearchMatchBar(
                        matchCount: vm.matchCount,
                        currentMatchNumber: vm.currentMatchNumber,
                        onPrevious: vm.previousMatch,
                        onNext: vm.nextMatch,
                      ),
                    )
                  : null,
            ),
            body: threadAndComposer,
          )
        : ColoredBox(
            color: context.theme.lightGrey,
            child: threadAndComposer,
          );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
        if (didPop) return;
        onBack();
      },
      child: body,
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.vm, required this.scrollController, required this.now});

  final ConversationViewModel vm;
  final ScrollController scrollController;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    switch (vm.state) {
      case ConversationScreenState.loading:
        return const Center(child: CircularProgressIndicator());

      case ConversationScreenState.error:
        return _ErrorView(message: vm.errorMessage, onRetry: vm.load);

      case ConversationScreenState.showData:
        if (vm.messages.isEmpty) {
          return Center(
            child: Text(
              'No messages yet',
              style: context.theme.textTheme.paragraph1Dark.copyWith(
                color: context.theme.darkGrey,
              ),
            ),
          );
        }
        return _Thread(vm: vm, scrollController: scrollController, now: now);
    }
  }
}

class _Thread extends StatefulWidget {
  const _Thread({required this.vm, required this.scrollController, required this.now});

  final ConversationViewModel vm;
  final ScrollController scrollController;
  final DateTime now;

  @override
  State<_Thread> createState() => _ThreadState();
}

class _ThreadState extends State<_Thread> {
  /// Stable per message so `ensureVisible` can find any match once the list
  /// has materialized. A single moving [GlobalKey] stays on the previous row.
  final Map<String, GlobalKey> _itemKeys = {};

  ConversationViewModel get vm => widget.vm;

  /// One id covers both jump-to-hit and in-chat search stepping.
  String? get _scrollTargetId => vm.isSearching ? vm.currentMatchId : vm.pendingScrollToMessageId;

  /// The target already scrolled to.
  ///
  /// Without this, [didUpdateWidget] re-ran `ensureVisible` on *every* parent
  /// rebuild — and while search is open [_scrollTargetId] is `currentMatchId`,
  /// which is never null and is never consumed. The clock ticking and every SSE
  /// notify therefore dragged the list back to the current match a second or so
  /// after the user scrolled away.
  ///
  /// Recorded before the scroll is attempted rather than after it succeeds: a
  /// target that never materialises must not be retried forever.
  String? _lastScrolledTo;

  /// True only while a scroll is actually outstanding.
  ///
  /// Gates `cacheExtent`, so the thread materialises every row for the one
  /// frame `ensureVisible` needs a key, instead of for the whole time search is
  /// open — which on a long thread of media bubbles is what made scrolling feel
  /// broken rather than merely jumpy.
  bool get _hasPendingScroll {
    final String? target = _scrollTargetId;
    return target != null && target != _lastScrolledTo;
  }

  @override
  void didUpdateWidget(_Thread oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scrollToTargetIfPending();
  }

  @override
  void initState() {
    super.initState();
    _scrollToTargetIfPending();
  }

  GlobalKey _keyFor(String id) => _itemKeys.putIfAbsent(id, GlobalKey.new);

  /// Scrolls the search hit into view once the thread has laid out.
  ///
  /// Uses `ensureVisible` on a keyed bubble rather than an offset: bubbles have
  /// wildly varying heights (a text line vs. a template with media), so any
  /// computed offset would be wrong. While [_scrollTargetId] is set, the list
  /// materializes every row (`cacheExtent: infinity`) so the key exists.
  void _scrollToTargetIfPending() {
    final String? target = _scrollTargetId;
    // Already handled this target — a plain rebuild must not re-scroll.
    if (target == null || target == _lastScrolledTo) return;
    _lastScrolledTo = target;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final BuildContext? targetContext = _itemKeys[target]?.currentContext;
      if (targetContext == null) {
        // Not in the loaded thread. Consume so an inbox landing cannot loop;
        // the target stays recorded so this does not retry every rebuild.
        vm.consumePendingScroll();
        return;
      }
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      vm.consumePendingScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_ThreadItem> items = _build(vm.messages);

    // Newest at the bottom: the list is reversed so it opens anchored there and
    // grows upward as older content is added, without a scroll jump.
    return ListView.builder(
      controller: widget.scrollController,
      reverse: true,
      padding: const EdgeInsets.only(top: AppSpacing.spacing24),
      // Normal chat stays lazy. While jumping to a message (search match,
      // inbox landing, quote tap) every row is built so ensureVisible has
      // a context.
      cacheExtent: _hasPendingScroll ? double.infinity : 3000,
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        final _ThreadItem item = items[items.length - 1 - index];
        if (item.date != null) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.spacing24),
            child: ChatDateSeparator(date: item.date!),
          );
        }
        final MessageDto message = item.message!;
        final String? id = message.id;
        // GlobalKeys only on the jump target. Keying every lazy row keeps
        // InkWell focus listeners on deactivated elements; on web a key
        // event then hits MediaQuery from a disposed ancestor.
        return Padding(
          key: id != null && id == _scrollTargetId ? _keyFor(id) : null,
          padding: const EdgeInsets.only(bottom: AppSpacing.spacing24),
          child: MessageBubble(
            key: ValueKey(id),
            message: message,
            isHighlighted: id != null &&
                (id == vm.highlightedMessageId || (vm.isSearching && id == vm.currentMatchId)),
            highlightQuery: vm.isSearching ? vm.searchQuery : '',
            repliedTo: _parentOf(message),
            recipientName: vm.recipientName,
            menuActions: _getMenuOptions(context, message),
            onRemoveReaction: id == null ? null : () => vm.removeReaction(id),
            onQuoteTap: _parentOf(message) == null
                ? null
                : () => vm.scrollToMessage(message.replyToMessageId!),
          ),
        );
      },
    );
  }

  MessageDto? _parentOf(MessageDto message) {
    final String? parentId = message.replyToMessageId;
    if (parentId == null) return null;
    for (final MessageDto candidate in vm.messages) {
      if (candidate.id == parentId) return candidate;
    }
    // Parent isn't in the loaded thread — render the bubble without a quote
    // rather than a broken one.
    return null;
  }

  List<BubbleMenuOption> _getMenuOptions(BuildContext context, MessageDto message) {
    final bool composerEnabled = vm.composerState(widget.now).isEnabled;
    final messageStatus = message.status;
    bool actionEnabled = composerEnabled &&
        (messageStatus != CommwizMessageStatus.failed &&
            messageStatus != CommwizMessageStatus.queued &&
            messageStatus != CommwizMessageStatus.metaAccepted);

    return [
      BubbleMenuOption(
        type: BubbleMenuAction.reply,
        icon: Icons.reply_outlined,
        label: 'Reply',
        action:
            actionEnabled ? () => _onMenuAction(context, message, BubbleMenuAction.reply) : null,
      ),
      BubbleMenuOption(
        type: BubbleMenuAction.react,
        icon: Icons.add_reaction_outlined,
        label: 'React',
        action:
            actionEnabled ? () => _onMenuAction(context, message, BubbleMenuAction.react) : null,
      ),
      BubbleMenuOption(
        type: BubbleMenuAction.copy,
        icon: Icons.copy_outlined,
        label: 'Copy',
        action: () => _onMenuAction(context, message, BubbleMenuAction.copy),
      ),
    ];
  }

  Future<void> _onMenuAction(
    BuildContext context,
    MessageDto message,
    BubbleMenuAction action,
  ) async {
    switch (action) {
      case BubbleMenuAction.reply:
        vm.setReply(message);
      case BubbleMenuAction.react:
        final String? id = message.id;
        if (id == null) return;
        final dynamic emoji = await EmojiPickerSheet.show(context);
        if (!context.mounted) return;
        if (emoji == null || emoji is! String) return;
        if (emoji.trim().isEmpty) return;
        await vm.sendReaction(id, emoji);
      case BubbleMenuAction.copy:
        final String text = MessageBubble.copyText(message);
        if (text.isEmpty) return;
        await Clipboard.setData(ClipboardData(text: text));
        ToastNew.show(context: context, title: 'Text copied to clipboard.');
    }
  }

  /// Interleaves date separators between messages, one per day change.
  List<_ThreadItem> _build(List<MessageDto> messages) {
    final List<_ThreadItem> items = [];
    DateTime? lastDay;

    for (final MessageDto message in messages) {
      final DateTime? sentAt = message.sentAt?.toLocal();
      if (sentAt != null) {
        final DateTime day = DateTime(sentAt.year, sentAt.month, sentAt.day);
        if (lastDay == null || day != lastDay) {
          items.add(_ThreadItem.date(day));
          lastDay = day;
        }
      }
      items.add(_ThreadItem.message(message));
    }
    return items;
  }
}

class _ThreadItem {
  const _ThreadItem._({this.date, this.message});

  factory _ThreadItem.date(DateTime date) => _ThreadItem._(date: date);
  factory _ThreadItem.message(MessageDto message) => _ThreadItem._(message: message);

  final DateTime? date;
  final MessageDto? message;
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String? message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: EmptyStateWidget(
        errorImage: 'assets/images/no_content.svg',
        errorHeading: 'Could not load this conversation.',
        errorSubHeading: message ?? '',
        showGoBackButton: true,
        buttonText: 'Retry',
        onGoBackPressed: onRetry,
      ),
    );
  }
}

/// Figma `4267:53906` — grey circular down-arrow over the thread.
class _ScrollToLatestButton extends StatelessWidget {
  const _ScrollToLatestButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: BrandColors.grey100,
        boxShadow: AppShadow.small,
      ),
      child: SharpsellIconButton(
        hierarchy: IconButtonHierarchy.grey,
        size: IconButtonSize.default_,
        icon: const Icon(Icons.keyboard_arrow_down),
        onPressed: onPressed,
      ),
    );
  }
}
