import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/sync_navigation_cooldown.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart';
import 'package:sharpsell/smartsell/features/sync/services/shared_sync_service.dart';
import 'package:sharpsell/smartsell/features/sync/sync_oltp_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

/// Learning / enablement version check and content sync (API, DB, prefs, analytics).
/// Does not change the navigation stack. Used by [PluginBootstrapBody].
class PluginSync {
  PluginSync._();

  static Future<PluginSyncOutcome> runEnablement(BuildContext context) async {
    Log.i('PluginSync: enablement');

    String? syncJobId;
    int? serverContentVersion;
    try {
      await _ensureConfigsIfMissing(context);

      final appDataResponse = await context.api.getAppContentVersion();
      context.preferences.setAppDataResponse(appDataResponse);
      serverContentVersion = appDataResponse.contentVersion.metaContentVersion;
      final int appContentVersion = context.preferences.getContentVersion();

      Log.d('PluginSync: enablement server=$serverContentVersion local=$appContentVersion');

      if (appContentVersion >= serverContentVersion) {
        Log.i('PluginSync: enablement up to date, skip');
        context.preferences.setLastSuccessfulEnablementSyncNow();
        context.preferences.setPluginBootstrapEnablementComplete(true);
        SyncNavigationCooldown.markEnablementSynced();
        return PluginSyncOutcome.skippedUpToDate;
      }

      Log.i('PluginSync: enablement syncing...');
      syncJobId = SyncOltpAnalytics.newSyncJobId(context.preferences);
      const bool isAutoSync = true;
      final startProps = SyncOltpAnalytics.syncStartProperties(
        syncJobId: syncJobId,
        isAutoSync: isAutoSync,
        serverContentVersion: serverContentVersion,
        lastSuccessfulSyncIso:
            context.preferences.getLastSuccessfulEnablementSyncIso(),
      );
      await context.analytics
          .sendEvent(Analytics.eventEnablementSyncStart, startProps);

      final syncResponse = await context.api.sync();
      await context.db.syncDao.sync(syncResponse);
      context.preferences.setContentVersion(serverContentVersion);

      final endProps = SyncOltpAnalytics.syncEndProperties(
        syncJobId: syncJobId,
        isAutoSync: isAutoSync,
        contentVersion: serverContentVersion,
      );
      await context.analytics.sendEvent(Analytics.eventEnablementSyncEnd, endProps);
      context.preferences.setLastSuccessfulEnablementSyncNow();
      context.preferences.setPluginBootstrapEnablementComplete(true);

      Log.i('PluginSync: enablement done');
      SyncNavigationCooldown.markEnablementSynced();
      return PluginSyncOutcome.syncedData;
    } catch (e, stackTrace) {
      Log.e('PluginSync: enablement error', e, stackTrace);
      await context.analytics.sendEvent(
        Analytics.eventEnablementSyncFailed,
        SyncOltpAnalytics.syncFailureProperties(
          isAutoSync: true,
          errorMessage: e.toString(),
          syncJobId: syncJobId,
          serverContentVersion: serverContentVersion,
        ),
      );
      return PluginSyncOutcome.failure;
    }
  }

  /// Home already loaded configs; plugin entry (SDK / deep link) may not have.
  /// Fetch once at the start of enablement if prefs are empty. Failure is
  /// logged and sent to Sentry — content sync still proceeds.
  static Future<void> _ensureConfigsIfMissing(BuildContext context) async {
    if (context.preferences.getSmartsellConfigsData() != null) {
      return;
    }
    if (!context.mounted) return;

    Log.i('PluginSync: configs missing, fetching');
    await SharedSyncService().callConfigApi(
      context: context,
      onSuccess: () {
        Log.i('PluginSync: config bootstrap done');
      },
      onFailure: (error, stackTrace) {
        Log.e('PluginSync: config bootstrap failed', error, stackTrace);
        SentryService().captureException(
          error,
          stackTrace: stackTrace,
          tag: FeatureTag.sync,
        );
      },
    );
  }
}

/// Pass as [GoRouter] route `extra` to skip [PluginSync] for this navigation
/// (e.g. in-flow category chip on product bundle).
class SkipPluginSync {
  const SkipPluginSync();
}
