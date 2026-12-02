import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

class Log {
  static final Log _singleton = Log._internal();
  late Logger _logger;

  factory Log() {
    return _singleton;
  }

  Log._internal() {
    _logger = Logger();
  }

  static void enableLogsInProductionSdk({required bool shouldEnable}) {
    if (kDebugMode) return;
    if (shouldEnable) {
      Log()._logger = Logger(filter: ProductionFilter());
      Log.i("Sharpsell - Logs Enabled");
    } else {
      Log()._logger = Logger(filter: DevelopmentFilter());
    }
  }

  //verbose
  static void v(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (!UniversalPlatform.isWeb) {
      Log()._logger.v(message);
    } else {
      print(message);
    }
  }

  //debug
  static void d(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (!UniversalPlatform.isWeb) {
      Log()._logger.d(message);
    } else {
      print(message);
    }
    try{
      final errorMessage = message as String;
      SentryService().sendSentryLogger(
        logType: SentryLogType.debug,
        message: errorMessage,
        attributes: {
          "stacktrace" : SentryAttribute.string(stackTrace.toString()),
        },
      );
    } catch (_){}
  }

  //info
  static void i(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (!UniversalPlatform.isWeb) {
      Log()._logger.i(message);
    } else {
      print(message);
    }
    try{
      final errorMessage = message as String;
      SentryService().sendSentryLogger(
        logType: SentryLogType.info,
        message: errorMessage,
        attributes: {
          "stacktrace" : SentryAttribute.string(stackTrace.toString()),
        },
      );
    } catch (_){}
  }

  //warning
  static void w(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (!UniversalPlatform.isWeb) {
      Log()._logger.w(message);
    } else {
      print(message);
    }
    try{
      final errorMessage = message as String;
      SentryService().sendSentryLogger(
          logType: SentryLogType.warn,
          message: errorMessage,
          attributes: {
            "stacktrace" : SentryAttribute.string(stackTrace.toString()),
          },
      );
    } catch (_){}
  }

  //error
  static void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (!UniversalPlatform.isWeb) {
      Log()._logger.e(message, error: error, stackTrace: stackTrace);
    } else {
      print(message);
    }
    try{
      final errorMessage = message as String;
      SentryService().sendSentryLogger(
        logType: SentryLogType.error,
        message: errorMessage,
        attributes: {
          "stacktrace" : SentryAttribute.string(stackTrace.toString()),
        },
      );
    } catch (_){}

  }
}
