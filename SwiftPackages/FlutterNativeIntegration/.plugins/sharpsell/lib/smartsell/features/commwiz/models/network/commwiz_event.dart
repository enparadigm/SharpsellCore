import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';

/// Event types published on `GET ${pyService}commwiz/events/stream`.
enum CommwizEventType {
  /// A new message landed in a conversation. Carries a full typed `message`.
  messageArrived,

  /// Edit, reaction add/remove, or media pending→ready/failed (carries a full
  /// `message`), **or** a revoke (thin — no `message` at all).
  messageUpdated,

  /// Delivery ticks only. No message body.
  messageStatusUpdated,

  /// Something about the conversation changed; refetch that list row.
  conversationUpdated,

  /// Server-side queue overflowed — refetch whatever screen is active.
  resync,

  /// Unrecognised event name. Ignored rather than treated as an error, so a
  /// new server-side event type cannot break an older client.
  unknown;

  static CommwizEventType fromApi(String? value) {
    switch (value?.trim()) {
      case 'message_arrived':
        return CommwizEventType.messageArrived;
      case 'message_updated':
        return CommwizEventType.messageUpdated;
      case 'message_status_updated':
        return CommwizEventType.messageStatusUpdated;
      case 'conversation_updated':
        return CommwizEventType.conversationUpdated;
      case 'resync':
        return CommwizEventType.resync;
      default:
        return CommwizEventType.unknown;
    }
  }
}

/// One decoded SSE frame.
///
/// Parsed by hand rather than with `json_serializable` because the payload
/// shape varies by event type and, critically, `message_updated` is
/// **overloaded**: the rich form carries a full `message` object while the
/// revoke form carries only ids. Callers MUST branch on [hasMessage], not on
/// [type] — see [isRevoke].
class CommwizEvent {
  const CommwizEvent({
    required this.type,
    this.eventId,
    this.conversationId,
    this.messageId,
    this.ts,
    this.message,
    this.rawMessage,
    this.status,
    this.statusRaw,
    this.sentAt,
    this.readAt,
    this.unreadCount,
  });

  final CommwizEventType type;

  /// SSE `id:` line. Replayed as `Last-Event-ID` when reconnecting.
  final String? eventId;

  final String? conversationId;
  final String? messageId;

  /// Unix seconds from the envelope.
  final int? ts;

  /// Fully parsed message from a rich content event.
  ///
  /// The payload is the same shape as one `messages[]` item, so it is parsed
  /// with [MessageDto.fromJson] rather than a reduced model — otherwise a live
  /// location, template or reply would arrive stripped of `content`,
  /// `template` and `reply_to_message_id`.
  final MessageDto? message;

  /// The same payload unparsed.
  ///
  /// `message_updated` is **partial**, and a parsed object cannot tell "key
  /// absent" from "explicitly null". Merging is done against these raw keys so
  /// only what the server actually sent is applied.
  final Map<String, dynamic>? rawMessage;

  /// `message_status_updated` only.
  final CommwizMessageStatus? status;

  /// The status string exactly as the server sent it (`Delivered`), for
  /// overlaying back onto a message's JSON without a lossy round trip through
  /// the enum.
  final String? statusRaw;
  final DateTime? sentAt;
  final DateTime? readAt;

  /// `conversation_updated` only — the conversation's new unread count.
  ///
  /// Null means the key was absent, **not** zero. Reading a thread sends this
  /// as `0`, so the two must not be conflated or opening a chat would leave the
  /// badge stale.
  final int? unreadCount;

  bool get hasMessage => message != null;

  /// A `message_updated` with no `message` payload is the revoke tombstone.
  bool get isRevoke => type == CommwizEventType.messageUpdated && message == null;

  /// Synthesised locally after a dropped connection is re-established. The
  /// client has no idea what it missed while offline, so it is treated exactly
  /// like a server-sent [CommwizEventType.resync].
  static const CommwizEvent reconnected = CommwizEvent(type: CommwizEventType.resync);

  factory CommwizEvent.fromFrame({
    required String? eventName,
    required String? eventId,
    required Map<String, dynamic> data,
  }) {
    final Object? rawMessage = data['message'];
    return CommwizEvent(
      type: CommwizEventType.fromApi(eventName),
      eventId: eventId,
      conversationId: data['conversation_id'] as String?,
      messageId: data['message_id'] as String?,
      ts: (data['ts'] as num?)?.toInt(),
      message: rawMessage is Map<String, dynamic> ? MessageDto.fromJson(rawMessage) : null,
      rawMessage: rawMessage is Map<String, dynamic> ? rawMessage : null,
      status: data.containsKey('status')
          ? CommwizMessageStatus.fromApi(data['status'] as String?)
          : null,
      statusRaw: data['status'] as String?,
      unreadCount: (data['unread_count'] as num?)?.toInt(),
      sentAt: _parseDate(data['sent_at']),
      readAt: _parseDate(data['read_at']),
    );
  }

  static DateTime? _parseDate(Object? value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }
}
