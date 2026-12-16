// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poster_text_element.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PosterTextElement _$PosterTextElementFromJson(Map<String, dynamic> json) =>
    PosterTextElement(
      id: json['id'] as int,
      posterId: json['poster_id'] as int,
      defaultValue: json['default_value'] as String,
      onByDefault: json['on_by_default'] as int,
      topMargin: json['top_margin'] as int,
      leftMargin: json['left_margin'] as int,
      rightMargin: json['right_margin'] as int,
      textAlignment: json['text_alignment'] as String,
      fontFamily: json['font_family'] as String,
      fontSize: json['font_size'] as int,
      fontColor: json['font_color'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PosterTextElementToJson(PosterTextElement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'poster_id': instance.posterId,
      'default_value': instance.defaultValue,
      'on_by_default': instance.onByDefault,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'right_margin': instance.rightMargin,
      'text_alignment': instance.textAlignment,
      'font_family': instance.fontFamily,
      'font_size': instance.fontSize,
      'font_color': instance.fontColor,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
