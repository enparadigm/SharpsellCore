import 'dart:async';
import 'dart:convert';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/deeplink_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';

/// Callback type for analytics failure events
/// Parameters: buttonTitle, fwdUrl, failureReason
typedef AnalyticsFailureCallback = void Function(
  String buttonTitle,
  String fwdUrl,
  String failureReason,
);

/// Configuration object to control whether external URLs should open inside Sharpsell
class ExternalUrlConfig {
  final String widgetName;
  final int id;

  const ExternalUrlConfig({
    required this.widgetName,
    required this.id,
  });
}

/// Backend auth URLs we detect with [String.contains].
///
/// We use an enum so every marker lives in one place: add a new case and both
/// named checks (e.g. `verifyToken.fragment`) and “any auth URL?” logic stay in sync
/// without maintaining a separate string list.
enum AuthDeepLink {
  appToAppLogin('/appToAppLogin?authPayload='),
  verifyAuthPayload('verify?authPayload='),
  verifyToken('/verify?token='),
  authenticateMagicLink('/authenticate?magic_link='),
  ;

  final String fragment;

  const AuthDeepLink(this.fragment);

  /// Any known auth deeplink (used before treating a string as an in-app path).
  static bool urlLooksLikeAuth(String url) =>
      AuthDeepLink.values.any((e) => url.contains(e.fragment));
}

class DeepLinking {
  //region Property Declaration
  final String externalPlugin = 'app/#/externalplugin';
  final String externalPluginString = 'externalplugin/';
  static StreamSubscription? uriLinkSub;
  static StreamSubscription? loginUriLinkSub;
  static AppLinks appLinks = AppLinks();

  /// Dedupes OAuth callback routing on resume (iOS replays the same launch link).
  static String? _handledLoginOauthCallbackUrl;

  /// Listens for auth / feature deeplinks during login + OTP (uses [globalNavigationKey]).
  static void setupLoginAuthUriListener() {
    loginUriLinkSub?.cancel();
    loginUriLinkSub = appLinks.uriLinkStream.listen((url) async {
      await _onLoginAuthUri(url.toString());
    });
  }

  static void cancelLoginAuthUriListener() {
    loginUriLinkSub?.cancel();
    loginUriLinkSub = null;
  }

  static void cancelLoggedInUriListener() {
    uriLinkSub?.cancel();
    uriLinkSub = null;
  }

  static Future<void> handleLoginAuthDeeplinkOnResume() async {
    final latestDeepLink = await appLinks.getLatestLinkString() ??
        await appLinks.getInitialLinkString() ??
        '';
    if (latestDeepLink.isEmpty) return;
    await _onLoginAuthUri(latestDeepLink, fromResume: true);
  }

  static Future<void> _onLoginAuthUri(
    String url, {
    bool fromResume = false,
  }) async {
    final isAuthCallback = url.contains('/oauth/callback') ||
        url.contains('/processSso') ||
        isAuthDeepLinkPath(url);

    if (uriLinkSub != null && !isAuthCallback) {
      return;
    }

    final context = globalNavigationKey.currentContext;
    if (context == null || !context.mounted) return;

    if (SharpsellPreference().getLoginNewData() != null) {
      if (url.contains(AuthDeepLink.appToAppLogin.fragment) ||
          url.contains(AuthDeepLink.verifyAuthPayload.fragment)) {
        Sharpsell().deepLinkPath = cleanseDeepLinkUrl(url);
        final Uri uri = Uri.parse(Sharpsell().deepLinkPath!);
        RouterCommands.goToAppLogin(
          context: context,
          encryptedClientData: uri.queryParameters["authPayload"] ?? "",
        );
      }
      return;
    }

    if (UniversalPlatform.isWeb) return;

    if (url.contains(AuthDeepLink.verifyToken.fragment) ||
        url.contains(AuthDeepLink.authenticateMagicLink.fragment)) {
      clearAuthDeepLinkPathIfNeeded();
      RouterCommands.goToURL(
        context: context,
        url: cleanseDeepLinkUrl(url),
        widgetName: "Login",
      );
    } else if (url.contains(AuthDeepLink.appToAppLogin.fragment) ||
        url.contains(AuthDeepLink.verifyAuthPayload.fragment)) {
      final Uri uri = Uri.parse(url);
      Sharpsell().deepLinkPath = cleanseDeepLinkUrl(url);
      RouterCommands.goToAppLogin(
        context: context,
        encryptedClientData: uri.queryParameters["authPayload"] ?? "",
      );
    } else if (url.contains("/processSso")) {
      String path = url;
      final List<String> pathList = url.split("app/#");
      if (pathList.isNotEmpty && pathList.length > 1) {
        path = pathList[1];
      }
      RouterCommands.goToLocation(context: context, location: path);
    } else if (url.contains('/oauth/callback')) {
      if (fromResume && _handledLoginOauthCallbackUrl == url) {
        return;
      }
      _handledLoginOauthCallbackUrl = url;
      RouterCommands.pushToURL(
        context: context,
        url: cleanseDeepLinkUrl(url),
        widgetName: 'Login',
      );
    } else if (url.isNotEmpty) {
      stashPostLoginDeepLink(url);
    }
  }
  //endregion Property Declaration

