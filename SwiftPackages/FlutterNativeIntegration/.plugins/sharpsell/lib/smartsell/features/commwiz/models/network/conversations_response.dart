// Package imports:
import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_phone.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'conversations_response.g.dart';

/// Response for `GET ${RestClient.pyService}commwiz/conversations`.
///
/// A single call returns up to three independent result sets:
///
/// * [ConversationsData.conversations] — the thread list (always populated).
///   While searching this is a **superset**: threads whose name/number matched
///   *and* threads that own a [ConversationsData.messageHits] row. The search
///   UI's "Chats" section merges these with [ConversationsData.recipients],
///   dropping message-hit-only parents.
/// * [ConversationsData.recipients] — contacts whose **name or number** matched,
///   only when `query` is set. Includes people the seller has never messaged.
///   Number search may return matching threads here only as a subset, with the
///   rest in `conversations`.
/// * [ConversationsData.messageHits] — blind-index matches inside message
///   bodies, only when `query` is set. Capped at 50 server-side, newest first,
///   and independent of the conversation `limit`/`offset`.
///
/// A conversation's [ConversationDto.lastMessage] is always the thread's latest
/// message — never the search hit. Jumping to a hit needs no `around_id`: the
/// detail screen loads the thread whole and scrolls to `message_hits[].id`.
@JsonSerializable()
class ConversationsResponse extends CommonValidationErrorResponse {
  @JsonKey(name: "data")
  final ConversationsData? data;

  ConversationsResponse({this.data});

  factory ConversationsResponse.fromJson(Map<String, dynamic> json) =>
      _$ConversationsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ConversationsResponseToJson(this);
}

@JsonSerializable()
class ConversationsData {
  @JsonKey(name: "conversations", defaultValue: <ConversationDto>[])
  final List<ConversationDto> conversations;

  @JsonKey(name: "recipients", defaultValue: <RecipientMatchDto>[])
  final List<RecipientMatchDto> recipients;

  @JsonKey(name: "message_hits", defaultValue: <MessageHitDto>[])
  final List<MessageHitDto> messageHits;

  /// Total matching conversations, not the page size — use for pagination.
  @JsonKey(name: "conversation_count", defaultValue: 0)
  final int conversationCount;

  @JsonKey(name: "recipient_count", defaultValue: 0)
  final int recipientCount;

  @JsonKey(name: "message_hit_count", defaultValue: 0)
  final int messageHitCount;

  ConversationsData({
    this.conversations = const [],
    this.recipients = const [],
    this.messageHits = const [],
    this.conversationCount = 0,
    this.recipientCount = 0,
    this.messageHitCount = 0,
  });

  factory ConversationsData.fromJson(Map<String, dynamic> json) =>
      _$ConversationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationsDataToJson(this);

  /// True when every result set is empty — drives the empty state.
  bool get isEmpty => conversations.isEmpty && recipients.isEmpty && messageHits.isEmpty;
}

/// One row in the conversation list.
@JsonSerializable()
class ConversationDto {
  @JsonKey(name: "conversation_id")
  final String? conversationId;

  /// Seller-assigned alias for the recipient, editable via
  /// `PATCH commwiz/{recipient_id}/recipient`.
  @JsonKey(name: "recipient_name")
  final String? recipientName;

  @JsonKey(name: "country_code")
  final String? countryCode;

  @JsonKey(name: "phone_number_masked")
  final String? phoneNumberMasked;

  /// Full phone number. Null when the company's share config hides it — always
  /// prefer [displayPhoneNumber] over reading this directly.
  @JsonKey(name: "phone_number")
  final String? phoneNumber;

  @JsonKey(name: "recipient_id")
  final String? recipientId;

  /// How the recipient entered the system, e.g. `manual` / `external`.
  @JsonKey(name: "source")
  final String? source;

  /// `-1` = opted out, `0`–`3` = increasing consent. See [ConsentLevel].
  @JsonKey(name: "consent_level")
  final int? consentLevel;

  /// Raw status string. Use [status] for the parsed value.
  @JsonKey(name: "status")
  final String? statusRaw;

  @JsonKey(name: "error_code")
  final int? errorCode;

  @JsonKey(name: "unread_count", defaultValue: 0)
  final int unreadCount;

  /// When the recipient last messaged. The 24h free-form window is measured
  /// from here, but trust [isFreeFormWindowOpen] — the server derives it from
  /// `freeform_window_started_from`, which is not always this timestamp.
  @JsonKey(name: "last_recipient_message_at")
  final DateTime? lastRecipientMessageAt;

  @JsonKey(name: "is_free_form_window_open", defaultValue: false)
  final bool isFreeFormWindowOpen;

  @JsonKey(name: "last_message")
  final LastMessageDto? lastMessage;

  /// The recipient was removed from the organisation's records. The thread stays
  /// readable but nothing can be sent, ever.
  @JsonKey(name: "recipient_is_deleted", defaultValue: false)
  final bool recipientIsDeleted;

