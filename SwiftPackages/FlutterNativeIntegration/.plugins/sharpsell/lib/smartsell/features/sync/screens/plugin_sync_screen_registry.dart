import 'package:flutter/widgets.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart';

/// Registry of sync overlay screens keyed by [PluginType].
///
/// Core must not import optional modules directly. Optional modules register
/// their sync overlays during module initialization.
typedef PluginSyncScreenBuilder = Widget Function(
  BuildContext parentContext,
  ValueChanged<PluginSyncOutcome> onSyncFinished,
);

class PluginSyncScreenRegistry {
  PluginSyncScreenRegistry._();

  static final Map<PluginType, PluginSyncScreenBuilder> _builders = {};

  static void register(PluginType type, PluginSyncScreenBuilder builder) {
    _builders[type] = builder;
  }

  static PluginSyncScreenBuilder? getBuilder(PluginType type) => _builders[type];
}

