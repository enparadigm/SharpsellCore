import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';

typedef _Plugin = (String name, PluginType type);

/// Resolves plugin type and plugin name from route paths.
///
/// Single map [_routeToPlugin] is the only source of truth:
/// each route maps directly to its plugin name and type.
class PluginTypeResolver {
  static const _e = PluginType.enablement;
  static const _l = PluginType.learning;

  static const Map<String, _Plugin> _routeToPlugin = {
    // Enablement (sync-dependent: data loaded from local DB)
    AppRouter.productBundle: ('product_bundle', _e),
    AppRouter.mcDirectory: ('marketing_collateral', _e),
    /// Poster personalise & share — same local DB as marketing collateral.
    AppRouter.mcPoster: ('marketing_collateral', _e),
    AppRouter.mcVideo: ('marketing_collateral', _e),
    AppRouter.mcPdf: ('marketing_collateral', _e),
    AppRouter.productPresentationInput: ('customer_presentation', _e),
    AppRouter.productPresentationOutput: ('customer_presentation', _e),
    AppRouter.quickLinks: ('quick_links', _e),

    // Learning (sync-dependent: data loaded from local DB)
    AppRouter.yourProgress: ('your_progress', _l),
    AppRouter.courses: ('launchpad', _l),
    AppRouter.topics: ('launchpad', _l),
    AppRouter.subtopic: ('launchpad', _l),
    AppRouter.independentSubtopic: ('launchpad', _l),
    AppRouter.myCertificates: ('launchpad', _l),
    AppRouter.certificateDetails: ('launchpad', _l),
  };

  /// Resolves a route path to its matching plugin record.
  /// Handles normalization, exact matches, and path-segment prefix matches.
  static _Plugin? _resolve(String routePath) {
    if (routePath.isEmpty) return null;

    final normalized = routePath.replaceAll(RegExp(r'^/|/$'), '');

    final exact = _routeToPlugin[normalized];
    if (exact != null) return exact;

    for (final entry in _routeToPlugin.entries) {
      if (normalized.startsWith('${entry.key}/')) {
        return entry.value;
      }
    }

    return null;
  }

  /// Gets plugin type from route path.
  static PluginType? getPluginTypeFromRoute(String routePath) {
    final plugin = _resolve(routePath);
    if (plugin != null) return plugin.$2;

    if (routePath.contains(AppRouter.externalPlugin)) {
      return PluginType.enablement;
    }

    Log.d('PluginTypeResolver: Unknown route path: $routePath');
    return null;
  }

  /// Gets plugin name (widget name) from route path.
  static String? getPluginNameFromRoute(String routePath) {
    final plugin = _resolve(routePath);
    if (plugin != null) return plugin.$1;

    final normalized = routePath.replaceAll(RegExp(r'^/|/$'), '');
    if (normalized.contains(AppRouter.externalPlugin)) {
      final parts = normalized.split('/');
      if (parts.length > 2 && parts[0] == AppRouter.externalPlugin) {
        return parts[1];
      }
    }

    Log.d('PluginTypeResolver: Unknown plugin name for route: $routePath');
    return null;
  }
}
