// Package imports:
import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'messages_response.g.dart';

/// Response for `GET ${RestClient.pyService}commwiz/conversations/{id}/messages`.
///
/// Called without a cursor to get the whole thread in one shot (the server
/// default is `limit=50`, and p99 thread size is ~30). Because the thread loads
/// whole, jumping to a search hit needs no `around_id` — the target message is
/// already in [MessagesData.messages] and the screen just scrolls to it. The
/// cursors remain wired for a future scroll-up but are unused.
///
/// Messages arrive sorted **ascending** by `sent_at` — oldest first.
@JsonSerializable()
class MessagesResponse extends CommonValidationErrorResponse {
  @JsonKey(name: "data")
  final MessagesData? data;

  MessagesResponse({this.data});

  factory MessagesResponse.fromJson(Map<String, dynamic> json) => _$MessagesResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MessagesResponseToJson(this);
}

@JsonSerializable()
class MessagesData {
  @JsonKey(name: "conversation_id")
  final String? conversationId;

  @JsonKey(name: "recipient_name")
  final String? recipientName;

  /// Used by `PATCH commwiz/{recipient_id}/recipient`.
  @JsonKey(name: "recipient_id")
  final String? recipientId;

  @JsonKey(name: "phone_number")
  final String? phoneNumber;

  @JsonKey(name: "phone_number_masked")
  final String? phoneNumberMasked;

  @JsonKey(name: "country_code")
  final String? countryCode;

  /// The recipient was removed from the organisation's records. The thread stays
  /// readable but nothing can be sent, ever.
  @JsonKey(name: "recipient_is_deleted", defaultValue: false)
  final bool recipientIsDeleted;

  /// Share-config `source_key` for this thread (`lms`, `manual`, …).
  @JsonKey(name: "source_key")
  final String? sourceKey;

  /// `-1` = opted out, `0`–`3` = increasing consent. See [ConsentLevel].
  /// Optional on the thread API today; parsed when present.
  @JsonKey(name: "consent_level")
  final int? consentLevel;

  /// Ditto — raw conversation status, e.g. `Open`.
  @JsonKey(name: "status")
  final String? statusRaw;

  @JsonKey(name: "error_code")
  final int? errorCode;

  /// Set when the recipient's WABA number changed; points at the thread that
  /// replaced this one.
  @JsonKey(name: "next_conversation_id")
  final String? nextConversationId;

  /// Set on the replacement thread; points at the conversation this one
  /// superseded. Drives the Recipient Detail "Previous conversation available"
  /// alert — the composer stays enabled.
  @JsonKey(name: "previous_conversation_id")
  final String? previousConversationId;

  @JsonKey(name: "last_recipient_message_at")
  final DateTime? lastRecipientMessageAt;

  /// Whether a free-form reply is allowed. Drives the composer: when false the
  /// seller may only send an approved template.
  @JsonKey(name: "is_free_form_window_open", defaultValue: false)
  final bool isFreeFormWindowOpen;

  @JsonKey(name: "messages", defaultValue: <MessageDto>[])
  final List<MessageDto> messages;

  /// Only set when the request used `around_id` — the message to scroll to.
  @JsonKey(name: "anchor_message_id")
  final String? anchorMessageId;

  MessagesData({
    this.conversationId,
    this.recipientName,
    this.recipientId,
    this.phoneNumber,
    this.phoneNumberMasked,
    this.countryCode,
    this.recipientIsDeleted = false,
    this.sourceKey,
    this.consentLevel,
    this.statusRaw,
    this.errorCode,
    this.nextConversationId,
    this.previousConversationId,
    this.lastRecipientMessageAt,
    this.isFreeFormWindowOpen = false,
    this.messages = const [],
    this.anchorMessageId,
  });

  factory MessagesData.fromJson(Map<String, dynamic> json) => _$MessagesDataFromJson(json);

  Map<String, dynamic> toJson() => _$MessagesDataToJson(this);

