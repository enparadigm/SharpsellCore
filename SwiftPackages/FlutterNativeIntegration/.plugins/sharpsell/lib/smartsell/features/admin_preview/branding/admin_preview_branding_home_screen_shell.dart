import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/toolbar_icon.dart';
import 'package:sharpsell/module/module_initialization.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/screens/common_home_screen.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/theme_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/configurable_home_screen_v2.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/heading_with_search.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/standard_components/app_bar.dart';

class AdminHomeBrandingScreenPreviewShell extends StatefulWidget {
  const AdminHomeBrandingScreenPreviewShell({
    this.child,
    Key? key,
  }) : super(key: key);

  final HomeScreenChild? child;

  @override
  AdminHomeBrandingScreenPreviewShellState createState() =>
      AdminHomeBrandingScreenPreviewShellState();
}

class AdminHomeBrandingScreenPreviewShellState extends State<AdminHomeBrandingScreenPreviewShell> {
  StreamSubscription? _hsLayoutEventStreamSub;

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    unawaited(ModuleInitialization.ensureOnce(logContext: 'Admin branding preview'));
    Future.delayed(Duration.zero, () {
      Log.i("Sharpsell - Loading Home screen preview");

      final preference = SharpsellPreference();
      preference.setIsDummyHome(true);

      _hsLayoutEventStreamSub = WebMessageEventStream().listen(
        onMessageEvent: (data) {
          Future.delayed(Duration.zero, () {
            final String homeScreenEventString = data;
            Log.i("Sharpsell - LoginEventString from admin - $homeScreenEventString");
            final Map<String, dynamic> dataSentFromAdminPanelCode =
                jsonDecode(homeScreenEventString) as Map<String, dynamic>;
            if (dataSentFromAdminPanelCode["methodName"] == "homeScreenLayout" &&
                dataSentFromAdminPanelCode["data"] != null) {
              final NewHomeScreenLayout homeScreenJson = NewHomeScreenLayout.fromJson(
                  dataSentFromAdminPanelCode["data"] as Map<String, dynamic>);
              try {
                preference.setLoginNewResponse(
                  LoginResponseData(
                    accessToken: "",
                    refreshToken: "",
                    metaRules: [],
                    homeScreenLayout: homeScreenJson,
                    activePlugins: [],
                    user: User(id: "", firstName: "", lastName: ''),
                  ),
                );
                context.homeScreenWidgetInfo.init(homeScreenJson);
                //Update the branding
                CircularLoader.show(context: context);
                callCompanyAPI(dataSentFromAdminPanelCode["methodName"].toString(),
                        dataSentFromAdminPanelCode)
                    .then((value) => setState(() {}));
              } catch (e) {
                Log.e("Sharpsell - Error in parsing homeScreenLayout data sent from admin - $e");
              }
            } else if (dataSentFromAdminPanelCode["methodName"] == "companyBranding" &&
                dataSentFromAdminPanelCode["data"] != null) {
              try {
                //update the home screen layout
                final NewHomeScreenLayout homeScreenJson = NewHomeScreenLayout.fromJson(
                    dataSentFromAdminPanelCode["homeScreenLayout"] as Map<String, dynamic>);
                preference.setLoginNewResponse(
                  LoginResponseData(
                    accessToken: "",
                    refreshToken: "",
                    metaRules: [],
                    homeScreenLayout: homeScreenJson,
                    activePlugins: [],
                    user: User(id: "", firstName: "", lastName: ''),
                  ),
                );
                context.homeScreenWidgetInfo.init(homeScreenJson);

                //Update the branding
                CircularLoader.show(context: context);
                callCompanyAPI(dataSentFromAdminPanelCode["methodName"].toString(),
                        dataSentFromAdminPanelCode)
                    .then((value) => setState(() {}));
              } catch (e) {
                Log.e("Sharpsell - Error in parsing companyBranding data sent from admin - $e");
              }
            } else {
              Log.e("Sharpsell - Error in Home screen data for Login Layout");
            }
          });
        },
      );
    });
  }

  @override
  void dispose() {
    _hsLayoutEventStreamSub?.cancel();
    super.dispose();
  }

  Future<void> callCompanyAPI(String methodName, Map<String, dynamic> dataSentFromAdminPanelCode) {
    return GetCompanyDetails.run(
      context: context,
      isFromSplash: true,
      onSuccess: (CompanyResponse response) async {
        context.preferences.setCompanyInfo(response.data);
        ThemeHelper.setCompanyBranding(context);
        if (response.data.branding != null) {
          final Branding companyBranding = methodName == "companyBranding"
              ? Branding.fromJson(dataSentFromAdminPanelCode["data"] as Map<String, dynamic>)
              : response.data.branding!;
          final CompanyInfo info = response.data;
          info.branding = companyBranding;
          context.preferences.setCompanyInfo(info);
          GetCompanyDetails.verifyAndDownloadFonts(companyBranding).then((value) {
            context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
            setState(() {});
          });
          context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
        }
      },
      onFailure: (String error) {
        Log.e("Sharpsell app - Error in company api  - $error");
        final Branding companyBranding =
            Branding.fromJson(dataSentFromAdminPanelCode["data"] as Map<String, dynamic>);
        GetCompanyDetails.verifyAndDownloadFonts(companyBranding).then((value) {
          context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
          setState(() {});
        });
        context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (SharpsellPreference().getLoginNewData() == null) {
      return Scaffold(
        body: Center(
          child: Text(
            "Click preview button to load the UI",
            style: context.theme.textTheme.heading2Dark,
          ),
        ),
      );
    }
    final NewHomeScreenLayout? homeLayout = context.preferences.getLoginNewData()?.homeScreenLayout;
    return Scaffold(
      backgroundColor: context.theme.white,
      appBar: AppBar(
        backgroundColor: homeLayout != null && homeLayout.appBar.background != null
            ? BackgroundHelper.getColor(homeLayout.appBar.background ?? 'white', context)
            : context.theme.white,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leadingWidth: 0,
        title: StandardAppBar(
          syncVisible: true,
          currentRoute: AppRouter.home,
          syncWidget: Material(
            color: context.theme.transparent,
            child: ToolbarIcon(
              imageName: getCompanyIconConfig(context)?.syncIconUrl ?? 'assets/images/ic_sync.svg',
              height: 24,
              width: 24,
              onClick: () {},
            ),
          ),
        ),
        elevation: 0,
        // actions: _getToolbarActions(syncViewModel: syncViewModel),
      ),
      body: ConfigurableHomeScreenV2(
        searchBar: HeadingWithSearch(isSearching: false, key: UniqueKey()),
        key: UniqueKey(),
      ), //Center
    );
  }

  IconConfig? getCompanyIconConfig(BuildContext context) {
    return context.preferences.getCompanyInfo()?.branding?.iconConfig;
  }
}