  /// Set when [status] is `WABA_NUMBER_CHANGED` — the thread that replaced
  /// this one.
  @JsonKey(name: "next_conversation_id")
  final String? nextConversationId;

  ConversationDto({
    this.conversationId,
    this.recipientName,
    this.phoneNumberMasked,
    this.phoneNumber,
    this.countryCode,
    this.recipientId,
    this.source,
    this.consentLevel,
    this.statusRaw,
    this.errorCode,
    this.unreadCount = 0,
    this.lastRecipientMessageAt,
    this.isFreeFormWindowOpen = false,
    this.lastMessage,
    this.nextConversationId,
    this.recipientIsDeleted = false,
  });

  factory ConversationDto.fromJson(Map<String, dynamic> json) => _$ConversationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationDtoToJson(this);

  /// Used to patch a row in place from an SSE event without refetching.
  ConversationDto copyWith({
    String? recipientName,
    int? unreadCount,
    DateTime? lastRecipientMessageAt,
    bool? isFreeFormWindowOpen,
    LastMessageDto? lastMessage,
  }) {
    return ConversationDto(
      conversationId: conversationId,
      recipientName: recipientName ?? this.recipientName,
      phoneNumberMasked: phoneNumberMasked,
      phoneNumber: phoneNumber,
      countryCode: countryCode,
      recipientId: recipientId,
      source: source,
      consentLevel: consentLevel,
      statusRaw: statusRaw,
      errorCode: errorCode,
      unreadCount: unreadCount ?? this.unreadCount,
      lastRecipientMessageAt: lastRecipientMessageAt ?? this.lastRecipientMessageAt,
      isFreeFormWindowOpen: isFreeFormWindowOpen ?? this.isFreeFormWindowOpen,
      lastMessage: lastMessage ?? this.lastMessage,
      nextConversationId: nextConversationId,
      recipientIsDeleted: recipientIsDeleted,
    );
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  ConversationStatus get status => ConversationStatus.fromApi(statusRaw);

  /// Typed mapping of [consentLevel] (see [ConsentLevel]).
  @JsonKey(includeFromJson: false, includeToJson: false)
  ConsentLevel? get mappedConsentLevel => ConsentLevel.fromApi(consentLevel);

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isOptedOut => ConsentLevel.isOptedOut(consentLevel);

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get hasUnread => unreadCount > 0;

  /// Full number when the share config permits it, masked otherwise, prefixed
  /// with the country code — `+91 9029080380`.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get displayPhoneNumber => CommwizPhone.format(
        (phoneNumber?.isNotEmpty ?? false) ? phoneNumber : phoneNumberMasked,
        countryCode: countryCode,
      );

  /// Timestamp for the list row's trailing label.
  ///
  /// Prefers `last_message.last_message_at`, which moves on **any** message.
  /// [lastRecipientMessageAt] only moves on inbound ones, so a thread whose most
  /// recent message is our own would show a stale time.
  ///
  /// Deliberately **not** used for the 24h window or the avatar ring: those ask
  /// "when did *they* last write", and feeding our own sends into them would
  /// reopen a window that never actually reopened.
  ///
  /// Falls back to [lastRecipientMessageAt] so a payload predating the new field
  /// still renders something.
  @JsonKey(includeFromJson: false, includeToJson: false)
  DateTime? get displayTimestamp => lastMessage?.lastMessageAt ?? lastRecipientMessageAt;
}

/// Preview of the thread's most recent message. Note this is a reduced shape —
/// it is not the same object as a full message from the messages endpoint.
@JsonSerializable()
class LastMessageDto {
  /// **String, object, or null — depending on `message_type`.**
  ///
  /// `location`, `contacts` and `button` return a JSON object here, everything
  /// else returns text or null. Typing this as `String` throws on those three
  /// and takes down parsing of the whole conversations response, so it is kept
  /// as `Object?` and read through [text] / [structured].
  @JsonKey(name: "message")
  final Object? message;

  @JsonKey(name: "media_filename")
  final String? mediaFilename;

  @JsonKey(name: "message_type")
  final String? messageTypeRaw;

  @JsonKey(name: "message_status")
  final String? messageStatusRaw;

  /// When the most recent message was sent, in **either** direction.
  ///
  /// Read this through [ConversationDto.displayTimestamp] rather than directly —
  /// the fallback there matters for payloads that predate this field.
  @JsonKey(name: "last_message_at")
  final DateTime? lastMessageAt;

  LastMessageDto({
    this.message,
    this.mediaFilename,
    this.messageTypeRaw,
    this.messageStatusRaw,
    this.lastMessageAt,
  });

