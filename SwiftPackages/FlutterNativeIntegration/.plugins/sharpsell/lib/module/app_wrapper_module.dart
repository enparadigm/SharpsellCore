import 'package:flutter/widgets.dart';

/// Optional capability for modules that need to wrap the whole app UI
/// (e.g. an app-wide overlay/banner rendered above every route).
///
/// A module implements this in addition to [SharpsellModule]; the core wraps
/// the [MaterialApp.router] builder child via [ModuleRegistry.wrapApp], applying
/// each registered [AppWrapperModule] in registration order. When no module
/// implements this, the child is returned unchanged.
abstract class AppWrapperModule {
  /// Returns [child] wrapped with this module's app-level UI.
  Widget wrapApp(BuildContext context, Widget child);
}
