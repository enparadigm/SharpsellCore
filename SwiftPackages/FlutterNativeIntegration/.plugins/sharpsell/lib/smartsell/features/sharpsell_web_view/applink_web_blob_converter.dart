/// Platform entry for converting an applink `blob:` URL into a base64 data URL.
///
/// Callers import this file. The compiler loads
/// `applink_web_blob_converter_web.dart` when `dart.library.html` is available,
/// and `applink_web_blob_converter_stub.dart` on Android and iOS.
///
/// The only caller is `SharpsellWebView`. When CommWiz share is enabled and a
/// dynamic-presentation applink posts `dynamo-share-via`, `dynamo-download`,
/// or `dynamo-whatsapp` with `type == "blob"` on web, and the payload is a
/// `blob:` URL, it calls [convertApplinkBlobToBase64]. A successful result is
/// opened as `type=base64`. Native blobs stay on the JavaScript path inside
/// the web view and come back already encoded.
library;

export 'applink_web_blob_converter_stub.dart'
    if (dart.library.html) 'applink_web_blob_converter_web.dart';
