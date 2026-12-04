import 'dart:convert';
import 'dart:html' as html;
import 'dart:js' as js;
import 'dart:typed_data';

import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

/// Parent window property the bridge script writes the data URL onto.
const String _blobResultName = '__sharpsellApplinkBlobResult';

/// Iframe property that holds the `blob:` URL for `applink_blob_bridge.js`.
const String _blobUrlName = '__sharpsellBlobUrl';

/// Function defined by `applink_blob_bridge.js` so a later share can rerun it.
const String _convertFunctionName = '__sharpsellConvertApplinkBlob';

/// Web implementation of [convertApplinkBlobToBase64].
///
/// `SharpsellWebView` calls this when a dynamic-presentation applink shares a
/// file as a `blob:` URL. CommWiz needs file bytes, so the blob is returned as
/// a `data:` URL and opened as `type=base64`.
///
/// Order:
/// 1. Fetch from the parent page when it can read the blob.
/// 2. Ask the applink iframe to run `assets/js/applink_blob_bridge.js`.
///    The script URL is allowed by `script-src 'self'`. The blob URL is set
///    on the iframe window, then the file is loaded with `<script src>`.
///    The result is written on the parent window so [WebMessageEventStream]
///    does not see a second `postMessage` and open the share sheet twice.
///
/// The iframe document still needs `connect-src blob:` so `fetch` of the
/// blob URL is allowed. A cross-origin iframe cannot be scripted from here.
Future<String?> convertApplinkBlobToBase64({
  required String blobUrl,
}) async {
  final String? fromParent = await _readBlobInParent(blobUrl);
  if (fromParent != null && fromParent.isNotEmpty) {
    Log.i('Sharpsell - CommWiz blob convert: parent fetch ok');
    return fromParent;
  }

  final String? fromIframe = await _readBlobInIframe(blobUrl);
  if (fromIframe != null && fromIframe.isNotEmpty) {
    Log.i('Sharpsell - CommWiz blob convert: iframe convert ok');
    return fromIframe;
  }

  Log.e('Sharpsell - CommWiz blob convert: all strategies failed');
  return null;
}

Future<String?> _readBlobInParent(String blobUrl) async {
  try {
    final html.HttpRequest request = await html.HttpRequest.request(
      blobUrl,
      method: 'GET',
      responseType: 'arraybuffer',
    );
    final Object? response = request.response;
    if (response == null) return null;
    return _dataUrlFromBuffer(response);
  } catch (e) {
    Log.e('Sharpsell - CommWiz blob convert parent xhr failed - $e');
    return null;
  }
}

String? _dataUrlFromBuffer(Object buffer) {
  final ByteBuffer? byteBuffer = buffer is ByteBuffer
      ? buffer
      : buffer is TypedData
          ? buffer.buffer
          : null;
  if (byteBuffer == null) return null;
  final Uint8List bytes = Uint8List.view(byteBuffer);
  if (bytes.isEmpty) return null;
  return 'data:application/octet-stream;base64,${base64Encode(bytes)}';
}

Future<String?> _readBlobInIframe(String blobUrl) async {
  final List<html.IFrameElement> iframes = _candidateIframes(blobUrl);
  if (iframes.isEmpty) {
    Log.e('Sharpsell - CommWiz blob convert: no iframe found');
    return null;
  }

  js.context[_blobResultName] = null;

  bool started = false;
  for (final html.IFrameElement iframe in iframes) {
    if (_startIframeConversion(iframe, blobUrl)) {
      Log.i('Sharpsell - CommWiz blob convert bridge started');
      started = true;
      break;
    }
  }
  if (!started) {
    Log.e('Sharpsell - CommWiz blob convert: could not start bridge in any iframe');
    return null;
  }

  try {
    final DateTime deadline = DateTime.now().add(const Duration(seconds: 12));
    while (DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final dynamic result = js.context[_blobResultName];
      if (result is String) {
        return result.isEmpty ? null : result;
      }
    }
    Log.e('Sharpsell - CommWiz blob convert iframe timed out');
    return null;
  } finally {
    try {
      js.context[_blobResultName] = null;
    } catch (_) {}
  }
}

bool _startIframeConversion(html.IFrameElement iframe, String blobUrl) {
  try {
    final js.JsObject iframeJs = js.JsObject.fromBrowserObject(iframe);
    final dynamic win = iframeJs['contentWindow'];
    if (win == null) return false;
    final js.JsObject jsWin = win is js.JsObject ? win : js.JsObject.fromBrowserObject(win);
    jsWin[_blobUrlName] = blobUrl;
    if (jsWin[_convertFunctionName] != null) {
      jsWin.callMethod(_convertFunctionName, const <Object>[]);
      return true;
    }
    return _injectBridgeScript(jsWin);
  } catch (e) {
    Log.e('Sharpsell - CommWiz blob convert iframe access failed - $e');
    return false;
  }
}

bool _injectBridgeScript(js.JsObject jsWin) {
  try {
    final dynamic doc = jsWin['document'];
    if (doc == null) return false;
    final js.JsObject jsDoc = doc is js.JsObject ? doc : js.JsObject.fromBrowserObject(doc);
    final dynamic scriptEl = jsDoc.callMethod('createElement', ['script']);
    final js.JsObject jsScript =
        scriptEl is js.JsObject ? scriptEl : js.JsObject.fromBrowserObject(scriptEl);
    jsScript['src'] = _bridgeScriptUrl();
    final dynamic parent = jsDoc['head'] ?? jsDoc['documentElement'];
    if (parent == null) return false;
    final js.JsObject jsParent =
        parent is js.JsObject ? parent : js.JsObject.fromBrowserObject(parent);
    jsParent.callMethod('appendChild', [scriptEl]);
    return true;
  } catch (e) {
    Log.e('Sharpsell - CommWiz blob convert bridge inject failed - $e');
    return false;
  }
}

String _bridgeScriptUrl() {
  final String base = html.document.baseUri ?? '${html.window.location.origin}/';
  return Uri.parse(base)
      .resolve('assets/packages/sharpsell/assets/js/applink_blob_bridge.js')
      .toString();
}

List<html.IFrameElement> _candidateIframes(String blobUrl) {
  final String? host = _blobHost(blobUrl);
  final List<html.IFrameElement> matches = <html.IFrameElement>[];
  final List<html.IFrameElement> others = <html.IFrameElement>[];
  final nodes = html.document.querySelectorAll('iframe');
  for (var i = nodes.length - 1; i >= 0; i--) {
    final html.Node node = nodes[i];
    if (node is! html.IFrameElement) continue;
    final String src = node.src ?? '';
    if (host != null && src.contains(host)) {
      matches.add(node);
    } else {
      others.add(node);
    }
  }
  return <html.IFrameElement>[...matches, ...others];
}

String? _blobHost(String blobUrl) {
  if (!blobUrl.startsWith('blob:')) return null;
  try {
    return Uri.parse(blobUrl.substring(5)).host;
  } catch (_) {
    return null;
  }
}