  /// Patches the conversation-level fields in place after a live event, so the
  /// header and composer can update without refetching the whole thread.
  MessagesData copyWith({
    String? recipientName,
    String? recipientId,
    int? consentLevel,
    DateTime? lastRecipientMessageAt,
    bool? isFreeFormWindowOpen,
    List<MessageDto>? messages,
  }) {
    return MessagesData(
      conversationId: conversationId,
      recipientName: recipientName ?? this.recipientName,
      recipientId: recipientId ?? this.recipientId,
      phoneNumber: phoneNumber,
      phoneNumberMasked: phoneNumberMasked,
      countryCode: countryCode,
      recipientIsDeleted: recipientIsDeleted,
      sourceKey: sourceKey,
      consentLevel: consentLevel ?? this.consentLevel,
      statusRaw: statusRaw,
      errorCode: errorCode,
      nextConversationId: nextConversationId,
      previousConversationId: previousConversationId,
      lastRecipientMessageAt: lastRecipientMessageAt ?? this.lastRecipientMessageAt,
      isFreeFormWindowOpen: isFreeFormWindowOpen ?? this.isFreeFormWindowOpen,
      messages: messages ?? this.messages,
      anchorMessageId: anchorMessageId,
    );
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  ConversationStatus get status => ConversationStatus.fromApi(statusRaw);

  /// Full number when share config allows it; masked when
  /// [CommwizShareConfigHelper.isPhoneNumberMasked] is true.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get displayPhoneNumber => CommwizShareConfigHelper.resolveDisplayPhone(
        phoneNumber: phoneNumber,
        phoneNumberMasked: phoneNumberMasked,
      );

  /// The server sends the sentinel `DELETED_RECIPIENT` as the name; the design
  /// shows it title-cased as "Deleted Recipient".
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get displayRecipientName {
    final String? raw = recipientName?.trim();
    if (raw == null || raw.isEmpty) return null;
    if (raw.toUpperCase() == 'DELETED_RECIPIENT') return 'Deleted Recipient';
    return raw;
  }
}

/// One message in the thread.
///
/// The shape is a union across ~15 WABA message types keyed on
/// [messageTypeRaw]; most fields are null for any given type. See the
/// per-type accessors at the bottom rather than reading fields directly.
@JsonSerializable()
class MessageDto {
  @JsonKey(name: "id")
  final String? id;

  @JsonKey(name: "direction")
  final String? directionRaw;

  /// Null for inbound messages — they have no delivery state.
  @JsonKey(name: "status")
  final String? statusRaw;

  @JsonKey(name: "sent_at")
  final DateTime? sentAt;

  /// Quoted reply. The parent is resolved client-side from the loaded list;
  /// the server sends no reply preview.
  @JsonKey(name: "reply_to_message_id")
  final String? replyToMessageId;

  @JsonKey(name: "message_type")
  final String? messageTypeRaw;

  /// Body text for `text`, and the filled body for `template`.
  @JsonKey(name: "message")
  final String? message;

  /// Caption on media messages.
  @JsonKey(name: "caption")
  final String? caption;

  @JsonKey(name: "template_id")
  final String? templateId;

  /// Live join on the templates table. Null if the template row is gone, in
  /// which case [message] and [templateId] are still returned.
  @JsonKey(name: "template")
  final MessageTemplateDto? template;

  /// Type-specific payload: `location`, `contacts` and `button` each use a
  /// different shape. Kept raw and exposed through typed accessors.
  @JsonKey(name: "content")
  final Map<String, dynamic>? content;

  @JsonKey(name: "media_status")
  final String? mediaStatusRaw;

  @JsonKey(name: "media_filename")
  final String? mediaFilename;

  /// **Short-lived presigned URL — 12h TTL, reminted on every GET.** Never
  /// persist it or treat it as stable; on load failure refetch the message
  /// rather than retrying the same URL.
  @JsonKey(name: "media_url")
  final String? mediaUrl;

  @JsonKey(name: "media_mime_type")
  final String? mediaMimeType;

