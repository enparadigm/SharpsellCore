// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_section_mapping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductSectionMapping _$ProductSectionMappingFromJson(
        Map<String, dynamic> json) =>
    ProductSectionMapping(
      productId: json['product_id'] as int,
      sectionId: json['section_id'] as int,
      sequence: json['sequence'] as int,
    );

Map<String, dynamic> _$ProductSectionMappingToJson(
        ProductSectionMapping instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'section_id': instance.sectionId,
      'sequence': instance.sequence,
    };
