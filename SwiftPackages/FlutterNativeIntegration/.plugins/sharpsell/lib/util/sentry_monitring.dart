import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/models/network/app_exception_request.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Singleton service class for Sentry integration.
///
/// Provides centralized error handling, logging, and crash reporting functionality
/// for Flutter applications. This service handles initialization, user context,
/// breadcrumbs, exception capture, and automatic error handling setup.
///
/// The service follows the singleton pattern to ensure a single instance
/// throughout the application lifecycle.
///
/// Example usage:
/// ```dart
/// // Initialize the service during app startup
/// await SentryService().initialize();
///
/// // Set user context
/// await SentryService().setUser(id: 'user123');
///
/// // Capture an exception
/// try {
///   // risky operation
/// } catch (e, stackTrace) {
///   await SentryService().captureException(e, stackTrace: stackTrace);
/// }
///
/// // Add breadcrumbs for context
/// SentryService().addBreadcrumb(
///   message: 'User navigated to profile',
///   category: 'navigation',
/// );
/// ```
class SentryService {
  static final SentryService _instance = SentryService._internal();

  /// Factory constructor that returns the singleton instance.
  ///
  /// This ensures that only one instance of SentryService exists
  /// throughout the application lifecycle.
  factory SentryService() => _instance;

  /// Private constructor for singleton pattern implementation.
  SentryService._internal();

  /// Flag to track whether Sentry has been initialized.
  ///
  /// Used internally to prevent multiple initialization attempts
  /// and to guard against operations before initialization.
  bool _isInitialized = false;

  /// Set from init JSON `push_error_details`. Off unless that value is true.
  bool _pushErrorDetails = false;

  /// Stops a failed [RestClient.pushErrorDetails] from posting itself again.
  bool _isReportingException = false;

  /// Initializes Sentry with configuration options.
  ///
  /// This method sets up Sentry with various options including sampling rates,
  /// performance monitoring, error handling, and replay functionality. It reads
  /// the Sentry DSN from environment variables and configures the SDK accordingly.
  ///
  /// The method is idempotent - calling it multiple times will not reinitialize
  /// Sentry if it's already been initialized. When init passed
  /// `push_error_details: true`, each exception is also POSTed to
  /// [RestClient.pushErrorDetails] without waiting for a reply. A failed POST
  /// is not reported back to Sentry.
  ///
  /// **Throws:**
  /// - [String] exception if DSN is invalid or initialization fails
  ///
  /// **Example:**
  /// ```dart
  /// // Basic initialization
  /// await SentryService().initialize();
  ///
  /// // With app runner for automatic error capture
  /// await SentryService().initialize(appRunner: () => runApp(MyApp()));
  /// ```
  /*
   * For the first time initialize will happen without SentryWidget
   * SentryWidget will help to record / take screenshot in case of any error
   * We are calling the company API in splash screen first and then
   * in the second launch we will be running the app with SentryWidget in runApp
   * */
  Future<void> initialize({required String dsn, AppRunner? appRunner}) async {
    if (_isInitialized) return;
    if (dsn.isNotEmpty) {
      try {
        await SentryFlutter.init((options) {
          options.dsn = dsn;
          // options.environment = (kDebugMode ? 'development' : 'production');
          // Errors stay mostly intact; repeated issues still group.
          // 0.3 sends 30% of error events.
          options.sampleRate = 0.3;
          // Traces are the performance quota. 0.1 is enough for trends.
          options.tracesSampleRate = 0.1;
          options.enableAutoSessionTracking = true;
          options.sendDefaultPii = true;
          options.debug = false;
          options.attachScreenshot = true;
          options.attachViewHierarchy = false;
          options.maxRequestBodySize = MaxRequestBodySize.medium;
          // Continuous replay is the expensive product. Keep a small
          // sample of sessions, and still record when an error happens.
          options.replay.sessionSampleRate = 0.1;
          options.replay.onErrorSampleRate = 0.8;
          // Configure before send callback for filtering
          options.beforeSend = (event, hint) {
            /*
          * Pass the response data if available
          * */
            // Check if the API response is present in the hint
            final response = hint.response;
            if (response != null) {
              // Attach the response body to the event's context or extra data
              event.contexts['response'] = {
                'body': response.data, // or another relevant field
              };
            }
            // Webhook failures must not drop or delay the Sentry event.
            try {
              _sendErrorReport(event);
            } catch (error) {
              debugPrint('Sharpsell - Error report webhook failed: $error');
            }
            return event;
          };
        }, appRunner: appRunner);
        _instance._isInitialized = true;
        _setupFlutterErrorHandler();
        _setupPlatformErrorHandler();
      } catch (e) {
        Log.e('Sharpsell - Failed to init sentry - DSN value is invalid');
        throw 'Sharpsell - Failed to initialize exception logger - Maybe DSN value is not valid';
      } finally {
        Log.i('Sharpsell - Sentry initialize ran completed');
      }
    }
  }

