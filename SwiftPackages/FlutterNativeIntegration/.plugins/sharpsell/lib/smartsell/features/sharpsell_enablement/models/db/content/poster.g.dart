// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poster.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Poster _$PosterFromJson(Map<String, dynamic> json) => Poster(
      id: json['id'] as int,
      name: json['name'] as String,
      shareText: json['share_text'] as String?,
      description: json['description'] as String,
      regName: json['reg_name'] as String?,
      regShareText: json['reg_share_text'] as String?,
      regDescription: json['reg_description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String,
      imageUrl: json['image_url'] as String,
      imageMd5Hash: json['image_md5_hash'] as String,
      imageVersion: json['image_version'] as int,
      languageId: json['language_id'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
      version: json['version'] as String?,
      posterMeta: json['json_v2'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PosterToJson(Poster instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'share_text': instance.shareText,
      'description': instance.description,
      'reg_name': instance.regName,
      'reg_share_text': instance.regShareText,
      'reg_description': instance.regDescription,
      'thumbnail_url': instance.thumbnailUrl,
      'image_url': instance.imageUrl,
      'image_md5_hash': instance.imageMd5Hash,
      'image_version': instance.imageVersion,
      'language_id': instance.languageId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'version': instance.version,
      'json_v2': instance.posterMeta,
    };
