// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_exception_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppExceptionRequest _$AppExceptionRequestFromJson(Map<String, dynamic> json) => AppExceptionRequest(
      message: json['message'] as String,
      errorTraceback: json['error_traceback'] as String,
    );

Map<String, dynamic> _$AppExceptionRequestToJson(AppExceptionRequest instance) => <String, dynamic>{
      'message': instance.message,
      'error_traceback': instance.errorTraceback,
    };
