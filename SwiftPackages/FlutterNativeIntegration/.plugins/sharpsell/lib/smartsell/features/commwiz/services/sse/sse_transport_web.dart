import 'dart:async';
import 'dart:html' as html;

import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport.dart';

SseTransport createSseTransport() => WebSseTransport();

/// Flutter web transport.
///
/// Uses a raw `XMLHttpRequest` and reads `responseText` incrementally on
/// `onProgress`, because Dio's web adapter only resolves on `onLoad` — which
/// never happens for a stream that stays open.
///
/// `EventSource` would be the obvious choice but cannot set request headers, so
/// it has no way to send the bearer token. XHR can, at the cost of splitting
/// the text ourselves.
class WebSseTransport implements SseTransport {
  html.HttpRequest? _request;

  @override
  Stream<String> connect({
    required String url,
    required Map<String, String> headers,
  }) {
    final StreamController<String> controller = StreamController<String>();

    controller.onCancel = () {
      _request?.abort();
      _request = null;
    };

    unawaited(_open(url: url, headers: headers, controller: controller));
    return controller.stream;
  }

  Future<void> _open({
    required String url,
    required Map<String, String> headers,
    required StreamController<String> controller,
  }) async {
    try {
      // Mirrors DioClient's auth interceptor, which reloads prefs on web before
      // reading the token — another tab may have refreshed it.
      await SharpsellPreference().reloadSharedPreference();
      final String? accessToken = SharpsellPreference().getAccessToken();

      final html.HttpRequest request = html.HttpRequest();
      _request = request;

      request.open('GET', url, async: true);
      headers.forEach(request.setRequestHeader);
      if (accessToken != null) {
        request.setRequestHeader('Authorization', 'Bearer $accessToken');
      }

      // `responseText` is only readable while responseType is '' or 'text', so
      // it is deliberately left at its default.

      // How much of responseText has already been emitted. The browser keeps
      // appending to the same buffer, so each progress event yields the delta.
      int consumed = 0;

      request.onProgress.listen((_) {
        final String text = request.responseText ?? '';
        if (text.length > consumed) {
          controller.add(text.substring(consumed));
          consumed = text.length;
        }
      });

      request.onReadyStateChange.listen((_) {
        if (request.readyState != html.HttpRequest.HEADERS_RECEIVED) return;
        final int status = request.status ?? 0;
        if (status < 200 || status >= 300) {
          controller.addError(SseHttpException(status));
          request.abort();
        }
      });

      request.onError.listen((_) {
        // XHR hides the cause of network/CORS failures; there is no status.
        controller.addError(const SseHttpException(null));
      });

      request.onLoadEnd.listen((_) {
        // Server closed the stream — let the caller reconnect.
        if (!controller.isClosed) controller.close();
      });

      request.send();
    } catch (e) {
      if (!controller.isClosed) {
        controller.addError(SseHttpException(null, e));
        await controller.close();
      }
    }
  }

  @override
  Future<void> close() async {
    _request?.abort();
    _request = null;
  }
}