  /// Turns the exception POST on or off. Only an explicit true from init enables it.
  void setPushErrorDetails({required bool isEnabled}) {
    _pushErrorDetails = isEnabled;
  }

  /// Posts the placeholder body without delaying the Sentry event.
  ///
  /// Skipped unless [setPushErrorDetails] was enabled. Messages with no
  /// throwable are ignored. A failed POST is not reported back into Sentry.
  void _sendErrorReport(SentryEvent event) {
    if (!_pushErrorDetails || _isReportingException) return;
    final throwable = event.throwable;
    if (throwable == null) return;

    final message = (throwable as Object).toString();
    final traceback = _stackTraceText(event);
    final body = AppExceptionRequest(
      message: message,
      errorTraceback: (traceback == null || traceback.isEmpty) ? message : traceback,
    );
    _isReportingException = true;
    unawaited(_postErrorReport(body));
  }

  String? _stackTraceText(SentryEvent event) {
    final exceptions = event.exceptions;
    if (exceptions == null || exceptions.isEmpty) return null;
    final frames = exceptions.first.stackTrace?.frames;
    if (frames == null || frames.isEmpty) return null;
    return frames.map((frame) {
      final function = frame.function ?? '<unknown>';
      final file = frame.absPath ?? frame.fileName ?? '';
      final line = frame.lineNo;
      if (file.isEmpty) return function;
      if (line == null) return '$function ($file)';
      return '$function ($file:$line)';
    }).join('\n');
  }

  Future<void> _postErrorReport(AppExceptionRequest body) async {
    try {
      await SharpsellApiService().restClient.pushErrorDetails(body);
    } catch (error) {
      // Do not use Log.e: that writes back into Sentry.
      debugPrint('Sharpsell - Error report API failed: $error');
    } finally {
      _isReportingException = false;
    }
  }

  Future<void> sendSentryLogger(
      {required SentryLogType logType,
      required String message,
      Map<String, SentryAttribute>? attributes}) async {
    if (!_isInitialized) return;
    // final attributes = {
    //   'attribute1': SentryLogAttribute.string('string'),
    //   'attribute2': SentryLogAttribute.int(1),
    //   'attribute3': SentryLogAttribute.double(1.0),
    //   'attribute4': SentryLogAttribute.bool(true),
    // };
    switch (logType) {
      case SentryLogType.warn:
        Sentry.logger.error(message, attributes: attributes);
        break;
      case SentryLogType.debug:
        Sentry.logger.debug(message, attributes: attributes);
        break;
      case SentryLogType.info:
        Sentry.logger.info(message, attributes: attributes);
        break;
      case SentryLogType.error:
        Sentry.logger.error(message, attributes: attributes);
        break;
    }
  }

  /// Sets user information in the Sentry context.
  ///
  /// This information will be attached to all subsequent events and helps
  /// identify which user experienced issues. The user context persists
  /// until explicitly cleared or overwritten.
  ///
  /// **Parameters:**
  /// - [userId]: Unique identifier for the user
  ///   custom properties like subscription type, user role, etc.
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// await SentryService().setUser(
  ///   id: 'user123',
  /// );
  /// ```
  Future<void> setUser({required String userId}) async {
    if (!_isInitialized) return;
    await Sentry.configureScope((scope) {
      scope.setUser(SentryUser(id: userId));
    });
  }

  /// Clears the current user information from Sentry context.
  ///
  /// This removes all user data from the current scope, which is useful
  /// when a user logs out or when switching between different users.
  /// After calling this method, subsequent events will not include
  /// user information until [setUser] is called again.
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// // User is logging out
  /// await SentryService().clearUser();
  /// ```
  Future<void> clearUser() async {
    if (!_isInitialized) return;

    await Sentry.configureScope((scope) {
      scope.setUser(null);
    });
  }

