import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/default_login_screen.dart';
import 'package:sharpsell/module/module_initialization.dart';
import 'package:sharpsell/screens/common_home_screen.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';

class AdminLoginScreenPreview extends StatefulWidget {
  const AdminLoginScreenPreview({
    this.child,
    Key? key,
  }) : super(key: key);

  final HomeScreenChild? child;

  @override
  AdminLoginScreenPreviewState createState() => AdminLoginScreenPreviewState();
}

class AdminLoginScreenPreviewState extends State<AdminLoginScreenPreview> {
  late StreamSubscription _loginLayoutEventStreamSub;
  late LoginViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<LoginViewModel>();
    unawaited(ModuleInitialization.ensureOnce(logContext: 'Admin login preview'));
    Future.delayed(Duration.zero, () {
      Log.i("Sharpsell - Loading Login screen preview");

      final preference = SharpsellPreference();
      preference.setIsDummyHome(true);

      _loginLayoutEventStreamSub = WebMessageEventStream().listen(
        onMessageEvent: (data) {
          final String loginEventString = data;
          Log.i("Sharpsell - LoginEventString from admin - $loginEventString");
            final Map<String, dynamic> dataSentFromAdminPanelCode =
            jsonDecode(loginEventString) as Map<String, dynamic>;
            if (dataSentFromAdminPanelCode["methodName"] == "loginLayout" &&
                dataSentFromAdminPanelCode["data"] != null) {
              try {
                final welcomeMessage = dataSentFromAdminPanelCode["welcomeMessage"] as String?;
                final appLoginList =
                dataSentFromAdminPanelCode["data"] as List<dynamic>;
                final List<AppLogin> appLoginAdminPanel = [];
              for (final appLoginItem in appLoginList) {
                  appLoginAdminPanel.add(
                      AppLogin.fromJson(appLoginItem as Map<String, dynamic>));
                }

                final emptyCompanyColors = CompanyColors(
                  primaryLightColor: "",
                  primaryDarkColor: "",
                  secondaryLightColor: "",
                  secondaryDarkColor: "",
                  accentLightColor: "",
                  accentDarkColor: "",
                  fontLightColor: "",
                  fontDarkColor: "",
                  primaryFontFamily: "",
                  primaryFontFamilyUrl: "",
                  secondaryFontFamily: "",
                  secondaryFontFamilyUrl: "",
                );

                final companyInfo = CompanyInfo(
                  id: 1,
                  name: "",
                  code: "",
                  global: Global(
                      posterUrl: "",
                      isProfileImageDisclaimerEnabled: true,
                      isScreenshotEnabled: false,
                      moEngageConfig: null,
                      allowDownloadMarketingContent: false,
                      enableDailyPotdLandingOption: false,
                      pitchwizUrl: ''),
                  // App login is coming from admin panel
                  appLogin: appLoginAdminPanel,
                  welcomeMessage: welcomeMessage,
                  branding: Branding(
                    companyLogo: "",
                    companyColors: emptyCompanyColors,
                    companyColorsV2:
                        CompanyColorsV2.fromCompanyColors(emptyCompanyColors),
                    fonts: Fonts(
                      h1FontFamily: FontType.secondary,
                      h2FontFamily: FontType.primary,
                      h3FontFamily: FontType.primary,
                      h4FontFamily: FontType.primary,
                      h5FontFamily: FontType.secondary,
                      h6FontFamily: FontType.secondary,
                      p1FontFamily: FontType.primary,
                      p2FontFamily: FontType.primary,
                      p3FontFamily: FontType.secondary,
                      p4FontFamily: FontType.secondary,
                      p5FontFamily: FontType.secondary,
                      p6FontFamily: FontType.secondary,
                      h1FontWeight: '',
                      h2FontWeight: '',
                      h3FontWeight: '',
                      h4FontWeight: '',
                      h5FontWeight: '',
                      h6FontWeight: '',
                      p1FontWeight: '',
                      p2FontWeight: '',
                      p3FontWeight: '',
                      p4FontWeight: '',
                      p5FontWeight: '',
                      p6FontWeight: '',
                      h1FontSize: 22,
                      h2FontSize: 20,
                      h3FontSize: 17,
                      h4FontSize: 15,
                      h5FontSize: 14,
                      h6FontSize: 14,
                      p1FontSize: 13,
                      p2FontSize: 12,
                      p3FontSize: 12,
                      p4FontSize: 12,
                      p5FontSize: 12,
                      p6FontSize: 12,
                    ),
                    iconConfig: IconConfig(
                      backIconText: '',
                      searchIconText: '',
                      shareIconText: '',
                      filterIconText: '',
                      profileIconText: '',
                      syncIconText: '',
                      backIconUrl: '',
                      searchIconUrl: '',
                      shareIconUrl: '',
                      filterIconUrl: '',
                      profileIconUrl: '',
                      syncIconUrl: '',
                      scoreIconUrl: '',
                      questionIconUrl: '',
                      endTimeIconUrl: '',
                      durationIconUrl: '',
                      downloadIconUrl: '',
                    ),
                  ),
                  templates: AppTemplateTexts(profileDisclaimerText: ''),
                  versioning: Versioning(
                    web: PlatformVersion(
                        appVersion: '', isWarnable: false, isKillable: false),
                    android: PlatformVersion(
                        appVersion: '', isWarnable: false, isKillable: false),
                    ios: PlatformVersion(
                        appVersion: '', isWarnable: false, isKillable: false),
                  ),
                  forcedLogoutSettings: ForcedLogoutSettings(isEnable: false),
                );
                preference.setCompanyInfo(companyInfo);
                viewModel.setAppLogins(appLoginAdminPanel, welcomeMessage: welcomeMessage);
                setState(() {});
            } catch (e) {
                Log.e("Sharpsell - Error in parsing data sent from admin - $e");
              }
            } else {
              Log.e("Sharpsell - Error in loading data for Login Layout");
          }
        },
      );
    });
  }

  @override
  void dispose() {
    _loginLayoutEventStreamSub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (SharpsellPreference().getCompanyInfo() == null) {
      return Scaffold(
        body: Center(
          child: Text(
            "Click preview button to load the UI",
            style: context.theme.textTheme.heading2Dark,
          ),
        ),
      );
    }
    return DefaultLoginScreen(
        bgColor: context.theme.lightGrey, key: UniqueKey());
  }
}
