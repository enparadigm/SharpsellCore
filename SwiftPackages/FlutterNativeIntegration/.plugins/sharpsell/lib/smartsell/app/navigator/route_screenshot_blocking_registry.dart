/// Registry for route-based screenshot blocking.
///
/// Any module (e.g. Launchpad, or others) can register a checker via [register].
/// [SmartsellRouteObserver] calls [shouldBlockScreenshot] and blocks if any
/// registered checker returns true for the current route.
///
/// Sharpsell does not depend on feature modules; modules that need to block
/// screenshots on certain routes register their checker during [SharpsellModule.initialize].
final class RouteScreenshotBlockingRegistry {
  RouteScreenshotBlockingRegistry._();

  static final List<bool Function(String? routeName)> _checkers = [];

  /// Registers a checker. Call from [SharpsellModule.initialize] (e.g. Launchpad).
  /// Multiple modules can register; if any checker returns true, screenshot is blocked.
  static void register(bool Function(String? routeName) checker) {
    _checkers.add(checker);
  }

  /// Returns true if any registered checker says screenshot should be blocked for [routeName].
  static bool shouldBlockScreenshot(String? routeName) {
    for (final checker in _checkers) {
      if (checker(routeName)) return true;
    }
    return false;
  }
}
