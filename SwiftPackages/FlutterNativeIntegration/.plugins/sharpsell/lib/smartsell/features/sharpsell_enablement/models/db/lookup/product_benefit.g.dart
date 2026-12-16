// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_benefit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBenefit _$ProductBenefitFromJson(Map<String, dynamic> json) =>
    ProductBenefit(
      id: (json['id'] as num).toInt(),
      benefitCategoryId: (json['benefit_category_id'] as num).toInt(),
      sectionId: (json['section_id'] as num).toInt(),
      name: json['name'] as String,
      sequence: (json['sequence'] as num).toInt(),
      parameterValuesList: json['parameter_values_list'] as String?,
    );

Map<String, dynamic> _$ProductBenefitToJson(ProductBenefit instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'benefit_category_id': instance.benefitCategoryId,
    'section_id': instance.sectionId,
    'name': instance.name,
    'sequence': instance.sequence,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('parameter_values_list', instance.parameterValuesList);
  return val;
}
