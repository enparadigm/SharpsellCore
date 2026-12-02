import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/module/binding_config_refresh.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_commwiz_share_config.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/sync_navigation_cooldown.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/notifications/upload_fcm_token.dart';
import 'package:sharpsell/smartsell/features/sync/services/shared_sync_service.dart';
import 'package:sharpsell/smartsell/features/sync/sync_oltp_analytics.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';

/// Runs the full home-screen sync pipeline and emits `homescreen_sync_*` OLTP
/// analytics exactly once per run.
///
/// The pipeline:
///   1. Emit `homescreen_sync_start`.
///   2. Call config API.
///   3. Fetch company details.
///   4. Fire-and-forget CommWiz share_config fetch (non-blocking).
///   5. Fetch banners + highlights.
///   6. Refresh home layout via [HomeViewModel.syncEnd].
///   7. Run post-load side effects (FCM token upload, watermark, MoEngage, deep-link).
///   8. Emit `homescreen_sync_end` on success or `homescreen_sync_failed` on error.
///
/// A `_syncJobId` is generated once per [run] invocation and shared across all
/// OLTP events so start/end/failed can be correlated in the warehouse.
///
/// Typical call sites: cold start (`run(isAutoSync: true)`) and toolbar
/// homescreen refresh (`run(isAutoSync: false)`).
class _PipelineResult {
  const _PipelineResult._({
    required this.isBlocked,
    this.errorMessage,
  });

  const _PipelineResult.ok() : this._(isBlocked: false);
  const _PipelineResult.blocked() : this._(isBlocked: true);
  const _PipelineResult.error(String message) : this._(isBlocked: false, errorMessage: message);

  final bool isBlocked;
  final String? errorMessage;
}

class HomescreenSyncRunner {
  HomescreenSyncRunner({
    required this.context,
    required this.syncViewModel,
    required this.homeViewModel,
    required this.isRedirected,
    required this.animationController,
  });

  final BuildContext context;
  final SyncViewModel syncViewModel;
  final HomeViewModel homeViewModel;

  /// Whether the home screen already handled a deep-link redirect.
  final bool isRedirected;

  /// Toolbar sync animation controller — reset after post-load.
  final AnimationController animationController;

  String? _syncJobId;

