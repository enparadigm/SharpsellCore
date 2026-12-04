import 'dart:async';

import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Fetches CommWiz share config and caches it in [SharpsellPreference].
///
/// Intended to run in the background during home/sync bootstrap — failures are
/// logged and never block the UI.
class GetCommwizShareConfig {
  const GetCommwizShareConfig._();

  /// Fire-and-forget entry used from home sync / company bootstrap.
  static void fetchInBackground() {
    unawaited(run());
  }

  static Future<void> run() async {
    try {
      final ShareConfigResponse response =
          await SharpsellApiService().restClient.getCommwizShareConfig();
      if (response.isSuccess && response.data != null) {
        SharpsellPreference().setCommwizShareConfig(response.data!);
        Log.i('Sharpsell - CommWiz share_config cached successfully');
      } else {
        Log.e(
          'Sharpsell - CommWiz share_config NOT success - ${response.message}',
        );
      }
    } catch (error, stackTrace) {
      Log.e(
        'Sharpsell - Error getting CommWiz share_config - $error\n\n$stackTrace',
      );
    }
  }
}
