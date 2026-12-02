// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_config_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShareConfigResponse _$ShareConfigResponseFromJson(Map<String, dynamic> json) =>
    ShareConfigResponse(
      data: json['data'] == null
          ? null
          : CommwizShareConfigData.fromJson(
              json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ShareConfigResponseToJson(
        ShareConfigResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

CommwizShareConfigData _$CommwizShareConfigDataFromJson(
        Map<String, dynamic> json) =>
    CommwizShareConfigData(
      isPublicShareEnabled: json['is_public_share_enabled'] as bool? ?? false,
      isPrivateShareEnabled: json['is_private_share_enabled'] as bool? ?? false,
      privateShareChannels: json['private_share_channels'] == null
          ? null
          : CommwizPrivateShareChannels.fromJson(
              json['private_share_channels'] as Map<String, dynamic>),
      isCommwizShareEnabled: json['is_commwiz_share_enabled'] as bool? ?? false,
      isPhoneNumberMasked: json['is_phone_number_masked'] as bool? ?? false,
      supportedCountries: (json['supported_countries'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      conversationArchiveBefore:
          (json['conversation_archive_before'] as num?)?.toInt(),
      consentFlag: (json['consent_flag'] as num?)?.toInt(),
      consentHeader: json['consent_header'] as String?,
      consentDescription: json['consent_description'] as String?,
      consentReoptInMessage: json['consent_reopt_in_message'] as String?,
      externalSources: (json['external_sources'] as List<dynamic>?)
              ?.map((e) =>
                  CommwizExternalSource.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      updatedBy: json['updated_by'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CommwizShareConfigDataToJson(
        CommwizShareConfigData instance) =>
    <String, dynamic>{
      'is_public_share_enabled': instance.isPublicShareEnabled,
      'is_private_share_enabled': instance.isPrivateShareEnabled,
      if (instance.privateShareChannels?.toJson() case final value?)
        'private_share_channels': value,
      'is_commwiz_share_enabled': instance.isCommwizShareEnabled,
      'is_phone_number_masked': instance.isPhoneNumberMasked,
      'supported_countries': instance.supportedCountries,
      if (instance.conversationArchiveBefore case final value?)
        'conversation_archive_before': value,
      if (instance.consentFlag case final value?) 'consent_flag': value,
      if (instance.consentHeader case final value?) 'consent_header': value,
      if (instance.consentDescription case final value?)
        'consent_description': value,
      if (instance.consentReoptInMessage case final value?)
        'consent_reopt_in_message': value,
      'external_sources':
          instance.externalSources.map((e) => e.toJson()).toList(),
      if (instance.updatedBy case final value?) 'updated_by': value,
      if (instance.updatedAt case final value?) 'updated_at': value,
    };

CommwizPrivateShareChannels _$CommwizPrivateShareChannelsFromJson(
        Map<String, dynamic> json) =>
    CommwizPrivateShareChannels(
      email: json['email'] as bool? ?? false,
      whatsapp: json['whatsapp'] as bool? ?? false,
      sms: json['sms'] as bool? ?? false,
    );

Map<String, dynamic> _$CommwizPrivateShareChannelsToJson(
        CommwizPrivateShareChannels instance) =>
    <String, dynamic>{
      'email': instance.email,
      'whatsapp': instance.whatsapp,
      'sms': instance.sms,
    };

CommwizExternalSource _$CommwizExternalSourceFromJson(
        Map<String, dynamic> json) =>
    CommwizExternalSource(
      id: json['id'] as String?,
      sourceName: json['source_name'] as String?,
      sourceKey: json['source_key'] as String?,
      recipientMode:
          $enumDecodeNullable(_$RecipientModeEnumMap, json['recipient_mode']),
      aliasEditable: json['alias_editable'] as bool? ?? false,
      isSystemCreated: json['is_system_created'] as bool? ?? false,
      status: json['status'] as bool? ?? false,
    );

Map<String, dynamic> _$CommwizExternalSourceToJson(
        CommwizExternalSource instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.sourceName case final value?) 'source_name': value,
      if (instance.sourceKey case final value?) 'source_key': value,
      if (_$RecipientModeEnumMap[instance.recipientMode] case final value?)
        'recipient_mode': value,
      'alias_editable': instance.aliasEditable,
      'is_system_created': instance.isSystemCreated,
      'status': instance.status,
    };

const _$RecipientModeEnumMap = {
  RecipientMode.locked: 'locked',
  RecipientMode.existingOnly: 'existing_only',
  RecipientMode.open: 'open',
};
