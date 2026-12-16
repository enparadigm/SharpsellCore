import 'dart:async';

/// Raw text transport for a Server-Sent Events connection.
///
/// This abstraction exists for one reason: **Dio cannot stream on Flutter web.**
/// `dio_web_adapter` resolves its response future on `xhr.onLoad`, which never
/// fires for an endpoint that deliberately stays open — so `ResponseType.stream`
/// hangs forever and no bytes ever reach Dart, even though the browser is
/// happily receiving frames (they show up in the Network tab).
///
/// IO and web therefore need different transports. Frame parsing, reconnection
/// and backoff all live above this layer in `CommwizEventStream`, so only the
/// byte delivery differs per platform.
abstract class SseTransport {
  /// Opens the connection and emits response text as it arrives.
  ///
  /// Chunk boundaries are arbitrary — a chunk may contain a partial line or
  /// several frames. Callers must split into lines themselves.
  ///
  /// Authorization is the transport's responsibility: the IO transport goes
  /// through Dio and inherits the auth interceptor, while the web transport
  /// attaches the bearer token itself because it bypasses Dio entirely.
  Stream<String> connect({
    required String url,
    required Map<String, String> headers,
  });

  Future<void> close();
}

/// Non-2xx response, or a transport-level failure.
///
/// [statusCode] is null when the request never got a response at all (DNS,
/// offline, CORS). Callers use it to distinguish terminal auth failures
/// (401/403) from retryable ones.
class SseHttpException implements Exception {
  const SseHttpException(this.statusCode, [this.cause]);

  final int? statusCode;
  final Object? cause;

  @override
  String toString() =>
      'SseHttpException(${statusCode ?? 'no response'})'
      '${cause != null ? ': $cause' : ''}';
}
