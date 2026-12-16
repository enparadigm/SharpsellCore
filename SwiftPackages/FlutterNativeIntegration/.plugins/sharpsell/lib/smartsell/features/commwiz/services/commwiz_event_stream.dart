import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/commwiz_event.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport_factory.dart';
import 'package:sharpsell/smartsell/network/dio_client.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Long-lived SSE connection to `GET ${pyService}commwiz/events/stream`.
///
/// Built directly on the shared [DioClient] rather than an SSE package so the
/// existing auth interceptor supplies the bearer token and no new dependency
/// is added to a tightly pinned pubspec.
///
/// Responsibilities:
/// * parse the `id` / `event` / `data` frame format and ignore `:ping` comments
/// * reconnect with exponential backoff when the connection drops
/// * replay `Last-Event-ID` so the server can resume where it left off
/// * emit a synthetic [CommwizEvent.reconnected] after every successful
///   reconnect, because the client cannot know what it missed while offline
///
/// Scope: one connection per authenticated user, currently owned by the
/// conversation list view model. When the chat detail screen lands this should
/// be promoted to an app-level provider so both screens share one socket
/// instead of opening a second.
/// Observable connection state. Without this a failed connect is invisible —
/// the backoff loop retries forever and the screen just silently never updates.
enum CommwizStreamStatus {
  idle,
  connecting,
  connected,

  /// Dropped; a reconnect is scheduled.
  reconnecting,

  /// Terminal. Auth was rejected (401/403) — retrying cannot help.
  unauthorized,
}

class CommwizEventStream {
  CommwizEventStream({Dio? dio}) : _dio = dio ?? DioClient.dio;

  /// One connection per authenticated user, shared by every screen.
  ///
  /// The conversation list and each open chat all need the same events; giving
  /// them separate instances would open a socket each. Callers use
  /// [retain]/[release] rather than [dispose] — the stream stops when the last
  /// screen lets go and restarts when the next one arrives.
  static CommwizEventStream? _shared;

  static CommwizEventStream get shared => _shared ??= CommwizEventStream();

  int _refCount = 0;

  /// Registers interest and connects if this is the first holder.
  void retain() {
    _refCount++;
    start();
  }

  /// Drops interest; disconnects once nobody is left.
  Future<void> release() async {
    if (_refCount > 0) _refCount--;
    if (_refCount == 0) await stop();
  }

  final Dio _dio;

  /// Current connection state, for diagnostics and for the UI to surface a
  /// "reconnecting"/"offline" affordance.
  final ValueNotifier<CommwizStreamStatus> status =
      ValueNotifier(CommwizStreamStatus.idle);

  static const String path = "${RestClient.pyService}commwiz/events/stream";

  /// Heartbeat is ~25s, so anything beyond this without a byte means the
  /// connection is dead even if the socket has not reported it.
  static const Duration _staleAfter = Duration(seconds: 90);

  static const Duration _initialBackoff = Duration(seconds: 1);
  static const Duration _maxBackoff = Duration(seconds: 30);

  final StreamController<CommwizEvent> _controller =
      StreamController<CommwizEvent>.broadcast();

  /// Decoded events. Broadcast, so multiple screens may listen.
  Stream<CommwizEvent> get events => _controller.stream;

  StreamSubscription<String>? _lineSubscription;
  SseTransport? _transport;
  Timer? _reconnectTimer;
  Timer? _staleTimer;

  Duration _backoff = _initialBackoff;
  String? _lastEventId;
  bool _started = false;
  bool _disposed = false;

  /// True once a connection has been established at least once, so the first
  /// connect does not fire a spurious resync.
  bool _hasConnectedBefore = false;

  // Frame accumulator — reset on every blank line.
  String? _frameEventName;
  String? _frameEventId;
  final StringBuffer _frameData = StringBuffer();

  void start() {
    if (_disposed || _started) return;
    _started = true;
    _connect();
  }

