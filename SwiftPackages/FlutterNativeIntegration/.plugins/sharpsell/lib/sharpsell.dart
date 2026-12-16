import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/notifications/upload_fcm_token.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_login.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/refresh_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

class Sharpsell {
  static final Sharpsell _singleton = Sharpsell._internal();
  bool _isInit = false;
  bool _isFirebaseAdded = true;
  late SharpsellPreference _smartsellPref;
  final String sdkVersion = "2.8.0";
  String? deepLinkPath;
  String baseUrl = "";

  /// Called when the user leaves SharpSell, or opens a route the host app owns.
  ///
  /// See [initialize] for the path values and an example.
  static Function(String)? redirect;

  factory Sharpsell() {
    return _singleton;
  }

  List<NavigatorObserver> _navigationObservers = [];

  List<NavigatorObserver> get navigationObservers => _navigationObservers;

  String getBaseHostUrl() {
    const baseHostUrl = String.fromEnvironment('baseUrl');
    String baseUrl = baseHostUrl.trim();
    if (baseUrl.isEmpty) {
      baseUrl = SharpsellPreference().getConfig()?.baseUrl ?? "enparadigmtech.com";
    }
    if (baseUrl.removeWhitespace().isNotEmpty) {
      final Uri uri = Uri.parse(baseUrl);
      if (uri.hasAuthority && uri.authority.split('.').length > 1) {
        // Return only the parent domain (last two parts of the authority)
        final List<String> parts = uri.authority.split('.');
        return '${parts[parts.length - 2]}.${parts[parts.length - 1]}';
      } else {
        return uri.host;
      }
    } else {
      return "enparadigmtech.com";
    }
  }

  bool getTrackContentEnabled() {
    return const bool.fromEnvironment('isTrackContentEnabled');
  }

  Sharpsell._internal();

  void enableLogsInProductionSdk({required bool shouldEnable}) {
    Log.enableLogsInProductionSdk(shouldEnable: shouldEnable);
  }

  /// Starts SharpSell. [sdkFunction] is called when the user leaves SharpSell
  /// or opens a route the host app owns.
  ///
  /// SharpSell calls [sdkFunction] with:
  /// * `"back"` when the user leaves the SDK and the host should return to
  ///   its current screen.
  /// * `"logout"` after the SharpSell session is cleared, including when the
  ///   session-expired dialog is confirmed. The host should show its login
  ///   screen.
  /// * `sdk/` routes, such as `sdk/policy-details`, forwarded as-is.
  ///
  /// When [sdkFunction] is set, the host owns navigation. When it is omitted,
  /// SharpSell closes itself on `"back"` and `"logout"`.
  ///
  /// ```dart
  /// await Sharpsell().initialize(
  ///   initData: initData,
  ///   isFromSDK: true,
  ///   sdkFunction: (String path) {
  ///     if (path == 'back') {
  ///       openHostHome();
  ///     }
  ///   },
  /// );
  /// ```
  ///
  /// The callback runs on the platform thread. Do not block inside it.
  Future<void> initialize({
    required String initData,
    required bool isFromSDK,
    List<NavigatorObserver>? navigationObservers,
    Function(String)? sdkFunction,
  }) async {
    if (navigationObservers != null) {
      _navigationObservers = List.of(navigationObservers);
    }
    redirect = sdkFunction;
    await _init(isFromSDK: isFromSDK, initData: initData);
    await _configure(initData: initData);
  }

  Future<Widget> open({String? route, String? arg}) async {
    await _init();
    _checkIfConfigPresent();

    if (deepLinkPath == null || deepLinkPath == "") {
      if ((route ?? "").toLowerCase().startsWith("https")) {
        DeepLinking.stashPostLoginDeepLink(route!);
      }
    }
    Log.i("Sharpsell - Deep link path $deepLinkPath");
    return SmartsellApp(route: route, arg: arg);
  }

  Future<void> clearData() async {
    await Logout.clearData();
  }

