import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sharpsell/components/analytics/draggable_action_button_analytics.dart';
import 'package:sharpsell/router/app_router.dart'
    show AppRouter, globalNavigationKey;
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/navigator/draggable_button_route_observer.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';

/// Constants for draggable action button dimensions and styling
class _DraggableButtonConstants {
  // Button dimensions
  static const double buttonHeight = 40.0;
  static const double buttonBorderRadius = 28.0;
  static const double peekOutRatio =
      0.35; // Percentage of button that peeks outside

  // Icon dimensions
  static const double iconSize = 18.0;

  // Overlay dimensions
  static const double closeButtonSize = 48.0;
  static const double actionPillHeight = 56.0;
  static const double actionPillBorderRadius = 24.0;
  static const double actionPillIconSize = 20.0;

  // Spacing
  static const double spacingBetweenItems = 4.0;
  static const int maxNavButtons = 4;
  static const double popupRightPadding = 20.0;
  static const double popupMaxWidth = 320.0;
  static const double popupMaxHeightBuffer = 200.0;
  static const double buttonPositionBuffer = 20.0;

  // Position calculations
  static const double initialPositionRatio = 0.6; // 60% from top
  static const double minPositionRatio = 0.10; // 10% from top

  // Animation durations
  static const Duration fadeAnimationDuration = Duration(milliseconds: 300);
  static const Duration scaleAnimationDuration = Duration(milliseconds: 200);
  static const Duration buttonAnimationDuration = Duration(milliseconds: 300);
  static const Duration staggeredAnimationDelay = Duration(milliseconds: 100);

  // Velocity threshold for snap to edge
  static const double snapVelocityThreshold = 500.0;

  // Shadow properties
  static const double shadowBlurRadius = 3.0;
  static const double shadowBlurRadiusLarge = 8.0;
  static const double shadowOffsetY = 4.0;
  static const double shadowOpacity = 0.3;
  static const double shadowOpacityLight = 0.15;

  // Elevation
  static const double buttonElevation = 6.0;
}

/// Configuration class for controlling DraggableActionButton visibility
class DraggableActionButtonConfig {
  /// Routes where the button should be hidden
  static const Set<String> hiddenRoutes = {
    AppRouter.login,
    AppRouter.otp,
    AppRouter.splash,
    AppRouter.processSso,
    AppRouter.ssoLogin,
    AppRouter.sdkLogin,
    AppRouter.sdkSync,
    AppRouter.mcPoster,
    AppRouter.webView,
    AppRouter.managerDashboard,
    // Timer Challenge -> Quiz Play
    AppRouter.tcQuizPlay,
    // Learning -> Subtopic Screen
    AppRouter.subtopic,
    // Pitchwiz -> Chat Screen
    AppRouter.pitchwizChat,
    // Insights -> Upload, Record, PlayBack
    AppRouter.uploadInsight,
    AppRouter.recordInsight,
    AppRouter.playBackInsight,
  };

  /// Check if button should be visible for given route
  /// Returns true by default unless route is in hiddenRoutes
  static bool shouldShowButton(String? currentRoute) {
    if (currentRoute == null) return true; // Default to showing button

    // Hide on specific routes (exact matches or contains)
    for (String hiddenRoute in hiddenRoutes) {
      if (currentRoute == '/$hiddenRoute' ||
          currentRoute.contains('/$hiddenRoute') ||
          currentRoute == hiddenRoute ||
          currentRoute.contains(hiddenRoute)) {
        return false;
      }
    }

    return true;
  }
}

/// Enum to identify which analytics event to log
enum _AnalyticsEventType {
  backToParent,
  fwdButton1,
  fwdButton2,
  fwdButton3,
}

class DraggableActionButton extends StatefulWidget {
  const DraggableActionButton({super.key});

  @override
  State<DraggableActionButton> createState() => _DraggableActionButtonState();
}

