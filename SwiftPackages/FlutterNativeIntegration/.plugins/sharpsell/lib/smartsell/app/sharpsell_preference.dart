import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class SharpsellPreference {
  // Prefix recommended for any new keys introduced going forward.
  static const String _keyPrefix = "SS_";

  /// Finished LMS coachmark tours. Survives logout until uninstall.
  static const String showcaseLmsCompletedPrefix = '${_keyPrefix}SHOWCASE_LMS_';
  static const String sharpsellSDKVersion = "SHARPSELL_SDK_VERSION";
  static const String signatureData = "SHARPSELL_SIGNATURE_DATA";
  static const String loginType = "APP_LOGIN_TYPE";
  static const String isSdkLogin = "IS_SDK_LOGIN";
  static const String dvcData = "SMARTSELL_DVC_DATA";
  static const String potdData = "SMARTSELL_POTD_DATA";
  static const String appDataResponse = "SMARTSELL_APP_DATA_RESPONSE";
  static const String metaContentVersion = "SMARTSELL_META_CONTENT_VERSION";
  static const String config = "SMARTSELL_CONFIG";
  static const String fcmToken = "SMARTSELL_FCM_TOKEN";
  static const String fcmTokenUploaded = "SMARTSELL_FCM_TOKEN_UPLOADED";
  static const String fcmTopicAppVersion = "SMARTSELL_FCM_TOPIC_APP_VERSION";
  static const String cameraProminentDisclosure = "SMARTSELL_CAMERA_DISCLOSURE";
  static const String showAppBarBackButton = "SHOW_APPBAR_BACK_BUTTON";
  static const String galleryProminentDisclosure =
      "SMARTSELL_GALLERY_DISCLOSURE";
  static const String fileProminentDisclosure = "SMARTSELL_FILE_DISCLOSURE";
  static const String contactProminentDisclosure =
      "SMARTSELL_CONTACT_DISCLOSURE";
  static const String microPhoneProminentDisclosure =
      "SMARTSELL_MICROPHONE_DISCLOSURE";
  static const String locationProminentDisclosure =
      "SMARTSELL_LOCATION_DISCLOSURE";
  // Launchpad preference keys moved to sharpsell_launchpad module
  // (LaunchpadPrefKeys + LaunchpadPreferenceExtension).
  static const String lpMetaContentVersion = "LP_META_CONTENT_VERSION";

  /// ISO-8601 UTC timestamps of last successful sync / version check per surface (OLTP analytics).
  static const String lastSuccessfulHomescreenSyncAt =
      "${_keyPrefix}LAST_SUCCESSFUL_HOMESCREEN_SYNC_AT";
  static const String lastSuccessfulEnablementSyncAt =
      "${_keyPrefix}LAST_SUCCESSFUL_ENABLEMENT_SYNC_AT";
  static const String lastSuccessfulLearningSyncAt =
      "${_keyPrefix}LAST_SUCCESSFUL_LEARNING_SYNC_AT";
  /// One-shot “bootstrap” gate for plugin bootstrap (learning vs enablement).
  /// (learning vs enablement). Set `true` when your flow considers first-time setup done.
  static const String pluginBootstrapLearningComplete =
      "${_keyPrefix}PLUGIN_BOOTSTRAP_LEARNING_COMPLETE";
  static const String pluginBootstrapEnablementComplete =
      "${_keyPrefix}PLUGIN_BOOTSTRAP_ENABLEMENT_COMPLETE";
  static const String lpAppConfig = "LP_APP_CONFIG";
  static const String lpLanguages = "LP_LANGUAGES";
  static const String lpCurrentLanguage = "LP_CURRENT_LANGUAGE";
  static const String lpUserData = "LP_USER_DATA";
  static const String lpToken = "LP_TOKEN";
  static const String lpWatchedVideoIds = "LP_WATCHED_VIDEO_IDS";
  static const String lpClickedWebLinkIds = "LP_CLICKED_WEB_LINK_IDS";
  static const String lpReadPdfIds = "LP_READ_PDF_IDS";
  static const String lpCertifiedCourseIds = "LP_CERTIFIED_COURSE_IDS";
  static const String companyName = "COMPANY_NAME";
  static const String companyCode = "COMPANY_CODE";
  static const String userGroupID = "APP_USER_GROUP_ID";
  static const String companyUniqueId = "COMPANY_UNIQUE_ID";
  static const String companyInfo = "APP_COMPANY_INFO";
  static const String bindingConfig = "BINDING_CONFIG";
  static const String commwizShareConfig =
      "${_keyPrefix}COMMWIZ_SHARE_CONFIG";
  static const String sharpsellAnalyticsDestinations =
      "SMARTSELL_ANALYTICS_DESTINATIONS";
  static const String notificationPermissionPopupShow =
      "NOTIFICATION_PERMISSION_POPUP_SHOW";
  static const String isScreenshotEnabled = "IS_SCREENSHOT_ENABLED";
  static const String loginNewResponse = "APP_LOGIN_NEW_RESPONSE";
  static const String userLoginTime = "USER_LOGIN_TIME";
  static const String accessToken = "ACCESS_TOKEN";
  static const String refreshToken = "REFRESH_TOKEN";
  static const String configs = "CONFIGS";
  static const String isDummyHome = "IS_DUMMY_HOME";
  static const String prospectCollectionConfig = "PROSPECT_COLLECTION_CONFIG";
  static const String clientData = "CLIENT_DATA";
  static const String isFirstInstall = "IS_FIRST_INSTALL";
  static const String learningScreenBreakpoint = "SCREEN_BREAKPOINT";
  static const String posterMeta = "POSTER_META";

  /// Cached app links from banners + highlights APIs (JSON array of [AppLinkResponse]).
  /// Cleared on logout via [clear] / [clearSharpsellOnly] (SS_ prefix).
  static const String cachedBannerHighlightAppLinks =
      "${_keyPrefix}CACHED_BANNER_HIGHLIGHT_APP_LINKS";

  /// Feature deeplink persisted only for Google OAuth process death; cleared on home take.
  static const String pendingPostLoginDeepLink =
      "${_keyPrefix}PENDING_POST_LOGIN_DEEPLINK";
  static const String pendingPostLoginDeepLinkCompany =
      "${_keyPrefix}PENDING_POST_LOGIN_DEEPLINK_COMPANY";

  // Pitchwiz upload state tracking keys
  static const String pitchwizUploadStateMap = "PITCHWIZ_UPLOAD_STATE_MAP";
  static const String pitchwizUploadTimestampMap = "PITCHWIZ_UPLOAD_TIMESTAMP_MAP";

  static const String potdFlag = "POTD_FLAG";

  static const String potdOpenDate = "POTD_OPEN_DATE";
  static const String potdLanguageId = "POTD_LANGUAGE_ID";
  static const String potdCurrentLanguage = "POTD_CURRENT_LANGUAGE";

  static const String dpeProductInfo = "DPE_PRODUCT_INFO";

  /// Used for wrapper application's data cleanup after update.
  /// Clears the app data in wrapper application using this key.
  /// Since the shared_prefernces for wrapper and core service are same, it has been added here.
  /// This key is not being used in core service applications.
  // Currently being used in ABSLI wrapper app.
  static const String isFirstWrapperInstall = "IS_FIRST_WRAPPER_INSTALL";

  static final SharpsellPreference _singleton = SharpsellPreference._internal();
  late SharedPreferences _smartsellPref;

  // ValueNotifier to notify listeners when company info is updated
  static final ValueNotifier<CompanyInfo?> companyInfoNotifier =
      ValueNotifier<CompanyInfo?>(null);

  factory SharpsellPreference() {
    return _singleton;
  }

  SharpsellPreference._internal();

  Future<bool> init() async {
    _smartsellPref = await SharedPreferences.getInstance();
    companyInfoNotifier.value = getCompanyInfo();
    return true;
  }

  // ── Low-level accessors for module extensions ──────────────────────
  // These allow extension methods defined in external module packages
  // to read/write SharedPreferences without exposing the raw instance.

  String? prefGetString(String key) => _smartsellPref.getString(key);

  Future<bool> prefSetString(String key, String value) =>
      _smartsellPref.setString(key, value);

  bool? prefGetBool(String key) => _smartsellPref.getBool(key);

  Future<bool> prefSetBool(String key, bool value) =>
      _smartsellPref.setBool(key, value);

  int? prefGetInt(String key) => _smartsellPref.getInt(key);

  Future<bool> prefSetInt(String key, int value) =>
      _smartsellPref.setInt(key, value);

  Map<String, int> copyIntsWithPrefix(String prefix) {
    final Map<String, int> values = <String, int>{};
    for (final String key in _smartsellPref.getKeys()) {
      if (!key.startsWith(prefix)) continue;
      final int? value = prefGetInt(key);
      if (value != null) values[key] = value;
    }
    return values;
  }

  Future<void> restoreInts(Map<String, int> values) async {
    for (final MapEntry<String, int> entry in values.entries) {
      await prefSetInt(entry.key, entry.value);
    }
  }

  List<String>? prefGetStringList(String key) =>
      _smartsellPref.getStringList(key);

  Future<bool> prefSetStringList(String key, List<String> value) =>
      _smartsellPref.setStringList(key, value);

  Future<bool> prefRemove(String key) => _smartsellPref.remove(key);

  String? getPendingPostLoginDeepLink() =>
      prefGetString(pendingPostLoginDeepLink);

  String getPendingPostLoginDeepLinkCompanyCode() =>
      prefGetString(pendingPostLoginDeepLinkCompany) ?? '';

  Future<void> setPendingPostLoginDeepLink({
    required String url,
    String companyCode = '',
  }) async {
    await prefSetString(pendingPostLoginDeepLink, url);
    if (companyCode.isNotEmpty) {
      await prefSetString(pendingPostLoginDeepLinkCompany, companyCode);
    } else {
      await prefRemove(pendingPostLoginDeepLinkCompany);
    }
  }

  Future<void> clearPendingPostLoginDeepLink() async {
    await prefRemove(pendingPostLoginDeepLink);
    await prefRemove(pendingPostLoginDeepLinkCompany);
  }

  CompanyInfo? getCompanyInfo() {
    final String? companyInfoLocal = _smartsellPref.getString(companyInfo);
    return companyInfoLocal != null
        ? CompanyInfo.fromJson(
            jsonDecode(companyInfoLocal) as Map<String, dynamic>)
        : null;
  }

  String? getLoginIdentifier(String loginType) {
    return getCompanyInfo()?.appLogin.firstWhere((element) => element.loginType == loginType).loginIdentifier;
  }

  AppLogin? getLoginTypeDetails({String? loginType, String? loginIdentifier}) {
    final filteredLoginList = getCompanyInfo()?.appLogin.where((element) => (element.loginType == loginType || element.loginIdentifier == loginIdentifier) && element.isEnable).toList();
    return filteredLoginList!.isNotEmpty ? filteredLoginList.first : null;
  }

  void setCompanyInfo(CompanyInfo info) {
    _smartsellPref.setString(companyInfo, jsonEncode(info));
    // Notify listeners that company info has been updated
    companyInfoNotifier.value = info;
  }

  CommwizShareConfigData? getCommwizShareConfig() {
    final String? cached = _smartsellPref.getString(commwizShareConfig);
    if (cached == null) return null;
    try {
      return CommwizShareConfigData.fromJson(
        jsonDecode(cached) as Map<String, dynamic>,
      );
    } catch (e) {
      Log.e('Sharpsell - Failed to parse cached CommWiz share_config - $e');
      return null;
    }
  }

  void setCommwizShareConfig(CommwizShareConfigData info) {
    _smartsellPref.setString(commwizShareConfig, jsonEncode(info.toJson()));
  }

  LoginResponseData? getLoginNewData() {
    String? loginResponse = _smartsellPref.getString(loginNewResponse);

    if (loginResponse != null) {
      Map<String, dynamic> map =
          jsonDecode(loginResponse) as Map<String, dynamic>;

      if (map['home_screen_layout_v2'] == null) {
        map['home_screen_layout_v2'] = {};
        map['home_screen_layout_v2']['app_bar'] =
            map['home_screen_layout']['app_bar'];
      }
      loginResponse = jsonEncode(map);
    }
    return loginResponse != null
        ? LoginResponseData.fromJson(
            jsonDecode(loginResponse) as Map<String, dynamic>)
        : null;
  }

  /// Persists banner/highlight [AppLinkResponse] entries for cold start and [allAppLinks] merge.
  void setCachedBannerHighlightAppLinks(List<AppLinkResponse> links) {
    final Map<int, AppLinkResponse> byId = <int, AppLinkResponse>{};
    for (final AppLinkResponse link in links) {
      byId[link.appLinkId] = link;
    }
    final List<AppLinkResponse> unique = byId.values.toList();
    if (unique.isEmpty) {
      _smartsellPref.remove(cachedBannerHighlightAppLinks);
      return;
    }
    _smartsellPref.setString(
      cachedBannerHighlightAppLinks,
      jsonEncode(unique.map((e) => e.toJson()).toList()),
    );
  }

  List<AppLinkResponse> getCachedBannerHighlightAppLinks() {
    final String? raw = _smartsellPref.getString(cachedBannerHighlightAppLinks);
    if (raw == null || raw.isEmpty) {
      return <AppLinkResponse>[];
    }
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((dynamic e) =>
              AppLinkResponse.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return <AppLinkResponse>[];
    }
  }

  void setLoginNewResponse(LoginResponseData info,{bool setLoginTime = false}) {
    _smartsellPref.setString(loginNewResponse, jsonEncode(info));
    //Set accessToken and refresh token
    setAccessToken(info.accessToken);
    setRefreshToken(info.refreshToken);
    if(setLoginTime){
      _smartsellPref.setString(userLoginTime, DateTime.now().toIso8601String());
    }
  }

  DateTime? getUserLoginTime(){
    String? userLoginTimeString = _smartsellPref.getString(userLoginTime);
    if(userLoginTimeString == null) return null;
    return DateTime.parse(userLoginTimeString);
  }

  void setSharpsellAnalyticsDestinations(List<String> destinations) {
    destinations.add(SharpsellPreference().getConfig()!.baseUrl +
        RestClient.sharpsellAnalyticsTrack);
    _smartsellPref.setStringList(sharpsellAnalyticsDestinations, destinations);
  }

  List<String> getSharpsellAnalyticsDestinations() {
    return _smartsellPref.getStringList(sharpsellAnalyticsDestinations) ?? [];
  }

  UserSignature getSignature() {
    final String? data = _smartsellPref.getString(signatureData);
    if (data != null) {
      return UserSignature.fromString(data);
    } else {
      return UserSignature.empty();
    }
  }

  void setSignature(UserSignature data) {
    _smartsellPref.setString(signatureData, data.toString());
  }

  DvcResponse? getDvcData() {
    final String? data = _smartsellPref.getString(dvcData);
    if (data != null) {
      return DvcResponse.fromString(data);
    } else {
      return null;
    }
  }

  void setDvcData(DvcResponse data) {
    _smartsellPref.setString(dvcData, data.toString());
  }

  void setContentVersion(int version) {
    _smartsellPref.setInt(metaContentVersion, version);
  }

  int getContentVersion() {
    return _smartsellPref.getInt(metaContentVersion) ?? 0;
  }

  String? getLastSuccessfulHomescreenSyncIso() =>
      _smartsellPref.getString(lastSuccessfulHomescreenSyncAt);

  void setLastSuccessfulHomescreenSyncNow() {
    _smartsellPref.setString(
      lastSuccessfulHomescreenSyncAt,
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  String? getLastSuccessfulEnablementSyncIso() =>
      _smartsellPref.getString(lastSuccessfulEnablementSyncAt);

  void setLastSuccessfulEnablementSyncNow() {
    _smartsellPref.setString(
      lastSuccessfulEnablementSyncAt,
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  String? getLastSuccessfulLearningSyncIso() =>
      _smartsellPref.getString(lastSuccessfulLearningSyncAt);

  bool getPluginBootstrapLearningComplete() =>
      _smartsellPref.getBool(pluginBootstrapLearningComplete) ?? false;

  void setPluginBootstrapLearningComplete(bool value) {
    _smartsellPref.setBool(pluginBootstrapLearningComplete, value);
  }

  bool getPluginBootstrapEnablementComplete() =>
      _smartsellPref.getBool(pluginBootstrapEnablementComplete) ?? false;

  void setPluginBootstrapEnablementComplete(bool value) {
    _smartsellPref.setBool(pluginBootstrapEnablementComplete, value);
  }

  void setLastSuccessfulLearningSyncNow() {
    _smartsellPref.setString(
      lastSuccessfulLearningSyncAt,
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  void setSharpsellSDKVersion(String version) {
    _smartsellPref.setString(sharpsellSDKVersion, version);
  }

  bool isSharpsellSDKVersionUpdated() {
    final String? storedSharpsellSdkVersion =
        _smartsellPref.getString(sharpsellSDKVersion);
    Log.i("Sharpsell SDK version - $storedSharpsellSdkVersion");
    if (storedSharpsellSdkVersion != null &&
        storedSharpsellSdkVersion == Sharpsell().sdkVersion) {
      return false;
    }
    setSharpsellSDKVersion(Sharpsell().sdkVersion);
    return true;
  }

  void setPOTDData(PotdResponse value) {
    _smartsellPref.setString(potdData, value.toString());
  }

  PotdResponse? getPOTDData() {
    final String? data = _smartsellPref.getString(potdData);
    if (data != null) {
      return PotdResponse.fromString(data);
    } else {
      return null;
    }
  }

  void setAppDataResponse(AppDataResponse value) {
    _smartsellPref.setString(appDataResponse, value.toString());
  }

  AppDataResponse? getAppDataResponse() {
    final String? data = _smartsellPref.getString(appDataResponse);
    if (data != null) {
      return AppDataResponse.fromString(data);
    } else {
      return null;
    }
  }

  void setConfig(Config value) {
    _smartsellPref.setString(config, value.toString());
    SharpsellApiService().update(value.baseUrl);
  }

  Config? getConfig() {
    final String? data = _smartsellPref.getString(config);
    if (data != null) {
      return Config.fromString(data);
    } else {
      return null;
    }
  }

  String? getFcmToken() {
    return _smartsellPref.getString(fcmToken);
  }

  void setFcmToken(String newToken) {
    final String? oldToken = getFcmToken();
    if (oldToken != newToken) {
      _smartsellPref.setString(fcmToken, newToken);
      setFcmTokenUploaded(isFcmTokenUploaded: false);
    }
  }

  bool isFcmTokenUploaded() {
    return _smartsellPref.getBool(fcmTokenUploaded) ?? false;
  }

  void setFcmTokenUploaded({required bool isFcmTokenUploaded}) {
    _smartsellPref.setBool(fcmTokenUploaded, isFcmTokenUploaded);
  }

  void setFcmTopicAppVersion(String val) {
    _smartsellPref.setString(fcmTopicAppVersion, val);
  }

  String getFcmTopicAppVersion() {
    return _smartsellPref.getString(fcmTopicAppVersion) ?? "0";
  }

  // Launchpad pref getters/setters moved to LaunchpadPreferenceExtension
  // in sharpsell_launchpad module.

  void setCameraDisclosureShown(bool value) {
    _smartsellPref.setBool(cameraProminentDisclosure, value);
  }

  bool get isCameraDisclosureShown =>
      _smartsellPref.getBool(cameraProminentDisclosure) ?? false;

  void setShowAppBarBackButton(bool value) {
    _smartsellPref.setBool(showAppBarBackButton, value);
  }

  bool get shouldShowAppBarBackButton =>
      _smartsellPref.getBool(showAppBarBackButton) ?? true;

  void setDontShowNotificationPermission(bool value) {
    _smartsellPref.setBool(notificationPermissionPopupShow, value);
  }

  bool get isDontShowNotificationPermission =>
      _smartsellPref.getBool(notificationPermissionPopupShow) ?? false;

  void setContactDisclosureShown(bool value) {
    _smartsellPref.setBool(contactProminentDisclosure, value);
  }

  bool get isContactDisclosureShown =>
      _smartsellPref.getBool(contactProminentDisclosure) ?? false;

  void setMicrophoneDisclosureShown(bool value) {
    _smartsellPref.setBool(microPhoneProminentDisclosure, value);
  }

  bool get isMicrophoneDisclosureShown =>
      _smartsellPref.getBool(microPhoneProminentDisclosure) ?? false;

  void setGalleryDisclosureShown(bool value) {
    _smartsellPref.setBool(galleryProminentDisclosure, value);
  }

  bool get isGalleryDisclosureShown =>
      _smartsellPref.getBool(galleryProminentDisclosure) ?? false;

  void setFileDisclosureShown(bool value) {
    _smartsellPref.setBool(fileProminentDisclosure, value);
  }

  bool get isFileDisclosureShown =>
      _smartsellPref.getBool(fileProminentDisclosure) ?? false;

  void setLocationDisclosureShown(bool value) {
    _smartsellPref.setBool(locationProminentDisclosure, value);
  }

  bool get isLocationDisclosureShown =>
      _smartsellPref.getBool(locationProminentDisclosure) ?? false;

  Future<bool> clear() async {
    return _smartsellPref.clear();
  }

  /// Clears only Sharpsell-owned keys from shared preferences without affecting
  /// the host application's preferences.
  ///
  /// This method intentionally preserves a few values that are re-used
  /// immediately after logout (mirrors current logout flow):
  /// - Config
  /// - Disclosure flags (camera/gallery/file/microphone)
  /// - Screenshot enabled flag
  /// - POTD flags and language
  /// - Company code
  /// - SDK login flag
  /// - Wrapper install flag
  /// - LMS showcase completed flags ([showcaseLmsCompletedPrefix])
  Future<void> clearSharpsellOnly() async {
    final Set<String> allSharpsellKeys = {
      // SDK/App
      sharpsellSDKVersion,
      signatureData,
      loginType,
      isSdkLogin,
      userLoginTime,
      // DVC/POTD/App data/configs
      dvcData,
      potdData,
      appDataResponse,
      metaContentVersion,
      lastSuccessfulHomescreenSyncAt,
      lastSuccessfulEnablementSyncAt,
      lastSuccessfulLearningSyncAt,
      pluginBootstrapLearningComplete,
      pluginBootstrapEnablementComplete,
      config,
      configs,
      // FCM
      fcmToken,
      fcmTokenUploaded,
      fcmTopicAppVersion,
      // Disclosures
      cameraProminentDisclosure,
      galleryProminentDisclosure,
      fileProminentDisclosure,
      contactProminentDisclosure,
      microPhoneProminentDisclosure,
      locationProminentDisclosure,
      // Launchpad preferences cleared by module's onLogout via
      // LaunchpadPreferenceExtension.clearLaunchpadPreferences()
      // Company/user
      companyName,
      companyCode,
      userGroupID,
      companyUniqueId,
      companyInfo,
      bindingConfig,
      commwizShareConfig,
      // Analytics
      sharpsellAnalyticsDestinations,
      notificationPermissionPopupShow,
      isScreenshotEnabled,
      // Auth
      loginNewResponse,
      accessToken,
      refreshToken,
      // Misc
      isDummyHome,
      prospectCollectionConfig,
      clientData,
      isFirstInstall,
      learningScreenBreakpoint,
      // POTD
      potdFlag,
      potdOpenDate,
      potdLanguageId,
      potdCurrentLanguage,
      // DPE
      dpeProductInfo,
      // Wrapper-only
      isFirstWrapperInstall,
    };

    final Set<String> keys = _smartsellPref.getKeys();

    // Remove known Sharpsell keys except the preserved set
    for (final key in keys) {
      if (key.startsWith(showcaseLmsCompletedPrefix)) continue;
      final bool isSharpsellKey =
          allSharpsellKeys.contains(key) || key.startsWith(_keyPrefix);
      if (isSharpsellKey) {
        await _smartsellPref.remove(key);
      }
    }

    // Let registered modules clean their own preference keys
    await ModuleRegistry.onLogoutAll();
  }

  Future<bool> remove({required String keyName}) async {
    return _smartsellPref.remove(keyName);
  }

  SmartsellConfigs? getSmartsellConfigsData() {
    final String? configResponse = _smartsellPref.getString(configs);
    return configResponse != null
        ? SmartsellConfigs.fromJson(
            jsonDecode(configResponse) as Map<String, dynamic>)
        : null;
  }

  void setSmartsellConfigsResponse(SmartsellConfigs config) {
    _smartsellPref.setString(configs, jsonEncode(config));
  }

  String getCompanyCode() => _smartsellPref.getString(companyCode) ?? '';

  void setCompanyCode(String code) =>
      _smartsellPref.setString(companyCode, code);

  String getUserGroupId() => _smartsellPref.getString(userGroupID) ?? '';

  void setUserGroupId(String code) =>
      _smartsellPref.setString(userGroupID, code);

  bool get getIsScreenshotEnabled {
    if (_smartsellPref.getBool(isScreenshotEnabled) != null) {
      return _smartsellPref.getBool(isScreenshotEnabled)!;
    } else {
      return false;
    }
  }

  void setIsScreenshotEnabled(bool IsScreenshotEnabled) =>
      _smartsellPref.setBool(isScreenshotEnabled, IsScreenshotEnabled);

  String? getAccessToken() => _smartsellPref.getString(accessToken);

  /// Reloads cached preferences from storage (e.g. after another tab updates the token on web).
  Future<void> reloadSharedPreference() async => await _smartsellPref.reload();

  void setAccessToken(String accessTok) =>
      _smartsellPref.setString(accessToken, accessTok);

  bool get getIsSdkLogin => _smartsellPref.getBool(isSdkLogin) ?? false;

  void setIsSdkLogin({required bool isSdk}) =>
      _smartsellPref.setBool(isSdkLogin, isSdk);

  String? getRefreshToken() => _smartsellPref.getString(refreshToken);

  void setRefreshToken(String refreshTok) =>
      _smartsellPref.setString(refreshToken, refreshTok);

  bool get getIsDummyHome => _smartsellPref.getBool(isDummyHome) ?? false;

  void setIsDummyHome(bool isDummyHomeVal) =>
      _smartsellPref.setBool(isDummyHome, isDummyHomeVal);

  String? getCompanyName() => _smartsellPref.getString(
      companyName); // todo: can be removed after core service, if everything is working fine
  //todo: do not remove above company it is used to create base url

  void setCompanyName(String name) => _smartsellPref.setString(companyName,
      name); // todo: can be removed after core service, if everything is working fine

  void setCompanyUniqueId(String id) =>
      _smartsellPref.setString(companyUniqueId, id);

  Map<String, dynamic>? getClientDataJson() {
    final val = _smartsellPref.getString(clientData);
    return (val ?? "").trim().isEmpty
        ? null
        : json.decode(val!) as Map<String, dynamic>;
  }

  void setClientDataJson(Map<String, dynamic> data) =>
      _smartsellPref.setString(clientData, json.encode(data));

  Map<String, dynamic>? getDPEProductInfo() {
    final val = _smartsellPref.getString(dpeProductInfo);
    return (val ?? "").trim().isEmpty
        ? null
        : json.decode(val!) as Map<String, dynamic>;
  }

  void setDPEProductInfo(Map<String, dynamic> data) =>
      _smartsellPref.setString(dpeProductInfo, json.encode(data));

  ProspectCollectionData getProspectCollectionConfig() {
    final jsonData = jsonDecode(
      _smartsellPref.getString(prospectCollectionConfig) ??
          ProspectCollectionData(
            collectProspectDataDvc: false,
            collectProspectDataSalesBundle: false,
            collectProspectDataMfSalesBundle: false,
            collectProspectDataPresentation: false,
            collectProspectDataMarketingCollateral: false,
            collectProspectDataBiAutomation: false,
          ).toString(),
    ) as Map<String, dynamic>;
    jsonData["collect_prospect_data_marketing_collateral"] ??= false;
    return ProspectCollectionData.fromJson(jsonData);
  }

  void setProspectCollectionConfig(String config) =>
      _smartsellPref.setString(prospectCollectionConfig, config);

  bool getIsFirstInstall() {
    final val = _smartsellPref.getBool(isFirstInstall);
    return val ?? true;
  }

  void setIsFirstInstall({required bool value}) =>
      _smartsellPref.setBool(isFirstInstall, value);

  bool getPotdFlag() {
    final val = _smartsellPref.getBool(potdFlag);
    return val ?? true;
  }

  void setPotdFlag({required bool value}) =>
      _smartsellPref.setBool(potdFlag, value);

  String getPotdOpenDate() {
    final val = _smartsellPref.getString(potdOpenDate);
    return val ?? "";
  }

  void setPotdOpenDate({required String value}) =>
      _smartsellPref.setString(potdOpenDate, value);

  int getPotdLanguageId() {
    final val = _smartsellPref.getInt(potdLanguageId);
    return val ?? 1;
  }

  void setPotdLanguageId({required int value}) =>
      _smartsellPref.setInt(potdLanguageId, value);

  String getPotdCurrentLanguage() {
    final val = _smartsellPref.getString(potdCurrentLanguage);
    return val ?? "English";
  }

  void setPotdCurrentLanguage({required String languageName}) =>
      _smartsellPref.setString(potdCurrentLanguage, languageName);

  /// Used for wrapper application's data cleanup after update.
  /// Clears the app data in wrapper application using this key.
  /// Since the shared_prefernces for wrapper and core service are same, it has been added here.
  /// This key is not being used in core service applications.
  // Currently being used in ABSLI wrapper app.
  void setFirstWrapperInstall({required bool value}) =>
      _smartsellPref.setBool(isFirstWrapperInstall, value);

  bool getFirstWrapperInstall() =>
      _smartsellPref.getBool(isFirstWrapperInstall) ?? true;

  /// Private-share channels from cached CommWiz share config.
  ///
  /// Labels stay `Email`, `Whatsapp`, and `SMS` so the private-share sheet
  /// keeps matching them. Empty when share config is missing or every channel
  /// is off.
  List<String> getShareOptions() {
    final CommwizPrivateShareChannels? channels =
        getCommwizShareConfig()?.privateShareChannels;
    final List<String> options = [];
    if (channels?.email ?? false) {
      options.add("Email");
    }
    if (channels?.whatsapp ?? false) {
      options.add("Whatsapp");
    }
    if (channels?.sms ?? false) {
      options.add("SMS");
    }
    return options;
  }

  /// Whether private share is on for this company.
  ///
  /// Reads cached CommWiz share config (`is_private_share_enabled`). False
  /// until that config has been fetched and stored.
  bool isPrivateShareEnabled() {
    return getCommwizShareConfig()?.isPrivateShareEnabled ?? false;
  }

  // Helper methods for sync state management
  bool? getBool(String key) => _smartsellPref.getBool(key);

  void setBool(String key, bool value) {
    _smartsellPref.setBool(key, value);
  }

  int? getInt(String key) => _smartsellPref.getInt(key);

  void setInt(String key, int value) {
    _smartsellPref.setInt(key, value);
  }

  String? getString(String key) => _smartsellPref.getString(key);

  void setString(String key, String value) {
    _smartsellPref.setString(key, value);
  }

  /// Stores poster metadata in SharedPreferences
  void setPosterMeta(Map<String, dynamic> posterMetaData) {
    _smartsellPref.setString(posterMeta, jsonEncode(posterMetaData));
  }

  /// Retrieves poster metadata from SharedPreferences
  Map<String, dynamic>? getPosterMeta() {
    final String? data = _smartsellPref.getString(posterMeta);
    if (data != null) {
      return jsonDecode(data) as Map<String, dynamic>;
    }
    return null;
  }
}