  Future<String?> generateNewAccessToken() async {
    final SharpsellPreference preference = SharpsellPreference();
    final String? refreshToken = preference.getRefreshToken();
    RefreshApiResponse? refreshTokenApiResponse;
    await SharpsellApiService()
        .restClient
        .refreshToken({"refresh_token": refreshToken}).then((apiResponse) async {
      refreshTokenApiResponse = apiResponse;
    }).onError((error, stackTrace) async {
      Log.i("Sharpsell - Refresh token api failed");
      Log.e("Error - $error and $stackTrace");
    });
    Log.d("Sharpsell - Access token updated");
    if (refreshTokenApiResponse == null) {
      return null;
    }
    preference.setRefreshToken(refreshTokenApiResponse!.data.refreshToken);
    preference.setAccessToken(refreshTokenApiResponse!.data.accessToken);
    // Update access and refresh token on login stored preference
    final LoginResponseData? loginResponseData = SharpsellPreference().getLoginNewData();
    if (loginResponseData != null) {
      SharpsellPreference().setLoginNewResponse(
        LoginResponseData(
            accessToken: refreshTokenApiResponse!.data.accessToken,
            homeScreenLayout: loginResponseData.homeScreenLayout,
            refreshToken: refreshTokenApiResponse!.data.refreshToken,
            metaRules: loginResponseData.metaRules,
            user: loginResponseData.user,
            activePlugins: loginResponseData.activePlugins),
      );
    }
    Log.i("Sharpsell - Refresh api status - Cleaning apis in queue ");
    return refreshTokenApiResponse!.data.accessToken;
  }

  Future<String> getMoEngageCompanyId() async {
    if (UniversalPlatform.isAndroid) {
      return SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageAndroidAppid ??
          "";
    } else if (UniversalPlatform.isIOS) {
      return SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageIosAppid ?? "";
    } else {
      return SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageWebAppid ?? "";
    }
  }

  Future<void> showNotification(String notificationJson) async {
    // calling init because showNotification can be called even if app is killed
    await _init();
    await SharpsellMoEngageNotification().showNotification(notificationJson);
  }

  Future<void> updateFcmToken(String fcmToken) async {
    UploadFcmTokenAndDeviceDetails.upload(fcmToken: fcmToken);
  }

  Future<bool> isSharpsellNotification(String notificationJson) async {
    // calling init because isSharpsellNotification can be called even if app is killed
    await _init();
    if (await SharpsellMoEngageNotification().showNotification(notificationJson)) {
      return false;
    }
    return false;
  }

  Future<void> _init({bool isFromSDK = false, String initData = ""}) async {
    // initialize singleton objects
    if (!_isInit) {
      if (!UniversalPlatform.isWeb) {
        if (initData.isNotEmpty) {
          final Map<String, dynamic> sharpsellInitialiseData =
              jsonDecode(initData) as Map<String, dynamic>;
          if (sharpsellInitialiseData.containsKey("add_firebase")) {
            _isFirebaseAdded = sharpsellInitialiseData['add_firebase'] as bool;
          }
        }
        if (_isFirebaseAdded) await Firebase.initializeApp();
      }

      _smartsellPref = SharpsellPreference();
      await _smartsellPref.init();
      // Initialize all modules if there are any initializations to be done
      await ModuleRegistry.initializeAll();
      _isInit = true;
    }
    if (isFromSDK) {
      Log.i("Sharpsell - Initializing from SDK");
      _smartsellPref.setIsSdkLogin(isSdk: true);
    }
  }

