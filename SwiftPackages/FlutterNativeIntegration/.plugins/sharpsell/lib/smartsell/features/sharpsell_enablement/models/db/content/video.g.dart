// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Video _$VideoFromJson(Map<String, dynamic> json) => Video(
      id: json['id'] as int,
      name: json['name'] as String,
      shareText: json['share_text'] as String?,
      description: json['description'] as String?,
      regName: json['reg_name'] as String?,
      regShareText: json['reg_share_text'] as String?,
      regDescription: json['reg_description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      thumbnailMd5Hash: json['thumbnail_md5_hash'] as String,
      imageVersion: json['image_version'] as int,
      videoUrl: json['video_url'] as String,
      languageId: json['language_id'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$VideoToJson(Video instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'share_text': instance.shareText,
      'description': instance.description,
      'reg_name': instance.regName,
      'reg_share_text': instance.regShareText,
      'reg_description': instance.regDescription,
      'thumbnail_url': instance.thumbnailUrl,
      'thumbnail_md5_hash': instance.thumbnailMd5Hash,
      'image_version': instance.imageVersion,
      'video_url': instance.videoUrl,
      'language_id': instance.languageId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
