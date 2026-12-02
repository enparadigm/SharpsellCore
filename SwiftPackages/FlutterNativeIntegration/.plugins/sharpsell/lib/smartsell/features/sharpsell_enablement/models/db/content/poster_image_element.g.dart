// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poster_image_element.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PosterImageElement _$PosterImageElementFromJson(Map<String, dynamic> json) =>
    PosterImageElement(
      id: json['id'] as int,
      posterId: json['poster_id'] as int,
      onByDefault: json['on_by_default'] as int,
      topMargin: json['top_margin'] as int,
      leftMargin: json['left_margin'] as int,
      width: json['width'] as int,
      height: json['height'] as int,
      shape: json['shape'] as String,
      keepAspectRatio: json['keep_aspect_ratio'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PosterImageElementToJson(PosterImageElement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'poster_id': instance.posterId,
      'on_by_default': instance.onByDefault,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'width': instance.width,
      'height': instance.height,
      'shape': instance.shape,
      'keep_aspect_ratio': instance.keepAspectRatio,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
