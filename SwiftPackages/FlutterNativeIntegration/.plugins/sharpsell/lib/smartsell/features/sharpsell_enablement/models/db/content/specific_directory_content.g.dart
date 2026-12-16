// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'specific_directory_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpecificDirectoryContent _$SpecificDirectoryContentFromJson(
        Map<String, dynamic> json) =>
    SpecificDirectoryContent(
      id: json['id'] as int,
      directoryId: json['directory_id'] as int,
      contentId: json['content_id'] as int,
      contentTypeId: json['content_type_id'] as int,
      sequence: json['sequence'] as int,
    );

Map<String, dynamic> _$SpecificDirectoryContentToJson(
        SpecificDirectoryContent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'directory_id': instance.directoryId,
      'content_id': instance.contentId,
      'content_type_id': instance.contentTypeId,
      'sequence': instance.sequence,
    };
