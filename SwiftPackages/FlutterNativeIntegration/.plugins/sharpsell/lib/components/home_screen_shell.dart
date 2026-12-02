import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell_design_library/app/tokens/app_spacing.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/toolbar_icon.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/screens/common_home_screen.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/configurable_home_screen_v2.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/heading_with_search.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/mf_category_product_list.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/mf_heading_with_search.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/widgets/category_product_list.dart';
import 'package:sharpsell/smartsell/features/sync/homescreen_sync_runner.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart'
    show PluginSyncOutcome;
import 'package:sharpsell/smartsell/features/sync/sync_dialog.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/standard_components/app_bar.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

class HomeScreenShell extends StatefulWidget {
  static int startTime = 0;
  static int lastActionTime = 0;

  const HomeScreenShell({
    this.child,
    Key? key,
  }) : super(key: key);

  final HomeScreenChild? child;

  @override
  HomeScreenShellState createState() => HomeScreenShellState();

  static void sendLogs(String processName, String blockType) {
    int currentSeconds = DateTime.now().millisecondsSinceEpoch;
    HomeScreenShell.lastActionTime = currentSeconds;
  }
}

class HomeScreenShellState extends State<HomeScreenShell> with SingleTickerProviderStateMixin {
  late HomeViewModel homeViewModel;
  late SyncViewModel syncViewModel;
  late AnimationController _controller;
  bool _isSyncing = false;
  bool _isRedirected = false;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  /// Sets up everything the home screen needs on init.
  ///
  /// Startup behavior:
  /// - take pending Google-OAuth deeplink from prefs into [Sharpsell.deepLinkPath]
  /// - show home immediately
  /// - toolbar sync runs homescreen-only refresh ([HomescreenSyncRunner]), not content DB / launchpad
  void _initialize() {
    _isRedirected = false;
    HomeScreenShell.startTime = DateTime.now().millisecondsSinceEpoch;
    HomeScreenShell.lastActionTime = DateTime.now().millisecondsSinceEpoch;
    HomeScreenShell.sendLogs("home init (no central sync)", "-");

    final loginData = context.preferences.getLoginNewData();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..addListener(() {
        if (_controller.isCompleted) {
          _controller.repeat();
        }
      });
    context.analytics.addId(loginData);
    context.appModel.refreshHomeEvent.listen((_) {
      if (mounted) {
        context.watermarkStateNotifier.refreshWatermark("homeEvent");
        homeViewModel.syncEnd();
      }
    });
    homeViewModel = context.read<HomeViewModel>();
    Future.delayed(Duration.zero, () {
      homeViewModel.sendHomeEvent();
    });
    syncViewModel = context.read<SyncViewModel>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      DeepLinking.takePendingDeepLinkFromPrefs();
      if ((context.preferences.getCompanyInfo()?.global.enableDailyPotdLandingOption ?? false) &&
          (Sharpsell().deepLinkPath ?? "").isEmpty &&
          context.preferences.getPotdFlag()) {
        final String today = DateFormat('yyyy-MM-dd').format(DateTime.now().toLocal());
        if (context.preferences.getPotdOpenDate() != today) {
          context.preferences.setPotdOpenDate(value: today);
          Sharpsell().deepLinkPath = "${context.preferences.getConfig()!.baseUrl}/app/#/potd";
        }
      }

      final shouldRedirect = await DeepLinking().checkForRedirectionWithoutSync(context);
      if (shouldRedirect) {
        _isRedirected = true;
        await DeepLinking().checkDeepLinkAndRedirect(context);
      }

      _controller.forward();
      await _homescreenSyncRunner().run(isAutoSync: true);
      if (!mounted) return;

      if (!_isRedirected) {
        final hadPendingPostLoginDeeplink = Sharpsell().deepLinkPath?.isNotEmpty ?? false;
        await DeepLinking().checkDeepLinkAndRedirect(context);
        if (hadPendingPostLoginDeeplink && (Sharpsell().deepLinkPath?.isEmpty ?? true)) {
          _isRedirected = true;
        }
      }
      if (!mounted) return;

      // Mirrors main_v2's onSyncEnd → handleBackgroundStates: shows kill/forceLogout/warn dialogs.
      await handleBackgroundStates(context, syncViewModel);

      SentryService().setUser(userId: loginData?.user.id ?? '');

      if (mounted) {
        homeViewModel.state.value = HomePageState.showUi;
      }
    });
  }

  HomescreenSyncRunner _homescreenSyncRunner() {
    return HomescreenSyncRunner(
      context: context,
      syncViewModel: syncViewModel,
      homeViewModel: homeViewModel,
      isRedirected: _isRedirected,
      animationController: _controller,
    );
  }

  /// Toolbar: config, company, banners, highlights, and home layout only (no content DB / launchpad).
  Future<void> _runManualHomescreenSyncOnly() async {
    try {
      await _homescreenSyncRunner().run(isAutoSync: false);
      if (!mounted) return;
      await handleBackgroundStates(context, syncViewModel);
    } finally {
      if (mounted) {
        _isSyncing = false;
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    DeepLinking.cancelLoggedInUriListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: homeViewModel.isHomeScreenLayoutUpdated,
      builder: (context, isHomeScreenLayoutUpdated, _) {
        final NewHomeScreenLayout? homeLayout =
            context.preferences.getLoginNewData()?.homeScreenLayout;
        return Scaffold(
          backgroundColor: context.theme.white,
          appBar: AppBar(
            backgroundColor: homeLayout != null
                ? BackgroundHelper.getColor(homeLayout.appBar.background ?? 'white', context)
                : context.theme.white,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            leadingWidth: 0,
            elevation: 4,
            shadowColor: Colors.black.withOpacity(0.1),
            title: StandardAppBar(
              syncVisible: true,
              currentRoute: AppRouter.home,
              syncWidget: ValueListenableBuilder<SyncState>(
                valueListenable: syncViewModel.state,
                builder: (_, state, __) {
                  if (state == SyncState.fileDownloadStart) {
                    _controller.forward();
                  } else if (state == SyncState.fileDownloadFail ||
                      state == SyncState.apiCallFail ||
                      state == SyncState.fileDownloadSuccess) {
                    _controller.reset();
                  }
                  return RotationTransition(
                    turns: Tween(begin: 0.0, end: 1.0).animate(_controller),
                    child: Material(
                      color: context.theme.transparent,
                      child: ToolbarIcon(
                        imageName: getCompanyIconConfig(context)?.syncIconUrl ??
                            'assets/images/ic_sync.svg',
                        height: 24,
                        width: 24,
                        onClick: () {
                          if (_isSyncing) return;
                          _isSyncing = true;
                          _controller.forward();
                          unawaited(_runManualHomescreenSyncOnly());
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          body: Align(
            alignment: Alignment.topCenter,
            child: _getBody(),
          ), //Center
        );
      },
    );
  }

  Widget _getBody() {
    return ValueListenableBuilder<HomePageState>(
      valueListenable: homeViewModel.state,
      builder: (_, state, searchBar) {
        switch (state) {
          case HomePageState.init:
            return const ConfigurableHomeScreenV2(
              searchBar: HeadingWithSearch(
                isSearching: false,
                isInitState: true,
              ),
              isInitState: true,
            );
          case HomePageState.showUi:
            if (widget.child == null) {
              // Do not add const, it will not update home screen
              return ConfigurableHomeScreenV2(searchBar: HeadingWithSearch(isSearching: false));
            } else {
              return widget.child!(searchBar: const HeadingWithSearch(isSearching: false));
            }
          case HomePageState.showProducts:
            return Container(
              constraints: BoxConstraints(maxWidth: SmartsellSpacingConstants.maxWidthConstant),
              child: Column(
                children: [
                  const HeadingWithSearch(isSearching: true),
                  Container(
                    height: AppSpacing.spacing4,
                  ),
                  Expanded(
                    child: PluginBootstrapBody(
                      parentContext: context,
                      pluginType: PluginType.enablement,
                      onSyncEnded: (PluginSyncOutcome? _) {
                        homeViewModel.productsDelegate.loadProductsData().then((_) {
                          if (!mounted) return;
                          final query = homeViewModel.productSearchController.text;
                          if (query.isNotEmpty) {
                            homeViewModel.searchProduct(query);
                          }
                        });
                      },
                      bodyBuilder: (_) => Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                          border: Border.all(
                            color: context.theme.grey2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                          child: CategoryProductList(
                            isFromSearch: true,
                            onClickSeeAll: () {
                              homeViewModel.sendSaleBundlePageVisitEvent(
                                  isFromHomeScreenSeeAllButton: false);
                              RouterCommands.pushProductBundle(context);
                            },
                            analytics: homeViewModel.analytics,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          case HomePageState.showMfProducts:
            return Container(
              constraints: BoxConstraints(maxWidth: SmartsellSpacingConstants.maxWidthConstant),
              child: Column(
                children: [
                  const MfHeadingWithSearch(isSearching: true),
                  Container(
                    height: AppSpacing.spacing4,
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                        border: Border.all(
                          color: context.theme.grey2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                        child: MfCategoryProductList(
                          isFromSearch: true,
                          onClickSeeAll: () {
                            homeViewModel.sendSaleBundlePageVisitEvent(
                                isFromHomeScreenSeeAllButton: false);
                            RouterCommands.pushMfSalesBundle(context);
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
        }
      },
    );
  }

  IconConfig? getCompanyIconConfig(BuildContext context) {
    return context.preferences.getCompanyInfo()?.branding?.iconConfig;
  }
}
