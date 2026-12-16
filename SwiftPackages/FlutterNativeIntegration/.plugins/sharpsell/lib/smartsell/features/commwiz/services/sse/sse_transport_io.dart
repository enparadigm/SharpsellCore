import 'dart:async';
import 'dart:convert';

import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport.dart';
import 'package:sharpsell/smartsell/network/dio_client.dart';

SseTransport createSseTransport() => IoSseTransport();

/// Mobile/desktop transport. Dio's IO adapter supports `ResponseType.stream`
/// properly, and going through Dio means the existing auth interceptor supplies
/// the bearer token.
class IoSseTransport implements SseTransport {
  IoSseTransport({Dio? dio}) : _dio = dio ?? DioClient.dio;

  final Dio _dio;
  CancelToken? _cancelToken;

  @override
  Stream<String> connect({
    required String url,
    required Map<String, String> headers,
  }) async* {
    final CancelToken cancelToken = CancelToken();
    _cancelToken = cancelToken;

    final Response<ResponseBody> response;
    try {
      response = await _dio.get<ResponseBody>(
        // Absolute URL — Dio uses it verbatim, and the auth interceptor still
        // matches on `options.uri` containing the pyapi prefix.
        url,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.stream,
          headers: headers,
          // A long-lived stream must not be killed by the default receive
          // timeout. Dio treats a zero duration as "no timeout".
          receiveTimeout: Duration.zero,
        ),
      );
    } on DioException catch (e) {
      if (CancelToken.isCancel(e)) return;
      throw SseHttpException(e.response?.statusCode, e);
    }

    final ResponseBody? body = response.data;
    if (body == null) {
      throw SseHttpException(response.statusCode);
    }

    yield* body.stream.cast<List<int>>().transform(utf8.decoder);
  }

  @override
  Future<void> close() async {
    _cancelToken?.cancel('SSE transport closed');
    _cancelToken = null;
  }
}