  @JsonKey(name: "media_size_bytes")
  final int? mediaSizeBytes;

  @JsonKey(name: "media_thumbnail_url")
  final String? mediaThumbnailUrl;

  @JsonKey(name: "media_thumbnail_status")
  final String? mediaThumbnailStatusRaw;

  @JsonKey(name: "media_duration_seconds")
  final int? mediaDurationSeconds;

  /// Intrinsic size, when known. Used to reserve the right aspect ratio so the
  /// thread doesn't reflow as images load.
  @JsonKey(name: "media_width")
  final int? mediaWidth;

  @JsonKey(name: "media_height")
  final int? mediaHeight;

  /// Animated sticker.
  @JsonKey(name: "media_animated")
  final bool? mediaAnimated;

  @JsonKey(name: "media_failure_reason")
  final String? mediaFailureReason;

  /// Deleted for everyone — render a tombstone, not the original content.
  @JsonKey(name: "is_revoked", defaultValue: false)
  final bool isRevoked;

  @JsonKey(name: "reactions", defaultValue: <MessageReactionDto>[])
  final List<MessageReactionDto> reactions;

  @JsonKey(name: "error_code")
  final int? errorCode;

  @JsonKey(name: "error_message")
  final String? errorMessage;

  MessageDto({
    this.id,
    this.directionRaw,
    this.statusRaw,
    this.sentAt,
    this.replyToMessageId,
    this.messageTypeRaw,
    this.message,
    this.caption,
    this.templateId,
    this.template,
    this.content,
    this.mediaStatusRaw,
    this.mediaFilename,
    this.mediaUrl,
    this.mediaMimeType,
    this.mediaSizeBytes,
    this.mediaThumbnailUrl,
    this.mediaThumbnailStatusRaw,
    this.mediaDurationSeconds,
    this.mediaWidth,
    this.mediaHeight,
    this.mediaAnimated,
    this.mediaFailureReason,
    this.isRevoked = false,
    this.reactions = const [],
    this.errorCode,
    this.errorMessage,
  });

  factory MessageDto.fromJson(Map<String, dynamic> json) => _$MessageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MessageDtoToJson(this);

  // region Typed accessors

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizDirection get direction => CommwizDirection.fromApi(directionRaw);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMessageType get messageType => CommwizMessageType.fromApi(messageTypeRaw);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMessageStatus get status => CommwizMessageStatus.fromApi(statusRaw);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMediaStatus get mediaStatus => CommwizMediaStatus.fromApi(mediaStatusRaw);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizMediaStatus get mediaThumbnailStatus =>
      CommwizMediaStatus.fromApi(mediaThumbnailStatusRaw);

  /// Delivery ticks are only drawn on outbound messages.
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get showsDeliveryTicks => direction.isOutbound && status.hasTick;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get hasFailed => status == CommwizMessageStatus.failed;

  /// Aspect ratio for reserving space before the image loads. Null when the
  /// server didn't report dimensions (outbound media never does).
  @JsonKey(includeFromJson: false, includeToJson: false)
  double? get mediaAspectRatio {
    final int? w = mediaWidth;
    final int? h = mediaHeight;
    if (w == null || h == null || w <= 0 || h <= 0) return null;
    return w / h;
  }

  /// Thumbnail if one exists, else the full asset. Inbound media has
  /// thumbnails; outbound generally does not.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get previewUrl {
    if (mediaThumbnailStatus.isReady && (mediaThumbnailUrl?.isNotEmpty ?? false)) {
      return mediaThumbnailUrl;
    }
    return mediaStatus.isReady ? mediaUrl : null;
  }

  /// `location` payload, or null if this isn't a location message.
  @JsonKey(includeFromJson: false, includeToJson: false)
  MessageLocation? get location {
    if (messageType != CommwizMessageType.location || content == null) {
      return null;
    }
    return MessageLocation.fromJson(content!);
  }

  /// `contacts` payload — a shared vCard can carry several people.
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<MessageContact> get contacts {
    if (messageType != CommwizMessageType.contacts || content == null) {
      return const [];
    }
    final Object? raw = content!['contacts'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<String, dynamic>>()
        .map(MessageContact.fromJson)
        .toList(growable: false);
  }

  /// `button` payload — a quick-reply tap from the recipient.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get buttonText =>
      messageType == CommwizMessageType.button ? (content?['text'] as String?) : null;

  // endregion Typed accessors
}

