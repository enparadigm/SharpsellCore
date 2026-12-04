import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

/// One-off wrapper for [ModuleRegistry.initializeAll] with run-once and error logging.
///
/// Use from contexts that need module init without going through the main app path
/// (e.g. admin preview screens). Safe to call multiple times; actual init runs once per process.
class ModuleInitialization {
  ModuleInitialization._();

  static bool _done = false;

  /// Ensures [ModuleRegistry.initializeAll] has been run once. Logs and swallows errors.
  /// [logContext] is included in the error message (e.g. "Admin login preview").
  static Future<void> ensureOnce({String? logContext}) async {
    if (_done) return;
    try {
      await ModuleRegistry.initializeAll();
      _done = true;
    } catch (e, st) {
      Log.e(
        'Sharpsell - ${logContext ?? 'Module'}: ModuleRegistry.initializeAll() failed',
        e,
        st,
      );
    }
  }
}
