// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_conversations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecentConversationsResponse _$RecentConversationsResponseFromJson(Map<String, dynamic> json) =>
    RecentConversationsResponse(
      data: json['data'] == null
          ? null
          : RecentConversationsData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$RecentConversationsResponseToJson(RecentConversationsResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

RecentConversationsData _$RecentConversationsDataFromJson(Map<String, dynamic> json) =>
    RecentConversationsData(
      conversations: (json['conversations'] as List<dynamic>?)
              ?.map((e) => RecentConversationDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$RecentConversationsDataToJson(RecentConversationsData instance) =>
    <String, dynamic>{
      'conversations': instance.conversations.map((e) => e.toJson()).toList(),
      'count': instance.count,
    };

RecentConversationDto _$RecentConversationDtoFromJson(Map<String, dynamic> json) =>
    RecentConversationDto(
      conversationId: json['conversation_id'] as String?,
      recipientId: json['recipient_id']?.toString(),
      recipientPhone: json['recipient_phone'] as String?,
      recipientPhoneUnmasked: json['recipient_phone_unmasked'] as String?,
      countryCode: json['country_code']?.toString(),
      conversationLabel: json['conversation_label'] as String?,
      sourceKey: json['source_key'] as String?,
      recipientConsentLevel: (json['recipient_consent_level'] as num?)?.toInt(),
      isFreeformWindowOpen: json['is_freeform_window_open'] as bool?,
    );

Map<String, dynamic> _$RecentConversationDtoToJson(RecentConversationDto instance) =>
    <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.recipientId case final value?) 'recipient_id': value,
      if (instance.recipientPhone case final value?) 'recipient_phone': value,
      if (instance.recipientPhoneUnmasked case final value?) 'recipient_phone_unmasked': value,
      if (instance.countryCode case final value?) 'country_code': value,
      if (instance.conversationLabel case final value?) 'conversation_label': value,
      if (instance.sourceKey case final value?) 'source_key': value,
      if (instance.recipientConsentLevel case final value?) 'recipient_consent_level': value,
      if (instance.isFreeformWindowOpen case final value?) 'is_freeform_window_open': value,
    };
