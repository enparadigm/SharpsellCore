import 'dart:async';

import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

/// Logs a CommWiz failure and reports it to Sentry without blocking the UI.
void reportCommwizFailure(
  String operation,
  Object error,
  StackTrace stackTrace, {
  Map<String, dynamic>? extra,
}) {
  Log.e('Sharpsell - Commwiz: $operation failed', error, stackTrace);
  unawaited(
    SentryService().captureException(
      error,
      stackTrace: stackTrace,
      tag: FeatureTag.commwiz,
      extra: <String, dynamic>{
        'operation': operation,
        if (extra != null) ...extra,
      },
    ),
  );
}
