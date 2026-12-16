// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'private_share_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivateShareResponse _$PrivateShareResponseFromJson(
        Map<String, dynamic> json) =>
    PrivateShareResponse(
      privateShareData: json['data'] == null
          ? null
          : PrivateShareData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$PrivateShareResponseToJson(
        PrivateShareResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.privateShareData?.toJson(),
    };

PrivateShareData _$PrivateShareDataFromJson(Map<String, dynamic> json) =>
    PrivateShareData(
      httpStatus: json['httpStatus'] as String,
      message: json['message'] as String,
      deviceId: json['deviceId'] as String,
      tokenizedId: json['tokenizedId'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$PrivateShareDataToJson(PrivateShareData instance) =>
    <String, dynamic>{
      'httpStatus': instance.httpStatus,
      'message': instance.message,
      'deviceId': instance.deviceId,
      'tokenizedId': instance.tokenizedId,
      'status': instance.status,
    };
