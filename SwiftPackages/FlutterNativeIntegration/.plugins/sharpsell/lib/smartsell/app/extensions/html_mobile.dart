/// The JavaScript global object, usually `window`.
external Window get window;

external HtmlDocument get document;

class HtmlDocument {
  Window window = Window();
  String cookie = "";
  String referrer = "";
}

class Window {
  Window? parent;

  Location get location => get();

  Location get() {
    return Location();
  }

  void addEventListener(String type, dynamic listener,
      [bool? useCapture,]) {
  }

  void removeEventListener(String type, dynamic listener,
      [bool? useCapture,]) {
  }

  void postMessage(dynamic message, String targetOrigin) {}
}

class MessageEvent extends Event {
  Object? data = "";
}

class Event {
  String path = "";
  String target = "";
}

class AddEventListener {}

class Location {
  String href = "";
}
