import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

/// After a successful sync, the next open of the same plugin family can skip
/// the sync screen briefly so version APIs are not hit in a tight loop
/// (rate limiting). New opens after the window show the sync flow again as usual.
class SyncNavigationCooldown {
  SyncNavigationCooldown._();

  static const Duration interceptQuietPeriod = Duration(seconds: 2);

  static DateTime? _enablementQuietUntil;
  static DateTime? _learningQuietUntil;

  static void markEnablementSynced() {
    _enablementQuietUntil = DateTime.now().add(interceptQuietPeriod);
    Log.d(
      'SyncNavigationCooldown: markEnablementSynced → quiet until '
      '$_enablementQuietUntil (${interceptQuietPeriod.inSeconds}s window)',
    );
  }

  static void markLearningSynced() {
    _learningQuietUntil = DateTime.now().add(interceptQuietPeriod);
    Log.d(
      'SyncNavigationCooldown: markLearningSynced → quiet until '
      '$_learningQuietUntil (${interceptQuietPeriod.inSeconds}s window)',
    );
  }

  /// Toolbar / homescreen full sync updates enablement DB and may refresh LP.
  static void markFullContentSynced() {
    final until = DateTime.now().add(interceptQuietPeriod);
    _enablementQuietUntil = until;
    _learningQuietUntil = until;
    Log.d(
      'SyncNavigationCooldown: markFullContentSynced → enablement & learning '
      'quiet until $until (${interceptQuietPeriod.inSeconds}s window)',
    );
  }

  static bool shouldDeferEnablementIntercept() {
    final until = _enablementQuietUntil;
    final defer = until != null && DateTime.now().isBefore(until);
    if (defer) {
      final secs = until.difference(DateTime.now()).inSeconds;
      Log.d(
        'SyncNavigationCooldown: defer enablement intercept '
        '(${secs.clamp(0, 86400)}s left until $until)',
      );
    }
    return defer;
  }

  static bool shouldDeferLearningIntercept() {
    final until = _learningQuietUntil;
    final defer = until != null && DateTime.now().isBefore(until);
    if (defer) {
      final secs = until.difference(DateTime.now()).inSeconds;
      Log.d(
        'SyncNavigationCooldown: defer learning intercept '
        '(${secs.clamp(0, 86400)}s left until $until)',
      );
    }
    return defer;
  }
}
