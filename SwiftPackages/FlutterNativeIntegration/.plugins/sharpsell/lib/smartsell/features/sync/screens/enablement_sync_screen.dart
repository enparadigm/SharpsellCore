import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart';

/// Enablement plugin sync UI (loader + [PluginSync.runEnablement]).
class EnablementSyncScreen extends BaseSyncScreen {
  const EnablementSyncScreen({
    required super.parentContext,
    required super.onSyncFinished,
    super.key,
    super.pluginName,
  });

  @override
  Future<PluginSyncOutcome> performSync(BuildContext context) {
    return PluginSync.runEnablement(context);
  }

  @override
  State<EnablementSyncScreen> createState() => _EnablementSyncScreenState();
}

class _EnablementSyncScreenState extends BaseSyncScreenState<EnablementSyncScreen> {}
