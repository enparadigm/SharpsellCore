import 'dart:collection';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/module/binding_config_refresh.dart';
import 'package:sharpsell/module/module_download_item.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_commwiz_share_config.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/sync_navigation_cooldown.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/features/sync/commands/set_prospect_data_settings_command.dart';
import 'package:sharpsell/smartsell/features/sync/sync_oltp_analytics.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/banners_response.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/highlights_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

enum SyncState {
  init,
  apiCallStart,
  apiCallFail,
  apiCallSuccess,
  fileDownloadNoNewFile,
  fileDownloadPermission,
  fileDownloadStart,
  fileDownloadSuccess,
  fileDownloadFail,
  infoLogOut,
  infoKill,
  infoKillForceLogout,
  infoWarn,
  forceLogout,
}

class SyncViewModel {
  final SmartsellDatabase db;
  final SharpsellPreference pref;
  final RestClient api;
  final Analytics analytics;

  SyncViewModel({
    required this.db,
    required this.pref,
    required this.api,
    required this.analytics,
  });

  final ValueNotifier<SyncState> _state = ValueNotifier(SyncState.init);
  final ValueNotifier<String?> _percentageText = ValueNotifier(null);
  final ValueNotifier<String?> _completionText = ValueNotifier(null);
  final ValueNotifier<double?> _completionValue = ValueNotifier(null);
  final ValueNotifier<BannersResponse?> bannerResponse = ValueNotifier(null);
  final ValueNotifier<HighlightsResponse?> highlightResponse = ValueNotifier(null);

  HashMap<Language, List<Content>> _originalDownloadList = HashMap();
  List<ModuleDownloadItem> _launchpadDownloadList = [];
  List<Language> _languageList = [];
  final HashSet<Language> _selectedLanguageList = HashSet();
  bool _downloadCancelled = false;
  String _syncMsg = "";

  bool isAppNeedsMandatoryUpdate = false;
  bool isAppNeedsSoftUpdate = false;
  bool isAppNeedsForceLogout = false;

  Future<void> start({
    required bool showDownloadList,
    required bool isAutoSync,
    required bool forceSync,
    required BuildContext context,
    required void Function() onSyncEnd,
  }) async {
    clearSyncMsg();
    HomeScreenShell.sendLogs("Started", "-");
    await _start(
      showDownloadList: showDownloadList,
      isAutoSync: isAutoSync,
      forceSync: forceSync,
      context: context,
      onSyncEnd: () {
        Log.i("Sharpsell - Sync End");
        onSyncEnd();
      },
    );
  }

