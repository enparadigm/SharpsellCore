// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directory_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DirectoryContent _$DirectoryContentFromJson(Map<String, dynamic> json) =>
    DirectoryContent(
      id: json['id'] as int,
      directoryId: json['directory_id'] as int,
      contentId: json['content_id'] as int,
      contentTypeId: json['content_type_id'] as int,
      sequence: json['sequence'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DirectoryContentToJson(DirectoryContent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'directory_id': instance.directoryId,
      'content_id': instance.contentId,
      'content_type_id': instance.contentTypeId,
      'sequence': instance.sequence,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
