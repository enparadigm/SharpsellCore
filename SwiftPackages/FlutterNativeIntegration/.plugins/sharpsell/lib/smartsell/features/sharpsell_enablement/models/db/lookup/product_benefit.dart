import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_benefit.g.dart';

@j.JsonSerializable()
class ProductBenefit implements Insertable<ProductBenefit> {
  final int id;
  @j.JsonKey(name: 'benefit_category_id')
  final int benefitCategoryId;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  final String name;
  final int sequence;
  @j.JsonKey(name: 'parameter_values_list')
  final String? parameterValuesList;

  ProductBenefit({
    required this.id,
    required this.benefitCategoryId,
    required this.sectionId,
    required this.name,
    required this.sequence,
    this.parameterValuesList,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductBenefitCompanion(
      id: Value(id),
      benefitCategoryId: Value(benefitCategoryId),
      sectionId: Value(sectionId),
      name: Value(name),
      sequence: Value(sequence),
      parameterValuesList: Value(parameterValuesList),
    ).toColumns(nullToAbsent);
  }

  factory ProductBenefit.fromJson(Map<String, dynamic> json) =>
      _$ProductBenefitFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBenefitToJson(this);
}
