// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationsResponse _$ConversationsResponseFromJson(Map<String, dynamic> json) =>
    ConversationsResponse(
      data: json['data'] == null
          ? null
          : ConversationsData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ConversationsResponseToJson(ConversationsResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

ConversationsData _$ConversationsDataFromJson(Map<String, dynamic> json) => ConversationsData(
      conversations: (json['conversations'] as List<dynamic>?)
              ?.map((e) => ConversationDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      recipients: (json['recipients'] as List<dynamic>?)
              ?.map((e) => RecipientMatchDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      messageHits: (json['message_hits'] as List<dynamic>?)
              ?.map((e) => MessageHitDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      conversationCount: (json['conversation_count'] as num?)?.toInt() ?? 0,
      recipientCount: (json['recipient_count'] as num?)?.toInt() ?? 0,
      messageHitCount: (json['message_hit_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ConversationsDataToJson(ConversationsData instance) => <String, dynamic>{
      'conversations': instance.conversations.map((e) => e.toJson()).toList(),
      'recipients': instance.recipients.map((e) => e.toJson()).toList(),
      'message_hits': instance.messageHits.map((e) => e.toJson()).toList(),
      'conversation_count': instance.conversationCount,
      'recipient_count': instance.recipientCount,
      'message_hit_count': instance.messageHitCount,
    };

ConversationDto _$ConversationDtoFromJson(Map<String, dynamic> json) => ConversationDto(
      conversationId: json['conversation_id'] as String?,
      recipientName: json['recipient_name'] as String?,
      phoneNumberMasked: json['phone_number_masked'] as String?,
      countryCode: json['country_code'] as String?,
      phoneNumber: json['phone_number'] as String?,
      recipientId: json['recipient_id'] as String?,
      source: json['source'] as String?,
      consentLevel: (json['consent_level'] as num?)?.toInt(),
      statusRaw: json['status'] as String?,
      errorCode: (json['error_code'] as num?)?.toInt(),
      unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
      lastRecipientMessageAt: json['last_recipient_message_at'] == null
          ? null
          : DateTime.parse(json['last_recipient_message_at'] as String),
      isFreeFormWindowOpen: json['is_free_form_window_open'] as bool? ?? false,
      lastMessage: json['last_message'] == null
          ? null
          : LastMessageDto.fromJson(json['last_message'] as Map<String, dynamic>),
      nextConversationId: json['next_conversation_id'] as String?,
      recipientIsDeleted: json['recipient_is_deleted'] as bool? ?? false,
    );

Map<String, dynamic> _$ConversationDtoToJson(ConversationDto instance) => <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.recipientName case final value?) 'recipient_name': value,
      if (instance.phoneNumberMasked case final value?) 'phone_number_masked': value,
      if (instance.countryCode case final value?) 'country_code': value,
      if (instance.phoneNumber case final value?) 'phone_number': value,
      if (instance.recipientId case final value?) 'recipient_id': value,
      if (instance.source case final value?) 'source': value,
      if (instance.consentLevel case final value?) 'consent_level': value,
      if (instance.statusRaw case final value?) 'status': value,
      if (instance.errorCode case final value?) 'error_code': value,
      'unread_count': instance.unreadCount,
      if (instance.lastRecipientMessageAt?.toIso8601String() case final value?)
        'last_recipient_message_at': value,
      'is_free_form_window_open': instance.isFreeFormWindowOpen,
      if (instance.lastMessage?.toJson() case final value?) 'last_message': value,
      if (instance.nextConversationId case final value?) 'next_conversation_id': value,
      'recipient_is_deleted': instance.recipientIsDeleted,
    };

LastMessageDto _$LastMessageDtoFromJson(Map<String, dynamic> json) => LastMessageDto(
      message: json['message'],
      mediaFilename: json['media_filename'] as String?,
      messageTypeRaw: json['message_type'] as String?,
      messageStatusRaw: json['message_status'] as String?,
      lastMessageAt: json['last_message_at'] == null
          ? null
          : DateTime.parse(json['last_message_at'] as String),
    );

Map<String, dynamic> _$LastMessageDtoToJson(LastMessageDto instance) => <String, dynamic>{
      if (instance.message case final value?) 'message': value,
      if (instance.mediaFilename case final value?) 'media_filename': value,
      if (instance.messageTypeRaw case final value?) 'message_type': value,
      if (instance.messageStatusRaw case final value?) 'message_status': value,
      if (instance.lastMessageAt?.toIso8601String() case final value?) 'last_message_at': value,
    };

RecipientMatchDto _$RecipientMatchDtoFromJson(Map<String, dynamic> json) => RecipientMatchDto(
      recipientName: json['recipient_name'] as String?,
      recipientPhoneNumber: json['recipient_phone_number'] as String?,
      countryCode: json['country_code'] as String?,
      conversationId: json['conversation_id'] as String?,
    );

Map<String, dynamic> _$RecipientMatchDtoToJson(RecipientMatchDto instance) => <String, dynamic>{
      if (instance.recipientName case final value?) 'recipient_name': value,
      if (instance.recipientPhoneNumber case final value?) 'recipient_phone_number': value,
      if (instance.countryCode case final value?) 'country_code': value,
      if (instance.conversationId case final value?) 'conversation_id': value,
    };

MessageHitDto _$MessageHitDtoFromJson(Map<String, dynamic> json) => MessageHitDto(
      conversationId: json['conversation_id'] as String?,
      messageId: json['message_id'] as String?,
      message: json['message'] as String?,
      sentAt: json['sent_at'] == null ? null : DateTime.parse(json['sent_at'] as String),
      messageTypeRaw: json['message_type'] as String?,
      recipientId: json['recipient_id'] as String?,
      recipientName: json['recipient_name'] as String?,
    );

Map<String, dynamic> _$MessageHitDtoToJson(MessageHitDto instance) => <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.messageId case final value?) 'message_id': value,
      if (instance.message case final value?) 'message': value,
      if (instance.sentAt?.toIso8601String() case final value?) 'sent_at': value,
      if (instance.messageTypeRaw case final value?) 'message_type': value,
      if (instance.recipientId case final value?) 'recipient_id': value,
      if (instance.recipientName case final value?) 'recipient_name': value,
    };
