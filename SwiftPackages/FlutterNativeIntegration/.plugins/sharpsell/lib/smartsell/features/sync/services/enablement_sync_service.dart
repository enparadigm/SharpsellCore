import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sync/services/shared_sync_service.dart';
import 'package:sharpsell/smartsell/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

/// Enablement sync service for syncing enablement-related data
///
/// Handles synchronization of enablement plugins data:
/// - Products, presentations, sales bundles
/// - Marketing collateral
/// - Digital visiting cards
/// - Business intelligence data
/// - Insights
/// - Other enablement-related content
///
/// Extracted from SyncViewModel.doSharpsellWork() for separation of concerns.
class EnablementSyncService {
  final SmartsellDatabase _db;
  final SharpsellPreference _preferences;
  final RestClient _api;

  EnablementSyncService({
    required SmartsellDatabase db,
    SharpsellPreference? preferences,
    RestClient? api,
    SharedSyncService? sharedSyncService, // Reserved for future use
  })  : _db = db,
        _preferences = preferences ?? SharpsellPreference(),
        _api = api ?? SharpsellApiService().restClient;

  /// Performs enablement sync
  ///
  /// [forceSync] - Force sync even if version matches
  /// [isAutoSync] - Whether this is an automatic sync
  /// [context] - Build context for error handling
  /// [isKillable] - Whether to show killable error state
  /// [isWarnable] - Whether to show warnable error state
  /// [showDownloadList] - Whether to show download list UI
  /// [onAppDataFail] - Callback when app data fetch fails
  /// [onSyncComplete] - Callback when sync completes successfully
  /// [onDownloadListReady] - Callback when download list is ready (for file downloads)
  Future<void> sync({
    required bool forceSync,
    required bool isAutoSync,
    required BuildContext context,
    required bool isKillable,
    required bool isWarnable,
    required bool showDownloadList,
    required Function() onAppDataFail,
    required Function() onSyncComplete,
    Function(HashMap<Language, List<Content>> downloadList)? onDownloadListReady,
  }) async {
    await getAppData().then((value) async {
      _preferences.setAppDataResponse(value);
      final int serverContentVersion = value.contentVersion.metaContentVersion;
      final int appContentVersion = _preferences.getContentVersion();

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
            onDownloadListReady: onDownloadListReady,
            onSyncComplete: onSyncComplete,
          );
          HomeScreenShell.sendLogs("_checkForWarnAbleAndShowDownloadList", "SHARPSELL");
        } else {
          onAppDataFail();
        }
      } else {
        await _checkForWarnAbleAndShowDownloadList(
          showDownloadList: showDownloadList,
          isWarnAble: isWarnable,
          onDownloadListReady: onDownloadListReady,
          onSyncComplete: onSyncComplete,
        );
      }
    }).catchError((error, stackTrace) async {
      Log.e("Sharpsell - App content details error - $error and $stackTrace");
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
      onAppDataFail();
    });

    HomeScreenShell.sendLogs("SHARPSELL SYNC END", "SHARPSELL");
  }

  /// Gets app data/version information
  Future<AppDataResponse> getAppData() async {
    return _api.getAppContentVersion();
  }

  /// Syncs new enablement data to local database
  Future<bool> _syncNewData({
    required int serverContentVersion,
    required bool isAutoSync,
  }) async {
    return _api.sync().then((value) async {
      await _db.syncDao.sync(value);
      _preferences.setContentVersion(serverContentVersion);
      return true;
    }).catchError((error, stackTrace) async {
      Log.e("Sharpsell - Sync failed - $error");
      Log.e("Stacktrace - $stackTrace");
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
      return false;
    });
  }

  /// Checks for warnings and prepares download list
  Future<void> _checkForWarnAbleAndShowDownloadList({
    required bool isWarnAble,
    required bool showDownloadList,
    required Function() onSyncComplete,
    Function(HashMap<Language, List<Content>> downloadList)? onDownloadListReady,
  }) async {
    if (isWarnAble) {
      // Caller should handle warnable state
      return;
    }

    if (UniversalPlatform.isWeb) {
      onSyncComplete();
      return;
    }

    if (!showDownloadList) {
      onSyncComplete();
      return;
    }

    final downloadList = await _getDownloadList();
    if (downloadList.isNotEmpty && onDownloadListReady != null) {
      onDownloadListReady(downloadList);
    } else {
      onSyncComplete();
    }
  }

  /// Gets list of content items that need to be downloaded
  Future<HashMap<Language, List<Content>>> _getDownloadList() async {
    final List<Content> allContent = await _db.directoryDao.getAllContent();
    final HashMap<Language, List<Content>> resMap = HashMap();
    final LinkedHashMap<int, Language> allLanguages = await _db.directoryDao.getAllLanguages();

    for (final Content content in allContent) {
      final file = await FileStore.contentCache.fetch(content.getFileDownloadUrl());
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

  /// Downloads enablement content files
  ///
  /// [downloadList] - List of content items to download
  /// [onProgress] - Progress callback (totalFiles, downloadedFiles)
  /// [onComplete] - Completion callback (successCount, failedCount)
  /// [onCancel] - Cancellation callback
  Future<void> downloadFiles({
    required HashMap<Language, List<Content>> downloadList,
    required Function(int totalFiles, int downloadedFiles) onProgress,
    required Function(int successCount, int failedCount) onComplete,
    Function()? onCancel,
    bool Function()? isCancelled,
  }) async {
    final List<Content> allContent = [];
    for (final List<Content> list in downloadList.values) {
      allContent.addAll(list);
    }

    final int totalFiles = allContent.length;
    int totalSuccess = 0;
    int totalFailed = 0;

    onProgress(totalFiles, totalSuccess);

    for (final Content obj in allContent) {
      if (isCancelled != null && isCancelled()) {
        onCancel?.call();
        return;
      }

      final file = await FileStore.contentCache.download(obj.getFileDownloadUrl());
      if (file != null) {
        totalSuccess++;
        onProgress(totalFiles, totalSuccess);
      } else {
        Log.e(
          'Download Failed\nObject Name : ${obj.getName()}\nObject Type : ${obj.getType()}\nObject url : ${obj.getFileDownloadUrl()}',
        );
        totalFailed++;
      }
    }

    onComplete(totalSuccess, totalFailed);
  }
}
