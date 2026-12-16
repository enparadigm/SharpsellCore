import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:sharpsell/smartsell/app/extensions/html_mobile.dart'
    if (dart.library.js) 'dart:html' as html;
import 'package:universal_platform/universal_platform.dart';

class WebMessageEventStream {
  static final WebMessageEventStream _singleton =
      WebMessageEventStream._internal();
  final StreamController<String> _streamController =
      StreamController.broadcast();

  factory WebMessageEventStream() => _singleton;

  WebMessageEventStream._internal();

  void initialise() {
    WidgetsFlutterBinding.ensureInitialized();
    if (UniversalPlatform.isWeb) {
      Future.delayed(Duration.zero).then((value) => html.window.addEventListener("message", (event) {
            final html.MessageEvent messageEvent = event as html.MessageEvent;
            _streamController.sink.add(messageEvent.data.toString());
          },
        ),
      );
    }
  }

  StreamSubscription listen({required Function(String data) onMessageEvent}) {
    if (UniversalPlatform.isWeb) {
      return _streamController.stream.listen(onMessageEvent);
    } else {
      return const Stream.empty().listen((_) {});
    }
  }

  /// Sends a JSON-string message from an iframe preview back to its parent.
  void postToParent(String message) {
    if (UniversalPlatform.isWeb) {
      html.window.parent?.postMessage(message, '*');
    }
  }

  void dispose() {
    if (UniversalPlatform.isWeb) {
      html.window.removeEventListener("message", (_) {});
    }
    _streamController.close();
  }

  Stream<String> get messageStream => _streamController.stream;
}
