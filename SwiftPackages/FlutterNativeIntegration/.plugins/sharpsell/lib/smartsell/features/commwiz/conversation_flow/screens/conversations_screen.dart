import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/view_models/conversations_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/chat_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_section_header.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_tile.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversations_list_header.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_search.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_match.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Commwiz conversation list.
///
/// Figma: file `2KjUNwbLx129txZDqM5Jtg`, frames `3498:48804` (both sections)
/// and `3524:53774` (single group, flat). See
/// docs/commwiz-conversation-list-plan.md.
///
/// Composes as a panel: header and body are plain widgets, and a `Scaffold` is
/// only added in the full-screen (one-pane) case.
class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({
    super.key,
    this.useMobileAppBar = true,
    this.selectedConversationId,
    this.onConversationSelected,
    this.onPressBack,
  });

  /// True only at `BreakPoint.mobile`, matching the app-wide pattern
  /// (`profile_details_screen`, `insight_playback_screen`): mobile gets a
  /// `StandardMobileAppBar`, everything larger sits inside `StandardLayout`
  /// and uses [ConversationsListHeader] instead.
  final bool useMobileAppBar;

  /// Two-pane only: the row to highlight as open.
  final String? selectedConversationId;

  /// When set, tapping a row calls this instead of navigating — the two-pane
  /// shell swaps the detail pane rather than pushing a route.
  final void Function(
    String conversationId,
    String? targetMessageId,
  )? onConversationSelected;

  /// Mobile list back. When the list is the nested navigator's first page,
  /// this must pop the app navigator (see [ConversationsShell.popOutOfConversations]).
  final VoidCallback? onPressBack;

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ConversationsViewModel vm = context.read<ConversationsViewModel>();
      vm.init();
      vm.setActiveConversationId(widget.selectedConversationId);
    });
  }

  @override
  void didUpdateWidget(covariant ConversationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedConversationId != widget.selectedConversationId) {
      context.read<ConversationsViewModel>().setActiveConversationId(widget.selectedConversationId);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final ConversationsViewModel vm = context.read<ConversationsViewModel>();

    switch (state) {
      case AppLifecycleState.resumed:
        vm.onAppResumed();
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        vm.onAppPaused();
      case AppLifecycleState.inactive:
        // Transient (call overlay, app switcher preview). Dropping the socket
        // here would churn the connection every time a notification appears.
        break;
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final double threshold = _scrollController.position.maxScrollExtent - 400;
    if (_scrollController.position.pixels >= threshold) {
      context.read<ConversationsViewModel>().loadMore();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ConversationsViewModel vm = context.watch<ConversationsViewModel>();

    final Widget results = _Body(
      vm: vm,
      scrollController: _scrollController,
      selectedConversationId: widget.selectedConversationId,
      onSelected: widget.onConversationSelected,
    );

    // The chip row is dropped while searching — results group by
    // Chats/Messages instead, and a kind filter would fight that.
    final bool showChips = !vm.isSearching;

    if (widget.useMobileAppBar) {
      final Widget scaffold = Scaffold(
        backgroundColor: BrandColors.white,
        appBar: StandardMobileAppBar(
          title: 'Conversations',
          onPressBack: widget.onPressBack,
          searchBarSettings: SearchBarSettings(
            searchString: 'Search by name, number or message',
            searchController: _searchController,
            searchChanged: vm.onQueryChanged,
          ),
          chipBarSettings: showChips
              ? ChipBarSettings(
                  listItems: vm.kindLabels,
                  selected: vm.selectedKindLabel,
                  sectionClicked: vm.onKindIndexChanged,
                )
              : null,
        ),
        body: results,
      );
      final VoidCallback? onBack = widget.onPressBack;
      if (onBack == null) return scaffold;
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, _) {
          if (didPop) return;
          onBack();
        },
        child: scaffold,
      );
    }

    // Inside `StandardLayout`: plain widgets in a Column, no Scaffold or
    // AppBar, so this composes as a panel in the content card.
    return ColoredBox(
      color: BrandColors.white,
      child: Column(
        children: [
          ConversationsListHeader(
            searchController: _searchController,
            onQueryChanged: vm.onQueryChanged,
            selectedKind: vm.kind,
            onKindSelected: vm.onKindChanged,
            showChips: showChips,
          ),
          Expanded(child: results),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.vm,
    required this.scrollController,
    required this.selectedConversationId,
    required this.onSelected,
  });

  final ConversationsViewModel vm;
  final ScrollController scrollController;
  final String? selectedConversationId;
  final void Function(
    String conversationId,
    String? targetMessageId,
  )? onSelected;

  @override
  Widget build(BuildContext context) {
    switch (vm.state) {
      case ConversationsScreenState.loading:
        return const Center(child: CircularProgressIndicator());

      case ConversationsScreenState.error:
        return _ErrorView(message: vm.errorMessage, onRetry: vm.retry);

      case ConversationsScreenState.empty:
        return _EmptyView(vm: vm);

      case ConversationsScreenState.showData:
        return RefreshIndicator(
          onRefresh: vm.refresh,
          color: BrandColors.brandSecondaryLight,
          child: _ResultsList(
            vm: vm,
            scrollController: scrollController,
            selectedConversationId: selectedConversationId,
            onSelected: onSelected,
          ),
        );
    }
  }
}

/// Opens a thread. No-op when there is no conversation yet — a contact match
/// from search has nothing to open until the share flow creates one.
/// Opens a thread and returns when it closes, so the caller can resync.
Future<void> openCommwizConversation(
  BuildContext context, {
  required String? conversationId,
  String? targetMessageId,
}) async {
  if (conversationId == null || conversationId.isEmpty) return;
  await context.pushNamed(
    AppRouter.conversation,
    pathParameters: {AppRouter.argConversationId: conversationId},
    queryParameters: {
      // From a search hit — the thread scrolls to this message.
      if (targetMessageId != null && targetMessageId.isNotEmpty) 'msg': targetMessageId,
    },
  );
}

const String _replyDirectlyTitle = 'Reply directly';
const String _templateOnlyTitle = 'Template-only chats';

const String _replyDirectlyTooltip =
    'For "reply directly" chats, the free form window stays open for next '
    "24 hours after most recent recipient's message.";

const String _templateOnlyTooltip =
    'For template only chats you can only send preset templates configured '
    'by your admin.';

class _ResultsList extends StatelessWidget {
  const _ResultsList({
    required this.vm,
    required this.scrollController,
    this.selectedConversationId,
    this.onSelected,
  });

  final ConversationsViewModel vm;
  final ScrollController scrollController;
  final String? selectedConversationId;
  final void Function(
    String conversationId,
    String? targetMessageId,
  )? onSelected;

  /// Routes a tap through the two-pane callback when embedded, else navigates.
  void _open(
    BuildContext context, {
    required String? conversationId,
    String? targetMessageId,
  }) {
    if (conversationId == null || conversationId.isEmpty) return;
    final void Function(String, String?)? select = onSelected;
    if (select != null) {
      select(conversationId, targetMessageId);
      return;
    }
    // One pane: the thread covers the list, so live events for it are applied
    // to rows nobody can see. Resync on the way back instead — that also picks
    // up the read state, which no event reports.
    openCommwizConversation(
      context,
      conversationId: conversationId,
      targetMessageId: targetMessageId,
    ).then((_) {
      if (context.mounted) vm.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime>(
      valueListenable: vm.clock,
      builder: (BuildContext context, DateTime now, _) {
        // Recomputed against the ticking clock, not just on notifyListeners —
        // a window expiring moves its row between sections with no new data.
        final bool showHeaders = vm.showSectionHeaders(now);

        if (vm.isSearching) {
          return _SearchResults(
            vm: vm,
            scrollController: scrollController,
            onOpen: _open,
          );
        }

        return CustomScrollView(
          controller: scrollController,
          slivers: [
            if (showHeaders) ...[
              // Both groups present — render each under its own sticky header.
              SliverPersistentHeader(
                key: const ValueKey('commwiz-header-reply-directly'),
                pinned: true,
                delegate: const ConversationSectionHeaderDelegate(
                  title: _replyDirectlyTitle,
                  tooltipText: _replyDirectlyTooltip,
                ),
              ),
              _conversationSliver(
                vm.replyDirectly(now),
                now,
                const ValueKey('commwiz-list-reply-directly'),
              ),
              SliverPersistentHeader(
                key: const ValueKey('commwiz-header-template-only'),
                pinned: true,
                delegate: const ConversationSectionHeaderDelegate(
                  title: _templateOnlyTitle,
                  tooltipText: _templateOnlyTooltip,
                ),
              ),
              _conversationSliver(
                vm.templateOnly(now),
                now,
                const ValueKey('commwiz-list-template-only'),
              ),
            ] else
              // A single group renders flat, with no header at all.
              _conversationSliver(
                vm.conversations,
                now,
                const ValueKey('commwiz-list-all'),
              ),
            if (vm.isLoadingMore)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.spacing16),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.spacing24)),
          ],
        );
      },
    );
  }

  /// Figma geometry (node 6278:65343): list body has 8px top padding and a 12px
  /// gap between rows. Card padding itself lives on [ChatRow].
  ///
  /// [sliverKey] keeps the flat↔sectioned transition deterministic: the sliver
  /// count and types at each index change when headers appear, and without keys
  /// Flutter matches children positionally across that reshuffle.
  Widget _conversationSliver(
    List<ConversationDto> items,
    DateTime now,
    Key sliverKey,
  ) {
    return SliverPadding(
      key: sliverKey,
      padding: EdgeInsets.only(top: AppSpacing.spacing8),
      sliver: SliverList.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(height: AppSpacing.spacing12),
        itemBuilder: (BuildContext context, int index) {
          final ConversationDto conversation = items[index];
          return ConversationTile(
            key: ValueKey(conversation.conversationId),
            conversation: conversation,
            now: now,
            isSelected: conversation.conversationId != null &&
                conversation.conversationId == selectedConversationId,
            onTap: () => _open(
              context,
              conversationId: conversation.conversationId,
            ),
          );
        },
      ),
    );
  }
}

