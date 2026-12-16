import 'package:flutter/widgets.dart';

/// Optional capability for modules that must run after login and before home.
///
/// Return `false` to block home (typically after logout). Modules that do not
/// implement this are skipped.
abstract class AppGateModule {
  Future<bool> onAppGate(BuildContext context);
}
