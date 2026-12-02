import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart' show BuildContext, MediaQuery, Size;
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/providers/watermark_state_notifier.dart';
import 'package:sharpsell/smartsell/app/models/app_model.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/home_screen_body_widget_details.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:universal_platform/universal_platform.dart';

extension ContextExtensions on BuildContext {
  /// Application model (user signature, home refresh).
  AppModel get appModel => read<AppModel>();
  SharpsellPreference get preferences {
    return read<SharpsellPreference>();
  }

  RestClient get api {
    return read<SharpsellApiService>().restClient;
  }

  SmartsellAppTheme get theme {
    return read<SmartsellAppTheme>();
  }

  SmartsellAppTexts get appTexts {
    return read<SmartsellAppTexts>();
  }

  HomeScreenBodyWidgetDetails get homeScreenWidgetInfo {
    return read<HomeScreenBodyWidgetDetails>();
  }

  Analytics get analytics {
    return read<Analytics>();
  }

  WatermarkStateNotifier get watermarkStateNotifier {
    return read<WatermarkStateNotifier>();
  }

  Size get size => MediaQuery.sizeOf(this);

  /// Returns same as MediaQuery.sizeOf(context).size.width
  double get widthPx => size.width;

  BreakPoint get getBreakPoint {
    if (widthPx <= 600) {
      return BreakPoint.mobile;
    } else if (widthPx <= 840) {
      return BreakPoint.tabletPortrait;
    } else if (widthPx <= 1280) {
      return BreakPoint.tabletLandscape;
    } else if (widthPx <= 1366) {
      return BreakPoint.webSmall;
    } else {
      return BreakPoint.webLarge;
    }
  }

  double get getContainerWidth {
    BreakPoint breakPoint = getBreakPoint;
    if (breakPoint == BreakPoint.webSmall ||
        breakPoint == BreakPoint.webLarge) {
      return 700;
    } else {
      return widthPx;
    }
  }

  bool get isLandscapeScreen => !(getBreakPoint == BreakPoint.mobile ||
      getBreakPoint == BreakPoint.tabletPortrait ||
      getBreakPoint == BreakPoint.tabletLandscape);

  bool get isLargeScreen => widthPx >= 768;

  double get screenWidth => widthPx;

  bool get isBrowser => UniversalPlatform.isWeb && ActionIntent.isNotPWA();

  bool get isPWA => UniversalPlatform.isWeb && ActionIntent.isPWA();

  bool get isMobileOrTabletBrowser => ActionIntent.isMobileOrTabletBrowser();

  bool get isDesktopBrowser => ActionIntent.isDesktopBrowser();

  Future<bool> isSafariBrowser() async {
    if (!UniversalPlatform.isWeb) return false;
    final WebBrowserInfo deviceInfo = await DeviceInfoPlugin().webBrowserInfo;
    return deviceInfo.browserName == BrowserName.safari;
  }
  //todo: this is the fix for allowing chrome and firefox browser in iOS. Need to uncomment this once after chrome issue is fixed
  // Future<bool> isSafariBrowser() async {
  //   if (!UniversalPlatform.isWeb) return false;
  //   final WebBrowserInfo deviceInfo = await DeviceInfoPlugin().webBrowserInfo;
  //   print('Running on ${deviceInfo.userAgent}');
  //   if ('${deviceInfo.userAgent}'.contains('Chrome') ||
  //       '${deviceInfo.userAgent}'.contains('Firefox') ||
  //       '${deviceInfo.userAgent}'.contains('CriOS') ){
  //     print('Sharpsell - This is chrome or firefox browser');
  //     return false;
  //   } else {
  //     print('Sharpsell - This is safari browser');
  //     return true;
  //   }
  //
  // }
}

enum BreakPoint { mobile, tabletPortrait, tabletLandscape, webSmall, webLarge }