  //region Function Declarations

  /// Handles Android package name or URL/schema redirection
  /// If the destination contain "package:", it's treated as a package name
  /// Otherwise, it's treated as a URL or schema and passed to deepLinkRedirection
  /// Launches an Android package by package name
  /// [onFailure] callback will be triggered if the launch fails
  static Future<void> _launchAndroidPackage(
    String packageName, {
    AnalyticsFailureCallback? onFailure,
    String? buttonTitle,
    String? fwdUrl,
  }) async {
    try {
      // Use NativeChannel.openThirdPartyApp which has proper native implementation
      await NativeChannel.openThirdPartyApp(
        packageName: packageName,
        onFailure: (error) {
          if (onFailure != null && buttonTitle != null && fwdUrl != null) {
            onFailure(buttonTitle, fwdUrl, error.toString());
          }
        },
      );
    } catch (e) {
      Log.e(
          'Sharpsell - Failed to launch Android package: $packageName. Error: $e');
      if (onFailure != null && buttonTitle != null && fwdUrl != null) {
        onFailure(buttonTitle, fwdUrl, e.toString());
      }
    }
  }

  //endregion Function Declarations
  void deepLinkRedirection(
    String url,
    BuildContext context, {
    bool isInitialRedirection = false,
    AnalyticsFailureCallback? onFailure,
    String? buttonTitle,
    String? fwdUrl,
    ExternalUrlConfig? externalUrlConfig,
  })
  {
    url = cleanseDeepLinkUrl(url);
    Log.d('Sharpsell - Deep Link Redirection checking');
    final pending = Sharpsell().deepLinkPath;
    if (pending != null &&
        pending.isNotEmpty &&
        cleanseDeepLinkUrl(pending) == url) {
      Sharpsell().deepLinkPath = null;
    }
    if (UniversalPlatform.isAndroid && url.contains('package:')) {
      final List<String> splitUrl = url.split('package:');
      final String packageName = splitUrl.last;
      // It's a package name, launch the package
      _launchAndroidPackage(
        packageName,
        onFailure: onFailure,
        buttonTitle: buttonTitle,
        fwdUrl: fwdUrl ?? url,
      );
      return;
    } else if (url.contains('schema:')) {
      final List<String> splitUrl = url.split('schema:');
      final String schema = splitUrl.last;
      if (context.isMobileOrTabletBrowser) {
        try {
          html.window.location.href = schema;
        } catch (e) {
          ToastNew.show(
            context: context,
            title: e.toString(),
          );
        }
      } else {
        ActionIntent.openUrl(
          context: context,
          url: schema,
          onFailure: (error) {
            if (onFailure != null && buttonTitle != null && fwdUrl != null) {
              onFailure(buttonTitle, fwdUrl, error.toString());
            }
          },
        );
      }
      return;
    }
    if (context.isPWA) {
      String decodedUrl = Uri.decodeFull(url);
      if (decodedUrl != "") {
        url = decodedUrl;
      }
    }
    String? path;
    if (url.contains("push_from")) {
      final Uri uri = Uri.parse(url);
      if (uri.queryParameters["push_from"].toString().toLowerCase() ==
              "moengage" &&
          uri.queryParameters.containsKey("gcm_webUrl")) {
        final String gcmPath = uri.queryParameters["gcm_webUrl"].toString();
        if (gcmPath.contains(externalPlugin)) {
          final String? outputUrl =
              externalPluginRedirection(context, gcmPath, isInitialRedirection);
          if (outputUrl == null) return;
          // todo: refactor the url as a separate variable
          url = outputUrl;
        } else {
          final List<String> pathList = gcmPath.split("app/#");
          if (pathList.isNotEmpty && pathList.length > 1) {
            path = pathList[1];
          }
        }
      }
    } else {
      List<String> pathList = [];
      if (url.contains(externalPlugin) || url.contains(externalPluginString)) {
        final outputUrl = externalPluginRedirection(context, url, isInitialRedirection);
        if (outputUrl == null) return;
        url = outputUrl;
      } else {
        pathList = url.split("app/#");
      }

      // Parse and extract showBackButton query parameter
      try {
        final uri = Uri.parse(url);
        //Everything after # is treated as a fragment, not a normal URL query string.
        // Extract the fragment after the '#'
        String fragment = uri.fragment;
        // Output: /insightsViewer?showBackButton=false

        // Now parse it as its own URI
        Uri fragmentUri = Uri.parse(fragment);

        // Get query params from it
        String? showBackButtonValue = fragmentUri
            .queryParameters[SharpsellStringConstants.appBarBackButtonKey];
        // final showBackButtonValue = uri.queryParameters[appBarBackButtonKey];
        if (showBackButtonValue != null) {
          // Convert string "true"/"false" to boolean
          final boolValue = showBackButtonValue.toLowerCase() == 'true';
          SharpsellPreference().setShowAppBarBackButton(boolValue);
        }
      } catch (e) {
        Log.e("Error parsing showBackButton parameter");
      }

      if (pathList.isNotEmpty && pathList.length > 1) {
        path = pathList[1];
      } else if (!url.contains('://') &&
          !AuthDeepLink.urlLooksLikeAuth(url)) {
        path = url;
      } else {
        // Opening browser if the deep link url is not a app url
        // Deep linking in mobile is supported and in web it will automatically open the given URL in browser
        // If the deeplink URL comes inside this else condition then replacing it with https to avoid recursive opening of app from web app
        final webUrlTobeOpened = url.replaceAll('sharpsell:', 'https:');
        //todo: update the below string to DeeplinkStringConstants
        if (webUrlTobeOpened.contains(AuthDeepLink.verifyToken.fragment) ||
            webUrlTobeOpened.contains(AuthDeepLink.authenticateMagicLink.fragment)) {
          if (!context.mounted) return;
          if (SharpsellPreference().getLoginNewData() != null) {
            Toast.show(context: context, text: "User is already logged in.");
            // now instead of returning and stopping the execution, we will navigate to the deeplink which is coming in the url if the provided deeplink is not empty.
            // validation on the deeplink url is done internally by deepLinkRedirection method.
            final String? deeplinkUrl =
                extractDeeplinkUrlParam(webUrlTobeOpened);
            if (deeplinkUrl != null) {
              deepLinkRedirection(deeplinkUrl, context,
                  isInitialRedirection: false);
            }
            // _externalPluginRedirection(context, webUrlTobeOpened, false);
          }
        } else if (webUrlTobeOpened.contains("/oauth/callback")) {
          if (SharpsellPreference().getLoginNewData() == null &&
              context.mounted) {
            RouterCommands.pushToURL(
              context: context,
              url: webUrlTobeOpened,
              widgetName: 'Login',
            );
          }
          return;
        } else if (webUrlTobeOpened.contains(AuthDeepLink.appToAppLogin.fragment) ||
            webUrlTobeOpened.contains(AuthDeepLink.verifyAuthPayload.fragment)) {
          final Uri uri = Uri.parse(webUrlTobeOpened);
          final String data = uri.queryParameters["authPayload"] ?? "";
          handleProductListDeeplink(data, context, url);
        } else if (webUrlTobeOpened.contains('https')) {
          if (!(url.endsWith("/app/") || url.endsWith("/app"))) {
            // If externalUrlConfig is provided, open URL inside Sharpsell
            if (externalUrlConfig != null) {
              if (isInitialRedirection) {
                RouterCommands.goToURL(
                  context: context,
                  url: webUrlTobeOpened,
                  widgetName: externalUrlConfig.widgetName,
                  id: externalUrlConfig.id.toString(),
                );
              } else {
                RouterCommands.pushToURL(
                  context: context,
                  url: webUrlTobeOpened,
                  widgetName: externalUrlConfig.widgetName,
                  id: externalUrlConfig.id.toString(),
                );
              }
            } else {
              // Default behavior: open URL externally
            ActionIntent.openUrl(context: context, url: webUrlTobeOpened);
          }
        }
        }
        return;
      }
    }

    if (path != null && path.isNotEmpty && path != "/") {
      Log.d("Sharpsell Deeplink Redirection Final PATH - $url");
      final LoginResponseData? loginResponse =
          SharpsellPreference().getLoginNewData();
      if (loginResponse != null &&
          context.mounted &&
          path != "/${AppRouter.home}") {
        if (isInitialRedirection) {
          RouterCommands.goToLocation(context: context, location: path);
        } else {
          Log.d("Sharpsell Deeplink PUSH TO LOCATION - $url");
          RouterCommands.pushToLocation(context: context, location: path);
        }
      }
    }
  }

