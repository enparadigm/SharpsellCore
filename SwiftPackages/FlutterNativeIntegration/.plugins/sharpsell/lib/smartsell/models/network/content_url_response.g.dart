// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_url_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentUrlResponse _$ContentUrlResponseFromJson(Map<String, dynamic> json) =>
    ContentUrlResponse(
      shortUrl: json['short_url'] as String?,
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ContentUrlResponseToJson(ContentUrlResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'short_url': instance.shortUrl,
    };
