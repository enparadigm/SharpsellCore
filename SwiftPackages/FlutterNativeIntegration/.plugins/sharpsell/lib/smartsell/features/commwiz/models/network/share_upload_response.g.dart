// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShareUploadResponse _$ShareUploadResponseFromJson(Map<String, dynamic> json) => ShareUploadResponse(
      data: json['data'] == null
          ? null
          : ShareUploadData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ShareUploadResponseToJson(ShareUploadResponse instance) => <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

ShareUploadData _$ShareUploadDataFromJson(Map<String, dynamic> json) => ShareUploadData(
      fileId: json['file_id'] as String?,
      presignedUrl: json['presigned_url'] as String?,
      cdnUrl: json['cdn_url'] as String?,
      contentType: json['content_type'] as String?,
      expiresIn: (json['expires_in'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ShareUploadDataToJson(ShareUploadData instance) => <String, dynamic>{
      if (instance.fileId case final value?) 'file_id': value,
      if (instance.presignedUrl case final value?) 'presigned_url': value,
      if (instance.cdnUrl case final value?) 'cdn_url': value,
      if (instance.contentType case final value?) 'content_type': value,
      if (instance.expiresIn case final value?) 'expires_in': value,
    };