  /// Runs the full home-screen sync pipeline.
  ///
  /// [isAutoSync] — `true` for cold-start auto sync, `false` for manual toolbar sync.
  /// [showToast] — when `false`, suppresses success/failure toasts (e.g. when
  ///   the toolbar dialog already showed its own toast).
  Future<bool> run({
    required bool isAutoSync,
    bool showToast = true,
  }) async {
    if (!context.mounted) return false;

    final pref = context.preferences;
    final contentVersion = pref.getContentVersion();

    _syncJobId = SyncOltpAnalytics.newSyncJobId(pref);
    _emitStart(
      syncJobId: _syncJobId!,
      isAutoSync: isAutoSync,
      serverContentVersion: contentVersion,
      lastSuccessfulSyncIso: pref.getLastSuccessfulHomescreenSyncIso(),
    );

    try {
      final _PipelineResult result = await _pipeline();

      if (!context.mounted) return false;

      if (result.isBlocked) {
        return false;
      }

      if (result.errorMessage != null) {
        _emitFailed(
          isAutoSync: isAutoSync,
          errorMessage: result.errorMessage!,
          serverContentVersion: contentVersion,
        );
        if (showToast) {
          ToastNew.show(
            context: context,
            message: "Sync failed! You can still access available content.",
            type: ToastType.error,
            duration: const Duration(seconds: 4),
          );
        }
        return false;
      } else {
        _emitEnd(
          isAutoSync: isAutoSync,
          contentVersion: contentVersion,
        );
        pref.setLastSuccessfulHomescreenSyncNow();
        SyncNavigationCooldown.markFullContentSynced();
        if (showToast) {
          ToastNew.show(
            context: context,
            message: "Sync Successful",
            type: ToastType.success,
            duration: const Duration(seconds: 2),
          );
        }
        return true;
      }
    } catch (e, st) {
      if (!context.mounted) return false;
      _emitFailed(
        isAutoSync: isAutoSync,
        errorMessage: e.toString(),
        serverContentVersion: contentVersion,
      );
      if (showToast) {
        ToastNew.show(
          context: context,
          message: "Sync failed! You can still access available content.",
          type: ToastType.error,
          duration: const Duration(seconds: 4),
        );
      }
      Log.e('Sharpsell - home_screen_sync failed', e, st);
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Pipeline
  // ---------------------------------------------------------------------------

  /// Calls config → company → banners → highlights → home layout refresh.
  /// Returns structured status so blocked flows are not treated as errors.
  Future<_PipelineResult> _pipeline() async {
    final sharedSync = SharedSyncService();
    String? configErr;
    String? companyErr;
    bool blockedByPolicy = false;

    await sharedSync.callConfigApi(
      context: context,
      onSuccess: () {},
      onFailure: (error, stackTrace) {
        Log.e('Home init: config bootstrap failed', error, stackTrace);
        configErr = error.toString();
      },
    );
    if (!context.mounted) return const _PipelineResult.ok();

    // Match SyncViewModel behavior: run company flow directly and evaluate
    // update/force-logout from the fresh response (not cached prefs).
    await GetCompanyDetails.run(
      context: context,
      onSuccess: (CompanyResponse response) async {
        // Keep pref/native side-effects aligned with other flows.
        context.preferences.setCompanyInfo(response.data);
        await BindingConfigRefresh.notify();
        SharpsellPreference().setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);
        NativeChannel.enableScreenShotBasedOnGlobalValue();

        final shouldContinue = await _checkAppUpdateAndShowDialogsIfNeeded(
          companyInfo: response.data,
        );
        if (!shouldContinue) {
          blockedByPolicy = true;
        }
      },
      onFailure: (error) async {
        Log.e('Home init: company bootstrap failed - $error');
        companyErr = error;
      },
    );
    // Non-blocking: share config must not delay homescreen sync / UI.
    GetCommwizShareConfig.fetchInBackground();
    if (!context.mounted) return const _PipelineResult.ok();
    if (blockedByPolicy) return const _PipelineResult.blocked();

    final hasConfigs = context.preferences.getSmartsellConfigsData() != null;
    final hasCompany = context.preferences.getCompanyInfo() != null;
    Log.i('Home init bootstrap complete: hasConfigs=$hasConfigs hasCompany=$hasCompany');

    // After company API + update gating, run company side-effects (fonts/user props/poster URL)
    // before continuing the homescreen refresh.
    await _runCompanyPostFetchSideEffects();
    if (!context.mounted) return const _PipelineResult.ok();

    try {
      await syncViewModel.doBannerCall();
      if (!context.mounted) return const _PipelineResult.ok();
      await syncViewModel.doHighlightCall();
      if (!context.mounted) return const _PipelineResult.ok();
      await homeViewModel.syncEnd();
    } catch (e, st) {
      Log.e('Sharpsell - Home sync pipeline failed', e, st);
      if (!context.mounted) return const _PipelineResult.ok();
      _runPostLoadSideEffects();
      return _PipelineResult.error(_joinErrors(
        configErr: configErr,
        companyErr: companyErr,
        pipelineErr: e.toString(),
      )!);
    }
    if (!context.mounted) return const _PipelineResult.ok();
    _runPostLoadSideEffects();

    final joined = _joinErrors(
      configErr: configErr,
      companyErr: companyErr,
      pipelineErr: null,
    );
    if (joined == null) {
      return const _PipelineResult.ok();
    }
    return _PipelineResult.error(joined);
  }

  Future<void> _runCompanyPostFetchSideEffects() async {
    final companyInfo = context.preferences.getCompanyInfo();
    if (companyInfo == null) return;

    if (companyInfo.branding != null) {
      GetCompanyDetails.verifyAndDownloadFonts(companyInfo.branding!);
      HomeScreenShell.sendLogs("Async verifyAndDownloadFonts", "CONFIG");
    }

    await context.analytics.setUserProperty(name: "company_code", value: companyInfo.code);
    await context.analytics.setUserProperty(name: "company_name", value: companyInfo.name);

    LoginHelper.updatePosterURLOnAppConfig(posterUrl: companyInfo.global.posterUrl);
  }

  /// After fetching company info, evaluates version kill/warn + forced logout
  /// and sets [syncViewModel] state/flags accordingly.
  ///
  /// Mirrors [SyncViewModel.checkAppUpdate]: only sets state and returns — no
  /// dialogs are shown here. The caller ([home_screen_shell]) is responsible
  /// for showing dialogs via [handleBackgroundStates] when this returns `false`.
  ///
  /// Returns `false` when the app must be blocked (`infoKill`/`forceLogout`).
  Future<bool> _checkAppUpdateAndShowDialogsIfNeeded({
    CompanyInfo? companyInfo,
  }) async {
    if (!context.mounted || Config.isSdk) return true;

    syncViewModel.isAppNeedsMandatoryUpdate = false;
    syncViewModel.isAppNeedsSoftUpdate = false;
    syncViewModel.isAppNeedsForceLogout = false;

    final effectiveCompanyInfo = companyInfo ?? context.preferences.getCompanyInfo();
    if (effectiveCompanyInfo == null) return true;

    final status = await GetCompanyDetails.checkAppUpdateStatus(effectiveCompanyInfo);
    if (!context.mounted || status == null) return true;

    if (status == SyncState.infoKill || status == SyncState.infoKillForceLogout) {
      syncViewModel.isAppNeedsMandatoryUpdate = true;
      syncViewModel.state.value = status;
      return false;
    }

    if (status == SyncState.forceLogout) {
      syncViewModel.isAppNeedsForceLogout = true;
      syncViewModel.state.value = SyncState.forceLogout;
      return false;
    }

    if (status == SyncState.infoWarn) {
      // Non-blocking — shown after deeplink redirect by the shell.
      syncViewModel.isAppNeedsSoftUpdate = true;
      syncViewModel.state.value = SyncState.infoWarn;
    }

    return true;
  }

  /// Joins partial errors into a single detail string; `null` means all succeeded.
  String? _joinErrors({
    String? configErr,
    String? companyErr,
    String? pipelineErr,
  }) {
    final parts = <String>[];
    if (configErr != null) parts.add('config: $configErr');
    if (companyErr != null) parts.add('company: $companyErr');
    if (pipelineErr != null) parts.add(pipelineErr);
    if (parts.isEmpty) return null;
    return parts.join('; ');
  }

  // ---------------------------------------------------------------------------
  // Post-load side effects
  // ---------------------------------------------------------------------------

  /// Runs after the pipeline completes — uploads FCM token, refreshes watermark,
  /// initialises MoEngage, and resets toolbar animation.
  ///
  /// Deeplink (including POTD) navigation is intentionally handled by the home
  /// shell after sync completes, so that features which set `Sharpsell().deepLinkPath`
  /// (e.g. daily POTD) are applied before redirect evaluation.
  void _runPostLoadSideEffects() {
    if (!context.mounted) return;
    HomeScreenShell.sendLogs('homePostLoad', '-');
    Log.i('Sharpsell - Home post-load side effects');
    UploadFcmTokenAndDeviceDetails.upload();
    HomeScreenShell.sendLogs('UploadFcmTokenAndDeviceDetails', '-');
    context.watermarkStateNotifier.refreshWatermark('onHomeReady');
    Log.i('Sharpsell - Initializing MoEngage after home load');
    SharpsellMoEngageNotification().initialise();
    animationController.reset();
  }

  // ---------------------------------------------------------------------------
  // OLTP analytics helpers
  // ---------------------------------------------------------------------------

  void _emitStart({
    required String syncJobId,
    required bool isAutoSync,
    required int serverContentVersion,
    String? lastSuccessfulSyncIso,
  }) {
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncStartProperties(
      syncJobId: syncJobId,
      isAutoSync: isAutoSync,
      serverContentVersion: serverContentVersion,
      lastSuccessfulSyncIso: lastSuccessfulSyncIso,
    );
    context.analytics.sendEvent(Analytics.eventHomescreenSyncStart, prop);
  }

  void _emitEnd({
    required bool isAutoSync,
    required int contentVersion,
  }) {
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncEndProperties(
      syncJobId: _syncJobId!,
      isAutoSync: isAutoSync,
      contentVersion: contentVersion,
    );
    context.analytics.sendEvent(Analytics.eventHomescreenSyncEnd, prop);
  }

  void _emitFailed({
    required bool isAutoSync,
    required String errorMessage,
    int? serverContentVersion,
  }) {
    final HashMap<String, dynamic> prop = SyncOltpAnalytics.syncFailureProperties(
      isAutoSync: isAutoSync,
      errorMessage: errorMessage,
      syncJobId: _syncJobId,
      serverContentVersion: serverContentVersion,
    );
    context.analytics.sendEvent(Analytics.eventHomescreenSyncFailed, prop);
  }
}

