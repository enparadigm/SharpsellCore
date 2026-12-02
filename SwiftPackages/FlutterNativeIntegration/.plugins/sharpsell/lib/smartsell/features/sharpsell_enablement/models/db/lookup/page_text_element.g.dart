// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_text_element.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageTextElement _$PageTextElementFromJson(Map<String, dynamic> json) =>
    PageTextElement(
      id: json['id'] as int,
      pageId: json['page_id'] as int,
      defaultValue: json['default_value'] as String,
      topMargin: json['top_margin'] as int,
      leftMargin: json['left_margin'] as int,
      rightMargin: json['right_margin'] as int,
      textAlignment: json['text_alignment'] as String,
      fontFamily: json['font_family'] as String,
      fontSize: json['font_size'] as int,
      fontColor: json['font_color'] as String,
    );

Map<String, dynamic> _$PageTextElementToJson(PageTextElement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'page_id': instance.pageId,
      'default_value': instance.defaultValue,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'right_margin': instance.rightMargin,
      'text_alignment': instance.textAlignment,
      'font_family': instance.fontFamily,
      'font_size': instance.fontSize,
      'font_color': instance.fontColor,
    };