  Future<void> handleProductListDeeplink(
      String data, BuildContext context, String url) async {
    if (await SharpsellApiService().isInternetConnected()) {
      SharpsellApiService().restClient.getDeepLinkList({
        "client_data": {"encrypted_user_data": data.replaceAll(" ", "+")}
      }).then((DeeplinkResponse deeplinkResponse) async {
        CircularLoader.hide();
        if (deeplinkResponse.data != null) {
          SharpsellPreference()
              .setDPEProductInfo(deeplinkResponse.data!.toJson());
          final LoginResponseData? loginResponseData =
              SharpsellPreference().getLoginNewData();
          if (loginResponseData != null) {
            loginResponseData.clientMetaData =
                deeplinkResponse.data?.clientData ?? {};
            SharpsellPreference().setLoginNewResponse(loginResponseData);
          }
          SharpsellPreference()
              .setClientDataJson(deeplinkResponse.data?.clientData ?? {});
          final String clientProduct =
              (deeplinkResponse.data?.clientData?["subProductName"] ?? "")
                  .toString();
          final String landingPage =
              (deeplinkResponse.data?.clientData?["landingPage"] ?? "")
                  .toString();
          Log.i('Sharpsell - Client Product - $clientProduct');
          // If the page id is not empty then run the code
          if (landingPage.isNotEmpty) {
            if (landingPage.toLowerCase() == "home" || true) {
              final RouteMatch lastMatch =
                  GoRouter.of(context).routerDelegate.currentConfiguration.last;
              final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
                  ? lastMatch.matches
                  : GoRouter.of(context).routerDelegate.currentConfiguration;
              final String location = matchList.uri.toString();

              if (!location.endsWith("/home")) {
                RouterCommands.goToHome(context);
              }
            } else {
              List<ProductFeatures> products = deeplinkResponse.data?.productFeaturesList
                      ?.where((element) => element.subProductName == clientProduct)
                      .toList() ??
                  [];

              print(jsonEncode(deeplinkResponse.data?.productFeaturesList));

              if (products.isNotEmpty) {
                RouterCommands.pushToDPEFeatureList(context: context, productId: products[0].name);
              } else {
                RouterCommands.pushToDPEProductList(context: context);
              }
            }
          } else if (deeplinkResponse.data!.redirectUrl != null &&
              deeplinkResponse.data!.redirectUrl!.isNotEmpty) {
            // Handle the redirect_url for max0life here
            if (!context.mounted) return;
            deepLinkRedirection(deeplinkResponse.data!.redirectUrl!, context);
          } else {
            if (!context.mounted) return;
            Log.i(
                'Sharpsell - The Deeplink re-direction URL is empty. So, navigating to Home screen');
            RouterCommands.goToHome(context);
          }
        } else {
          if (deeplinkResponse.errorData != null &&
              deeplinkResponse.errorData!.errors.isNotEmpty &&
              deeplinkResponse.errorData!.errors.first.error.isNotEmpty) {
            ToastNew.show(
                context: context,
                title: deeplinkResponse.errorData!.errors.first.error,
                type: ToastType.error);
          } else {
            ToastNew.show(
                context: context,
                title: deeplinkResponse.message ?? "",
                type: ToastType.error);
          }
        }
      }).catchError((error, stacktrace) {
        if (error is DioException) {
          if (error.response?.statusCode == 409) {
            Sharpsell().deepLinkPath = cleanseDeepLinkUrl(url);

            Log.i(
                'Sharpsell - REDIRECTION TO APPLOGIN ${Sharpsell().deepLinkPath}');
            RouterCommands.goToAppLogin(
              context: context,
              encryptedClientData: data ?? "",
            );
            return;
          } else if (error.response?.statusCode == 504) {
            ToastNew.show(
                context: context,
                title: "Server timed out. Please try again after sometime.",
                type: ToastType.error);
            return;
          } else if (error.response?.statusCode == 500) {
            return;
          }
        }
        CircularLoader.hide();
        Log.e(
            'Sharpsell - Failed to get the conv roleplay details. Error - $error');
        ToastNew.show(
            context: context,
            title: "Something went wrong. Please try again!.",
            type: ToastType.error);
        return null;
      });
    } else {
      ToastNew.show(
          context: context,
          title: "Please check internet connection and retry",
          type: ToastType.error);
    }
  }

