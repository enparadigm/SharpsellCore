// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presentation_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresentationCategory _$PresentationCategoryFromJson(
        Map<String, dynamic> json) =>
    PresentationCategory(
      id: json['id'] as int,
      name: json['name'] as String,
      sequence: json['sequence'] as int,
    );

Map<String, dynamic> _$PresentationCategoryToJson(
        PresentationCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sequence': instance.sequence,
    };