  Future<void> _start({
    required bool showDownloadList,
    required bool isAutoSync,
    required BuildContext context,
    required void Function() onSyncEnd,
    bool forceSync = false,
    bool isFirstSync = false,
  }) async {
    if (!isFirstSync) {
      state.value = SyncState.apiCallStart;
    }

    // Calling config api here to update the presentation config values dynamically without logout
    await callConfigApi(context: context);

    HomeScreenShell.sendLogs("Config Step 1 completed", "CONFIG");
    if (!context.mounted) return;
    await GetCompanyDetails.run(
      context: context,
      onSuccess: (CompanyResponse response) async {
        context.preferences.setCompanyInfo(response.data);
        await BindingConfigRefresh.notify();
        SharpsellPreference().setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);
        NativeChannel.enableScreenShotBasedOnGlobalValue();
        // Non-blocking: do not wait for share config before sync continues.
        GetCommwizShareConfig.fetchInBackground();

        final result = await _checkAppUpdate(response.data, onSyncEnd: onSyncEnd);
        if (!result) return;

        HomeScreenShell.sendLogs("Config Step 1 completed", "CONFIG");
        if (response.data.branding != null) {
          GetCompanyDetails.verifyAndDownloadFonts(response.data.branding!);
          HomeScreenShell.sendLogs("Async verifyAndDownloadFonts", "CONFIG");
        }

        /// Add analytics properties
        await context.analytics.setUserProperty(name: "company_code", value: response.data.code);
        await context.analytics.setUserProperty(name: "company_name", value: response.data.name);

        /// Update Post URL on the config which is available in preference
        LoginHelper.updatePosterURLOnAppConfig(posterUrl: response.data.global.posterUrl);

        //check content version and sync / show warnable
        if (!context.mounted) return;
        await _checkContentVersionAndSyncData(
          forceSync: forceSync,
          isAutoSync: isAutoSync,
          context: context,
          showDownloadList: showDownloadList,
          isWarnable: isAppNeedsSoftUpdate,
          isKillable: isAppNeedsMandatoryUpdate,
          isForceLogout: isAppNeedsForceLogout,
        ).then((value) async {
          onSyncEnd();
        });
      },
      onFailure: (String error) async {
        Log.e("Sharpsell - Failed to load company API - $error");
        //check content version and sync / show warnable
        if (!context.mounted) return;

        // Try to get version info from cached company data if available
        final CompanyInfo? cachedCompanyInfo = context.preferences.getCompanyInfo();
        if (cachedCompanyInfo != null) {
          await _checkAppUpdate(cachedCompanyInfo);
        }

        await _checkContentVersionAndSyncData(
          forceSync: forceSync,
          isAutoSync: isAutoSync,
          context: context,
          showDownloadList: showDownloadList,
          isWarnable: isAppNeedsSoftUpdate,
          isKillable: isAppNeedsMandatoryUpdate,
          isForceLogout: isAppNeedsForceLogout,
        );
        bannerResponse.value = await SharpsellApiService().restClient.getBannersByTags(tags: "");

        highlightResponse.value = await SharpsellApiService().restClient.getHighlightsByTags(tags: "");
        // storing banner and highlight app links to preference when company details api fails
        _persistCachedBannerHighlightAppLinks();
        onSyncEnd();
      },
    );
  }

  Future<void> _checkContentVersionAndSyncData({
    required bool forceSync,
    required bool isAutoSync,
    required BuildContext context,
    required bool showDownloadList,
    required bool isWarnable,
    required bool isKillable,
    required bool isForceLogout,
  }) async {
    // Todo: get app data should be added as common api after core production release
    HomeScreenShell.sendLogs("Future.wait Started", "DYNAMIC WORK");
    await Future.wait([
      doModuleSync(
          forceSync: forceSync,
          isAutoSync: isAutoSync,
          context: context,
          isKillable: isKillable,
          isWarnable: isWarnable,
          isForceLogout: isForceLogout,
          ),
      doSharpsellWork(
          forceSync: forceSync,
          isAutoSync: isAutoSync,
          context: context,
          isKillable: isKillable,
          isWarnable: isWarnable,
          showDownloadList: showDownloadList,
          isForceLogout: isForceLogout,
          ),
      doBannerCall(),
      doHighlightCall(),
    ]);
    HomeScreenShell.sendLogs("Future.wait ENDED", "DYNAMIC WORK");
  }

  /// Fetches configs, writes prefs, and (when [context] is set) updates app texts
  /// and prospect settings.
  static Future<void> callConfigApi({
    BuildContext? context,
    void Function()? onSuccess,
    void Function(dynamic error, StackTrace? stackTrace)? onFailure,
  }) async {
    try {
      final configResponse = await SharpsellApiService().restClient.getConfigs();
      SharpsellPreference().setSmartsellConfigsResponse(configResponse);

      if (context != null && context.mounted) {
        final SmartsellConfigs? config = context.preferences.getSmartsellConfigsData();
        if (config != null) {
          Provider.of<SmartsellAppTexts>(context, listen: false).setValuesFromServer(config);
          await SetProspectDataSettingsCommand().run(
            context: context,
            data: config.prospectDataConfiguration,
          );
        }
      }

      Log.i("Sharpsell - Config API Succeed");
      onSuccess?.call();
    } catch (error, stacktrace) {
      if (context != null) {
        CircularLoader.hide();
      }
      Log.e("Sharpsell - config API failed", error, stacktrace);
      onFailure?.call(error, stacktrace);
    }
  }

  Future<AppDataResponse> getAppData() async {
    return api.getAppContentVersion();
  }

  Future<void> _onGetAppDetailFail(
      {required BuildContext context,
      required bool isKillable,
      required bool isWarnable,
      required bool isForceLogout}) async {
    if (isKillable && !Config.isSdk) {
      _state.value = SyncState.infoKill;
    } else if (isWarnable && !Config.isSdk) {
      _state.value = SyncState.infoWarn;
    } else if (isForceLogout && !Config.isSdk) {
      _state.value = SyncState.forceLogout;
    } else {
      checkConnectivity(context);
      state.value = SyncState.apiCallFail;
    }
  }

  void clearSyncMsg() {
    _syncMsg = "";
  }

  void checkConnectivity(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await Connectivity().checkConnectivity().then((result) {
        if (result == ConnectivityResult.none) {
          _syncMsg =
              "Seems you are offline! You can still access available content. Updated content will be synced when you are online.";
        } else {
          _syncMsg = "Sync failed! You can still access available content.";
        }
        Toast.show(context: context, text: _syncMsg, duration: const Duration(seconds: 4));
      });
    });
  }

  Future<void> _checkForWarnAbleAndShowDownloadList({
    required bool isWarnAble,
    required bool showDownloadList,
  }) async {
    if (isWarnAble) {
      _state.value = SyncState.infoWarn;
      return;
    }

    if (UniversalPlatform.isWeb) {
      if (state.value != SyncState.apiCallFail) {
        _syncMsg = "Sync Successful";
        state.value = SyncState.apiCallSuccess;
      }
      return;
    }

    if (!showDownloadList) {
      if (state.value != SyncState.apiCallFail) {
        _syncMsg = "Sync Successful";
        state.value = SyncState.apiCallSuccess;
      }
      return;
    }

    if (state.value == SyncState.apiCallFail) {
      return;
    }

    _originalDownloadList = await _getDownloadList();
    _launchpadDownloadList = await ModuleRegistry.getDownloadItemsFromAllModules();
    _languageList = _originalDownloadList.keys.toList();
    _languageList.sort((a, b) => a.sequence - b.sequence);

    if (_originalDownloadList.isNotEmpty || _launchpadDownloadList.isNotEmpty) {
      state.value = SyncState.fileDownloadPermission;
    } else {
      _syncMsg = "Your content is up to date!";
      state.value = SyncState.fileDownloadNoNewFile;
    }
  }

  /// Runs on main isolate (no compute) so sync response and DB persist stay on same isolate;
  /// avoids sending non-Sendable objects (e.g. BehaviorSubject) to another isolate.
  Future<bool> _syncNewData({
    required int serverContentVersion,
    required bool isAutoSync,
  }) async {
    final String syncId = _sendSyncStartEvent(
      serverContentVersion: serverContentVersion,
      isAutoSync: isAutoSync,
    );
    return api.sync().then((value) async {
      await db.syncDao.sync(value);
      pref.setContentVersion(serverContentVersion);
      _sendSyncSuccessEvent(
        contentVersion: serverContentVersion,
        isAutoSync: isAutoSync,
        syncId: syncId,
      );
      return true;
    }).catchError((error, stackTrace) async {
      Log.e("Sharpsell - Sync failed - $error");
      Log.e("Stacktrace - $stackTrace");
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
      _sendSyncErrorEvent(
        errorMessage: error.toString(),
        serverContentVersion: serverContentVersion,
        isAutoSync: isAutoSync,
        syncId: syncId,
      );
      return false;
    });
  }

  String _sendSyncStartEvent({
    required int serverContentVersion,
    required bool isAutoSync,
  }) {
    final String syncId = SyncOltpAnalytics.newSyncJobId(pref);
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncStartProperties(
      syncJobId: syncId,
      isAutoSync: isAutoSync,
      serverContentVersion: serverContentVersion,
    );
    analytics.sendEvent(Analytics.eventHomescreenSyncStart, prop);
    return syncId;
  }

  void _sendSyncSuccessEvent({
    required String syncId,
    required bool isAutoSync,
    required int contentVersion,
  }) {
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncEndProperties(
      syncJobId: syncId,
      isAutoSync: isAutoSync,
      contentVersion: contentVersion,
    );
    analytics.sendEvent(Analytics.eventHomescreenSyncEnd, prop);
    SyncNavigationCooldown.markFullContentSynced();
  }

  void _sendSyncErrorEvent({
    required String errorMessage,
    required int serverContentVersion,
    required bool isAutoSync,
    required String syncId,
  }) {
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncFailureProperties(
      isAutoSync: isAutoSync,
      errorMessage: errorMessage,
      syncJobId: syncId,
      serverContentVersion: serverContentVersion,
    );
    analytics.sendEvent(Analytics.eventHomescreenSyncFailed, prop);
  }

  Future<HashMap<Language, List<Content>>> _getDownloadList() async {
    final List<Content> allContent = await db.directoryDao.getAllContent();
    final HashMap<Language, List<Content>> resMap = HashMap();
    final LinkedHashMap<int, Language> allLanguages = await db.directoryDao.getAllLanguages();
    for (final Content content in allContent) {
      final File? file = await FileStore.contentCache.fetch(
        content.getFileDownloadUrl(),
      );
      if (file == null) {
        final Language? language = allLanguages[content.getLanguageId()];
        if (language != null) {
          if (resMap.containsKey(language)) {
            resMap[language]!.add(content);
          } else {
            resMap[language] = [];
            resMap[language]!.add(content);
          }
        }
      }
    }
    return resMap;
  }

  Future<void> startFileDownloads() async {
    _state.value = SyncState.fileDownloadStart;

    final List<Content> downloadList = [];
    // for (final language in _selectedLanguageList) {
    //   downloadList.addAll(_originalDownloadList[language]!);
    // }

    for (final List<Content> list in _originalDownloadList.values) {
      downloadList.addAll(list);
    }

    final int totalFiles = downloadList.length + _launchpadDownloadList.length;
    int totalSuccess = 0;
    int totalFailed = 0;
    _updateProgressUI(totalFiles: totalFiles, totalSuccess: totalSuccess);
    for (final Content obj in downloadList) {
      if (_downloadCancelled) break;
      final File? file = await FileStore.contentCache.download(
        obj.getFileDownloadUrl(),
      );
      if (file != null) {
        totalSuccess++;
        _updateProgressUI(totalFiles: totalFiles, totalSuccess: totalSuccess);
      } else {
        Log.e(
          'Download Failed\nObject Name : ${obj.getName()}\nObject Type : ${obj.getType()}\nObject url : ${obj.getFileDownloadUrl()}',
        );
        totalFailed++;
      }
    }

    for (final obj in _launchpadDownloadList) {
      if (_downloadCancelled) break;
      final File? file = await FileStore.contentCache.download(obj.url);
      if (file != null) {
        totalSuccess++;
        _updateProgressUI(totalFiles: totalFiles, totalSuccess: totalSuccess);
      } else {
        Log.e(
          'Launchpad Item Download Failed\nObject Id : ${obj.id}\nObject URL : ${obj.url}\nObject Type : ${obj.type}',
        );
        totalFailed++;
      }
    }

    if (_downloadCancelled) {
      _syncMsg = "Download cancelled";
      state.value = SyncState.fileDownloadFail;
      return;
    }

    if (totalFailed == 0) {
      _syncMsg = "Update complete!\nYou can continue using the application.";
      state.value = SyncState.fileDownloadSuccess;
    } else {
      _syncMsg = "Update has failed for $totalFailed items. Please try again later";
      state.value = SyncState.fileDownloadFail;
    }
  }

  void _updateProgressUI({
    required int totalFiles,
    required int totalSuccess,
  }) {
    final double percentage = totalSuccess / totalFiles * 100;
    _percentageText.value = "${percentage.floor()}%";
    _completionText.value = "$totalSuccess/$totalFiles";
    _completionValue.value = totalSuccess / totalFiles;
  }

  void modifySelectedLanguageList(Language language) {
    if (_selectedLanguageList.contains(language)) {
      _selectedLanguageList.remove(language);
    } else {
      _selectedLanguageList.add(language);
    }
  }

  // String getCheckboxLabel(Language language) {
  //   final List<Content> list = _originalDownloadList[language] ?? [];
  //   if (language.language == language.regLanguage) {
  //     return "${language.language} (${list.length})";
  //   } else {
  //     return "${language.language}/${language.regLanguage} (${list.length})";
  //   }
  // }

  bool isLanguageSelected() => _selectedLanguageList.isNotEmpty;

  void cancelDownload() => _downloadCancelled = true;

  ValueNotifier<String?> get percentageText => _percentageText;

  ValueNotifier<String?> get completionText => _completionText;

  ValueNotifier<double?> get completionValue => _completionValue;

  ValueNotifier<SyncState> get state => _state;

  List<Language> get languageList => _languageList;

  String get syncMsg => _syncMsg;

  bool get isDownloadCancelled => _downloadCancelled;

  int get totalDownloadCount {
    int result = 0;
    for (final List<Content> list in _originalDownloadList.values) {
      result += list.length;
    }
    return result + _launchpadDownloadList.length;
  }

  /// Runs [ModuleRegistry.onSyncAll] so each module can perform its sync
  /// (e.g. launchpad). On failure sets [_syncMsg] and [state] as before.
  Future<void> doModuleSync({
    required bool forceSync,
    required bool isAutoSync,
    required BuildContext context,
    required bool isKillable,
    required bool isWarnable,
    required bool isForceLogout,
  }) async {
    try {
      final result = await ModuleRegistry.onSyncAll(
        context: context,
        forceSync: forceSync,
        shouldFetchLanguages: isAutoSync,
      );
      HomeScreenShell.sendLogs("ModuleRegistry.onSyncAll finished", "SYNC");
      if (!result) {
        _syncMsg = "Module sync failed! Please try again later";
        _onGetAppDetailFail(
            context: context, isKillable: isKillable, isWarnable: isWarnable, isForceLogout: isForceLogout);
        return;
      }
    } catch (error, stackTrace) {
      Log.e("Sharpsell module sync failed - $error and $stackTrace");
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
      _syncMsg = "Module sync failed! Please try again later";
      if (state.value != SyncState.infoWarn && state.value != SyncState.infoKill) {
        _onGetAppDetailFail(
            context: context, isKillable: isKillable, isWarnable: isWarnable, isForceLogout: isForceLogout);
      }
    }
    HomeScreenShell.sendLogs("MODULE SYNC END", "SYNC");
  }

  Future<void> doSharpsellWork(
      {required bool forceSync,
      required bool isAutoSync,
      required BuildContext context,
      required bool isKillable,
      required bool isWarnable,
      required bool showDownloadList,
      required bool isForceLogout,
      }) async {
    await getAppData().then((value) async {
      pref.setAppDataResponse(value);
      final int serverContentVersion = value.contentVersion.metaContentVersion;
      final int appContentVersion = pref.getContentVersion();
      HomeScreenShell.sendLogs("_getAppData and storing in shared pref", "SHARPSELL");
      if (appContentVersion < serverContentVersion || forceSync) {
        final bool res = await _syncNewData(
          serverContentVersion: serverContentVersion,
          isAutoSync: isAutoSync,
        );
        HomeScreenShell.sendLogs("sync/ , store to local database", "SHARPSELL");
        if (res) {
          await _checkForWarnAbleAndShowDownloadList(
            showDownloadList: showDownloadList,
            isWarnAble: isWarnable,
          );
          HomeScreenShell.sendLogs("_checkForWarnAbleAndShowDownloadList", "SHARPSELL");
        } else {
          _onGetAppDetailFail(
              context: context, isKillable: isKillable, isWarnable: isWarnable, isForceLogout: isForceLogout);
        }
      } else {
        await _checkForWarnAbleAndShowDownloadList(
          showDownloadList: showDownloadList,
          isWarnAble: isWarnable,
        );
      }
    }).catchError((error, stackTrace) async {
      Log.e("Sharpsell - App content details error - $error and $stackTrace");
      await SentryService().captureException(error,
          stackTrace: stackTrace, tag: FeatureTag.sync);
      _onGetAppDetailFail(
          context: context, isKillable: isKillable, isWarnable: isWarnable, isForceLogout: isForceLogout);
    });
    HomeScreenShell.sendLogs("SHARPSELL SYNC END", "SHARPSELL");
  }

  Future<void> doBannerCall() async {
    bannerResponse.value = await SharpsellApiService().restClient.getBannersByTags(tags: "");
    _persistCachedBannerHighlightAppLinks();
    HomeScreenShell.sendLogs("getBannersByTags", "BANNERS");
  }

  Future<void> doHighlightCall() async {
    highlightResponse.value = await SharpsellApiService().restClient.getHighlightsByTags(tags: "");
    _persistCachedBannerHighlightAppLinks();
    HomeScreenShell.sendLogs("getHighlightsByTags", "BANNERS");
  }

  /// Writes merged banner + highlight app links to [SharpsellPreference]
  void _persistCachedBannerHighlightAppLinks() {
    final BannersResponse? banners = bannerResponse.value;
    final HighlightsResponse? highlights = highlightResponse.value;
    final List<AppLinkResponse> links = <AppLinkResponse>[];
    if (banners != null) {
      for (final banner in banners.data.banners) {
        final AppLinkResponse? appLink = banner.appLink;
        if (appLink != null) {
          links.add(appLink);
        }
      }
    }
    if (highlights != null) {
      for (final highlight in highlights.data.highlights) {
        final AppLinkResponse? appLink = highlight.appLink;
        if (appLink != null) {
          links.add(appLink);
        }
      }
    }
    pref.setCachedBannerHighlightAppLinks(links);
  }

  Future<bool> _checkAppUpdate(CompanyInfo response, {void Function()? onSyncEnd}) async {
    isAppNeedsMandatoryUpdate = false;
    isAppNeedsSoftUpdate = false;
    isAppNeedsForceLogout = false;

    final status = await GetCompanyDetails.checkAppUpdateStatus(response);
    if (status == SyncState.infoKill || status == SyncState.infoKillForceLogout) {
      isAppNeedsMandatoryUpdate = true;
      _state.value = status!;
      onSyncEnd?.call();
      return false;
    } else if (status == SyncState.infoWarn) {
      isAppNeedsSoftUpdate = true;
    } else if (status == SyncState.forceLogout) {
      isAppNeedsForceLogout = true;
      _state.value = SyncState.forceLogout;
      onSyncEnd?.call();
      return false;
    }
    return true;
  }
}