  Future<void> _configure({required String initData}) async {
    try {
      final Map<String, dynamic> sharpsellInitialiseData =
          jsonDecode(initData) as Map<String, dynamic>;
      SentryService().setPushErrorDetails(
        isEnabled: sharpsellInitialiseData['push_error_details'] == true,
      );
      final Config? config = _smartsellPref.getConfig();
      if (Config.isSdk) {
        Log.i("Sharpsell - Loading SDK flow");
        if (sharpsellInitialiseData.containsKey('company_code') &&
            sharpsellInitialiseData.containsKey('sharpsell_api_key') &&
            sharpsellInitialiseData.containsKey('user_unique_id')) {
          final String companyCode = sharpsellInitialiseData['company_code'].toString();
          final String baseUrl = getBaseUrlFrom(
              companyCode: companyCode, baseUrl: sharpsellInitialiseData['base_url'] as String?);
          final Map<String, dynamic> companyInitData = {
            'base_url': baseUrl,
            'user_unique_id': sharpsellInitialiseData['user_unique_id'],
            'sharpsell_api_key': sharpsellInitialiseData['sharpsell_api_key'],
            'fcm_token': sharpsellInitialiseData['fcm_token'] ?? "",
            'add_firebase': (sharpsellInitialiseData['add_firebase'] ?? false) as bool,
            'poster_url': config != null ? config.posterUrl : "",
          };
          //_smartsellPref.setUserGroupId(userCompanyDetails['user_group_id'].toString());
          // _smartsellPref.setCompanyCode(_oneInitialise.companyCode);
          await configInitData(companyInitData);
          SdkLogin().start(initData);
        } else {
          Log.e(
            "Sharpsell - Invalid initialisation data. company_code, sharpsell_api_key and user_unique_id are mandatory fields",
            "Data Provided - $initData",
          );
          throw Exception(
              "Invalid initialisation data. company_code, sharpsell_api_key and user_unique_id are mandatory fields");
        }
      } else {
        Log.i("Sharpsell - Loading app flow");
        // Standalone and One APK configuration
        if (sharpsellInitialiseData.containsKey('company_code')) {
          final String baseUrl = getBaseUrlFrom(
            companyCode: sharpsellInitialiseData['company_code'].toString(),
            baseUrl: sharpsellInitialiseData['base_url']?.toString(),
          );
          final Map<String, dynamic> companyInitData = {
            'base_url': baseUrl,
            'user_unique_id': '',
            'sharpsell_api_key': '',
            'fcm_token': sharpsellInitialiseData['fcm_token'] ?? "",
            'poster_url': config != null ? config.posterUrl : "",
          };
          await configInitData(companyInitData);
          if (const String.fromEnvironment('isStandardApp') != "true") {
            _smartsellPref.setCompanyName(const String.fromEnvironment('company'));
          }
        } else {
          Log.e(
            "Sharpsell - Company Code not available",
            "Data Provided - $initData",
          );
          throw Exception("Company Code not available");
        }
      }
    } on Exception catch (e) {
      Log.e("Sharpsell - Error in sharpsell configure", e);
      // The SDK host is waiting on this call. App startup logs and continues.
      if (Config.isSdk) rethrow;
    }
  }

  Future<void> configInitData(Map<String, dynamic> initData) async {
    final Config? oldConfig = _smartsellPref.getConfig();
    final Config newConfig = _convertInitDataToConfig(initData: initData);
    if (!newConfig.isEqualTo(oldConfig)) {
      if (_smartsellPref.getLoginNewData() != null) {
        /*If new config is different then old config and user is already logged in,
        * then the old data is removed.
        * */
        Log.i("Sharpsell - Clearing App data");
        await Logout.clearData();
      }
      Log.i("Sharpsell - App config data updated");
      _smartsellPref.setConfig(newConfig);
    }
  }

  Config _convertInitDataToConfig({required Map<String, dynamic> initData}) {
    final Config config = Config.fromJson(initData);

    _checkBaseUrl(config);

    if (Config.isSdk) {
      _checkSdkMandatoryFields(config);
    }

    return config;
  }

  void _checkIfConfigPresent() {
    if (_smartsellPref.getConfig() == null) {
      throw Exception("SDK has not been initialized");
    }
  }
}

String getBaseUrlFrom({required String companyCode, String? baseUrl}) {
  if (baseUrl != null && baseUrl.isNotEmpty) {
    return baseUrl;
  }
  return "https://$companyCode.enparadigmtech.com";
}

void _checkBaseUrl(Config config) {
  final String baseUrl = config.baseUrl;
  if (baseUrl.isEmpty || !baseUrl.startsWith('http')) {
    throw FormatException("Base url not valid");
  }
  if (baseUrl.endsWith('/')) {
    throw FormatException("Base url should not end with '/'");
  }
  if (baseUrl != baseUrl.toLowerCase()) {
    throw FormatException("Base url should not contain capital letters");
  }
}

void _checkSdkMandatoryFields(Config config) {
  if (config.sharpsellAPIKey.isEmpty) {
    throw Exception("Sharpsell API Key is empty");
  }
  if (config.userUniqueId.isEmpty) {
    throw Exception("User Unique id is empty");
  }
  // if (config.fcmToken.isEmpty) {
  //   throw Exception("Fcm Token is empty");
  // }
}