/// Search results: two sections, `Chats` then `Messages`.
///
/// Figma `3486:32448`. The rows are the same `Chats` component as the list —
/// same 64px row on a 76px stride — with the badge and (for Chats) the time
/// slot switched off, and the matched substring tinted.
class _SearchResults extends StatelessWidget {
  const _SearchResults({
    required this.vm,
    required this.scrollController,
    required this.onOpen,
  });

  final ConversationsViewModel vm;
  final ScrollController scrollController;

  /// Supplied by the list so search taps follow the same route/two-pane rule.
  final void Function(
    BuildContext context, {
    required String? conversationId,
    String? targetMessageId,
  }) onOpen;

  @override
  Widget build(BuildContext context) {
    final String query = vm.query.trim();
    final List<ChatMatch> chats = vm.chatMatches;

    return CustomScrollView(
      controller: scrollController,
      slivers: [
        if (chats.isNotEmpty) ...[
          const SliverPersistentHeader(
            key: ValueKey('commwiz-search-header-chats'),
            pinned: true,
            delegate: ConversationSectionHeaderDelegate(title: 'Chats'),
          ),
          _sliver(
            key: const ValueKey('commwiz-search-chats'),
            count: chats.length,
            builder: (BuildContext context, int index) {
              final ChatMatch match = chats[index];
              return ChatRow(
                key: ValueKey('chat-${match.id}'),
                name: match.name,
                phoneNumber: match.phoneNumber,
                nameQuery: query,
                // Phone sits on the second line, matched digits tinted too —
                // searching by number is a first-class case here.
                subtitle: HighlightedText(
                  text: match.phoneNumber ?? '',
                  query: query,
                  style: context.theme.textTheme.paragraph3Dark.copyWith(
                    color: BrandColors.grey600,
                  ),
                ),
                // A contact with no thread yet has no id, so this no-ops until
                // the share flow can create the conversation.
                onTap: () => onOpen(
                  context,
                  conversationId: match.conversationId,
                ),
              );
            },
          ),
        ],
        if (vm.messageHits.isNotEmpty) ...[
          const SliverPersistentHeader(
            key: ValueKey('commwiz-search-header-messages'),
            pinned: true,
            delegate: ConversationSectionHeaderDelegate(title: 'Messages'),
          ),
          _sliver(
            key: const ValueKey('commwiz-search-messages'),
            count: vm.messageHits.length,
            builder: (BuildContext context, int index) {
              final MessageHitDto hit = vm.messageHits[index];
              return ChatRow(
                key: ValueKey('hit-${hit.messageId}'),
                name: hit.recipientName ?? '',
                subtitle: HighlightedText(
                  text: hit.message ?? '',
                  query: query,
                  style: context.theme.textTheme.paragraph3Dark.copyWith(
                    color: BrandColors.grey600,
                  ),
                ),
                trailingLabel: ConversationFormatters.dayLabel(
                  hit.sentAt,
                  now: DateTime.now(),
                ),
                // Lands on the hit itself — the thread loads whole, so the
                // message is already in the list and just needs scrolling to.
                onTap: () => onOpen(
                  context,
                  conversationId: hit.conversationId,
                  targetMessageId: hit.messageId,
                ),
              );
            },
          ),
        ],
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.spacing24)),
      ],
    );
  }

  /// Same geometry as the conversation list: 8px above the group, 12px between
  /// rows.
  Widget _sliver({
    required Key key,
    required int count,
    required NullableIndexedWidgetBuilder builder,
  }) {
    return SliverPadding(
      key: key,
      padding: EdgeInsets.only(top: AppSpacing.spacing8),
      sliver: SliverList.separated(
        itemCount: count,
        separatorBuilder: (_, __) => SizedBox(height: AppSpacing.spacing12),
        itemBuilder: builder,
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.vm});

  final ConversationsViewModel vm;

  /// Three distinct reasons for an empty list, and they must not be conflated:
  /// the query is too short to have run, it ran and found nothing, or there are
  /// no conversations at all.
  static String _message(ConversationsViewModel vm) {
    if (vm.isQueryTooShort) return CommwizSearch.tooShortMessage;
    if (vm.isSearching) return 'No results for "${vm.query}"';
    return 'No conversations';
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: vm.refresh,
      color: BrandColors.brandSecondaryLight,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.spacing24),
                child: Text(
                  _message(vm),
                  textAlign: TextAlign.center,
                  style: context.theme.textTheme.paragraph1Dark.copyWith(
                    color: BrandColors.grey600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String? message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.spacing24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Could not load conversations.',
              style: context.theme.textTheme.paragraph1Dark,
            ),
            if (message != null) ...[
              SizedBox(height: AppSpacing.spacing8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.paragraph3Dark.copyWith(
                  color: BrandColors.grey600,
                ),
              ),
            ],
            SizedBox(height: AppSpacing.spacing16),
            RefreshActionButton(onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

/// The "Refresh" button from Figma `4812:94396`.
///
/// `SS_new_Button` with the neutral hierarchy, which `SharpsellButton` already
/// implements as [ButtonHierarchy.grey] — white fill, 1px `grey2` border,
/// radius 4, bold 14 label. Only the icon is overridden: the component sizes
/// icons at 24 for every size, where this design uses 20.
class RefreshActionButton extends StatelessWidget {
  const RefreshActionButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SharpsellButton(
      label: 'Refresh',
      hierarchy: ButtonHierarchy.grey,
      leftIcon: Icon(
        Icons.refresh,
        size: 20,
        color: BrandColors.grey800,
      ),
      onPressed: onPressed,
    );
  }
}
