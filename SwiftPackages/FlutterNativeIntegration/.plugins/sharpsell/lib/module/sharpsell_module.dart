import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sharpsell/module/module_download_item.dart';
import 'package:sharpsell/module/sync_end_data.dart';

/// Contract that every optional feature module must implement to plug
/// into the Sharpsell app at build time.
///
/// Modules are registered via [ModuleRegistry] (typically from generated
/// code produced by `bin/link-company`) and discovered by the core at
/// startup, routing, logout, etc.
abstract class SharpsellModule {
  /// Unique identifier for this module (e.g. `'pitchwiz'`).
  String get name;

  /// [GoRoute]s (and sub-routes) that this module contributes to the
  /// app router. Returned list is merged into the top-level route table.
  List<RouteBase> get routes;

  /// Global providers this module needs to register at the app level.
  List<SingleChildWidget> get providers;

  /// Called once after [ModuleRegistry.initializeAll].
  /// Use for one-time setup such as registering notification handlers
  /// or lifecycle callbacks.
  Future<void> initialize();

  /// Called when the home screen is ready (after login and pending
  /// notification launch). Override to run module-specific work
  /// (e.g. check for incomplete uploads).
  Future<void> onHomeScreenReady();

  /// Called during logout so the module can clean up its own resources
  /// (dispose engines, clear its preference keys, etc.).
  Future<void> onLogout();

  /// Called when the module should release long-lived resources.
  void dispose();

  /// Called when app sync has finished. [data] carries shared state (e.g.
  /// [SyncEndData.pluginDataVersion]) so the module can refresh its widgets.
  void onSyncEnd(SyncEndData data) {}

  /// Called during app sync so the module can run its own sync (e.g. launchpad).
  /// Return [ModuleSyncResult] with [success] and optionally [downloadItems] and
  /// [allDownloadUrls]; the registry caches these for the download list and
  /// orphan cleanup. Default returns [ModuleSyncResult.empty].
  Future<ModuleSyncResult> onSync({
    required BuildContext context,
    required bool forceSync,
    required bool shouldFetchLanguages,
  }) async =>
      ModuleSyncResult.empty;

  // ── Optional widget hooks ───────────────────────────────────────────────

  /// Returns a widget for the given [pluginName] slot, or `null` if this
  /// module does not handle that slot.
  ///
  /// The module owns the full build (e.g. any [ValueListenableBuilder],
  /// [FutureBuilder], and layout). Core only supplies [context] and [params]
  /// (e.g. homeViewModel, data, cornerRadius, shadow, isInitState).
  ///
  /// Core calls this method without needing to know the concrete module type.
  Widget? getPluginBasedWidget({
    required String pluginName,
    required BuildContext context,
    Map<String, dynamic>? params,
  }) =>
      null;
}
