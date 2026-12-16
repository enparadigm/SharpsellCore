import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/models/network/plugin_consent_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/consent_popup.dart';

enum ConsentPlugin {
  pitchWiz('pitch_wiz'),
  insights('insights'),
  copilot('copilot'),
  lms('lms');

  const ConsentPlugin(this.apiValue);

  /// Value sent as `plugin_name` to the consent APIs.
  final String apiValue;
}

class ConsentGate {
  ConsentGate._();

  /// Returns true if the user may proceed (already agreed or agrees now).
  /// On any API error, returns true without showing the popup.
  static Future<bool> ensureConsent(
    BuildContext context, {
    required ConsentPlugin plugin,
  }) async {
    final pluginName = plugin.apiValue;
    try {
      if (!await SharpsellApiService().isInternetConnected()) {
        Log.w('ConsentGate: no internet, skipping consent check for $pluginName');
        return true;
      }

      final response =
          await SharpsellApiService().restClient.getPluginConsent(pluginName);

      if (response.data?.isAgreed == true) {
        return true;
      }

      if (!context.mounted) {
        return false;
      }

      final consentMessages = response.data?.consentMessage ?? [];
      if (consentMessages.isEmpty) {
        Log.w('ConsentGate: empty consent message for $pluginName, allowing access');
        return true;
      }

      final agreed = await showDialog<bool>(
        context: context,
        useRootNavigator: false,
        barrierDismissible: false,
        builder: (dialogContext) {
          return ConsentPopup(
            consentMessages: consentMessages,
            onAgree: () =>
                RouterCommands.pop(dialogContext, pathParameters: true),
            onDisagree: () =>
                RouterCommands.pop(dialogContext, pathParameters: false),
          );
        },
      );

      if (agreed == null) {
        return false;
      }

      try {
        await SharpsellApiService().restClient.patchPluginConsent(
          PatchPluginConsentRequest(
            pluginName: pluginName,
            isAccepted: agreed,
          ),
        );
      } catch (e, s) {
        Log.e('ConsentGate: failed to patch consent for $pluginName - $e');
        Log.e('ConsentGate stack trace: $s');
      }

      return agreed;
    } catch (e, s) {
      Log.e('ConsentGate: consent check failed for $pluginName - $e');
      Log.e('ConsentGate stack trace: $s');
      return true;
    }
  }
}
