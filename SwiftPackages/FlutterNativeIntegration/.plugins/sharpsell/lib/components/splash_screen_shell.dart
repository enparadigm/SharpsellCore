import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/components/default_splash_screen.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_analytics/sharpsell_analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/theme_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_selector_page.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:universal_html/js.dart' as js;

class SplashScreenShell extends StatefulWidget {
  final Color bgColor;
  final String appName;
  final String desc;

  const SplashScreenShell({
    this.child,
    Key? key,
    required this.bgColor,
    required this.appName,
    required this.desc,
  }) : super(key: key);

  final Widget? child;

  @override
  _SplashScreenShellState createState() => _SplashScreenShellState();
}

class _SplashScreenShellState extends State<SplashScreenShell> {
  static Set<String> visitedLinks = {};
  @override
  void initState() {
    super.initState();
    NativeChannel.enableScreenShotBasedOnGlobalValue();

    // Hide web loading container when Flutter splash screen is ready
    _hideWebLoadingContainer();
  }

  /// Hides HTML loading-container when Flutter splash renders - prevents loader bleeding through transparent backgrounds
  void _hideWebLoadingContainer() {
    if (!UniversalPlatform.isWeb) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        js.context.callMethod('hideElement', []);
      } catch (_) {
        // Silently ignore if hideElement not available
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (mounted) {
        _getCompanySpecificDetailsAndNavigateToNextScreen();
      }
    });

    if (widget.child == null) {
      return DefaultSplashScreen(
        appName: widget.appName,
        bgColor: widget.bgColor,
        desc: widget.desc,
      );
    } else {
      return widget.child!;
    }
  }

  Future<void> _getCompanySpecificDetailsAndNavigateToNextScreen() async {
    Future<void> goToHome(LoginResponseData loginResponse) async {
      await AppGate.goToHomeIfAllowed(context);
      //Updating the events to database whenever user opens the app from closed stated. After that event upload will happen for every 60 sec
      SharpsellAnalytics().uploadAnalyticsDataToServer();
    }

    String deeplink = (await AppLinks().getInitialLinkString()) ?? "";
    // Only track non-empty deeplinks to avoid accumulating empty strings
    if(deeplink.isNotEmpty && visitedLinks.contains(deeplink)){
      // If the deeplink has already been visited, then clear the deeplink
      deeplink = "";
    } else if(deeplink.isNotEmpty) {
      visitedLinks.add(deeplink);
    }
    Future.delayed(Duration(seconds: getDelay(deeplink)), () async {
      if (!mounted) return;

      final pref = SharpsellPreference();
      if (pref.getIsDummyHome) {
        await pref.remove(keyName: SharpsellPreference.loginNewResponse);
        await pref.remove(keyName: SharpsellPreference.companyInfo);
        await pref.remove(keyName: SharpsellPreference.bindingConfig);
        pref.setIsDummyHome(false);
      }

      GetCompanyDetails.run(
        context: context,
        isFromSplash: true,
        checkAppUpdate: true,
        onSuccess: (CompanyResponse response) async {
          final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
          if (loginResponse != null) {
            if (SharpsellPreference().isPrivateShareEnabled() && deeplink.isEmpty) {
              String? loginType = (pref.getCompanyInfo()?.appLogin.where((element) => element.isDefault).toList().isNotEmpty ?? false) ? pref.getCompanyInfo()!.appLogin.where((element) => element.isDefault).first.loginType : null;
              RouterCommands.goToLogin(context,loginType: loginType);
            } else {
              await goToHome(loginResponse);
            }
          } else {
            // Navigate to login screen without calling company api if there is no internet
            if (!await SharpsellApiService().isInternetConnected()) {
              if (!mounted) return;
              Toast.show(context: context, text: "No Internet connection");
              String? loginType = (pref.getCompanyInfo()?.appLogin.where((element) => element.isDefault).toList().isNotEmpty ?? false) ? pref.getCompanyInfo()!.appLogin.where((element) => element.isDefault).first.loginType : null;
              RouterCommands.goToLogin(context,loginType: loginType);
              return;
            }

            /// Get company info details and update the theme, branding and fonts
            if (!mounted) return;
            await _setDataRediectToLogin(response);

          }
        },
        onFailure: (String error) async {
          final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
          if (loginResponse != null) {
            if (SharpsellPreference().isPrivateShareEnabled() && deeplink.isEmpty) {
              String? loginType = (pref.getCompanyInfo()?.appLogin.where((element) => element.isDefault).toList().isNotEmpty ?? false) ? pref.getCompanyInfo()!.appLogin.where((element) => element.isDefault).first.loginType : null;
              RouterCommands.goToLogin(context,loginType: loginType);
            } else {
              await goToHome(loginResponse);
            }
          } else {
            Toast.show(context: context, text: error);
            String? loginType = (pref.getCompanyInfo()?.appLogin.where((element) => element.isDefault).toList().isNotEmpty ?? false) ? pref.getCompanyInfo()!.appLogin.where((element) => element.isDefault).first.loginType : null;
            RouterCommands.goToLogin(context,loginType: loginType);
          }
        },
      );

      /// If user loaded once the dummy screen then remove the dummy login and company info data
    });
  }

  int getDelay(String deeplink) {
    if (!UniversalPlatform.isWeb && deeplink.isNotEmpty) {
      return 0;
    } else if (SharpsellPreference().isPrivateShareEnabled() &&
        deeplink.isEmpty) {
      return 0;
    }
    return 2;
  }

  Future<void> _setDataRediectToLogin(CompanyResponse response) async {
    context.preferences.setCompanyInfo(response.data);
    ThemeHelper.setCompanyBranding(context);
    if (response.data.branding != null) {
      GetCompanyDetails.verifyAndDownloadFonts(response.data.branding!);
    }
    SharpsellPreference().setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);

    /// Add analytics properties
    await context.analytics.setUserProperty(name: "company_code", value: response.data.code);
    await context.analytics.setUserProperty(name: "company_name", value: response.data.name);

    ///Update Post URL on the config which is available in preference
    LoginHelper.updatePosterURLOnAppConfig(posterUrl: response.data.global.posterUrl);
    String? loginType = (response.data.appLogin.where((element) => element.isDefault).toList().isNotEmpty ?? false) ? response.data.appLogin.where((element) => element.isDefault).first.loginType : null;
    RouterCommands.goToLogin(context, loginType: loginType);
  }
}
