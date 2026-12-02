import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/manager_dashboard/manager_dashboard_view_model.dart';
import 'package:sharpsell/smartsell/models/network/dashboard_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/network/dio_client.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell_superset/sharpsell_superset.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class ManagerDashboard extends StatefulWidget {
  const ManagerDashboard({Key? key}) : super(key: key);

  @override
  State<ManagerDashboard> createState() => _ManagerDashboardState();
}

class _ManagerDashboardState extends State<ManagerDashboard> with TickerProviderStateMixin {
  late TabController tabController;
  bool isInitialised = false;
  String baseUrlHost = "";

  @override
  void initState() {
    super.initState();
    baseUrlHost = Sharpsell().getBaseHostUrl();
    Future.delayed(Duration.zero, () {
      Provider.of<ManagerDashboardViewModel>(context, listen: false).getDashboardResponse();
    });

    Provider.of<ManagerDashboardViewModel>(context, listen: false)
        .sendAnalyticsEvent(context.analytics, Analytics.eventMDHome, null);
  }

  /// `plugin_name` / `plugin_header` for [Analytics.eventMDClick].
  ///
  /// The login plugin list is the source when `manager_dashboards` is on it.
  /// A dashboard opened without that entry used to send both fields blank, so
  /// the name falls back to the widget name and the header to the home tile.
  void _setDashboardPlugin(HashMap<String, dynamic> eventProperty) {
    final name = WidgetName.manager_dashboards.name;
    final pluginName = Utility().getPluginName(name);
    final pluginHeader = Utility().getPluginHeader(name);
    eventProperty[Analytics.propertyPluginName] =
        pluginName.isEmpty ? name : pluginName;
    eventProperty[Analytics.propertyPluginHeader] = pluginHeader.isEmpty
        ? context.homeScreenWidgetInfo
            .getWidgetInfo(WidgetName.manager_dashboards)
            .heading
        : pluginHeader;
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.manager_dashboards).heading,
        ),
        body: Consumer<ManagerDashboardViewModel>(
          builder: (context, model, child) {
            return LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: MediaQuery.of(context).viewInsets.bottom == 0
                    ? const NeverScrollableScrollPhysics()
                    : null,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                        height: constraints.maxHeight,
                        child: _productListingWidget(context, model)),
                    SizedBox(
                      height: MediaQuery.of(context).viewInsets.bottom,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    } else {
      return Consumer<ManagerDashboardViewModel>(
        builder: (context, model, child) {
          final List<String> tabItems = [];
          final List<String> listItems = [];
          if (!model.isApiCalling &&
              model.response != null &&
              model.response!.data!.appDashboards!.isNotEmpty) {
            for (final element in model.response!.data!.appDashboards!) {
              tabItems.add(element.name!);
              if (!isInitialised) {
                isInitialised = true;
                tabController = TabController(
                  length: model.response!.data!.appDashboards!.length,
                  vsync: this,
                );
              }
            }
            for (final element in model.selectedDashboard!.subDashboards!) {
              listItems.add(element.title!);
            }
          }
          return Scaffold(
            body: SafeArea(
              child: DefaultTabController(
                length: tabItems.length,
                child: StandardLayout(
                  currentRoute: AppRouter.managerDashboard,
                  settings: PageHeaderSettings(
                    title: context.homeScreenWidgetInfo
                        .getWidgetInfo(WidgetName.manager_dashboards)
                        .heading,
                    isBackVisible: true,
                    deprecatedFilledButton: SharpsellButtonSettings(
                      text: 'Refresh Dashboard',
                      prefix: Icons.refresh_outlined,
                      onTap: () {
                        if (UniversalPlatform.isWeb) {
                          if (Provider.of<ManagerDashboardViewModel>(context, listen: false)
                                  .webViewXController !=
                              null) {
                            Provider.of<ManagerDashboardViewModel>(context, listen: false)
                                .webViewXController!
                                .reload();
                          }
                        } else {
                          if (Provider.of<ManagerDashboardViewModel>(context, listen: false)
                                  .inAppWebViewController !=
                              null) {
                            Provider.of<ManagerDashboardViewModel>(context, listen: false)
                                .inAppWebViewController!
                                .reload();
                          }
                        }
                      },
                    ),
                  ),
                  isSectionHeaderAdded: tabItems.isNotEmpty,
                  sectionHeader: !model.isApiCalling &&
                          model.response != null &&
                          model.response!.data!.appDashboards!.isNotEmpty &&
                          model.embedId.isEmpty
                      ? SectionHeader(
                          settings: SectionHeaderSettings(
                            listItems: listItems,
                            selected: model.selectedCategory,
                            sectionClicked: (index) {
                              model.selectedCategory =
                                  model.selectedDashboard!.subDashboards![index].title;
                              model.setSubID(
                                model.selectedDashboard!.subDashboards![index].id!,
                              );

                              /// From product's point of view the topmost tabs are defined as 'categories' & the sub-dashboards under it are defined as 'dashboards'.
                              /// Therefore we are logging the properties of dashboards according to it here below
                              final HashMap<String, dynamic> eventProperty = HashMap();
                              _setDashboardPlugin(eventProperty);
                              eventProperty[Analytics.propertyMDDashboardCategory] =
                                  model.selectedDashboard?.name;
                              eventProperty[Analytics.propertyMDDashboardName] =
                                  model.selectedDashboard!.subDashboards!
                                      .where(
                                        (element) => element.id == model.selectedSubID,
                                      )
                                      .first
                                      .title;
                              Provider.of<ManagerDashboardViewModel>(
                                context,
                                listen: false,
                              ).sendAnalyticsEvent(
                                context.analytics,
                                Analytics.eventMDClick,
                                eventProperty,
                              );
                            },
                            tabItems: tabItems,
                            tabController: tabController,
                            tabClicked: (index) {
                              tabController.animateTo(index);
                              model.setSelectedId(
                                model.response!.data!.appDashboards![index].id,
                              );

                              /// From product's point of view the topmost tabs are defined as 'categories' & the sub-dashboards under it are defined as 'dashboards'.
                              /// Therefore we are logging the properties of dashboards according to it here below
                              final HashMap<String, dynamic> eventProperty = HashMap();
                              _setDashboardPlugin(eventProperty);
                              eventProperty[Analytics.propertyMDDashboardCategory] =
                                  model.selectedDashboard?.name;
                              eventProperty[Analytics.propertyMDDashboardName] =
                                  model.selectedDashboard!.subDashboards!
                                      .where(
                                        (element) => element.id == model.selectedSubID,
                                      )
                                      .first
                                      .title;
                              Provider.of<ManagerDashboardViewModel>(
                                context,
                                listen: false,
                              ).sendAnalyticsEvent(
                                context.analytics,
                                Analytics.eventMDClick,
                                eventProperty,
                              );
                            },
                          ),
                        )
                      : null,
                  breadcrumbs: [
                    Breadcrum(
                      title: 'Home',
                      function: () => RouterCommands.goToHome(context),
                    ),
                    Breadcrum(
                      title: context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.manager_dashboards)
                          .heading,
                      function: () => null,
                    ),
                  ],
                  child: _productListingWidget(context, model),
                ),
              ),
            ),
          );
        },
      );
    }
  }

  Widget _productListingWidget(
    BuildContext context,
    ManagerDashboardViewModel model,
  ) {
    if (model.isApiCalling) {
      return const Center(child: CircularLoader());
    } else if (model.isApiError) {
      return LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Container(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  EmptyStateWidget(
                    errorImage: 'assets/images/no_content.svg',
                    errorHeading: 'Report unavailable due to access restriction',
                    errorSubHeading: '',
                  ),
                ],
              ),
            ),
          );
        },
      );
    } else if (model.response == null) {
      return const Center(child: CircularLoader());
    } else if (model.response!.data!.appDashboards!.isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Container(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  EmptyStateWidget(
                    errorImage: 'assets/images/no_content.svg',
                    errorHeading: 'No Products Found!',
                    errorSubHeading: 'Come back later when content is updated!',
                  ),
                ],
              ),
            ),
          );
        },
      );
    } else {
      return context.getBreakPoint == BreakPoint.mobile
          ? Container(
              padding: EdgeInsets.only(top: SmartsellSpacingConstants().l1),
              child: getCategoryList(model),
            )
          : webViewLayout(model);
    }
  }

  Widget getCategoryList(ManagerDashboardViewModel model) {
    return Column(
      children: [
        if (model.embedId.isEmpty)
          SizedBox(
            height: 40,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: model.response!.data!.appDashboards!.length,
                  itemBuilder: (context, index) {
                    final AppDashboards category = model.response!.data!.appDashboards![index];
                    final bool isSelected = (model.selectedId) == category.id;
                    return InkWell(
                      onTap: () {
                        model.setSelectedId(category.id);

                        /// From product's point of view the topmost tabs are defined as 'categories' & the sub-dashboards under it are defined as 'dashboards'.
                        /// Therefore we are logging the properties of dashboards according to it here below
                        final HashMap<String, dynamic> eventProperty = HashMap();
                        _setDashboardPlugin(eventProperty);
                        eventProperty[Analytics.propertyMDDashboardCategory] =
                            model.selectedDashboard?.name;
                        eventProperty[Analytics.propertyMDDashboardName] =
                            model.selectedDashboard!.subDashboards!
                                .where(
                                  (element) => element.id == model.selectedSubID,
                                )
                                .first
                                .title;
                        Provider.of<ManagerDashboardViewModel>(context, listen: false)
                            .sendAnalyticsEvent(
                          context.analytics,
                          Analytics.eventMDClick,
                          eventProperty,
                        );
                      },
                      child: Container(
                        constraints: model.response!.data!.appDashboards!.length <= 2
                            ? BoxConstraints(
                                minWidth: (constraints.maxWidth) /
                                    model.response!.data!.appDashboards!
                                        .length, // TODO: Check this in UI - WEB 2.0 added condition of web instead of mobile thinking it will work
                              )
                            : null,
                        padding: EdgeInsets.symmetric(
                          horizontal: SmartsellSpacingConstants().m,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(
                              width: 2,
                              color: isSelected ? context.theme.brandSecondaryLight : Colors.white,
                            ),
                          ),
                        ),
                        height: 40,
                        child: Center(
                          child: Text(
                            category.name ?? "",
                            style: context.theme.textTheme.heading3Dark.copyWith(
                              color: isSelected
                                  ? context.theme.brandSecondaryLight
                                  : context.theme.fontColorDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        if (model.embedId.isEmpty)
          Container(
            height: 20,
          ),
        if (model.embedId.isEmpty)
          SizedBox(
            height: 32,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: model.selectedDashboard!.subDashboards!.length,
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants().l3,
              ),
              separatorBuilder: (context, index) {
                return const SizedBox(width: 6);
              },
              itemBuilder: (context, index) {
                final SubDashboards category = model.selectedDashboard!.subDashboards![index];
                final bool isSelected = model.selectedSubID == category.id;
                return LegacyChipComponent(
                  onPressed: () {
                    model.setSubID(category.id!);

                    /// From product's point of view the topmost tabs are defined as 'categories' & the sub-dashboards under it are defined as 'dashboards'.
                    /// Therefore we are logging the properties of dashboards according to it here below
                    final HashMap<String, dynamic> eventProperty = HashMap();
                    _setDashboardPlugin(eventProperty);
                    eventProperty[Analytics.propertyMDDashboardCategory] =
                        model.selectedDashboard?.name;
                    eventProperty[Analytics.propertyMDDashboardName] = model
                        .selectedDashboard!.subDashboards!
                        .where((element) => element.id == model.selectedSubID)
                        .first
                        .title;
                    Provider.of<ManagerDashboardViewModel>(
                      context,
                      listen: false,
                    ).sendAnalyticsEvent(
                      context.analytics,
                      Analytics.eventMDClick,
                      eventProperty,
                    );
                  },
                  primary: isSelected ? context.theme.brandSecondaryLight : context.theme.white,
                  side: BorderSide(color: context.theme.brandSecondaryLight),
                  text: category.title ?? "",
                  textStyle: isSelected
                      ? context.theme.textTheme.heading3Light.copyWith(color: context.theme.white)
                      : context.theme.textTheme.heading4Dark
                          .copyWith(color: context.theme.brandSecondaryLight),
                );
              },
            ),
          ),
        if (model.embedId.isEmpty)
          Container(
            height: 20,
          ),
        Expanded(
          child: webViewLayout(model),
        ),
      ],
    );
  }

  /// Server-driven flag gating the native Superset renderer.
  ///
  /// Absent from `activePlugins` means false, so existing tenants keep the
  /// WebView until this is switched on for them — no app release needed
  /// either way.
  static const String _nativeAnalyticsPlugin = 'native_analytics';

  /// Superset embed id for the current selection.
  ///
  /// Supplied directly on a deep link; otherwise carried as the `embed_id`
  /// query parameter of the sub-dashboard's `embedUrl`.
  String _selectedSubDashboardTitle(ManagerDashboardViewModel model) {
    final subs = model.selectedDashboard?.subDashboards;
    if (subs == null) return '';
    for (final sub in subs) {
      if (sub.id == model.selectedSubID) return sub.title ?? '';
    }
    return '';
  }

  String? _currentEmbedId(ManagerDashboardViewModel model) {
    if (model.embedId.isNotEmpty) return model.embedId;

    final subDashboards = model.selectedDashboard?.subDashboards;
    if (subDashboards == null) return null;
    for (final sub in subDashboards) {
      if (sub.id != model.selectedSubID) continue;
      final url = sub.embedUrl;
      if (url == null || url.isEmpty) return null;
      return Uri.tryParse(url)?.queryParameters['embed_id'];
    }
    return null;
  }

  Widget webViewLayout(ManagerDashboardViewModel model) {
    // Native renderer by default. `web=1` on the route opts back into the
    // WebView, which is also the fallback when the embed id cannot be
    // determined, so this can never leave the screen blank.
    if (!model.forceWebView) {
      final embedId = _currentEmbedId(model);
      if (embedId != null && embedId.isNotEmpty) {
        return SupersetDashboardView(
          embedId: embedId,
          dio: DioClient.dio,
          baseUrl: SharpsellPreference().getConfig()?.baseUrl ?? "",
          dashboardCategory: model.selectedDashboard?.name ?? '',
          dashboardName: _selectedSubDashboardTitle(model),
        );
      }
    }

    return LayoutBuilder(
      builder: (BuildContext, constraint) => universalWebView(
        constraint,
        model.embedId.isEmpty
            ? (model.selectedDashboard!.subDashboards!
                    .where((element) => element.id == model.selectedSubID)
                    .first
                    .embedUrl ??
                "")
            : (SharpsellPreference().getConfig()?.baseUrl ?? "") + model.reactUrl + model.embedId,
      ),
    );
  }

  Widget universalWebView(BoxConstraints constraint, String url) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      AndroidInAppWebViewController.setWebContentsDebuggingEnabled(true);
    }

    if (UniversalPlatform.isWeb) {
      return WebViewX(
        height: constraint.maxHeight,
        width: constraint.maxWidth,
        initialContent: "$url&platform=web",
        initialSourceType: SourceType.url,
        webSpecificParams: const WebSpecificParams(
          webAllowFullscreenContent: false,
        ),
        onWebViewCreated: (controller) async {
          Provider.of<ManagerDashboardViewModel>(context, listen: false).webViewXController =
              controller;
          final loginResponse = context.preferences.getLoginNewData();

          ///Data which will be stored in cookies
          final Map<String, dynamic> loginData = {
            "access_token": loginResponse!.accessToken,
            "refresh_token": loginResponse.refreshToken,
          };
          final String data = json.encode(loginData).replaceAll("\"", "\\\"");
          await controller
              .evalRawJavascript(
            "document.cookie = 'login_response=$data;domain=$baseUrlHost;path=/;secure'",
            inGlobalContext: true,
          )
              .then((value) async {
            Log.i("Sharpsell - Cookie set successfully and value is $value");
            controller.loadContent(
              "$url&platform=web",
            );
          });
        },
      );
    } else {
      return InAppWebView(
        initialUrlRequest: URLRequest(
          url: WebUri.uri(
            Uri.parse(
              "$url&platform=mobile",
            ),
          ),
        ),
        initialOptions: InAppWebViewGroupOptions(
          crossPlatform: InAppWebViewOptions(useOnDownloadStart: true, javaScriptEnabled: true),
        ),
        gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{}..add(
            Factory<DragGestureRecognizer>(
              () => VerticalDragGestureRecognizer(),
            ),
          ),
        onConsoleMessage: (InAppWebViewController controller, ConsoleMessage consoleMessage) {},
        onWebViewCreated: (controller) async {
          Provider.of<ManagerDashboardViewModel>(context, listen: false).inAppWebViewController =
              controller;

          controller.addJavaScriptHandler(
            handlerName: 'dashboardHandler',
            callback: (args) {
              final loginResponse = context.preferences.getLoginNewData();

              ///Data which will be stored in cookies
              final Map<String, dynamic> loginData = {
                RestClient.propAccessToken: loginResponse!.accessToken,
                RestClient.propRefreshToken: loginResponse.refreshToken,
              };
              final String data = json.encode(loginData).replaceAll("\\\\", "\\");
              // return data to the JavaScript side!
              return data;
            },
          );

          controller.addJavaScriptHandler(
            handlerName: 'refreshHandler',
            callback: (args) async {
              var loginResponse = context.preferences.getLoginNewData();

              await SharpsellApiService().restClient.refreshToken({
                RestClient.propRefreshToken: loginResponse!.refreshToken,
                RestClient.propClientData: context.preferences.getClientDataJson()
              }).then((refreshTokenApiResponse) async {
                context.preferences.setRefreshToken(refreshTokenApiResponse.data.refreshToken);
                context.preferences.setAccessToken(refreshTokenApiResponse.data.accessToken);
                // Update access and refresh token on login stored preference
                final LoginResponseData? loginResponseData =
                    SharpsellPreference().getLoginNewData();
                if (loginResponseData != null) {
                  SharpsellPreference().setLoginNewResponse(
                    LoginResponseData(
                      accessToken: refreshTokenApiResponse.data.accessToken,
                      homeScreenLayout: loginResponseData.homeScreenLayout,
                      refreshToken: refreshTokenApiResponse.data.refreshToken,
                      metaRules: loginResponseData.metaRules,
                      user: loginResponseData.user,
                      activePlugins: loginResponseData.activePlugins,
                    ),
                  );
                }
              });

              loginResponse = context.preferences.getLoginNewData();

              ///Data which will be stored in cookies
              final Map<String, dynamic> loginData = {
                RestClient.propAccessToken: loginResponse!.accessToken,
                RestClient.propRefreshToken: loginResponse.refreshToken,
              };

              final String data = json.encode(loginData).replaceAll("\\\\", "\\");
              return data;
            },
          );
        },
      );
    }
  }
}