  /// This method will handle the redirection if it is an external plugin
  /// If the method returns null that means we should not execute any further code for redirection
  String? externalPluginRedirection(BuildContext context, String url, bool isInitialRedirection,
      {bool isYoutubeRedirection = false}) {
    String replacedUrl = url.replaceAll("sharpsell://", "https://");
    replacedUrl = replacedUrl.replaceAll(
        '${context.preferences.getConfig()!.baseUrl}/app/#/externalplugin/', '');
    replacedUrl = replacedUrl.replaceAll('externalplugin/', '');
    final List<String> urlList = replacedUrl.split("?");

    final String pluginName = url.contains('?') ? urlList[0] : replacedUrl;
    ActivePlugin? currentPlugin;

    try {
      currentPlugin = context.preferences
          .getLoginNewData()
          ?.activePlugins
          .where((element) => element?.name == pluginName)
          .first;
    } catch (e) {
      Log.i("Plugin is invalid or List is empty.");
    }
    if (isYoutubeRedirection &&
        currentPlugin != null &&
        currentPlugin.appLink != null &&
        currentPlugin.appLinkId != null &&
        currentPlugin.isEnabled &&
        (currentPlugin.appLink?.webUrl ?? '').toLowerCase().contains('youtube.com') &&
        (currentPlugin.appLink?.nativeUrl ?? '').toLowerCase().contains('youtube.com')) {
          showDialog(
        context: context,
        useRootNavigator: false,
        builder: (_) => OrientationBuilder(
          builder: (context, _) {
            return FullScreenPopup(
              videoUrl: UniversalPlatform.isWeb
                ? currentPlugin?.appLink?.webUrl ?? ''
                : currentPlugin?.appLink?.nativeUrl ?? '',
              heading: '',
              isVideoPopup: true,
              shouldAllowVideoRotation: true,
            );
          },
        ),
      );
    } else {
      if (currentPlugin != null &&
          currentPlugin.appLink != null &&
          currentPlugin.appLinkId != null &&
          currentPlugin.isEnabled) {
        if (UniversalPlatform.isWeb) {
          final String webUrl = checkAndReplaceQueryParams(url, currentPlugin.appLink!.webUrl);

          if (currentPlugin.appLink!.isWebOpenInternal) {
            RouterCommands.pushToURL(
              context: context,
              url: webUrl,
              widgetName: currentPlugin.appLink?.displayName ?? "",
              id: currentPlugin.appLinkId.toString(),
              appLinks: currentPlugin.appLink,
            );
            return null;
          } else {
            url = webUrl;
          }
        } else if (!UniversalPlatform.isWeb) {
          final String nativeUrl =
              checkAndReplaceQueryParams(url, currentPlugin.appLink!.nativeUrl);
          if (currentPlugin.appLink!.isNativeOpenInternal) {
            if (nativeUrl.isNotEmpty && nativeUrl.contains('sdk/')) {
              String? sdkPath;
              final List<String> pathList = nativeUrl.toString().split("app/#");
              if (pathList.isNotEmpty && pathList.length > 1) {
                sdkPath = pathList[1];
              } else if (pathList.length == 1) {
                sdkPath = pathList[0];
              }
              if (sdkPath != null && sdkPath.isNotEmpty) {
                Sharpsell.redirect?.call(sdkPath);
              }
            } else {
              if (isInitialRedirection) {
                Log.i("Sharpsell - Opening URL using goToURL");
                // Opening via goNamed to avoid back button redirection issue
                RouterCommands.goToURL(
                  context: context,
                  url: nativeUrl,
                  widgetName: currentPlugin.appLink?.displayName ?? "",
                  id: currentPlugin.appLinkId.toString(),
                  appLinks: currentPlugin.appLink,
                );
              } else {
                Log.i("Sharpsell - Opening URL using pushToURL");
                RouterCommands.pushToURL(
                  context: context,
                  url: nativeUrl,
                  widgetName: currentPlugin.appLink?.displayName ?? "",
                  id: currentPlugin.appLinkId.toString(),
                  appLinks: currentPlugin.appLink,
                );
              }
            }
            return null;
          } else {
            url = nativeUrl;
          }
        }
      } else {
        Toast.show(
            context: context,
            text:
                "Plugin data is not available. Please sync. If the issue persists, contact the admin");
        return null;
      }
    }
    return url;
  }

