// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_validation_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommonValidationErrorResponse _$CommonValidationErrorResponseFromJson(
        Map<String, dynamic> json) =>
    CommonValidationErrorResponse(
      isSuccess: json['success'] as bool? ?? true,
      errorCode: (json['error_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      detail: json['detail'] as String?,
      errorData: json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommonValidationErrorResponseToJson(
        CommonValidationErrorResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
    };

ErrorData _$ErrorDataFromJson(Map<String, dynamic> json) => ErrorData(
      errors: (json['errors'] as List<dynamic>)
          .map((e) => ValidationError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ErrorDataToJson(ErrorData instance) => <String, dynamic>{
      'errors': instance.errors,
    };

ValidationError _$ValidationErrorFromJson(Map<String, dynamic> json) =>
    ValidationError(
      field: json['field'] as String,
      error: json['error'] as String,
    );

Map<String, dynamic> _$ValidationErrorToJson(ValidationError instance) =>
    <String, dynamic>{
      'field': instance.field,
      'error': instance.error,
    };