  /// Sets a single tag in the Sentry context.
  ///
  /// Tags are key-value pairs that help categorize and filter events
  /// in the Sentry dashboard. They are useful for grouping events by
  /// feature, environment, version, etc.
  ///
  /// **Parameters:**
  /// - [key]: The tag key (should be a descriptive identifier)
  /// - [value]: The tag value
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// await SentryService().setTag('feature', 'user_authentication');
  /// await SentryService().setTag('version', '1.2.3');
  /// await SentryService().setTag('environment', 'production');
  /// ```
  Future<void> setTag(String key, String value) async {
    if (!_isInitialized) return;

    await Sentry.configureScope((scope) {
      scope.setTag(key, value);
    });
  }

  /// Sets multiple tags at once in the Sentry context.
  ///
  /// This is more efficient than calling [setTag] multiple times when
  /// you need to set several tags. All provided tags will be applied
  /// to subsequent events.
  ///
  /// **Parameters:**
  /// - [tags]: A map of tag key-value pairs to set
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// await SentryService().setTags({
  ///   'version': '1.2.3',
  ///   'platform': 'mobile',
  ///   'feature': 'checkout',
  ///   'environment': 'production',
  /// });
  /// ```
  Future<void> setTags(Map<String, String> tags) async {
    if (!_isInitialized) return;

    await Sentry.configureScope((scope) {
      for (final entry in tags.entries) {
        scope.setTag(entry.key, entry.value);
      }
    });
  }

  /// Adds a breadcrumb to the Sentry context.
  ///
  /// Breadcrumbs are a trail of events that happened prior to an issue.
  /// They help provide context about what the user was doing before
  /// an error occurred. Breadcrumbs are automatically included with
  /// all subsequent error reports.
  ///
  /// **Parameters:**
  /// - [message]: The breadcrumb message describing what happened (required)
  /// - [category]: The category of the breadcrumb (e.g., 'navigation', 'user_action', 'http')
  /// - [level]: The severity level of the breadcrumb (defaults to info)
  /// - [data]: Additional structured data associated with the breadcrumb
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// // Navigation breadcrumb
  /// SentryService().addBreadcrumb(
  ///   message: 'User navigated to profile page',
  ///   category: 'navigation',
  ///   level: SentryLevel.info,
  ///   data: {'from': '/home', 'to': '/profile'},
  /// );
  ///
  /// // User action breadcrumb
  /// SentryService().addBreadcrumb(
  ///   message: 'User clicked login button',
  ///   category: 'user_action',
  ///   data: {'button_id': 'login_btn'},
  /// );
  ///
  /// // HTTP request breadcrumb
  /// SentryService().addBreadcrumb(
  ///   message: 'API request to /users',
  ///   category: 'http',
  ///   data: {'method': 'GET', 'url': '/api/users', 'status_code': 200},
  /// );
  /// ```
  void addBreadcrumb({
    required String message,
    String? category,
    SentryLevel level = SentryLevel.info,
    Map<String, dynamic>? data,
  }) {
    if (!_isInitialized) return;
    Sentry.addBreadcrumb(Breadcrumb(
      message: message,
      category: category,
      level: level,
      data: data,
      timestamp: DateTime.now(),
    ));
  }

  /// Captures an exception and sends it to Sentry.
  ///
  /// This is the primary method for reporting errors and exceptions to Sentry.
  /// It provides rich context and customization options for better error tracking.
  /// **Returns:** A [SentryId] that can be used to reference this event,
  /// or [SentryId.empty] if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// try {
  ///   await riskyOperation();
  /// } catch (e, stackTrace) {
  ///   await SentryService().captureException(
  ///     e,
  ///     stackTrace: stackTrace,
  ///     tag: 'pitchwiz_record_failed',
  ///     extra: {
  ///       'user_id': currentUser.id,
  ///       'operation_type': 'recording'
  ///     },
  ///     level: SentryLevel.error,
  ///   );
  /// }
  /// ```
  Future<SentryId> captureException(
    dynamic exception, {
    dynamic stackTrace,
    FeatureTag? tag,
    Map<String, dynamic>? extra,
    SentryLevel level = SentryLevel.error,
    String? fingerprint,
    Scope? scope,
  }) async {
    if (!_isInitialized) {
      if (kDebugMode) {
        print('Sentry not initialized. Exception: $exception');
      }
      return const SentryId.empty();
    }

    return await Sentry.captureException(
      exception,
      stackTrace: stackTrace,
      withScope: (scope) {
        if (tag != null) {
          scope.setTag('error_tag', tag.toValue);
        }

        scope.level = level;
        if (fingerprint != null) {
          scope.fingerprint = [fingerprint];
        }
      },
    );
  }

