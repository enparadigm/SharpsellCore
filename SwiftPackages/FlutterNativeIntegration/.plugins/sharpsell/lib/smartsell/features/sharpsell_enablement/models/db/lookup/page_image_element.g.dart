// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_image_element.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageImageElement _$PageImageElementFromJson(Map<String, dynamic> json) =>
    PageImageElement(
      id: json['id'] as int,
      pageId: json['page_id'] as int,
      topMargin: json['top_margin'] as int,
      leftMargin: json['left_margin'] as int,
      width: json['width'] as int,
      height: json['height'] as int,
      shape: json['shape'] as String,
      keepAspectRatio: json['keep_aspect_ratio'] as int,
      profileImage: json['profile_image'] as int,
    );

Map<String, dynamic> _$PageImageElementToJson(PageImageElement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'page_id': instance.pageId,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'width': instance.width,
      'height': instance.height,
      'shape': instance.shape,
      'keep_aspect_ratio': instance.keepAspectRatio,
      'profile_image': instance.profileImage,
    };
