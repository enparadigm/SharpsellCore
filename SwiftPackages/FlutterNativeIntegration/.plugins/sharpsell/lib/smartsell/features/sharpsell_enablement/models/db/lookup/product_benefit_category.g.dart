// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_benefit_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBenefitCategory _$ProductBenefitCategoryFromJson(
        Map<String, dynamic> json) =>
    ProductBenefitCategory(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      sectionId: (json['section_id'] as num).toInt(),
      benefitsHeader: json['benefits_header'] as String,
      benefitsRowHeader: json['benefits_row_header'] as String,
      disclaimer: json['disclaimer'] as String?,
      parametersList: json['parameter_list'] as String?,
      sequence: (json['sequence'] as num).toInt(),
      parameterHeader: json['parameter_header'] as String,
      shareText: json['share_text'] as String?,
      isShare: (json['is_share'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ProductBenefitCategoryToJson(
    ProductBenefitCategory instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('description', instance.description);
  val['section_id'] = instance.sectionId;
  val['benefits_header'] = instance.benefitsHeader;
  val['benefits_row_header'] = instance.benefitsRowHeader;
  writeNotNull('disclaimer', instance.disclaimer);
  writeNotNull('parameter_list', instance.parametersList);
  val['sequence'] = instance.sequence;
  val['parameter_header'] = instance.parameterHeader;
  writeNotNull('share_text', instance.shareText);
  writeNotNull('is_share', instance.isShare);
  return val;
}