  /// Captures a message and sends it to Sentry.
  ///
  /// Use this method for logging important information, warnings, or custom
  /// events that aren't necessarily exceptions. This is useful for tracking
  /// application flow, user actions, or business logic events.
  ///
  /// **Parameters:**
  /// - [message]: The message to capture (required)
  /// - [level]: The severity level of the message (defaults to info)
  /// - [tag]: A single tag to add specifically to this message event
  /// - [extra]: Additional context data as key-value pairs
  /// - [fingerprint]: Custom fingerprint for grouping similar events together
  ///
  /// **Returns:** A [SentryId] that can be used to reference this event,
  /// or [SentryId.empty] if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// // Info message
  /// await SentryService().captureMessage(
  ///   'User completed Pitchwiz first step recording',
  ///   level: SentryLevel.info,
  ///   tag: 'user_onboarding',
  ///   extra: {
  ///     'completion_time': '2 minutes',
  ///     'steps_completed': 5,
  ///   },
  /// );
  ///
  /// // Warning message
  /// await SentryService().captureMessage(
  ///   'API response time exceeded threshold',
  ///   level: SentryLevel.warning,
  ///   tag: 'performance',
  ///   extra: {'response_time': '5.2s', 'endpoint': '/api/users'},
  /// );
  /// ```
  Future<SentryId> captureMessage(
    String message, {
    SentryLevel level = SentryLevel.info,
    String? tag,
    Map<String, dynamic>? extra,
    String? fingerprint,
  }) async {
    if (!_isInitialized) {
      if (kDebugMode) {
        print('Sentry not initialized. Message: $message');
      }
      return const SentryId.empty();
    }

    return await Sentry.captureMessage(
      message,
      level: level,
      withScope: (scope) {
        if (tag != null) {
          scope.setTag('message_level', 'log');
          scope.setTag('message_tag', tag);
        }
        if (fingerprint != null) {
          scope.fingerprint = [fingerprint];
        }
      },
    );
  }

  /// Captures a custom event and sends it to Sentry.
  ///
  /// This method provides flexibility for creating custom Sentry events
  /// with specific structure and metadata. It's useful for tracking
  /// custom business events or complex error scenarios.
  ///
  /// **Parameters:**
  /// - [exception]: The exception or error object (optional)
  /// - [stackTrace]: The stack trace associated with the event
  /// - [level]: The severity level of the event (defaults to info)
  /// - [tag]: Tags to add to this specific event (required). Tags help
  ///   categorize and filter events in the Sentry dashboard.
  ///
  /// **Returns:** A [SentryId] that can be used to reference this event,
  /// or [SentryId.empty] if Sentry is not initialized.
  ///
  /// **Note:** The [tag] parameter is required for this method to ensure
  /// proper event categorization.
  ///
  /// **Example:**
  /// ```dart
  /// // Custom business event
  /// await SentryService().captureEvent(
  ///   null, // no exception
  ///   level: SentryLevel.info,
  ///   tag: {
  ///     'event_type': 'purchase_completed',
  ///     'payment_method': 'credit_card',
  ///     'product_category': 'electronics',
  ///   },
  /// );
  ///
  /// // Custom error event with exception
  /// await SentryService().captureEvent(
  ///   customException,
  ///   stackTrace: stackTrace,
  ///   level: SentryLevel.error,
  ///   tag: {
  ///     'component': 'payment_processor',
  ///     'error_type': 'validation_failed',
  ///   },
  /// );
  /// ```
  Future<SentryId> captureEvent(
    dynamic exception, {
    dynamic stackTrace,
    SentryLevel level = SentryLevel.info,
    required Map<String, String> tag,
  }) async {
    if (!_isInitialized) {
      return const SentryId.empty();
    }

    // Create an event
    final event = SentryEvent(
      throwable: exception,
      level: level,
      tags: tag,
    );

    // Add stack trace if provided
    if (stackTrace != null) {
      event.contexts['stacktrace'] = stackTrace.toString();
    }

    return await Sentry.captureEvent(event);
  }