  /// Revives a stream that a 401/403 stopped permanently.
  ///
  /// There is no auth event to subscribe to, so the trigger is a successful
  /// authenticated API call — that proves `DioClient`'s refresh interceptor has
  /// obtained a working token. Without this, a mid-session token expiry kills
  /// live updates for the rest of the session while REST calls keep working.
  void restart() {
    if (_disposed) return;
    _backoff = _initialBackoff;
    _started = false;
    _setStatus(CommwizStreamStatus.idle);
    start();
  }

  Future<void> stop() async {
    _started = false;
    _reconnectTimer?.cancel();
    _staleTimer?.cancel();
    await _lineSubscription?.cancel();
    _lineSubscription = null;
    await _transport?.close();
    _transport = null;
    _resetFrame();
  }

  Future<void> dispose() async {
    _disposed = true;
    await stop();
    await _controller.close();
    status.dispose();
  }

  Future<void> _connect() async {
    if (_disposed || !_started) return;

    _setStatus(CommwizStreamStatus.connecting);
    try {
      final String url = _buildUrl();
      Log.d('Sharpsell - Commwiz: SSE connecting to $url');

      _transport = createSseTransport();
      final Stream<String> chunks = _transport!.connect(
        url: url,
        headers: <String, String>{
          'Accept': 'text/event-stream',
          'Cache-Control': 'no-cache',
          if (_lastEventId != null) 'Last-Event-ID': _lastEventId!,
        },
      );

      // The transport emits arbitrary text chunks; LineSplitter turns them into
      // the lines the SSE frame parser expects, buffering partial lines across
      // chunk boundaries.
      _lineSubscription = chunks.transform(const LineSplitter()).listen(
            _onLine,
            onError: _onStreamError,
            onDone: _scheduleReconnect,
            cancelOnError: true,
          );

      // Headers are not observable through this abstraction, so "connected"
      // means the request was accepted and the stream is live.
      _onConnected();
    } catch (e, stackTrace) {
      _onStreamError(e, stackTrace);
    }
  }

  void _onStreamError(Object error, [StackTrace? stackTrace]) {
    if (_disposed || !_started) return;

    final int? statusCode =
        error is SseHttpException ? error.statusCode : null;

    // 401/403 are terminal per the contract (bad/expired token, user disabled).
    // Retrying just burns battery and hides the real problem.
    if (statusCode == 401 || statusCode == 403) {
      Log.e(
        'Sharpsell - Commwiz: SSE rejected ($statusCode) — not retrying',
        error,
        stackTrace,
      );
      _started = false;
      _setStatus(CommwizStreamStatus.unauthorized);
      return;
    }

    Log.e(
      'Sharpsell - Commwiz: SSE stream failed'
      '${statusCode != null ? ' ($statusCode)' : ''}',
      error,
      stackTrace,
    );
    _scheduleReconnect();
  }

  /// Builds the absolute stream URL through Dio's own machinery, so it is
  /// constructed identically to every Retrofit call — compose against the base
  /// options, then override `baseUrl` with the configured host. The request is
  /// never sent through Dio here; only its `uri` is taken.
  String _buildUrl() {
    final RequestOptions probe = Options(method: 'GET')
        .compose(_dio.options, path)
        .copyWith(baseUrl: _resolveBaseUrl());
    return probe.uri.toString();
  }

  void _setStatus(CommwizStreamStatus value) {
    if (_disposed) return;
    status.value = value;
  }

  /// Mirrors Retrofit's generated `_combineBaseUrls`, so the stream URL is
  /// built exactly like every other API call.
  ///
  /// Read on each connect rather than cached: `SharpsellApiService.update()`
  /// can change the host at runtime (company/env switch), and a reconnect
  /// should follow it.
  String _resolveBaseUrl() {
    final String dioBaseUrl = _dio.options.baseUrl;
    final Config? config = SharpsellPreference().getConfig();
    final String? configured = config?.baseUrl;

    if (configured == null || configured.trim().isEmpty) return dioBaseUrl;

    final Uri url = Uri.parse(configured);
    if (url.isAbsolute) return url.toString();
    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }

