// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppDataResponse _$AppDataResponseFromJson(Map<String, dynamic> json) =>
    AppDataResponse(
      code: json['code'] as int,
      contentVersion: ContentVersion.fromJson(
          json['content_version'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AppDataResponseToJson(AppDataResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'content_version': instance.contentVersion,
    };

ContentVersion _$ContentVersionFromJson(Map<String, dynamic> json) =>
    ContentVersion(
      metaContentVersion: json['meta_content_version'] as int,
    );

Map<String, dynamic> _$ContentVersionToJson(ContentVersion instance) =>
    <String, dynamic>{
      'meta_content_version': instance.metaContentVersion,
    };
