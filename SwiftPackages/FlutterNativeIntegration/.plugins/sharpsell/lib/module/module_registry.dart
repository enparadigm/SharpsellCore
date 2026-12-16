import 'package:go_router/go_router.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sharpsell/module/app_gate_module.dart';
import 'package:sharpsell/module/app_wrapper_module.dart';
import 'package:sharpsell/module/module_download_item.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/sharpsell_module.dart';
import 'package:sharpsell/module/sync_end_data.dart';
import 'package:flutter/widgets.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

/// Central registry for optional feature modules.
///
/// Modules are registered at app startup (from the generated
/// `registered_modules.dart` in this folder) and queried by the core for routes,
/// providers, lifecycle hooks, etc.
class ModuleRegistry {
  ModuleRegistry._();

  static final List<SharpsellModule> _modules = [];

  /// Cached from last [onSyncAll]; used by [getDownloadItemsFromAllModules]
  /// and [getAllDownloadUrlsFromAllModules].
  static List<ModuleDownloadItem> _lastSyncDownloadItems = [];
  static Set<String> _lastSyncDownloadUrls = {};

  /// Register a [module]. Duplicates (same [SharpsellModule.name]) are
  /// silently ignored.
  static void register(SharpsellModule module) {
    if (!_modules.any((m) => m.name == module.name)) {
      _modules.add(module);
    }
  }

  /// All routes contributed by registered modules, suitable for
  /// spreading into a [GoRouter] route list.
  static List<RouteBase> get allRoutes => _modules.expand((m) => m.routes).toList();

  /// All app-level providers contributed by registered modules.
  static List<SingleChildWidget> get allProviders => _modules.expand((m) => m.providers).toList();

  /// Whether the given [module] has been registered (i.e. is compiled into
  /// this build).
  static bool isAvailable(SharpsellModuleName module) =>
      _modules.any((m) => m.name == module.value);

  /// Return the registered [SharpsellModule] for [module], or `null` if it
  /// has not been registered.
  static SharpsellModule? getModule(SharpsellModuleName module) {
    for (final m in _modules) {
      if (m.name == module.value) return m;
    }
    return null;
  }

  /// Unmodifiable view of all registered modules.
  static List<SharpsellModule> get allModules => List.unmodifiable(_modules);

  /// Call [SharpsellModule.initialize] on every registered module.
  static Future<void> initializeAll() async {
    for (final m in _modules) {
      await m.initialize();
    }
  }

  /// Call [AppGateModule.onAppGate] on every registered module that implements
  /// it. The first `false` stops the chain so later modules do not run.
  static Future<bool> onAppGateAll(BuildContext context) async {
    for (final m in _modules) {
      if (m is AppGateModule) {
        try {
          final bool allowed = await (m as AppGateModule).onAppGate(context);
          if (!allowed) return false;
        } catch (e) {
          await SentryService().captureException(e,tag: FeatureTag.binding);
          return false;
        }
      }
    }
    return true;
  }

  /// Call [SharpsellModule.onHomeScreenReady] on every registered module.
  /// Errors in individual modules are caught so one failure does not block
  /// others.
  static Future<void> onHomeScreenReadyAll() async {
    for (final m in _modules) {
      try {
        await m.onHomeScreenReady();
      } catch (_) {}
    }
  }

  /// Call [SharpsellModule.onLogout] on every registered module.
  static Future<void> onLogoutAll() async {
    for (final m in _modules) {
      await m.onLogout();
    }
  }

  /// Call [SharpsellModule.onSyncEnd] on every registered module with [data].
  /// Use after sync completes so modules can refresh their plugin widgets.
  static void onSyncEndAll(SyncEndData data) {
    for (final m in _modules) {
      try {
        m.onSyncEnd(data);
      } catch (_) {}
    }
  }

  /// Call [SharpsellModule.onSync] on every registered module during sync.
  /// Caches each module's [ModuleSyncResult.downloadItems] and
  /// [allDownloadUrls] for [getDownloadItemsFromAllModules] and
  /// [getAllDownloadUrlsFromAllModules]. Returns [false] if any module fails.
  static Future<bool> onSyncAll({
    required BuildContext context,
    required bool forceSync,
    required bool shouldFetchLanguages,
  }) async {
    final List<ModuleDownloadItem> items = [];
    final Set<String> urls = {};
    for (final m in _modules) {
      try {
        final result = await m.onSync(
          context: context,
          forceSync: forceSync,
          shouldFetchLanguages: shouldFetchLanguages,
        );
        if (!result.success) return false;
        items.addAll(result.downloadItems);
        urls.addAll(result.allDownloadUrls);
      } catch (_) {
        return false;
      }
    }
    _lastSyncDownloadItems = items;
    _lastSyncDownloadUrls = urls;
    return true;
  }

  /// Download items from the last [onSyncAll] run (all modules combined).
  static Future<List<ModuleDownloadItem>> getDownloadItemsFromAllModules() async {
    return Future.value(_lastSyncDownloadItems);
  }

  /// Wraps [child] with every registered [AppWrapperModule]'s app-level UI,
  /// applied in module registration order. Returns [child] unchanged when no
  /// registered module wraps the app.
  static Widget wrapApp(BuildContext context, Widget child) {
    Widget result = child;
    for (final m in _modules) {
      if (m is AppWrapperModule) {
        result = (m as AppWrapperModule).wrapApp(context, result);
      }
    }
    return result;
  }

  /// All download URLs from the last [onSyncAll] run (all modules combined).
  static Future<Set<String>> getAllDownloadUrlsFromAllModules() async {
    return Future.value(Set<String>.from(_lastSyncDownloadUrls));
  }

  /// Call [SharpsellModule.dispose] on every registered module.
  static void disposeAll() {
    for (final m in _modules) {
      m.dispose();
    }
  }
}