class _DraggableActionButtonState extends State<DraggableActionButton>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  // Track only vertical position; button sticks to right edge
  double _top = 200;
  bool _initialized = false;
  bool _isPopupOpen = false;
  bool _isVisible =
      false; // Start with false - visibility will be determined by route check
  String? _currentRoute;
  String? _floatingIconUrl;
  List<_NavItem> _navItems = const [];
  String?
      _fabOpenPageUrl; // Store page URL when FAB opens for consistent analytics

  // Animation controllers for smooth transitions
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  // Stream subscriptions for route changes
  StreamSubscription<OnScreenRedirect>? _routeChangeSubscription;
  StreamSubscription<String?>? _routeObserverSubscription;
  StreamSubscription<GlobalNavStateChange>?
      _globalNavStateChange;
  VoidCallback? _routerDelegateListener;
  bool _isRouterListenerAttached = false;

  //default visible state of GLobal Nav Button
  bool _globalNavActiveState = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeAnimations();
    // Visibility will be determined by _updateVisibility based on route check
    _prepareGlobalNavConfig();
    _updateVisibility();

    // Listen to company info updates
    SharpsellPreference.companyInfoNotifier.addListener(_onCompanyInfoUpdated);

    // Listen to route changes via event bus
    _routeChangeSubscription =
        sharpSellEventBus.on<OnScreenRedirect>().listen((event) {
      if (mounted) {
        _updateVisibility();
      }
    });

    // Listen to route changes via DraggableButtonRouteObserver (now uses routerDelegate)
    // This should be more reliable than NavigatorObserver alone
    _routeObserverSubscription =
        DraggableButtonRouteObserver().routeChanges.listen((route) {
      if (mounted) {
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) {
            _updateVisibility();
          }
        });
      }
    });

    _globalNavStateChange =
        sharpSellEventBus.on<GlobalNavStateChange>().listen((event) {
      if (!mounted || _globalNavActiveState == event.show) {
        return;
      }
      if (!event.show) {
        _closePopupIfOpen();
      }
      setState(() {
        _globalNavActiveState = event.show;
      });
      _updateVisibility();
    });

    // Also listen to GoRouter's routerDelegate changes as additional backup
    _setupRouterDelegateListener();
  }

  void _setupRouterDelegateListener() {
    // Remove existing listener if already attached
    _removeRouterDelegateListener();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = globalNavigationKey.currentContext;
      if (context != null && mounted) {
        try {
          final GoRouter router = GoRouter.of(context);
          // Listen to routerDelegate changes which fires on all navigation including back button

          _routerDelegateListener = () {
            if (mounted) {
              // Use a small delay to ensure route is fully updated
              Future.delayed(const Duration(milliseconds: 50), () {
                if (mounted) {
                  _updateVisibility();
                }
              });
            }
          };

          router.routerDelegate.addListener(_routerDelegateListener!);
          _isRouterListenerAttached = true;
        } catch (e) {
          // If GoRouter is not available yet, try again later
          Future.delayed(const Duration(milliseconds: 100), () {
            if (mounted && !_isRouterListenerAttached) {
              _setupRouterDelegateListener();
            }
          });
        }
      } else {
        // Retry if context is not available yet
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted && !_isRouterListenerAttached) {
            _setupRouterDelegateListener();
          }
        });
      }
    });
  }

  void _removeRouterDelegateListener() {
    if (_isRouterListenerAttached && _routerDelegateListener != null) {
      final context = globalNavigationKey.currentContext;
      if (context != null) {
        try {
          final GoRouter router = GoRouter.of(context);
          router.routerDelegate.removeListener(_routerDelegateListener!);
        } catch (e) {
          // Ignore errors during removal
        }
      }
      _isRouterListenerAttached = false;
    }
  }

  void _closePopupIfOpen() {
    if (!_isPopupOpen) return;

    _isPopupOpen = false;
    if (mounted) {
      setState(() {});
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final BuildContext? navContext = globalNavigationKey.currentContext;
      if (navContext == null) return;
      Navigator.of(navContext, rootNavigator: true).maybePop();
    });
  }

  // @override
  // void didChangeMetrics() {
  //   _closePopupIfOpen();
  // }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _fadeController.dispose();
    _scaleController.dispose();
    // Remove listener when widget is disposed
    SharpsellPreference.companyInfoNotifier
        .removeListener(_onCompanyInfoUpdated);
    // Cancel route change subscriptions
    _routeChangeSubscription?.cancel();
    _routeObserverSubscription?.cancel();
    _globalNavStateChange?.cancel();
    // Remove router delegate listener
    _removeRouterDelegateListener();
    super.dispose();
  }

  void _onCompanyInfoUpdated() {
    if (mounted) {
      setState(() {
        _prepareGlobalNavConfig();
      });
      _updateVisibility();
    }
  }

  // ============================================================================
  // Animation Setup
  // ============================================================================

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: _DraggableButtonConstants.fadeAnimationDuration,
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: _DraggableButtonConstants.scaleAnimationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _fadeController.forward();
    _scaleController.forward();
  }

  // ============================================================================
  // UI Building Methods
  // ============================================================================

  Widget _buildPillIcon(String? iconUrl) {
    if (iconUrl != null && iconUrl.isNotEmpty) {
      return ConfigurableImage(
        imageName: iconUrl ?? "",
        height: 20,
        width: 20,
      );
    }
    return Icon(
      Icons.arrow_back_outlined,
      size: _DraggableButtonConstants.iconSize,
      color: context.theme.brandPrimaryLight,
    );
  }

  // ============================================================================
  // Analytics Helpers
  // ============================================================================

  /// Consolidated method to log success analytics with automatic failure handling
  /// Wraps the analytics call in try-catch and automatically logs failures
  void _logAnalyticsSuccess({
    required BuildContext context,
    required _AnalyticsEventType eventType,
    required String buttonTitle,
    required String fwdUrl,
  }) {
    switch (eventType) {
      case _AnalyticsEventType.backToParent:
        DraggableActionButtonAnalytics.logBackToParentClick(
          context: globalNavigationKey.currentContext!,
          buttonTitle: buttonTitle,
          fwdUrl: fwdUrl,
          onPageUrl: _fabOpenPageUrl,
        );
        break;
      case _AnalyticsEventType.fwdButton1:
        DraggableActionButtonAnalytics.logFwdButton1Click(
          context: globalNavigationKey.currentContext!,
          buttonTitle: buttonTitle,
          fwdUrl: fwdUrl,
          onPageUrl: _fabOpenPageUrl,
        );
        break;
      case _AnalyticsEventType.fwdButton2:
        DraggableActionButtonAnalytics.logFwdButton2Click(
          context: globalNavigationKey.currentContext!,
          buttonTitle: buttonTitle,
          fwdUrl: fwdUrl,
          onPageUrl: _fabOpenPageUrl,
        );
        break;
      case _AnalyticsEventType.fwdButton3:
        DraggableActionButtonAnalytics.logFwdButton3Click(
          context: globalNavigationKey.currentContext!,
          buttonTitle: buttonTitle,
          fwdUrl: fwdUrl,
          onPageUrl: _fabOpenPageUrl,
        );
        break;
    }
  }

  /// Consolidated method to log analytics failures
  void _logAnalyticsFailure({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    required String failureReason,
  }) {
    try {
      DraggableActionButtonAnalytics.logFailedOrigin(
        context: globalNavigationKey.currentContext!,
        buttonTitle: buttonTitle,
        fwdUrl: fwdUrl,
        failureReason: failureReason,
        onPageUrl: _fabOpenPageUrl,
      );
    } catch (_) {
      // Silently fail if even failure logging fails
    }
  }

  /// Creates a standardized analytics failure callback for use with DeepLinking
  AnalyticsFailureCallback _createAnalyticsFailureCallback(
    BuildContext context,
  ) {
    return (String buttonTitle, String fwdUrl, String failureReason) {
      _logAnalyticsFailure(
        context: context,
        buttonTitle: buttonTitle,
        fwdUrl: fwdUrl,
        failureReason: failureReason,
      );
    };
  }

  // ============================================================================
  // Navigation Handlers
  // ============================================================================

  /// Process URL by replacing signature placeholders and {user_id}
  /// Similar to logic in go_to_correct_page_via_widget_name_command.dart
  String _processUrl(BuildContext context, String url) {
    String processedUrl = url;

    // Replace signature placeholders
    try {
      final userSignature = context.appModel.userSignature.value;
      if (userSignature != null) {
        processedUrl = userSignature.replaceSignaturePlaceHolders(processedUrl);
      }
    } catch (e) {
      // If signature replacement fails, continue with original URL
      Log.d(
          'DraggableActionButton - Failed to replace signature placeholders: $e');
    }

    // Replace {user_id} with actual user ID
    final LoginResponseData? loginResponse =
        SharpsellPreference().getLoginNewData();
    if (processedUrl.contains("{user_id}") && loginResponse != null) {
      processedUrl = processedUrl.replaceAll(
          "{user_id}", "user_id=${loginResponse.user.id}");
    }

    return processedUrl;
  }

  void _handleNavTap(BuildContext context, _NavItem item, int buttonIndex) {
    String? fwdUrl = '';

    final BuildContext? navContext = globalNavigationKey.currentContext;
    if (navContext == null) {
      return;
    }
    if (item.type == _NavType.generic && item.appLink != null) {
      final appLink = item.appLink!;
      String? url;

      // Get the appropriate URL based on platform
      if (UniversalPlatform.isWeb) {
        url = appLink.webUrl;
      } else {
        url = appLink.nativeUrl;
      }

      // Process URL: replace signature placeholders and {user_id}
      if (url.isNotEmpty) {
        url = _processUrl(navContext, url);
      } else {
        return; // Skip if URL is empty
      }

      fwdUrl = url;

      // Log analytics based on button index (1, 2, or 3)
      // Use stored page URL from FAB open for consistency
      _AnalyticsEventType eventType;
      if (buttonIndex == 1) {
        eventType = _AnalyticsEventType.fwdButton1;
      } else if (buttonIndex == 2) {
        eventType = _AnalyticsEventType.fwdButton2;
      } else if (buttonIndex == 3) {
        eventType = _AnalyticsEventType.fwdButton3;
      }else {
        return; // Invalid button index
      }

      _logAnalyticsSuccess(
        context: navContext,
        eventType: eventType,
        buttonTitle: item.label,
        fwdUrl: fwdUrl,
      );

      // Create analytics failure callback
      if (navContext != null) {
        DeepLinking().deepLinkRedirection(
          url,
          navContext,
          onFailure: _createAnalyticsFailureCallback(navContext),
          buttonTitle: item.label,
          fwdUrl: fwdUrl,
        );
      }
      return;
    }

    if (item.type == _NavType.back && item.backConfig != null) {
      final backCfg = item.backConfig!;

      // SDK path
      if (Config.isSdk) {
        final SdkApkConfig? sdkCfg = backCfg.sdkConfig;
        if (sdkCfg != null && sdkCfg.enabled) {
          if ((sdkCfg.action ?? '') == 'close_stack') {
            fwdUrl = 'No forward url; action is close stack and return';
            _logAnalyticsSuccess(
              context: navContext,
              eventType: _AnalyticsEventType.backToParent,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
            );
            RouterCommands.pop(navContext, popSdk: true);
          } else if ((sdkCfg.action ?? '') == 'specific_url') {
            fwdUrl = UniversalPlatform.isIOS
                ? (sdkCfg.iosDestination ?? '')
                : (sdkCfg.androidDestination ?? '');
            _logAnalyticsSuccess(
              context: navContext,
              eventType: _AnalyticsEventType.backToParent,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
            );
            _handleApkOrSdkDestination(
              navContext,
              sdkCfg,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
            );
          }
          return;
        }
      }

      // Web handling
      if (context.isMobileOrTabletBrowser) {
        final MobileWebConfig? m = backCfg.mobileWebConfig;
        if (m != null && m.enabled) {
          String? dest;
          final userAgent = html.window.navigator.userAgent.toLowerCase();
          if (userAgent.contains('android')) {
            dest = m.androidDestination;
          } else {
            dest = m.iosDestination;
          }

          if (dest != null && dest.isNotEmpty) {
            // Process URL: replace signature placeholders and {user_id}
            final String processedDest = _processUrl(navContext, dest);
            fwdUrl = processedDest;

            // Show toast for debugging
            if (navContext.mounted) {
              ToastNew.show(
                context: navContext,
                title: 'Mobile Web Destination',
                message: dest,
              );
            }

            // Log analytics
            _logAnalyticsSuccess(
              context: navContext,
              eventType: _AnalyticsEventType.backToParent,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
            );

            // Call deepLinkRedirection with proper parameters
            DeepLinking().deepLinkRedirection(
              processedDest,
              navContext,
              onFailure: _createAnalyticsFailureCallback(navContext),
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
            );
          } else {
            // Show toast even if destination is empty for debugging
            if (navContext.mounted) {
              ToastNew.show(
                context: navContext,
                title: 'Mobile Web Destination',
                message: 'Destination is empty or null',
                type: ToastType.warning,
              );
            }
          }
          return;
        }
      } else if (context.isDesktopBrowser) {
        final DesktopWebConfig? d = backCfg.desktopWebConfig;
        if (d != null &&
            d.enabled &&
            d.destination != null &&
            d.destination!.isNotEmpty) {
          // Process URL: replace signature placeholders and {user_id}
          final String processedDest = _processUrl(navContext, d.destination!);
          fwdUrl = processedDest;
          // Log analytics
          _logAnalyticsSuccess(
            context: navContext,
            eventType: _AnalyticsEventType.backToParent,
            buttonTitle: item.label,
            fwdUrl: fwdUrl,
          );
          try {
            _openWebUrlInSameTab(
              processedDest,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
              context: navContext,
            );
          } catch (e) {
            _logAnalyticsFailure(
              context: navContext,
              buttonTitle: item.label,
              fwdUrl: fwdUrl,
              failureReason: 'Redirection failed: $e',
            );
          }
          return;
        }
      }

      // APK handling
      final SdkApkConfig? apk = backCfg.apkConfig;
      if (apk != null && apk.enabled) {
        if ((apk.action ?? '') == 'close_stack') {
          fwdUrl = UniversalPlatform.isIOS
              ? (apk.iosDestination ?? '')
              : ('No forward url; action is close stack and return');
          // Log analytics
          _logAnalyticsSuccess(
            context: navContext,
            eventType: _AnalyticsEventType.backToParent,
            buttonTitle: item.label,
            fwdUrl: fwdUrl,
          );
          if (UniversalPlatform.isIOS && !Config.isSdk) {
            try {
              _handleApkOrSdkDestination(navContext, apk);
            } catch (e) {
              _logAnalyticsFailure(
                context: navContext,
                buttonTitle: item.label,
                fwdUrl: fwdUrl,
                failureReason: 'Redirection failed: $e',
              );
            }
          } else {
            RouterCommands.pop(navContext, popSdk: true);
          }
        } else if ((apk.action ?? '') == 'specific_url') {
          fwdUrl = UniversalPlatform.isIOS
              ? (apk.iosDestination ?? '')
              : (apk.androidDestination ?? '');
          // Log analytics
          _logAnalyticsSuccess(
            context: navContext,
            eventType: _AnalyticsEventType.backToParent,
            buttonTitle: item.label,
            fwdUrl: fwdUrl,
          );
          _handleApkOrSdkDestination(
            navContext,
            apk,
            buttonTitle: item.label,
            fwdUrl: fwdUrl,
          );
        }
      }
    }
  }

  void _handleApkOrSdkDestination(
    BuildContext context,
    SdkApkConfig config, {
    String? buttonTitle,
    String? fwdUrl,
  }) {
    String? destinationUrl = UniversalPlatform.isIOS
        ? config.iosDestination
        : config.androidDestination;

    if (destinationUrl != null && destinationUrl.isNotEmpty) {
      destinationUrl =
          _processUrl(globalNavigationKey.currentContext!, destinationUrl);
    }

    DeepLinking().deepLinkRedirection(
      destinationUrl ?? '',
      context,
      onFailure: _createAnalyticsFailureCallback(context),
      buttonTitle: buttonTitle,
      fwdUrl: fwdUrl ?? destinationUrl ?? '',
    );
  }

  void _openWebUrlInSameTab(
    String url, {
    String? buttonTitle,
    String? fwdUrl,
    BuildContext? context,
  }) {
    if (UniversalPlatform.isWeb) {
      try {
        html.window.location.href = url;
      } catch (e) {
        if (context != null && buttonTitle != null && fwdUrl != null) {
          _logAnalyticsFailure(
            context: context,
            buttonTitle: buttonTitle,
            fwdUrl: fwdUrl,
            failureReason: 'Web URL redirection failed: $e',
          );
        }
      }
    } else {
      final BuildContext? ctx = globalNavigationKey.currentContext ?? context;
      if (ctx != null && ctx.mounted) {
        ActionIntent.openUrl(
          context: ctx,
          url: url,
          onFailure: (error) {
            if (context != null && buttonTitle != null && fwdUrl != null) {
              _logAnalyticsFailure(
                context: context,
                buttonTitle: buttonTitle,
                fwdUrl: fwdUrl,
                failureReason: error.toString(),
              );
            }
          },
        );
      }
    }
  }

  // ============================================================================
  // Configuration Management
  // ============================================================================

  /// Check if at least one config is enabled for back to parent nav
  /// Validates sdk_config, apk_config, mobile_web_config, or desktop_web_config
  bool _hasEnabledBackToParentConfig(BackToParentConfig config) {
    if (Config.isSdk) {
      if (config.sdkConfig != null && config.sdkConfig!.enabled) {
        return true;
      }
    } else if (context.isMobileOrTabletBrowser) {
      if (config.mobileWebConfig != null && config.mobileWebConfig!.enabled) {
        return true;
      }
    } else if (context.isDesktopBrowser) {
      if (config.desktopWebConfig != null && config.desktopWebConfig!.enabled) {
        return true;
      }
    } else {
      if (config.apkConfig != null && config.apkConfig!.enabled) {
        return true;
      }
    }

    return false;
  }

  void _prepareGlobalNavConfig() {
    final CompanyInfo? companyInfo = context.preferences.getCompanyInfo();
    final GlobalNavConfig? cfg = companyInfo?.global.globalNavConfig;
    _floatingIconUrl = cfg?.floatingIconUrl;
    final List<_NavItem> items = [];
    if (cfg != null) {
      if (cfg.backToParentNav != null &&
          cfg.backToParentNav!.enabled &&
          _hasEnabledBackToParentConfig(cfg.backToParentNav!.config)) {
        final nav = cfg.backToParentNav!;
        items.add(_NavItem(
          order: nav.order,
          label: nav.label,
          iconUrl: nav.config.iconUrl,
          type: _NavType.back,
          backConfig: nav.config,
        ));
      }
      void addGeneric(GenericNav? nav) {
        if (nav != null && nav.enabled && nav.config.appLink != null) {
          items.add(_NavItem(
            order: nav.order,
            label: nav.label,
            iconUrl: nav.config.iconUrl,
            type: _NavType.generic,
            appLink: nav.config.appLink,
          ));
        }
      }

      addGeneric(cfg.genericNav1);
      addGeneric(cfg.genericNav2);
      addGeneric(cfg.genericNav3);
    }
    items.sort((a, b) => a.order.compareTo(b.order));
    _navItems = items.take(4).toList(growable: false);
  }

  void _updateVisibility() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final context = globalNavigationKey.currentContext;
        if (context != null && mounted) {
          String? currentRoute;
          try {
            // Use the same logic as sharpsell_web_view.dart for accurate route detection
            final GoRouter router = GoRouter.of(context);
            final RouteMatch lastMatch =
                router.routerDelegate.currentConfiguration.last;
            final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
                ? lastMatch.matches
                : router.routerDelegate.currentConfiguration;
            currentRoute = matchList.uri.toString();

          } catch (e) {
            currentRoute = null;
          }

          // Always check visibility, not just when route changes
          // This ensures button is hidden on hidden routes even on initial load
          final shouldShow = currentRoute != null &&
              DraggableActionButtonConfig.shouldShowButton(currentRoute) &&
              _navItems.isNotEmpty &&
              _globalNavActiveState &&
              !SharpsellPreference().getIsDummyHome;

          if (mounted) {
            // Always update visibility if route changed or visibility state changed
            final bool visibilityChanged = _isVisible != shouldShow;
            final bool routeChanged =
                currentRoute != null && _currentRoute != currentRoute;

            // Always update if route changed, even if visibility didn't change
            // This ensures _currentRoute is always up to date
            if (visibilityChanged || routeChanged) {
              setState(() {
                _isVisible = shouldShow;
                if (currentRoute != null) {
                  _currentRoute = currentRoute;
                }
              });

              // Animate visibility changes
              if (visibilityChanged) {
                if (shouldShow) {
                  _fadeController.forward();
                  _scaleController.forward();
                } else {
                  _fadeController.reverse();
                  _scaleController.reverse();
                }
              }
            }
          }
        }
      } catch (e, stackTrace) {
        // If anything fails, hide the button for safety
        if (mounted && _isVisible) {
          setState(() {
            _isVisible = false;
          });
          _fadeController.reverse();
          _scaleController.reverse();
        }
      }
    });
  }

  // ============================================================================
  // Position Calculation Helpers
  // ============================================================================

  /// Calculates the total height needed for the overlay content
  double _calculateOverlayContentHeight() {
    return _DraggableButtonConstants.closeButtonSize +
        _DraggableButtonConstants.spacingBetweenItems +
        (_DraggableButtonConstants.maxNavButtons *
            (_DraggableButtonConstants.actionPillHeight +
                _DraggableButtonConstants.spacingBetweenItems));
  }

  /// Calculates the minimum and maximum top positions for the button
  ({double minTop, double maxTop}) _calculateButtonPositionLimits(
    Size screenSize,
    double safeTopInset,
    double safeBottomInset,
  ) {
    final double minTop =
        (screenSize.height * _DraggableButtonConstants.minPositionRatio) +
            safeTopInset;
    // Allow button to go down but leave at least 30% padding at the bottom
    // Calculate maxTop at 70% of screen height (leaving 30% at bottom)
    final double calculatedMaxTop = (screenSize.height * 0.7) -
        _DraggableButtonConstants.buttonHeight -
        safeBottomInset -
        _DraggableButtonConstants.buttonPositionBuffer;

    // Ensure maxTop is always greater than or equal to minTop
    // If screen is too small, use minTop + button height as fallback
    final double maxTop = calculatedMaxTop >= minTop
        ? calculatedMaxTop
        : minTop + _DraggableButtonConstants.buttonHeight;

    return (minTop: minTop, maxTop: maxTop);
  }

  /// Calculates the peek-out offset for the button
  double _calculatePeekOutOffset() {
    return _DraggableButtonConstants.buttonHeight *
        _DraggableButtonConstants.peekOutRatio;
  }

  /// Calculates the popup top position based on button position
  double _calculatePopupTop(
    double buttonTop,
    Size screenSize,
    double safeTopInset,
    double safeBottomInset,
  ) {
    return (buttonTop -
            _DraggableButtonConstants.closeButtonSize -
            SmartsellSpacingConstants.spacing4)
        .clamp(
            safeTopInset,
            screenSize.height -
                safeBottomInset -
                _DraggableButtonConstants.popupMaxHeightBuffer);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final size = MediaQuery.of(context).size;
      final double safeTopInset = MediaQuery.of(context).padding.top;
      final double safeBottomInset = MediaQuery.of(context).padding.bottom;

      final positionLimits =
          _calculateButtonPositionLimits(size, safeTopInset, safeBottomInset);

      // Initialize at 60% height but clamp to valid range
      // Ensure minTop <= maxTop before clamping
      if (positionLimits.minTop <= positionLimits.maxTop) {
        _top = (size.height * _DraggableButtonConstants.initialPositionRatio)
            .clamp(positionLimits.minTop, positionLimits.maxTop);
      } else {
        // Fallback: use minTop if calculation is invalid
        _top = positionLimits.minTop;
      }
      _initialized = true;
    }

    // Re-setup router listener if not attached (in case router wasn't ready initially)
    if (!_isRouterListenerAttached) {
      _setupRouterDelegateListener();
    }

    _updateVisibility();
  }

  // ============================================================================
  // Build Methods
  // ============================================================================

  @override
  Widget build(BuildContext context) {
    // Check route on every build to catch any missed route changes
    // This ensures back button navigation is detected even if listeners miss it
    // Use a small delay to ensure route is fully updated after navigation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        // Small delay to ensure route stack is fully updated
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) {
            _updateVisibility();
          }
        });
      }
    });

    final screenSize = MediaQuery.of(context).size;
    final double safeBottomInset = MediaQuery.of(context).padding.bottom;
    final double safeTopInset = MediaQuery.of(context).padding.top;

    final positionLimits = _calculateButtonPositionLimits(
        screenSize, safeTopInset, safeBottomInset);
    // Ensure minTop <= maxTop before clamping
    final double top = positionLimits.minTop <= positionLimits.maxTop
        ? _top.clamp(positionLimits.minTop, positionLimits.maxTop)
        : positionLimits.minTop;
    final double peekOut = _calculatePeekOutOffset();

    final bool showFab = _navItems.isNotEmpty && _isVisible;
    return AnimatedBuilder(
      animation: Listenable.merge([_fadeAnimation, _scaleAnimation]),
      builder: (context, child) {
        if (!showFab || _isPopupOpen) return const SizedBox.shrink();

        // Build the button widget tree with proper hit test behavior
        Widget buttonWidget = Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: GestureDetector(
              behavior:
                  HitTestBehavior.deferToChild, // Ensure gestures are captured
              onPanStart: (details) {
                // Mark that dragging has started
              },
              onPanUpdate: (details) {
                setState(() {
                  // Clamp during drag to respect maxTop constraint
                  // Ensure minTop <= maxTop before clamping
                  if (positionLimits.minTop <= positionLimits.maxTop) {
                    final double newTop = (_top + details.delta.dy)
                        .clamp(positionLimits.minTop, positionLimits.maxTop);
                    _top = newTop;
                  }
                });
              },
              onPanEnd: (details) {
                _handleDragEnd(details, positionLimits);
              },
              onTap: () => _showPopup(globalNavigationKey.currentContext!),
              child: _buildButton(context),
            ),
          ),
        );

        return Positioned(
          // Let part of the button peek outside the right edge
          right: -peekOut,
          top: top,
          child: buttonWidget,
        );
      },
    );
  }

  /// Handles the end of a drag gesture, snapping to edges if velocity is high
  void _handleDragEnd(
      DragEndDetails details, ({double minTop, double maxTop}) positionLimits) {
    final velocity = details.velocity.pixelsPerSecond.dy;
    setState(() {
      if (velocity.abs() > _DraggableButtonConstants.snapVelocityThreshold) {
        // Snap to nearest edge if velocity is high
        if (velocity > 0) {
          _top = positionLimits.maxTop;
        } else {
          _top = positionLimits.minTop;
        }
      } else {
        // Ensure final position is clamped
        // Ensure minTop <= maxTop before clamping
        if (positionLimits.minTop <= positionLimits.maxTop) {
          _top = _top.clamp(positionLimits.minTop, positionLimits.maxTop);
        } else {
          _top = positionLimits.minTop;
        }
      }
    });
  }

  Widget _buildButton(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius:
            BorderRadius.circular(_DraggableButtonConstants.buttonBorderRadius),
        onTap: () => _showPopup(globalNavigationKey.currentContext!),
        child: Container(
          padding: EdgeInsets.only(
            top: SmartsellSpacingConstants.spacing12,
            bottom: SmartsellSpacingConstants.spacing12,
            right: SmartsellSpacingConstants.spacing24,
            left: SmartsellSpacingConstants.spacing16,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(100.0),
              bottomLeft: Radius.circular(100.0),
            ),
            boxShadow: [
              BoxShadow(
                color: context.theme.black
                    .withOpacity(_DraggableButtonConstants.shadowOpacity),
                blurRadius: _DraggableButtonConstants.shadowBlurRadius,
              ),
              BoxShadow(
                color: context.theme.black
                    .withOpacity(_DraggableButtonConstants.shadowOpacityLight),
                blurRadius: _DraggableButtonConstants.shadowBlurRadiusLarge,
                offset:
                    const Offset(0, _DraggableButtonConstants.shadowOffsetY),
              ),
            ],
          ),
          child: Center(
            child: _floatingIconUrl != null && _floatingIconUrl!.isNotEmpty
                ? ConfigurableImage(
                    boxFit: BoxFit.cover,
                    imageName: _floatingIconUrl ?? "",
                    height: _DraggableButtonConstants.iconSize,
                    width: _DraggableButtonConstants.iconSize,
                    filter: context.theme.brandPrimaryLight,
                  )
                : Icon(
                    Icons.arrow_back_outlined,
                    color: context.theme.brandPrimaryLight,
                    size: _DraggableButtonConstants.iconSize,
                  ),
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // Popup Management
  // ============================================================================

  Future<void> _showPopup(BuildContext context) async {
    _isPopupOpen = true;
    setState(() {});

    // Capture page URL when FAB opens for consistent analytics across all overlay button clicks
    // Use globalNavigationKey to get the actual page context, not the dialog context
    final BuildContext? navContext = globalNavigationKey.currentContext;
    if (navContext != null) {
      _fabOpenPageUrl =
          DraggableActionButtonAnalytics.getCurrentPageUrl(navContext);
    } else {
      // Fallback to provided context if global context is not available
      _fabOpenPageUrl =
          DraggableActionButtonAnalytics.getCurrentPageUrl(context);
    }

    // Log analytics: FAB button opened (use the stored URL for consistency)
    DraggableActionButtonAnalytics.logFabOpen(navContext ?? context);

    final screenSize = MediaQuery.of(context).size;
    final double safeBottomInset = MediaQuery.of(context).padding.bottom;
    final double safeTopInset = MediaQuery.of(context).padding.top;

    final positionLimits = _calculateButtonPositionLimits(
        screenSize, safeTopInset, safeBottomInset);
    // Ensure minTop <= maxTop before clamping
    final double buttonTop = positionLimits.minTop <= positionLimits.maxTop
        ? _top.clamp(positionLimits.minTop, positionLimits.maxTop)
        : positionLimits.minTop;

    final double popupTop = _calculatePopupTop(
        buttonTop, screenSize, safeTopInset, safeBottomInset);

    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'QuickActions',
      barrierColor: context.theme.black.withOpacity(0.3),
      pageBuilder: (context, _, __) {
        return PointerInterceptor(
          intercepting: _isPopupOpen,
          child: _PopupContent(
            navItems: _navItems,
            popupTop: popupTop,
            screenSize: screenSize,
            safeBottomInset: safeBottomInset,
            onItemTap: _handleNavTap,
            onClose: () {
              // Log analytics: FAB button closed (use stored URL for consistency)
              final BuildContext? navContext =
                  globalNavigationKey.currentContext;
              if (_fabOpenPageUrl != null && _fabOpenPageUrl!.isNotEmpty) {
                final HashMap<String, dynamic> props = HashMap();
                props[Analytics.propertyOnPageUrl] = _fabOpenPageUrl;
                Analytics().sendEvent(Analytics.eventNavFabClose, props);
              } else {
                DraggableActionButtonAnalytics.logFabClose(
                    navContext ?? context);
              }
              Navigator.of(context).pop();
            },
            buildPillIcon: _buildPillIcon,
          ),
        );
      },
      transitionBuilder: (context, anim, __, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: anim,
            curve: Curves.easeInOut,
          )),
          child: FadeTransition(
            opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
            child: child,
          ),
        );
      },
    );

    _isPopupOpen = false;
    // Clear stored page URL when popup closes
    _fabOpenPageUrl = null;
    if (mounted) setState(() {});
  }
}

