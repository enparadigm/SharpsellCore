import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/module/binding_config_refresh.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_commwiz_share_config.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/sync/commands/set_prospect_data_settings_command.dart';
import 'package:sharpsell/smartsell/models/network/banners_response.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/highlights_response.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Shared sync service for common APIs and operations
///
/// Handles APIs and operations that are shared between enablement and learning sync:
/// - Config API
/// - Company details API
/// - Banners API
/// - Highlights API
///
/// This service is used by both EnablementSyncService and LearningSyncService.
class SharedSyncService {
  final SharpsellPreference _preferences;
  final RestClient _api;

  SharedSyncService({
    SharpsellPreference? preferences,
    RestClient? api,
  })  : _preferences = preferences ?? SharpsellPreference(),
        _api = api ?? SharpsellApiService().restClient;

  /// Calls the config API to get plugin-related configuration data
  ///
  /// [onSuccess] - Callback when config API succeeds
  /// [onFailure] - Callback when config API fails
  Future<void> callConfigApi({
    required Function() onSuccess,
    required Function(dynamic error, StackTrace? stackTrace) onFailure,
    BuildContext? context,
  }) async {
    // Call config API to get plugin related data's
    await _api.getConfigs().then((configResponse) async {
      // Set Config API response in shared pref
      _preferences.setSmartsellConfigsResponse(configResponse);

      // Update smartsell app text if context is provided
      if (context != null) {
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
      onSuccess();
    }).onError((error, stacktrace) {
      if (context != null) {
        CircularLoader.hide();
      }
      Log.e("Sharpsell - config API failed", error, stacktrace);
      onFailure(error, stacktrace);
    });
  }

  /// Fetches company details from the API
  ///
  /// [context] - Build context (required for GetCompanyDetails.run)
  /// [onSuccess] - Callback when company details API succeeds
  /// [onFailure] - Callback when company details API fails
  Future<void> fetchCompanyDetails({
    required BuildContext context,
    required Function(CompanyResponse) onSuccess,
    required Function(String error) onFailure,
  }) async {
    await GetCompanyDetails.run(
      context: context,
      onSuccess: (CompanyResponse response) async {
        context.preferences.setCompanyInfo(response.data);
        await BindingConfigRefresh.notify();
        _preferences.setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);
        NativeChannel.enableScreenShotBasedOnGlobalValue();

        if (response.data.branding != null) {
          GetCompanyDetails.verifyAndDownloadFonts(response.data.branding!);
          HomeScreenShell.sendLogs("Async verifyAndDownloadFonts", "CONFIG");
        }

        /// Add analytics properties
        await context.analytics.setUserProperty(name: "company_code", value: response.data.code);
        await context.analytics.setUserProperty(name: "company_name", value: response.data.name);

        /// Update Post URL on the config which is available in preference
        LoginHelper.updatePosterURLOnAppConfig(posterUrl: response.data.global.posterUrl);

        // Non-blocking: do not wait for share config before sync continues.
        GetCommwizShareConfig.fetchInBackground();

        onSuccess(response);
      },
      onFailure: onFailure,
    );
  }

  /// Fetches banners by tags
  ///
  /// Returns [BannersResponse] or null on error
  Future<BannersResponse?> fetchBanners({String tags = ""}) async {
    try {
      final response = await _api.getBannersByTags(tags: tags);
      HomeScreenShell.sendLogs("getBannersByTags", "BANNERS");
      return response;
    } catch (error, stackTrace) {
      Log.e("Sharpsell - Fetch banners failed: $error", error, stackTrace);
      return null;
    }
  }

  /// Fetches highlights by tags
  ///
  /// Returns [HighlightsResponse] or null on error
  Future<HighlightsResponse?> fetchHighlights({String tags = ""}) async {
    try {
      final response = await _api.getHighlightsByTags(tags: tags);
      HomeScreenShell.sendLogs("getHighlightsByTags", "HIGHLIGHTS");
      return response;
    } catch (error, stackTrace) {
      Log.e("Sharpsell - Fetch highlights failed: $error", error, stackTrace);
      return null;
    }
  }
}
