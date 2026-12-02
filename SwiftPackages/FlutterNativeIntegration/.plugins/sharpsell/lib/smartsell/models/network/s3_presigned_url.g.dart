// GENERATED CODE - DO NOT MODIFY BY HAND

part of 's3_presigned_url.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$S3PreSignedUrlImpl _$$S3PreSignedUrlImplFromJson(Map<String, dynamic> json) =>
    _$S3PreSignedUrlImpl(
      id: json['code'] as int,
      presignedUrl: json['presigned_url'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$$S3PreSignedUrlImplToJson(
        _$S3PreSignedUrlImpl instance) =>
    <String, dynamic>{
      'code': instance.id,
      'presigned_url': instance.presignedUrl,
      'url': instance.url,
    };
