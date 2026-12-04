import 'package:flutter/material.dart';
import 'package:sharpsell/company_settings/app_flags.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/navigator/route_screenshot_blocking_registry.dart';

class SmartsellRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (route is PageRoute) {
      CircularLoader.hide();
    }
    enableOrDisableScreenshot(previousRoute);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    enableOrDisableScreenshot(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    enableOrDisableScreenshot(newRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    enableOrDisableScreenshot(route);
  }

  void enableOrDisableScreenshot(Route? route) {
    if (route is PageRoute) {
      if (route.settings.name == AppRouter.mcPoster) return;
      if (route.settings.name == AppRouter.mcZoom) return;
      if (route.settings.name == AppRouter.mcVideo) return;
      if (route.settings.name?.startsWith('rc') == true) {
        if (AppFlags.isRoleplayScreenshotEnabled) {
          NativeChannel.enableScreenShotBasedOnGlobalValue();
        } else {
          NativeChannel.disableScreenShot();
        }
        return;
      }
      if (RouteScreenshotBlockingRegistry.shouldBlockScreenshot(route.settings.name)) {
        NativeChannel.disableScreenShot();
      } else {
        NativeChannel.enableScreenShotBasedOnGlobalValue();
      }
    }
  }
}