  /// Routes that can skip sync and redirect directly.
  /// These routes are NOT dependent on local DB sync operations.
  /// They use SharedPreferences, API calls, or network requests only.
  List<String> redirectionWithoutSyncRoutes = [
    // === POTD (Product of the Day) ===
    // Data Source: API-based
    AppRouter.potd,

    // === Profile Routes ===
    // Data Source: SharedPreferences + API (SharpsellApiService().restClient.userPatch())
    AppRouter.profile,
    AppRouter.profileDetails,
    AppRouter.dvcProfileDetails,

    // === Digital Visiting Card ===
    // Data Source: API-based
    AppRouter.dvc,

    // === Timer Challenge ===
    // Data Source: Has own sync mechanism (syncChallenges: false in app_router.dart)
    AppRouter.tcHome,

    // === Insights Creator Routes ===
    // Data Source: API-based (Insights API endpoints)
    AppRouter.insightsHome,
    AppRouter.insightsCreateCategory,
    AppRouter.insightLandingScreen,
    AppRouter.recordInsight,
    AppRouter.playBackInsight,
    AppRouter.uploadInsight,
    AppRouter.myInsightsList,
    AppRouter.creatorInsightDetail,

    // === Insights Approver Routes ===
    // Data Source: API-based
    AppRouter.approvalInsightsList,
    AppRouter.approvalInsightsDetail,

    // === Insights Viewer Routes ===
    // Data Source: API-based
    AppRouter.insightsViewer,
    AppRouter.insightsDetail,

    // === Pitchwiz (Conversational Roleplay) Routes ===
    // Data Source: API-based (Real-time) - PitchwizApiService().pitchwizClient (sharpsell_pitchwiz)
    AppRouter.pitchwizList,
    AppRouter.pitchwizDetails,
    AppRouter.pitchwizChat,
    AppRouter.pitchwizChatHistory,

    // === Reviewer Dashboard Routes ===
    // Data Source: API-based - PitchwizApiService().restClient (sharpsell_pitchwiz)
    AppRouter.rdListScreen,
    AppRouter.rdMappedUsersMappingList,
    AppRouter.rdRoleplayMappingsList,
    AppRouter.rdReviewUser,

    // === Product Bundle Routes ===
    // Listing + nested product details (`/productBundle/:id/productDetails/...`)
    AppRouter.productBundle,
    AppRouter.productDetails,

    // === MF Sales Bundle Routes ===
    // Data Source: API-based - SharpsellApiService().restClient.getFundDetails()
    AppRouter.mfSalesBundle,
    AppRouter.mfProductDetails,

    // === BI Automation Routes ===
    // Data Source: Network/API-based - Downloads Excel from network
    AppRouter.biPlanList,
    AppRouter.biPlan,

    // === Manager Dashboard ===
    // Data Source: API-based
    AppRouter.managerDashboard,

    // === Co-Pilot (Voice Bot) ===
    // Data Source: API-based (Real-time) - CopilotApiService().restClient.getCoPilot() (sharpsell_copilot module)
    AppRouter.coPilot,

    // === Web View ===
    // Data Source: Network-based - Loads external URLs
    AppRouter.webView,

    // === PDF Viewer ===
    // Data Source: Network-based - Loads PDF URLs
    AppRouter.pdfViewer,

    // NOTE: The following route was REMOVED (legacy code with no GoRoute):
    // AppRouter.rcHome - Video Roleplay Home (DEPRECATED - no route exists)
  ];

