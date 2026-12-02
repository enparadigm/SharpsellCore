// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_recipient_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShareRecipientResponse _$ShareRecipientResponseFromJson(Map<String, dynamic> json) =>
    ShareRecipientResponse(
      data: json['data'] == null
          ? null
          : ShareRecipientLookupData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ShareRecipientResponseToJson(ShareRecipientResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

ShareRecipientLookupData _$ShareRecipientLookupDataFromJson(Map<String, dynamic> json) =>
    ShareRecipientLookupData(
      recipient: json['recipient'] == null
          ? null
          : ShareRecipientDto.fromJson(json['recipient'] as Map<String, dynamic>),
      isConversationExistForSeller: json['is_conversation_exist_for_seller'] as bool?,
    );

Map<String, dynamic> _$ShareRecipientLookupDataToJson(ShareRecipientLookupData instance) =>
    <String, dynamic>{
      if (instance.recipient?.toJson() case final value?) 'recipient': value,
      if (instance.isConversationExistForSeller case final value?)
        'is_conversation_exist_for_seller': value,
    };

ShareRecipientDto _$ShareRecipientDtoFromJson(Map<String, dynamic> json) => ShareRecipientDto(
      recipientId: json['recipient_id']?.toString(),
      phoneNumber: json['phone_number'] as String?,
      phoneNumberUnmasked: json['phone_number_unmasked'] as String?,
      countryCode: json['country_code']?.toString(),
      sourceKey: json['source_key'] as String?,
      name: json['name'] as String?,
      isFreeformWindowOpen: json['is_freeform_window_open'] as bool?,
      recipientConsentLevel: (json['recipient_consent_level'] as num?)?.toInt(),
      isConversationExistForSeller: json['is_conversation_exist_for_seller'] as bool?,
    );

Map<String, dynamic> _$ShareRecipientDtoToJson(ShareRecipientDto instance) => <String, dynamic>{
      if (instance.recipientId case final value?) 'recipient_id': value,
      if (instance.phoneNumber case final value?) 'phone_number': value,
      if (instance.phoneNumberUnmasked case final value?) 'phone_number_unmasked': value,
      if (instance.countryCode case final value?) 'country_code': value,
      if (instance.sourceKey case final value?) 'source_key': value,
      if (instance.name case final value?) 'name': value,
      if (instance.isFreeformWindowOpen case final value?) 'is_freeform_window_open': value,
      if (instance.recipientConsentLevel case final value?) 'recipient_consent_level': value,
      if (instance.isConversationExistForSeller case final value?)
        'is_conversation_exist_for_seller': value,
    };