  /// Sets up automatic Flutter framework error handling.
  ///
  /// This private method configures Flutter to automatically capture and
  /// report framework errors (like widget build errors, rendering errors,
  /// etc.) to Sentry. It overrides Flutter's default error handler to
  /// ensure all framework-level errors are captured.
  ///
  /// The method:
  /// - Captures the exception and stack trace
  /// - Adds contextual information (library, context)
  /// - Sends the error to Sentry with appropriate hints
  /// - Still presents the error in debug mode for local development
  ///
  /// **Note:** This is called automatically during initialization if enabled.
  void _setupFlutterErrorHandler() {
    FlutterError.onError = (FlutterErrorDetails details) {
      debugPrint('Sharpsell - Capturing Flutter error: ${details.exception}');
      debugPrint('Sharpsell - Stack${details.stack}');

      // Filter out network image loading errors with invalid file:/// URIs
      if (_shouldIgnoreError(details)) {
        // Still report to Flutter's console for local debugging
        FlutterError.presentError(details);
        return;
      }

      Sentry.captureException(
        details.exception,
        stackTrace: details.stack,
        hint: Hint.withMap({
          'originalContext': details.context?.toString() ?? 'unknown',
          'library': details.library ?? 'unknown',
        }),
      );

      // Still report to Flutter's console for local debugging
      FlutterError.presentError(details);
    };
  }

  /// Checks if an error should be ignored and not sent to Sentry.
  ///
  /// This method filters out common, non-critical errors that don't need
  /// to be tracked in Sentry, such as network image loading errors with
  /// invalid URIs.
  ///
  /// **Parameters:**
  /// - [details]: The Flutter error details to check
  ///
  /// **Returns:** `true` if the error should be ignored, `false` otherwise
  bool _shouldIgnoreError(FlutterErrorDetails details) {
    final exceptionString = details.exception.toString();
    final stackString = details.stack?.toString() ?? '';

    // Ignore network image errors with invalid file:/// URIs
    // The error message contains "No host specified in URI file:///"
    final hasInvalidFileUri = exceptionString.contains('No host specified in URI file:///');

    // Check if the error originates from NetworkImage based on stack trace
    final isFromNetworkImage = stackString.contains('NetworkImage') ||
        stackString.contains('_network_image_io.dart') ||
        stackString.contains('NetworkImage._loadAsync') ||
        stackString.contains('NetworkImage.loadImage');

    // Ignore if it's the specific file:/// URI error, especially from NetworkImage
    if (hasInvalidFileUri) {
      // Always ignore this specific error, but especially if it's from NetworkImage
      return true;
    }

    // Also ignore other file:/// related errors from NetworkImage
    if (isFromNetworkImage && exceptionString.contains('file:///')) {
      return true;
    }

    // Add more error patterns to ignore here if needed
    return false;
  }

  /// Sets up automatic platform error handling.
  ///
  /// This private method configures handlers for platform-level errors
  /// that occur outside of the Flutter framework, such as:
  /// - Native iOS/Android crashes
  /// - Platform channel communication errors
  /// - System-level errors
  ///
  /// The method sets up two types of handlers:
  /// 1. **PlatformDispatcher.onError**: Catches errors from the platform dispatcher
  /// 2. **Platform channel handler**: Listens for native crash reports
  ///
  /// **Platform Dispatcher Handler:**
  /// - Captures errors that bubble up from the platform
  /// - Includes source information and handling status
  /// - Returns true to indicate the error has been handled
  ///
  /// **Platform Channel Handler:**
  /// - Listens on the 'crash-handling' channel for native errors
  /// - Decodes error messages from native code
  /// - Reports native platform errors to Sentry
  ///
  /// **Note:** This is called automatically during initialization if enabled.
  void _setupPlatformErrorHandler() {
    PlatformDispatcher.instance.onError = (error, stack) {
      debugPrint('Capturing platform error: $error');

      Sentry.captureException(
        error,
        stackTrace: stack,
        hint: Hint.withMap({
          'source': 'platform_dispatcher',
          'isHandled': 'true',
        }),
      );

      // Return true to indicate the error has been handled
      return true;
    };

    // Listen for errors on platform channels
    ServicesBinding.instance.defaultBinaryMessenger.setMessageHandler(
      'crash-handling',
      (ByteData? message) async {
        if (message != null) {
          final errorData = const StandardMessageCodec().decodeMessage(message);
          if (errorData is Map && errorData.containsKey('error')) {
            Sentry.captureMessage(
              'Native platform error',
              level: SentryLevel.error,
            );
          }
        }
        return null;
      },
    );
  }

