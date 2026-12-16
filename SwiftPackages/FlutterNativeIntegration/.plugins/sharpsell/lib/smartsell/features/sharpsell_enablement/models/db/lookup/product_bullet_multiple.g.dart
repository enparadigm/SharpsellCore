// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_bullet_multiple.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBulletMultiple _$ProductBulletMultipleFromJson(
        Map<String, dynamic> json) =>
    ProductBulletMultiple(
      id: json['id'] as int,
      header: json['header'] as String,
      sectionId: json['section_id'] as int,
      headerDescription: json['header_description'] as String?,
      points: json['points'] as String,
      disclaimer: json['disclaimer'] as String?,
      sequence: json['sequence'] as int,
      shareText: json['share_text'] as String?,
      isShare: json['is_share'] as int? ?? 0,
    );

Map<String, dynamic> _$ProductBulletMultipleToJson(
        ProductBulletMultiple instance) =>
    <String, dynamic>{
      'id': instance.id,
      'header': instance.header,
      'section_id': instance.sectionId,
      'header_description': instance.headerDescription,
      'points': instance.points,
      'disclaimer': instance.disclaimer,
      'sequence': instance.sequence,
      'share_text': instance.shareText,
      'is_share': instance.isShare,
    };
