import 'package:flutter/widgets.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/router_commands.dart';

/// Runs optional module gates, then navigates to home when all return true.
class AppGate {
  AppGate._();

  static Future<void> goToHomeIfAllowed(
    BuildContext context, {
    String? notificationJson,
  }) async {
    if (!context.mounted) return;
    final bool allowed = await ModuleRegistry.onAppGateAll(context);
    if (!allowed || !context.mounted) return;
    RouterCommands.goToHome(context, notificationJson: notificationJson);
  }
}
