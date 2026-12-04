import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/launchpad/commands/fetch_items_to_download_for_launchpad_command.dart';
import 'package:sharpsell/launchpad/commands/sync_launchpad_data_command.dart';
import 'package:sharpsell/launchpad/data/local/models/launchpad_download_item.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sync/services/shared_sync_service.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

/// Learning sync service for syncing learning-related data
///
/// Handles synchronization of learning plugins data:
/// - Launchpad courses, topics, quizzes
/// - Learning progress
/// - Certificates
/// - Timer challenges
/// - Other learning-related content
///
/// Extracted from SyncViewModel.doLaunchPadSync() for separation of concerns.
class LearningSyncService {
  final SharpsellPreference _preferences;

  LearningSyncService({
    SharpsellPreference? preferences,
    SharedSyncService? sharedSyncService, // Reserved for future use
  })  : _preferences = preferences ?? SharpsellPreference();

  /// Performs learning sync (Launchpad sync)
  ///
  /// [forceSync] - Force sync even if not required
  /// [isAutoSync] - Whether this is an automatic sync
  /// [context] - Build context for error handling
  /// [isKillable] - Whether to show killable error state
  /// [isWarnable] - Whether to show warnable error state
  /// [onSyncFail] - Callback when sync fails
  /// [onSyncComplete] - Callback when sync completes successfully
  /// [onDownloadListReady] - Callback when download list is ready (for file downloads)
  Future<void> sync({
    required bool forceSync,
    required bool isAutoSync,
    required BuildContext context,
    required bool isKillable,
    required bool isWarnable,
    required Function() onSyncFail,
    required Function() onSyncComplete,
    Function(List<LaunchpadDownloadItem> downloadList)? onDownloadListReady,
  }) async {
    if (!Config.isPluginEnabled(pluginName: WidgetName.launchpad.name)) {
      onSyncComplete();
      return;
    }

    try {
      final result = await SyncLaunchpadDataCommand(
        isForceSync: forceSync,
        shouldFetchLanguages: isAutoSync || _preferences.getLpCurrentLanguage() == null,
      ).run();

      HomeScreenShell.sendLogs("SyncLaunchpadDataCommand finished", "LAUNCHPAD");

      if (!result) {
        HomeScreenShell.sendLogs("SyncLaunchpadDataCommand result", "LAUNCHPAD");
        onSyncFail();
        return;
      }

      // Check for download items
      final downloadList = await _getDownloadList();
      if (downloadList.isNotEmpty && onDownloadListReady != null) {
        onDownloadListReady(downloadList);
      } else {
        onSyncComplete();
      }
    } catch (error, stackTrace) {
      Log.e("Sharpsell Launch pad sync Failed - $error and $stackTrace");
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
      onSyncFail();
    }

    HomeScreenShell.sendLogs("LAUNCHPAD SYNC END", "LAUNCHPAD");
  }

  /// Gets list of launchpad items that need to be downloaded
  Future<List<LaunchpadDownloadItem>> _getDownloadList() async {
    try {
      return await FetchItemsToDownloadForLaunchpadCommand().run();
    } catch (error, stackTrace) {
      Log.e("Sharpsell - Fetch launchpad download items failed: $error", error, stackTrace);
      return [];
    }
  }

  /// Downloads launchpad content files
  ///
  /// [downloadList] - List of launchpad items to download
  /// [onProgress] - Progress callback (totalFiles, downloadedFiles)
  /// [onComplete] - Completion callback (successCount, failedCount)
  /// [onCancel] - Cancellation callback
  Future<void> downloadFiles({
    required List<LaunchpadDownloadItem> downloadList,
    required Function(int totalFiles, int downloadedFiles) onProgress,
    required Function(int successCount, int failedCount) onComplete,
    Function()? onCancel,
    bool Function()? isCancelled,
  }) async {
    final int totalFiles = downloadList.length;
    int totalSuccess = 0;
    int totalFailed = 0;

    onProgress(totalFiles, totalSuccess);

    for (final obj in downloadList) {
      if (isCancelled != null && isCancelled()) {
        onCancel?.call();
        return;
      }

      final file = await FileStore.contentCache.download(obj.url);
      if (file != null) {
        totalSuccess++;
        onProgress(totalFiles, totalSuccess);
      } else {
        Log.e(
          'Launchpad Item Download Failed\nObject Id : ${obj.id}\nObject URL : ${obj.url}\nObject Type : ${obj.type}',
        );
        totalFailed++;
      }
    }

    onComplete(totalSuccess, totalFailed);
  }
}