/// The WABA template a `template` message was sent from.
@JsonSerializable()
class MessageTemplateDto {
  @JsonKey(name: "template_name")
  final String? templateName;

  @JsonKey(name: "language")
  final String? language;

  /// e.g. `UTILITY`, `MARKETING`.
  @JsonKey(name: "category")
  final String? category;

  @JsonKey(name: "content_type")
  final String? contentType;

  /// Meta components as stored — may still contain `{{N}}` placeholders. Use
  /// these for the header/footer/buttons; the **body** should come from
  /// [MessageDto.message], which is already filled. Do not re-substitute.
  @JsonKey(name: "components", defaultValue: <TemplateComponentDto>[])
  final List<TemplateComponentDto> components;

  MessageTemplateDto({
    this.templateName,
    this.language,
    this.category,
    this.contentType,
    this.components = const [],
  });

  factory MessageTemplateDto.fromJson(Map<String, dynamic> json) =>
      _$MessageTemplateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MessageTemplateDtoToJson(this);

  TemplateComponentDto? _byType(String type) {
    for (final TemplateComponentDto c in components) {
      if ((c.type ?? '').toUpperCase() == type) return c;
    }
    return null;
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  TemplateComponentDto? get header => _byType('HEADER');

  @JsonKey(includeFromJson: false, includeToJson: false)
  TemplateComponentDto? get footer => _byType('FOOTER');

  @JsonKey(includeFromJson: false, includeToJson: false)
  TemplateComponentDto? get body => _byType('BODY');
}

@JsonSerializable()
class TemplateComponentDto {
  /// `HEADER` | `BODY` | `FOOTER` | `BUTTONS`.
  @JsonKey(name: "type")
  final String? type;

  @JsonKey(name: "text")
  final String? text;

  /// Header only: `TEXT` | `IMAGE` | `VIDEO` | `DOCUMENT`. Dynamic header media
  /// lives on the message's `media_*` fields, not here.
  @JsonKey(name: "format")
  final String? format;

  /// Nested CTAs when [type] is `BUTTONS`.
  @JsonKey(name: "buttons", defaultValue: <TemplateNestedButtonDto>[])
  final List<TemplateNestedButtonDto> buttons;

  TemplateComponentDto({
    this.type,
    this.text,
    this.format,
    this.buttons = const [],
  });

  factory TemplateComponentDto.fromJson(Map<String, dynamic> json) =>
      _$TemplateComponentDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TemplateComponentDtoToJson(this);
}

/// One CTA inside a `BUTTONS` template component.
class TemplateNestedButtonDto {
  const TemplateNestedButtonDto({this.text});

  final String? text;

  factory TemplateNestedButtonDto.fromJson(Map<String, dynamic> json) =>
      TemplateNestedButtonDto(text: json['text'] as String?);

  Map<String, dynamic> toJson() => <String, dynamic>{
        if (text != null) 'text': text,
      };
}

/// An emoji reaction. `direction` says who reacted — `inbound` is the customer.
@JsonSerializable()
class MessageReactionDto {
  @JsonKey(name: "emoji")
  final String? emoji;

  @JsonKey(name: "direction")
  final String? directionRaw;

  @JsonKey(name: "reactor_id")
  final String? reactorId;

  @JsonKey(name: "reacted_at")
  final DateTime? reactedAt;

  MessageReactionDto({
    this.emoji,
    this.directionRaw,
    this.reactorId,
    this.reactedAt,
  });

