import 'package:flutter/foundation.dart';

/// Data passed to each module when app sync has finished.
///
/// Core calls [ModuleRegistry.onSyncEndAll] with this after sync completes.
/// Modules can use it to refresh their plugin widgets (e.g. increment
/// [pluginDataVersion] so [getPluginBasedWidget] refetches).
class SyncEndData {
  /// Increment to signal plugin widgets that they should refetch their data.
  final ValueNotifier<int> pluginDataVersion;

  const SyncEndData({required this.pluginDataVersion});
}
