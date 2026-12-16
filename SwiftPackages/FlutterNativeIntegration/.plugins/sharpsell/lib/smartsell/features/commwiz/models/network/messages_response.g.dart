// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagesResponse _$MessagesResponseFromJson(Map<String, dynamic> json) =>
    MessagesResponse(
      data: json['data'] == null
          ? null
          : MessagesData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$MessagesResponseToJson(MessagesResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

MessagesData _$MessagesDataFromJson(Map<String, dynamic> json) => MessagesData(
      conversationId: json['conversation_id'] as String?,
      recipientName: json['recipient_name'] as String?,
      recipientId: json['recipient_id'] as String?,
      phoneNumber: json['phone_number'] as String?,
      phoneNumberMasked: json['phone_number_masked'] as String?,
      countryCode: json['country_code'] as String?,
      recipientIsDeleted: json['recipient_is_deleted'] as bool? ?? false,
      sourceKey: json['source_key'] as String?,
      consentLevel: (json['consent_level'] as num?)?.toInt(),
      statusRaw: json['status'] as String?,
      errorCode: (json['error_code'] as num?)?.toInt(),
      nextConversationId: json['next_conversation_id'] as String?,
      previousConversationId: json['previous_conversation_id'] as String?,
      lastRecipientMessageAt: json['last_recipient_message_at'] == null
          ? null
          : DateTime.parse(json['last_recipient_message_at'] as String),
      isFreeFormWindowOpen: json['is_free_form_window_open'] as bool? ?? false,
      messages: (json['messages'] as List<dynamic>?)
              ?.map((e) => MessageDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      anchorMessageId: json['anchor_message_id'] as String?,
    );

Map<String, dynamic> _$MessagesDataToJson(MessagesData instance) =>
    <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.recipientName case final value?) 'recipient_name': value,
      if (instance.recipientId case final value?) 'recipient_id': value,
      if (instance.phoneNumber case final value?) 'phone_number': value,
      if (instance.phoneNumberMasked case final value?)
        'phone_number_masked': value,
      if (instance.countryCode case final value?) 'country_code': value,
      'recipient_is_deleted': instance.recipientIsDeleted,
      if (instance.sourceKey case final value?) 'source_key': value,
      if (instance.consentLevel case final value?) 'consent_level': value,
      if (instance.statusRaw case final value?) 'status': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.nextConversationId case final value?)
        'next_conversation_id': value,
      if (instance.previousConversationId case final value?)
        'previous_conversation_id': value,
      if (instance.lastRecipientMessageAt?.toIso8601String() case final value?)
        'last_recipient_message_at': value,
      'is_free_form_window_open': instance.isFreeFormWindowOpen,
      'messages': instance.messages.map((e) => e.toJson()).toList(),
      if (instance.anchorMessageId case final value?)
        'anchor_message_id': value,
    };

MessageDto _$MessageDtoFromJson(Map<String, dynamic> json) => MessageDto(
      id: json['id'] as String?,
      directionRaw: json['direction'] as String?,
      statusRaw: json['status'] as String?,
      sentAt: json['sent_at'] == null
          ? null
          : DateTime.parse(json['sent_at'] as String),
      replyToMessageId: json['reply_to_message_id'] as String?,
      messageTypeRaw: json['message_type'] as String?,
      message: json['message'] as String?,
      caption: json['caption'] as String?,
      templateId: json['template_id'] as String?,
      template: json['template'] == null
          ? null
          : MessageTemplateDto.fromJson(
              json['template'] as Map<String, dynamic>),
      content: json['content'] as Map<String, dynamic>?,
      mediaStatusRaw: json['media_status'] as String?,
      mediaFilename: json['media_filename'] as String?,
      mediaUrl: json['media_url'] as String?,
      mediaMimeType: json['media_mime_type'] as String?,
      mediaSizeBytes: (json['media_size_bytes'] as num?)?.toInt(),
      mediaThumbnailUrl: json['media_thumbnail_url'] as String?,
      mediaThumbnailStatusRaw: json['media_thumbnail_status'] as String?,
      mediaDurationSeconds: (json['media_duration_seconds'] as num?)?.toInt(),
      mediaWidth: (json['media_width'] as num?)?.toInt(),
      mediaHeight: (json['media_height'] as num?)?.toInt(),
      mediaAnimated: json['media_animated'] as bool?,
      mediaFailureReason: json['media_failure_reason'] as String?,
      isRevoked: json['is_revoked'] as bool? ?? false,
      reactions: (json['reactions'] as List<dynamic>?)
              ?.map(
                  (e) => MessageReactionDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errorCode: (json['error_code'] as num?)?.toInt(),
      errorMessage: json['error_message'] as String?,
    );

Map<String, dynamic> _$MessageDtoToJson(MessageDto instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.directionRaw case final value?) 'direction': value,
      if (instance.statusRaw case final value?) 'status': value,
      if (instance.sentAt?.toIso8601String() case final value?)
        'sent_at': value,
      if (instance.replyToMessageId case final value?)
        'reply_to_message_id': value,
      if (instance.messageTypeRaw case final value?) 'message_type': value,
      if (instance.message case final value?) 'message': value,
      if (instance.caption case final value?) 'caption': value,
      if (instance.templateId case final value?) 'template_id': value,
      if (instance.template?.toJson() case final value?) 'template': value,
      if (instance.content case final value?) 'content': value,
      if (instance.mediaStatusRaw case final value?) 'media_status': value,
      if (instance.mediaFilename case final value?) 'media_filename': value,
      if (instance.mediaUrl case final value?) 'media_url': value,
      if (instance.mediaMimeType case final value?) 'media_mime_type': value,
      if (instance.mediaSizeBytes case final value?) 'media_size_bytes': value,
      if (instance.mediaThumbnailUrl case final value?)
        'media_thumbnail_url': value,
      if (instance.mediaThumbnailStatusRaw case final value?)
        'media_thumbnail_status': value,
      if (instance.mediaDurationSeconds case final value?)
        'media_duration_seconds': value,
      if (instance.mediaWidth case final value?) 'media_width': value,
      if (instance.mediaHeight case final value?) 'media_height': value,
      if (instance.mediaAnimated case final value?) 'media_animated': value,
      if (instance.mediaFailureReason case final value?)
        'media_failure_reason': value,
      'is_revoked': instance.isRevoked,
      'reactions': instance.reactions.map((e) => e.toJson()).toList(),
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorMessage case final value?) 'error_message': value,
    };

