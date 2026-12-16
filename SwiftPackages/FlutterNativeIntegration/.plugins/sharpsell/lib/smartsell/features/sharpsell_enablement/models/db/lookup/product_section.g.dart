// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductSection _$ProductSectionFromJson(Map<String, dynamic> json) =>
    ProductSection(
      id: json['id'] as int,
      name: json['name'] as String,
      sectionTypeId: json['sectiontype_id'] as int,
    );

Map<String, dynamic> _$ProductSectionToJson(ProductSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sectiontype_id': instance.sectionTypeId,
    };