  Future<bool> checkForRedirectionWithoutSync(BuildContext context) async {
    final String? url = Sharpsell().deepLinkPath;
    if (url != null && url.isNotEmpty) {
      final canRedirectWithoutSync =
          redirectionWithoutSyncRoutes.any((route) => url.contains('/$route')) ||
          (url.contains(externalPlugin) && checkForCurrentPlugin(context, url)) ||
          url.contains(AuthDeepLink.verifyAuthPayload.fragment);
      if (canRedirectWithoutSync) {
        return true;
      } else {
        Toast.show(context: context, text: 'Please wait, redirecting after sync...');
        return false;
      }
    }
    return false;
  }

  bool checkForCurrentPlugin(
    BuildContext context,
    String url,
  ) {
    String replacedUrl = url.replaceAll("sharpsell://", "https://");
    replacedUrl = replacedUrl.replaceAll(
        '${context.preferences.getConfig()!.baseUrl}/app/#/externalplugin/', '');
    final List<String> urlList = replacedUrl.split("?");
    final String pluginName = url.contains('?') ? urlList[0] : replacedUrl;
    ActivePlugin? currentPlugin;
    try {
      currentPlugin = context.preferences
          .getLoginNewData()
          ?.activePlugins
          .where((element) => element?.name == pluginName)
          .first;
    } catch (e) {
      Log.i("Plugin is invalid or List is empty.");
    }
    return currentPlugin != null;
  }

