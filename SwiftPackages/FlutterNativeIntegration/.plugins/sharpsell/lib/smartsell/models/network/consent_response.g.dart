// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentResponse _$ConsentResponseFromJson(Map<String, dynamic> json) =>
    ConsentResponse(
      data: json['data'] == null
          ? null
          : ConsentData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ConsentResponseToJson(ConsentResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

ConsentData _$ConsentDataFromJson(Map<String, dynamic> json) => ConsentData(
      consentRequired: json['consent_required'] as bool,
    );

Map<String, dynamic> _$ConsentDataToJson(ConsentData instance) =>
    <String, dynamic>{
      'consent_required': instance.consentRequired,
    };