  factory MessageReactionDto.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MessageReactionDtoToJson(this);

  @JsonKey(includeFromJson: false, includeToJson: false)
  CommwizDirection get direction => CommwizDirection.fromApi(directionRaw);
}

/// `content` payload of a `location` message.
@JsonSerializable()
class MessageLocation {
  @JsonKey(name: "latitude")
  final double? latitude;

  @JsonKey(name: "longitude")
  final double? longitude;

  @JsonKey(name: "name")
  final String? name;

  @JsonKey(name: "address")
  final String? address;

  @JsonKey(name: "url")
  final String? url;

  MessageLocation({
    this.latitude,
    this.longitude,
    this.name,
    this.address,
    this.url,
  });

  factory MessageLocation.fromJson(Map<String, dynamic> json) => _$MessageLocationFromJson(json);

  Map<String, dynamic> toJson() => _$MessageLocationToJson(this);
}

/// One entry in a `contacts` message.
@JsonSerializable()
class MessageContact {
  @JsonKey(name: "name")
  final MessageContactName? name;

  @JsonKey(name: "phones", defaultValue: <MessageContactPhone>[])
  final List<MessageContactPhone> phones;

  /// Base64 vCard. Kept for a future "save contact" action.
  @JsonKey(name: "vcard")
  final String? vcard;

  MessageContact({this.name, this.phones = const [], this.vcard});

  factory MessageContact.fromJson(Map<String, dynamic> json) => _$MessageContactFromJson(json);

  Map<String, dynamic> toJson() => _$MessageContactToJson(this);

  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get displayName => name?.formattedName ?? name?.firstName;
}

@JsonSerializable()
class MessageContactName {
  @JsonKey(name: "first_name")
  final String? firstName;

  @JsonKey(name: "formatted_name")
  final String? formattedName;

  MessageContactName({this.firstName, this.formattedName});

  factory MessageContactName.fromJson(Map<String, dynamic> json) =>
      _$MessageContactNameFromJson(json);

  Map<String, dynamic> toJson() => _$MessageContactNameToJson(this);
}

@JsonSerializable()
class MessageContactPhone {
  @JsonKey(name: "phone")
  final String? phone;

  @JsonKey(name: "wa_id")
  final String? waId;

  /// e.g. `CELL`.
  @JsonKey(name: "type")
  final String? type;

  MessageContactPhone({this.phone, this.waId, this.type});

  factory MessageContactPhone.fromJson(Map<String, dynamic> json) =>
      _$MessageContactPhoneFromJson(json);

  Map<String, dynamic> toJson() => _$MessageContactPhoneToJson(this);
}

/// Response for `POST .../commwiz/messages`.
///
/// Top-level `message` is the success string; the sent bubble is at
/// `data.message` and is unwrapped into [sentMessage] as a [MessageDto].
class SendCommwizMessageResponse extends CommonValidationErrorResponse {
  SendCommwizMessageResponse({
    this.sentMessage,
    super.isSuccess,
    super.errorCode,
    super.message,
    super.detail,
    super.errorData,
  });

  /// Parsed from `data.message`. Null when the key is absent or not a map.
  final MessageDto? sentMessage;

  factory SendCommwizMessageResponse.fromJson(Map<String, dynamic> json) {
    MessageDto? sent;
    final Object? data = json['data'];
    if (data is Map<String, dynamic>) {
      final Object? rawMessage = data['message'];
      if (rawMessage is Map<String, dynamic>) {
        sent = MessageDto.fromJson(rawMessage);
      }
    }

    return SendCommwizMessageResponse(
      sentMessage: sent,
      isSuccess: json['success'] as bool? ?? true,
      errorCode: (json['error_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      detail: json['detail'] as String?,
      errorData: json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>),
    );
  }

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'success': isSuccess,
        'message': message,
        'detail': detail,
        'error_code': errorCode,
        'error_data': errorData,
        'data': sentMessage == null ? null : <String, dynamic>{'message': sentMessage!.toJson()},
      };
}