  /// True when [url] is an auth-flow link (SSO/OAuth/magic link), not a post-login feature deeplink.
  static bool isAuthDeepLinkPath(String url) {
    final cleaned = cleanseDeepLinkUrl(url);
    if (cleaned.isEmpty) return false;
    return cleaned.contains('/processSso') ||
        cleaned.contains('/oauth/callback') ||
        AuthDeepLink.urlLooksLikeAuth(cleaned);
  }

  /// Sets [Sharpsell.deepLinkPath] in memory for a post-login feature destination.
  /// Auth URLs are ignored. Prefs are written only via [persistDeepLinkForGoogleOAuth].
  static void stashPostLoginDeepLink(String url) {
    final cleaned = cleanseDeepLinkUrl(url);
    if (cleaned.isEmpty || isAuthDeepLinkPath(cleaned)) {
      return;
    }
    Sharpsell().deepLinkPath = cleaned;
  }

  /// Prefs write before Google OAuth leaves the app ([OtpViewModel.signInWithGoogle]).
  static Future<void> persistDeepLinkForGoogleOAuth() async {
    final pending = Sharpsell().deepLinkPath;
    if (pending == null || pending.isEmpty || isAuthDeepLinkPath(pending)) {
      return;
    }
    await SharpsellPreference().setPendingPostLoginDeepLink(
      url: pending,
      companyCode: SharpsellPreference().getCompanyCode(),
    );
  }

  /// One-shot prefs → memory handoff for [HomeScreenShell]. Always clears prefs.
  static void takePendingDeepLinkFromPrefs() {
    final pref = SharpsellPreference();
    final stored = pref.getPendingPostLoginDeepLink();
    if (stored == null || stored.isEmpty) {
      return;
    }

    final companyCode = pref.getCompanyCode();
    final storedCompany = pref.getPendingPostLoginDeepLinkCompanyCode();
    final companyMismatch = storedCompany.isNotEmpty &&
        companyCode.isNotEmpty &&
        storedCompany != companyCode;

    if (!isAuthDeepLinkPath(stored) &&
        !companyMismatch &&
        (Sharpsell().deepLinkPath ?? '').isEmpty) {
      Sharpsell().deepLinkPath = stored;
    }
    unawaited(pref.clearPendingPostLoginDeepLink());
  }