  void _onConnected() {
    _backoff = _initialBackoff;
    _restartStaleTimer();
    _setStatus(CommwizStreamStatus.connected);
    Log.d('Sharpsell - Commwiz: SSE connected');

    if (_hasConnectedBefore) {
      // Events published while we were disconnected are gone. Treat a
      // reconnect exactly like a server-sent resync so listeners refetch.
      _emit(CommwizEvent.reconnected);
    }
    _hasConnectedBefore = true;
  }

  /// Parses the SSE wire format: `field: value` lines, a blank line terminating
  /// a frame, and lines starting with `:` being comments (the `:ping`
  /// heartbeat).
  void _onLine(String rawLine) {
    _restartStaleTimer();

    // Strip a trailing CR for servers that send CRLF.
    final String line =
        rawLine.endsWith('\r') ? rawLine.substring(0, rawLine.length - 1) : rawLine;

    if (line.isEmpty) {
      _dispatchFrame();
      return;
    }
    if (line.startsWith(':')) return; // heartbeat / comment

    final int separator = line.indexOf(':');
    final String field = separator == -1 ? line : line.substring(0, separator);
    String value = separator == -1 ? '' : line.substring(separator + 1);
    if (value.startsWith(' ')) value = value.substring(1);

    switch (field) {
      case 'id':
        _frameEventId = value;
      case 'event':
        _frameEventName = value;
      case 'data':
        // Multiple data lines in one frame are joined with newlines.
        if (_frameData.isNotEmpty) _frameData.write('\n');
        _frameData.write(value);
      case 'retry':
        final int? ms = int.tryParse(value);
        if (ms != null && ms > 0) _backoff = Duration(milliseconds: ms);
      default:
        break; // unknown field — ignore per the SSE spec
    }
  }

  void _dispatchFrame() {
    final String payload = _frameData.toString();
    final String? eventName = _frameEventName;
    final String? eventId = _frameEventId;
    _resetFrame();

    if (eventName == null && payload.isEmpty) return;
    if (eventId != null && eventId.isNotEmpty) _lastEventId = eventId;

    // `resync` carries no data, so an empty payload is valid.
    Map<String, dynamic> data = const <String, dynamic>{};
    if (payload.trim().isNotEmpty) {
      try {
        final Object? decoded = jsonDecode(payload);
        if (decoded is Map<String, dynamic>) {
          data = decoded;
        }
      } catch (e) {
        // A malformed frame must not kill the connection.
        Log.e('Sharpsell - Commwiz: bad SSE payload for "$eventName"', e);
        return;
      }
    }

    Log.d(
      'Sharpsell - Commwiz: SSE event "$eventName" '
      'conversation=${data['conversation_id']}',
    );

    _emit(
      CommwizEvent.fromFrame(
        eventName: eventName,
        eventId: eventId,
        data: data,
      ),
    );
  }

  void _resetFrame() {
    _frameEventName = null;
    _frameEventId = null;
    _frameData.clear();
  }

  void _emit(CommwizEvent event) {
    if (_disposed || _controller.isClosed) return;
    _controller.add(event);
  }

  /// A silently-dead socket produces neither data nor an error. Missing several
  /// heartbeats is the only reliable signal, so force a reconnect.
  void _restartStaleTimer() {
    _staleTimer?.cancel();
    _staleTimer = Timer(_staleAfter, () {
      Log.d('Sharpsell - Commwiz: SSE went quiet, reconnecting');
      _scheduleReconnect();
    });
  }

  void _scheduleReconnect() {
    if (_disposed || !_started) return;
    if (_reconnectTimer?.isActive ?? false) return;

    _staleTimer?.cancel();
    unawaited(_lineSubscription?.cancel());
    _lineSubscription = null;
    unawaited(_transport?.close());
    _transport = null;
    _resetFrame();

    final Duration delay = _backoff;
    _backoff = Duration(
      milliseconds:
          (_backoff.inMilliseconds * 2).clamp(0, _maxBackoff.inMilliseconds),
    );

    _setStatus(CommwizStreamStatus.reconnecting);
    Log.d('Sharpsell - Commwiz: SSE reconnecting in ${delay.inSeconds}s');
    _reconnectTimer = Timer(delay, _connect);
  }
}
