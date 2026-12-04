// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Directory _$DirectoryFromJson(Map<String, dynamic> json) => Directory(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String,
      thumbnailMd5Hash: json['thumbnail_md5_hash'] as String,
      imageVersion: json['image_version'] as int,
      displayTypeId: json['display_type_id'] as int,
      confidential: json['confidential'] as int,
      screenshot: json['screenshot'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DirectoryToJson(Directory instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'thumbnail_url': instance.thumbnailUrl,
      'thumbnail_md5_hash': instance.thumbnailMd5Hash,
      'image_version': instance.imageVersion,
      'display_type_id': instance.displayTypeId,
      'confidential': instance.confidential,
      'screenshot': instance.screenshot,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
