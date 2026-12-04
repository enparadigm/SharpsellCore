import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_screen.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Entry point for Commwiz conversations, responsive between one and two panes.
///
/// Selection is URL-driven:
/// * `/conversations` — no thread open
/// * `/conversations/:conversationId` — that thread
/// * optional `?msg=` — search hit to scroll to
///
/// * **Narrow** (mobile): the list fills the screen and a tap **pushes** the
///   thread as its own route.
/// * **Wide** (web, Figma `3630:38112`): list and thread sit side by side. A
///   tap **goes** to the conversation path (no stack entry) so the right pane
///   swaps and the open row stays highlighted.
///
/// [detail] is the ShellRoute nested navigator — it must stay in the tree on
/// every branch so go_router can keep matching sub-routes.
///
/// Only the Commwiz region is built here. The 280px left nav and 56px app
/// header in the web design belong to the host app shell.
class ConversationsShell extends StatelessWidget {
  const ConversationsShell({required this.detail, super.key});

  /// Nested navigator from the [ShellRoute]. List path is
  /// [ConversationsListPathPage]; conversation path is the thread.
  final Widget detail;

  /// List pane width. Fixed at 412 across every two-pane variant — the thread
  /// pane absorbs the difference:
  ///
  /// | variant | window | Commwiz region | list | thread |
  /// |---|---|---|---|---|
  /// | Tablet landscape | 841 | 817 | 412 | 405 |
  /// | Web small | 1281 | 989 | 412 | 577 |
  /// | Web large | 1365 | 1073 | 412 | 661 |
  static const double listPaneWidth = 412;

  /// Two panes everywhere except mobile and tablet portrait.
  ///
  /// Uses the app's own [BreakPoint] rather than a local threshold so Commwiz
  /// switches at exactly the same widths as the rest of the app. Note this is
  /// keyed to **window** width, which is what the design frames are named for —
  /// the host app's left nav sits outside the Commwiz region.
  static bool isTwoPane(BreakPoint breakPoint) =>
      breakPoint != BreakPoint.mobile && breakPoint != BreakPoint.tabletPortrait;

  /// Path parameter on `/conversations/:conversationId`. Absent on the
  /// list path — never a query param.
  static String? conversationIdOf(BuildContext context) {
    final String? id = GoRouterState.of(context).pathParameters[AppRouter.argConversationId];
    if (id == null || id.isEmpty) return null;
    return id;
  }

  /// Two-pane tap: replace the URL with the conversation path. `msg` is only
  /// set for a search-hit landing.
  static void goToConversation(
    BuildContext context, {
    required String conversationId,
    String? targetMessageId,
  }) {
    Router.neglect(
      context,
      () => context.goNamed(
        AppRouter.conversation,
        pathParameters: {AppRouter.argConversationId: conversationId},
        queryParameters: <String, String>{
          if (targetMessageId != null && targetMessageId.isNotEmpty) 'msg': targetMessageId,
        },
      ),
    );
  }

  /// Pops the Commwiz shell off Sharpsell's GoRouter.
  ///
  /// [RouterCommands.pop] is wrong here. The thread lives in a [ShellRoute]
  /// nested navigator, and the generic APK also wraps Sharpsell in baseapp's
  /// GoRouter. `rootNavigator: true` then finds that outer navigator (which
  /// cannot pop), so Android closes the app and iOS back is a no-op.
  /// [GoRouter.pop] binds to the nearest router — Sharpsell's — so share →
  /// thread returns to the previous page and list back returns home.
  static void popOutOfConversations(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }
    RouterCommands.goToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    final BreakPoint breakPoint = context.getBreakPoint;
    final String? selectedId = conversationIdOf(context);
    final bool twoPane = isTwoPane(breakPoint);

    // Same shape as profile_details_screen / insight_playback_screen: mobile
    // owns a Scaffold + StandardMobileAppBar, everything larger sits inside
    // StandardLayout. Note tablet portrait is one pane but still gets the
    // shell — StandardLayout hides LeftNav there itself.
    //
    // One-pane list and chat both live in [detail] so a tap pushes chat on
    // top of the list (no empty-pane flash). List back is wired in
    // [ConversationsListPathPage] to pop the app navigator, not the nested one.
    if (breakPoint == BreakPoint.mobile) {
      return detail;
    }

    final Widget body = twoPane
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: listPaneWidth,
                child: ConversationsScreen(
                  useMobileAppBar: false,
                  selectedConversationId: selectedId,
                  onConversationSelected: (String id, String? msg) => goToConversation(
                    context,
                    conversationId: id,
                    targetMessageId: msg,
                  ),
                ),
              ),
              VerticalDivider(width: 1, color: BrandColors.grey200),
              Expanded(child: detail),
            ],
          )
        : detail;

    return Scaffold(
      body: SafeArea(
        child: StandardLayout(
          currentRoute: AppRouter.conversations,
          isTopPaddingNotNeeded: true,
          settings: PageHeaderSettings(
            title: 'Conversations',
            isBackVisible: true,
            onBackClick: () => popOutOfConversations(context),
          ),
          breadcrumbs: [
            Breadcrum(
              title: 'Home',
              function: () => RouterCommands.goToHome(context),
            ),
            Breadcrum(title: 'Conversations', function: () {}),
          ],
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: BrandColors.grey200),
            ),
            // Clip inside the stroke so the 1px border is not shaved at the
            // corners. Same radius as the decoration would clip through the
            // border itself.
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: body,
            ),
          ),
        ),
      ),
    );
  }
}

/// Page for `/conversations` inside the nested navigator.
///
/// Two-pane: empty right pane. One-pane: the list, so a push to the thread
/// animates from the list instead of flashing [ConversationsNoSelection].
class ConversationsListPathPage extends StatelessWidget {
  const ConversationsListPathPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (ConversationsShell.isTwoPane(context.getBreakPoint)) {
      return const ConversationsNoSelection();
    }
    return ConversationsScreen(
      useMobileAppBar: context.getBreakPoint == BreakPoint.mobile,
      onPressBack: () => ConversationsShell.popOutOfConversations(context),
    );
  }
}

/// Empty thread pane when the URL has no conversation id (two-pane only).
class ConversationsNoSelection extends StatelessWidget {
  const ConversationsNoSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: BrandColors.grey100,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.forum_outlined,
              size: 48,
              color: BrandColors.grey400,
            ),
            SizedBox(height: AppSpacing.spacing12),
            Text(
              'Select a conversation to start messaging',
              style: context.theme.textTheme.paragraph1Dark.copyWith(
                color: BrandColors.grey600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
