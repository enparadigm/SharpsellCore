/// Registry that lets modules handle push-notification payloads without
/// the core notification service importing module code.
///
/// Each module registers a handler during [SharpsellModule.initialize].
/// The core notification service iterates handlers to decide which module
/// should process a given payload.
class NotificationHandlerRegistry {
  NotificationHandlerRegistry._();

  /// Each handler receives the notification payload and returns `true`
  /// if it has handled (or recognised) the payload.
  static final List<bool Function(Map<String, dynamic> payload)>
      handlers = [];

  /// Ask registered handlers to process [payload].
  /// Returns `true` if any handler claimed the payload.
  static bool handle(Map<String, dynamic> payload) {
    for (final h in handlers) {
      if (h(payload)) return true;
    }
    return false;
  }
}
