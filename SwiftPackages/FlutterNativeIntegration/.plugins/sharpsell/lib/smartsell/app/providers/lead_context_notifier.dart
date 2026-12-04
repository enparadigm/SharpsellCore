import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Payload stored in lead context for analytics or downstream use.
///
/// Keys: correlation_id, expiry_timestamp, first_name, last_name, phone, context, salutation.
class LeadContextPayload {
  /// Correlation identifier for this lead context session.
  final String correlationId;

  /// Context expiry timestamp in ISO-8601 UTC format.
  final String? expiryTimestamp;

  /// Lead first name.
  final String firstName;

  /// Lead last name.
  final String lastName;

  /// Lead phone number.
  final String phone;

  /// Raw base64-encoded context payload received from LMS.
  final String context;

  /// Lead salutation (e.g. "Mr", "Ms"). Null when not provided by the backend.
  final String? salutation;

  const LeadContextPayload({
    required this.correlationId,
    this.expiryTimestamp,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.context,
    this.salutation,
  });

  /// Map suitable for analytics or API (e.g. `ctx_<correlation_id>` payload body).
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlation_id': correlationId,
      'expiry_timestamp': expiryTimestamp,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'context': context,
      'salutation': salutation,
    };
  }

  /// Lead full name built from first name and last name.
  String get displayName => '$firstName $lastName'.trim();

  /// Context key for this payload (e.g. "ctx_2507903e").
  String get contextKey => 'ctx_$correlationId';
}

/// Stores and manages the time-boxed lead context state.
///
/// Owns the context timer, activity tracking, and expiry state so UI can
/// render the banner and expiry dialog without duplicating business logic.
class LeadContextNotifier extends ChangeNotifier {
  /// Default duration used when no custom duration is provided.
  static const Duration defaultContextDuration = Duration(seconds: 30);

  /// Internal timer that ends the active context window.
  Timer? _expiryTimer;

  /// Internal timer that ticks to update the remaining time UI.
  Timer? _tickTimer;

  /// Full context payload for analytics with new LMS context keys.
  LeadContextPayload? _contextPayload;

  /// Lead label from ui config.
  String? _leadLabel;

  /// The timestamp when the context started.
  DateTime? _startedAt;

  /// The timestamp when the context will expire.
  DateTime? _expiresAt;

  /// The timestamp of the most recent activity.
  DateTime? _lastActivityAt;

  /// Whether a context is currently active.
  bool _isActive = false;

  /// Whether the lead context banner (and expiry toast) should be shown.
  ///
  /// When `false`, the context is still tracked and passed to analytics and the
  /// confirm API, but no banner or expiry toast is rendered.
  bool _showBanner = true;

  /// Whether the last context ended due to expiry.
  bool _isExpired = false;

  /// Whether the expiry dialog has already been shown.
  bool _hasShownExpiryDialog = false;

  bool _showTimerChip = false;

  /// Monotonic token for LMS refresh requests.
  ///
  /// Incremented whenever a caller requests LMS screens to refresh after
  /// navigation back from non-LMS routes or overlay-driven redirects.
  int _lmsRefreshToken = 0;

  /// Full context payload (correlation_id, expiry_timestamp, first_name, last_name, phone, context).
  LeadContextPayload? get contextPayload => _contextPayload;

  /// Context data as a map keyed by [LeadContextPayload.contextKey] for analytics.
  /// Example: { "ctx_<correlation_id>": { "correlation_id": "...", ... } }
  Map<String, Map<String, dynamic>>? get contextData {
    final LeadContextPayload? p = _contextPayload;
    if (p == null) return null;
    return <String, Map<String, dynamic>>{p.contextKey: p.toMap()};
  }

  /// Whether a context is currently active.
  bool get isActive => _isActive;

  /// Whether the context has expired and needs user action.
  bool get isExpired => _isExpired;

  /// Whether the banner should be displayed.
  ///
  /// Banner remains visible even after expiry and hides only when context is
  /// explicitly cleared (e.g. close button). When [showBanner] is `false`, the
  /// banner stays hidden even though context data is still tracked.
  bool get shouldShowBanner => _contextPayload != null && _showBanner;

  /// Whether the banner/expiry toast UI is enabled for the active context.
  ///
  /// Context is still maintained and forwarded to analytics / confirm API when
  /// this is `false`; only the banner and expiry toast are suppressed.
  bool get showBanner => _showBanner;
  String? get leadLabel => _leadLabel;

  /// Whether the expiry dialog should be shown.
  bool get shouldShowExpiryDialog => _isExpired && !_hasShownExpiryDialog;

  bool get showTimerChip => _showTimerChip;

  /// Latest LMS refresh token value.
  ///
  /// LMS screens can compare this value against their last handled token and
  /// refresh exactly once per new token.
  int get lmsRefreshToken => _lmsRefreshToken;

  /// The remaining time before expiry.
  Duration? get remainingTime {
    final DateTime? expiresAt = _expiresAt;
    if (expiresAt == null) return null;
    final diff = expiresAt.difference(DateTime.now());
    if (diff.isNegative) return Duration.zero;
    return diff;
  }

