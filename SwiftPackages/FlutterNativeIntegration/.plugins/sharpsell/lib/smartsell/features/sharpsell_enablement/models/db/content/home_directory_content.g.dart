// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_directory_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeDirectoryContent _$HomeDirectoryContentFromJson(
        Map<String, dynamic> json) =>
    HomeDirectoryContent(
      id: json['id'] as int,
      contentId: json['content_id'] as int,
      contentTypeId: json['content_type_id'] as int,
      sequence: json['sequence'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$HomeDirectoryContentToJson(
        HomeDirectoryContent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content_id': instance.contentId,
      'content_type_id': instance.contentTypeId,
      'sequence': instance.sequence,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