  /// Clears [Sharpsell.deepLinkPath] when it holds a stale auth URL.
  static void clearAuthDeepLinkPathIfNeeded() {
    final path = Sharpsell().deepLinkPath;
    if (path == null || path.isEmpty) return;
    if (isAuthDeepLinkPath(path)) {
      Sharpsell().deepLinkPath = null;
    }
  }
  /// Clears in-memory deeplink and any leftover OAuth prefs (e.g. on logout).
  static void clearDeepLinkPath() {
    Sharpsell().deepLinkPath = null;
    _handledLoginOauthCallbackUrl = null;
    unawaited(SharpsellPreference().clearPendingPostLoginDeepLink());
  }

  /// Reads `deeplink_url` via split so nested `?a=1&b=2` is not truncated by
  /// [Uri.queryParameters] when the value is not fully URL-encoded.
  static String? extractDeeplinkUrlParam(String url) {
    if (!url.contains('deeplink_url=')) return null;
    final parts = url.split('deeplink_url=');
    if (parts.length <= 1) return null;
    final value = Uri.decodeFull(parts.sublist(1).join('deeplink_url=')).trim();
    return value.isEmpty ? null : value;
  }

  static String cleanseDeepLinkUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return '';
    final lower = trimmed.toLowerCase();
    // `package:` / `schema:` deep links are not valid generic URIs for [Uri.parse] +
    // reconstruction (e.g. `package:com.whatsapp` becomes `package:///com.whatsapp#`).
    if (lower.startsWith('package:') || lower.startsWith('schema:')) {
      return trimmed;
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return trimmed;
    }

    const trackingParams = {
      'fbclid', 'gclid', 'gbraid',
      'wbraid', 'utm_source', 'utm_medium',
      'utm_campaign', 'utm_term', 'utm_content',
    };

    final cleanedParams = Map<String, String>.from(uri.queryParameters)
      ..removeWhere((key, _) => trackingParams.contains(key));

    if (cleanedParams.length == uri.queryParameters.length) {
      return trimmed;
    }

    return Uri(
      scheme: uri.scheme,
      userInfo: uri.userInfo,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
      queryParameters: cleanedParams.isEmpty ? null : cleanedParams,
      fragment: uri.fragment.isEmpty ? null : uri.fragment,
    ).toString();
  }

  Future<void> checkDeepLinkAndRedirect(BuildContext context,
      {bool isInitialRedirection = false}) async {
    if (!UniversalPlatform.isWeb) {
      if (uriLinkSub == null) {
        uriLinkSub = DeepLinking.appLinks.uriLinkStream.listen((url) async {
          deepLinkRedirection(cleanseDeepLinkUrl(url.toString()), context);
        });
      }
    }
    String? url = Sharpsell().deepLinkPath;
    if (UniversalPlatform.isWeb && (url == null || url.isEmpty)) {
      final String baseUrl = Uri.base.toString();
      if (!isAuthDeepLinkPath(baseUrl)) {
        stashPostLoginDeepLink(baseUrl);
        url = Sharpsell().deepLinkPath;
      }
    }
    Log.i("Sharpsell - Deeplink URL - $url");
    await Future.delayed(Duration(milliseconds: 500));
    if (url != null && url.isNotEmpty) {
      deepLinkRedirection(cleanseDeepLinkUrl(url), context, isInitialRedirection: isInitialRedirection);
    }

  }

  String checkAndReplaceQueryParams(String externalUrl, String apiUrl) {
    final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
    if (apiUrl.contains("{user_id}") && loginResponse != null) {
      apiUrl = apiUrl.replaceAll("{user_id}", "user_id=${loginResponse.user.id}");
    }
    if (externalUrl.contains('?')) {
      List<String> pathList = externalUrl.split("?");
      if (pathList.isNotEmpty && pathList.length > 1) {
        if (apiUrl.contains('?')) {
          return '$apiUrl&${pathList[1]}';
        } else {
          return '$apiUrl?${pathList[1]}';
        }
      }
    }
    return apiUrl;
  }
//endregion Function Declarations
}
