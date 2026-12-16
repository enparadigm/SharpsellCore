// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plugin_consent_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PluginConsentResponse _$PluginConsentResponseFromJson(
        Map<String, dynamic> json) =>
    PluginConsentResponse(
      data: json['data'] == null
          ? null
          : PluginConsentData.fromJson(json['data'] as Map<String, dynamic>),
      errors: (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$PluginConsentResponseToJson(
        PluginConsentResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
      'errors': instance.errors,
    };

PluginConsentData _$PluginConsentDataFromJson(Map<String, dynamic> json) =>
    PluginConsentData(
      consentMessage: (json['consent_message'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      supportedPlugins: (json['supported_plugins'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isAgreed: json['is_agreed'] as bool? ?? false,
      version: (json['version'] as num?)?.toInt(),
      createdDate: json['created_date'] as String?,
    );

Map<String, dynamic> _$PluginConsentDataToJson(PluginConsentData instance) =>
    <String, dynamic>{
      'consent_message': instance.consentMessage,
      'supported_plugins': instance.supportedPlugins,
      'is_agreed': instance.isAgreed,
      'version': instance.version,
      'created_date': instance.createdDate,
    };

PatchPluginConsentRequest _$PatchPluginConsentRequestFromJson(
        Map<String, dynamic> json) =>
    PatchPluginConsentRequest(
      pluginName: json['plugin_name'] as String,
      isAccepted: json['is_accepted'] as bool,
    );

Map<String, dynamic> _$PatchPluginConsentRequestToJson(
        PatchPluginConsentRequest instance) =>
    <String, dynamic>{
      'plugin_name': instance.pluginName,
      'is_accepted': instance.isAccepted,
    };