class _NavItem {
  final int order;
  final String label;
  final String? iconUrl;
  final _NavType type;
  final AppLinkResponse? appLink;
  final BackToParentConfig? backConfig;

  const _NavItem({
    required this.order,
    required this.label,
    required this.iconUrl,
    required this.type,
    this.appLink,
    this.backConfig,
  });
}

enum _NavType { back, generic }

/// Popup content widget with staggered button animations
class _PopupContent extends StatefulWidget {
  final List<_NavItem> navItems;
  final double popupTop;
  final Size screenSize;
  final double safeBottomInset;
  final Function(BuildContext, _NavItem, int) onItemTap;
  final VoidCallback onClose;
  final Widget Function(String?) buildPillIcon;

  const _PopupContent({
    required this.navItems,
    required this.popupTop,
    required this.screenSize,
    required this.safeBottomInset,
    required this.onItemTap,
    required this.onClose,
    required this.buildPillIcon,
  });

  @override
  State<_PopupContent> createState() => _PopupContentState();
}

class _PopupContentState extends State<_PopupContent>
    with TickerProviderStateMixin {
  late List<AnimationController> _buttonControllers;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _fadeAnimations;

  @override
  void initState() {
    super.initState();

    // Create animation controllers for each button (including close button)
    final int totalButtons = widget.navItems.length + 1; // +1 for close button
    _buttonControllers = List.generate(
      totalButtons,
      (index) => AnimationController(
        duration: _DraggableButtonConstants.buttonAnimationDuration,
        vsync: this,
      ),
    );

    // Create slide and fade animations for each button
    _slideAnimations = _buttonControllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(1.0, 0.0), // Start from right
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      ));
    }).toList();

    _fadeAnimations = _buttonControllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      ));
    }).toList();

    // Start animations with staggered delay
    for (int i = 0; i < _buttonControllers.length; i++) {
      Future.delayed(
          Duration(
              milliseconds: i *
                  _DraggableButtonConstants
                      .staggeredAnimationDelay.inMilliseconds), () {
        if (mounted) {
          _buttonControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _buttonControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.only(
                right: _DraggableButtonConstants.popupRightPadding,
                top: widget.popupTop,
                bottom: widget.safeBottomInset,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: _DraggableButtonConstants.popupMaxWidth,
                  maxHeight: widget.screenSize.height -
                      widget.popupTop -
                      widget.safeBottomInset -
                      _DraggableButtonConstants.buttonPositionBuffer,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Close button with animation
                    SlideTransition(
                      position: _slideAnimations[0],
                      child: FadeTransition(
                        opacity: _fadeAnimations[0],
                        child: _RoundIconButton(
                          icon: Icons.close,
                          onTap: widget.onClose,
                        ),
                      ),
                    ),
                    SizedBox(height: SmartsellSpacingConstants.spacing4),
                    // Action pills with staggered animations
                    ...widget.navItems.asMap().entries.map((entry) {
                      final index = entry.key +
                          1; // +1 because close button is at index 0

                      // Calculate button index by counting how many generic items
                      // appear before the current item (1-based for analytics)
                      final int buttonIndex = entry.value.type == _NavType.generic
                          ? widget.navItems
                                  .take(entry.key)
                                  .where((item) => item.type == _NavType.generic)
                                  .length +
                              1
                          : 0; // Back items don't need button index

                      return SlideTransition(
                        position: _slideAnimations[index],
                        child: FadeTransition(
                          opacity: _fadeAnimations[index],
                          child: Padding(
                            padding: EdgeInsets.only(
                              bottom: SmartsellSpacingConstants.spacing4,
                            ),
                            child: _ActionPill(
                              iconWidget:
                                  widget.buildPillIcon(entry.value.iconUrl),
                              label: entry.value.label,
                              onTap: () {
                                Navigator.of(context).pop();
                                // Pass button index (1-based) for analytics
                                widget.onItemTap(
                                    context, entry.value, buttonIndex);
                              },
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: _DraggableButtonConstants.buttonElevation,
      shadowColor: Colors.black
          .withOpacity(_DraggableButtonConstants.shadowOpacityLight),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        splashColor: Colors.grey.withOpacity(0.2),
        highlightColor: Colors.grey.withOpacity(0.1),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Center(
            child: Icon(
              icon,
              size: 24,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  final Widget? iconWidget;
  final String label;
  final VoidCallback onTap;
  const _ActionPill(
      {this.iconWidget, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(
          _DraggableButtonConstants.actionPillBorderRadius),
      elevation: _DraggableButtonConstants.buttonElevation,
      shadowColor: Colors.black
          .withOpacity(_DraggableButtonConstants.shadowOpacityLight),
      child: InkWell(
        borderRadius: BorderRadius.circular(
            _DraggableButtonConstants.actionPillBorderRadius),
        onTap: onTap,
        splashColor: context.theme.brandPrimaryLight.withOpacity(0.1),
        highlightColor: context.theme.brandPrimaryLight.withOpacity(0.05),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing16,
            vertical: SmartsellSpacingConstants.spacing8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              iconWidget ??
                  const SizedBox(
                    width: _DraggableButtonConstants.actionPillIconSize,
                    height: _DraggableButtonConstants.actionPillIconSize,
                  ),
              SizedBox(
                width: SmartsellSpacingConstants.spacing8,
              ),
              Text(
                label,
                style: context.theme.textTheme.paragraph2Dark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