  /// Builds the list-row preview from an SSE content event's `message` object.
  ///
  /// The event carries the full message shape; the list only renders these
  /// few fields. Media messages have an empty body, so `caption` is used as the
  /// preview text when there is no `message`.
  ///
  /// [lastMessageAt] must be supplied for outbound messages too, not just
  /// inbound — it is what keeps the row's timestamp live after our own send.
  factory LastMessageDto.fromEventMessage({
    required String? message,
    required String? caption,
    required String? mediaFilename,
    required String? messageTypeRaw,
    required String? messageStatusRaw,
    required DateTime? lastMessageAt,
  }) {
    return LastMessageDto(
      message: (message?.isNotEmpty ?? false) ? message : caption,
      mediaFilename: mediaFilename,
      messageTypeRaw: messageTypeRaw,
      messageStatusRaw: messageStatusRaw,
      lastMessageAt: lastMessageAt,
    );
  }

  factory LastMessageDto.fromJson(Map<String, dynamic> json) => _$LastMessageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LastMessageDtoToJson(this);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMessageType get messageType => CommwizMessageType.fromApi(messageTypeRaw);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMessageStatus get messageStatus => CommwizMessageStatus.fromApi(messageStatusRaw);

  /// [message] when it is text.
  ///
  /// Outbound media stores the searchable form `"{filename} | {caption}"`, so
  /// the filename prefix is stripped — the row should preview `test gif`, not
  /// `wave.mp4 | test gif`. Inbound media already sends the caption alone.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get text {
    final Object? raw = message;
    if (raw is! String) return null;

    final String? filename = mediaFilename;
    if (filename != null && filename.isNotEmpty) {
      final String prefix = '$filename | ';
      if (raw.startsWith(prefix)) return raw.substring(prefix.length);
      if (raw == filename) return null; // filename only — use a type label
    }
    return raw;
  }

  /// [message] when it is an object — `location`, `contacts` or `button`.
  @JsonKey(includeFromJson: false, includeToJson: false)
  Map<String, dynamic>? get structured =>
      message is Map<String, dynamic> ? message as Map<String, dynamic> : null;

  /// Preview text for a `button` message — the label the recipient tapped.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get buttonText => structured?['text'] as String?;

  /// Place name for a `location` message.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get locationName => structured?['name'] as String?;

  /// First contact's display name for a `contacts` message.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get contactName {
    final Object? contacts = structured?['contacts'];
    if (contacts is! List || contacts.isEmpty) return null;
    final Object? first = contacts.first;
    if (first is! Map<String, dynamic>) return null;
    final Object? name = first['name'];
    if (name is! Map<String, dynamic>) return null;
    return (name['formatted_name'] ?? name['first_name']) as String?;
  }
}

/// A contact whose name or number matched the search. Only returned when
/// `query` is set.
@JsonSerializable()
class RecipientMatchDto {
  @JsonKey(name: "recipient_name")
  final String? recipientName;

  @JsonKey(name: "recipient_phone_number")
  final String? recipientPhoneNumber;

  @JsonKey(name: "country_code")
  final String? countryCode;

  /// Present when this contact already has a thread, so the row can open it
  /// directly instead of having to create one first.
  @JsonKey(name: "conversation_id")
  final String? conversationId;

  RecipientMatchDto({
    this.recipientName,
    this.recipientPhoneNumber,
    this.countryCode,
    this.conversationId,
  });

  factory RecipientMatchDto.fromJson(Map<String, dynamic> json) =>
      _$RecipientMatchDtoFromJson(json);

  Map<String, dynamic> toJson() => _$RecipientMatchDtoToJson(this);

  /// Country-code prefixed, matching [ConversationDto.displayPhoneNumber].
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get displayPhoneNumber =>
      CommwizPhone.format(recipientPhoneNumber, countryCode: countryCode);
}

/// A message body that matched the search term.
///
/// For media messages the indexed ciphertext is `"{filename} | {caption}"`, so
/// [message] arrives pre-joined in that form rather than as separate fields.
/// The messages endpoint splits it back into `media_filename` + `caption`.
@JsonSerializable()
class MessageHitDto {
  @JsonKey(name: "conversation_id")
  final String? conversationId;

  @JsonKey(name: "message_id")
  final String? messageId;

  /// Decrypted snippet.
  @JsonKey(name: "message")
  final String? message;

  @JsonKey(name: "sent_at")
  final DateTime? sentAt;

  @JsonKey(name: "message_type")
  final String? messageTypeRaw;

  @JsonKey(name: "recipient_id")
  final String? recipientId;

  @JsonKey(name: "recipient_name")
  final String? recipientName;

  MessageHitDto({
    this.conversationId,
    this.messageId,
    this.message,
    this.sentAt,
    this.messageTypeRaw,
    this.recipientId,
    this.recipientName,
  });

  factory MessageHitDto.fromJson(Map<String, dynamic> json) => _$MessageHitDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MessageHitDtoToJson(this);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMessageType get messageType => CommwizMessageType.fromApi(messageTypeRaw);
}