  /// Closes the Sentry client and cleans up resources.
  ///
  /// This method should be called when the application is shutting down
  /// to ensure all pending events are sent to Sentry and resources are
  /// properly cleaned up.
  ///
  /// After calling this method:
  /// - All pending events will be flushed to Sentry
  /// - The Sentry client will be closed
  /// - The service will be marked as not initialized
  /// - Subsequent calls to other methods will be ignored
  ///
  /// **Note:** This method does nothing if Sentry is not initialized.
  ///
  /// **Example:**
  /// ```dart
  /// // During app shutdown
  /// await SentryService().close();
  /// ```
  Future<void> close() async {
    if (!_isInitialized) return;

    await Sentry.close();
    _isInitialized = false;
  }

  /// Checks if the Sentry service has been initialized.
  ///
  /// This getter returns `true` if Sentry has been successfully initialized
  /// and is ready to capture events, or `false` otherwise.
  ///
  /// **Returns:** `true` if Sentry is initialized and ready to use, `false` otherwise.
  ///
  /// **Example:**
  /// ```dart
  /// if (SentryService().isInitialized) {
  ///   await SentryService().captureMessage('App started successfully');
  /// } else {
  ///   print('Sentry not initialized yet');
  /// }
  /// ```
  bool get isInitialized => _isInitialized;
}

class SentryManualException implements Exception {
  final dynamic message;

  const SentryManualException({
    required this.message,
  });

  @override
  String toString() => 'SentryManualException: $message';
}

enum SentryLogType { warn, debug, info, error }

enum FeatureTag {
  login,
  home,
  sync,
  potd,
  profile,
  marketingCollateral,
  salesBundles,
  customerPresentations,
  timerChallenge,
  launchPad,
  webView,
  pitchwiz,
  pitchwizReviewerDashboard,
  insights,
  jailBroke,
  deeplink,
  copilot,
  lms,
  commwiz,
  superset,
  unknown,
  draggableActionButton,
  binding,
}

//todo: move this to modern pattern once updated to dart 3
extension FeatureTagValue on FeatureTag {
  String get toValue {
    switch (this) {
      case FeatureTag.login:
        return 'login';
      case FeatureTag.home:
        return 'home';
      case FeatureTag.sync:
        return 'sync';
      case FeatureTag.potd:
        return 'potd';
      case FeatureTag.profile:
        return 'profile';
      case FeatureTag.marketingCollateral:
        return 'marketing_collateral';
      case FeatureTag.salesBundles:
        return 'sales_bundles';
      case FeatureTag.customerPresentations:
        return 'customer_presentations';
      case FeatureTag.timerChallenge:
        return 'timer_challenge';
      case FeatureTag.launchPad:
        return 'launchPad';
      case FeatureTag.webView:
        return 'webView';
      case FeatureTag.pitchwiz:
        return 'pitchwiz';
      case FeatureTag.pitchwizReviewerDashboard:
        return 'pitchwiz_reviewer_dashboard';
      case FeatureTag.insights:
        return 'insights';
      case FeatureTag.jailBroke:
        return 'jailBroke';
      case FeatureTag.deeplink:
        return 'deeplink';
      case FeatureTag.draggableActionButton:
        return 'draggable_action_button';
      case FeatureTag.binding:
        return 'binding';
      case FeatureTag.copilot:
        return 'coPilot';
      case FeatureTag.lms:
        return 'lms';
      case FeatureTag.commwiz:
        return 'commwiz';
      case FeatureTag.superset:
        return 'superset';
      case FeatureTag.unknown:
        return 'unknown';
    }
  }
}