MessageTemplateDto _$MessageTemplateDtoFromJson(Map<String, dynamic> json) =>
    MessageTemplateDto(
      templateName: json['template_name'] as String?,
      language: json['language'] as String?,
      category: json['category'] as String?,
      contentType: json['content_type'] as String?,
      components: (json['components'] as List<dynamic>?)
              ?.map((e) =>
                  TemplateComponentDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$MessageTemplateDtoToJson(MessageTemplateDto instance) =>
    <String, dynamic>{
      if (instance.templateName case final value?) 'template_name': value,
      if (instance.language case final value?) 'language': value,
      if (instance.category case final value?) 'category': value,
      if (instance.contentType case final value?) 'content_type': value,
      'components': instance.components.map((e) => e.toJson()).toList(),
    };

TemplateComponentDto _$TemplateComponentDtoFromJson(
        Map<String, dynamic> json) =>
    TemplateComponentDto(
      type: json['type'] as String?,
      text: json['text'] as String?,
      format: json['format'] as String?,
      buttons: (json['buttons'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(TemplateNestedButtonDto.fromJson)
              .toList() ??
          [],
    );

Map<String, dynamic> _$TemplateComponentDtoToJson(
        TemplateComponentDto instance) =>
    <String, dynamic>{
      if (instance.type case final value?) 'type': value,
      if (instance.text case final value?) 'text': value,
      if (instance.format case final value?) 'format': value,
      'buttons': instance.buttons.map((e) => e.toJson()).toList(),
    };

MessageReactionDto _$MessageReactionDtoFromJson(Map<String, dynamic> json) =>
    MessageReactionDto(
      emoji: json['emoji'] as String?,
      directionRaw: json['direction'] as String?,
      reactorId: json['reactor_id'] as String?,
      reactedAt: json['reacted_at'] == null
          ? null
          : DateTime.parse(json['reacted_at'] as String),
    );

Map<String, dynamic> _$MessageReactionDtoToJson(MessageReactionDto instance) =>
    <String, dynamic>{
      if (instance.emoji case final value?) 'emoji': value,
      if (instance.directionRaw case final value?) 'direction': value,
      if (instance.reactorId case final value?) 'reactor_id': value,
      if (instance.reactedAt?.toIso8601String() case final value?)
        'reacted_at': value,
    };

MessageLocation _$MessageLocationFromJson(Map<String, dynamic> json) =>
    MessageLocation(
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      name: json['name'] as String?,
      address: json['address'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$MessageLocationToJson(MessageLocation instance) =>
    <String, dynamic>{
      if (instance.latitude case final value?) 'latitude': value,
      if (instance.longitude case final value?) 'longitude': value,
      if (instance.name case final value?) 'name': value,
      if (instance.address case final value?) 'address': value,
      if (instance.url case final value?) 'url': value,
    };

MessageContact _$MessageContactFromJson(Map<String, dynamic> json) =>
    MessageContact(
      name: json['name'] == null
          ? null
          : MessageContactName.fromJson(json['name'] as Map<String, dynamic>),
      phones: (json['phones'] as List<dynamic>?)
              ?.map((e) =>
                  MessageContactPhone.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      vcard: json['vcard'] as String?,
    );

Map<String, dynamic> _$MessageContactToJson(MessageContact instance) =>
    <String, dynamic>{
      if (instance.name?.toJson() case final value?) 'name': value,
      'phones': instance.phones.map((e) => e.toJson()).toList(),
      if (instance.vcard case final value?) 'vcard': value,
    };

MessageContactName _$MessageContactNameFromJson(Map<String, dynamic> json) =>
    MessageContactName(
      firstName: json['first_name'] as String?,
      formattedName: json['formatted_name'] as String?,
    );

Map<String, dynamic> _$MessageContactNameToJson(MessageContactName instance) =>
    <String, dynamic>{
      if (instance.firstName case final value?) 'first_name': value,
      if (instance.formattedName case final value?) 'formatted_name': value,
    };

MessageContactPhone _$MessageContactPhoneFromJson(Map<String, dynamic> json) =>
    MessageContactPhone(
      phone: json['phone'] as String?,
      waId: json['wa_id'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$MessageContactPhoneToJson(
        MessageContactPhone instance) =>
    <String, dynamic>{
      if (instance.phone case final value?) 'phone': value,
      if (instance.waId case final value?) 'wa_id': value,
      if (instance.type case final value?) 'type': value,
    };