  /// The timestamp of the most recent activity.
  DateTime? get lastActivityAt => _lastActivityAt;

  /// Starts a new context window for the given lead.
  ///
  /// Replaces any existing context and resets the expiry dialog state.
  /// Reads the base64-encoded context JSON and builds [contextPayload] /
  /// [contextData] with correlation_id, expiry_timestamp, first_name, last_name, phone, context.
  void startContext({
    required String encodedContext,
    required leadLabel,
    bool showBanner = true,
  }) {
    _clearTimer();
    _leadLabel = leadLabel;
    _showBanner = showBanner;
    final Map<String, dynamic> contextMap = _decodeContextMap(encodedContext);
    // final DateTime nowUtc = DateTime.now().toUtc();
    final DateTime? expiresAtUtc = _parseExpiryTimestamp(contextMap['expiry_timestamp']);
    _showTimerChip = expiresAtUtc != null;
    final String resolvedCorrelationId = _readString(
      contextMap['correlation_id'],
      fallback: '${DateTime.now().microsecondsSinceEpoch}',
    );
    final String firstName = _readString(contextMap['first_name']);
    final String lastName = _readString(contextMap['last_name']);
    final String phone = _readString(contextMap['phone']);
    final String rawSalutation = _readString(contextMap['salutation']);
    final String? salutation = rawSalutation.isNotEmpty ? rawSalutation : null;
    final LeadContextPayload payload = LeadContextPayload(
      correlationId: resolvedCorrelationId,
      expiryTimestamp: expiresAtUtc?.toIso8601String(),
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      context: encodedContext,
      salutation: salutation,
    );

    _contextPayload = payload;
    _startedAt = DateTime.now();
    final DateTime? expiresAtLocal = expiresAtUtc?.toLocal();
    _expiresAt = expiresAtLocal;
    _lastActivityAt = _startedAt;
    final Duration? remainingDuration = expiresAtLocal?.difference(DateTime.now());
    _isActive = remainingDuration != null ? remainingDuration > Duration.zero : false;
    _isExpired = !_isActive;
    _hasShownExpiryDialog = false;
    if (_isActive) {
      _expiryTimer = Timer(
        remainingDuration!,
        _handleExpiry,
      );
      _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!_isActive || _expiresAt == null) {
          _tickTimer?.cancel();
          _tickTimer = null;
          return;
        }
        notifyListeners();
      });
    }
    notifyListeners();
    // Ensure overlay/banner rebuilds after same-frame navigation or builder timing.
    // Without this, Consumer may not repaint until something else (e.g. resize) triggers a rebuild.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_contextPayload != null) notifyListeners();
    });
  }

  /// Decodes the base64 context string and returns its JSON map.
  Map<String, dynamic> _decodeContextMap(String encodedContext) {
    try {
      final String normalizedBase64 = base64.normalize(encodedContext);
      final String decodedJson = utf8.decode(base64Decode(normalizedBase64));
      final dynamic data = jsonDecode(decodedJson);
      if (data is Map<String, dynamic>) return data;
      debugPrint(
        'LeadContextNotifier - decoded context is not a JSON object. Falling back to empty payload.',
      );
    } catch (e) {
      debugPrint('LeadContextNotifier - invalid encoded context payload: $e');
    }
    return <String, dynamic>{};
  }

  /// Parses an expiry timestamp value into UTC date-time.
  DateTime? _parseExpiryTimestamp(dynamic rawExpiryTimestamp) {
    final String value = _readString(rawExpiryTimestamp);
    if (value.isEmpty) return null;
    final DateTime? parsed = DateTime.tryParse(value);
    if (parsed == null) {
      debugPrint(
        'LeadContextNotifier - invalid expiry_timestamp: $value. Falling back to default duration.',
      );
      return null;
    }
    return parsed.toUtc();
  }

  /// Normalizes arbitrary input value to a trimmed string.
  String _readString(dynamic value, {String fallback = ''}) {
    final String normalized = (value ?? fallback).toString().trim();
    if (normalized.isNotEmpty) return normalized;
    return fallback;
  }

  /// Clears the current context without marking it as expired.
  void clearContext({String? reason}) {
    _clearTimer();
    _contextPayload = null;
    _startedAt = null;
    _expiresAt = null;
    _lastActivityAt = null;
    _isActive = false;
    _isExpired = false;
    _hasShownExpiryDialog = false;
    _showBanner = true;
    notifyListeners();
    // Ensure overlay rebuilds so banner hides immediately (same timing fix as startContext).
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_contextPayload == null) notifyListeners();
    });
  }

  /// Marks that the expiry dialog has been displayed to the user.
  void markExpiryDialogShown() {
    _hasShownExpiryDialog = true;
  }

  /// Handles context expiry by ending the active state.
  void _handleExpiry() {
    _isActive = false;
    _isExpired = true;
    _tickTimer?.cancel();
    _tickTimer = null;
    notifyListeners();
  }

  /// Cancels any active timer.
  void _clearTimer() {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    _tickTimer?.cancel();
    _tickTimer = null;
  }

  /// Disposes internal timers before the notifier is destroyed.
  @override
  void dispose() {
    _clearTimer();
    super.dispose();
  }
}
