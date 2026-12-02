import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_benefit_category.g.dart';

@j.JsonSerializable()
class ProductBenefitCategory implements Insertable<ProductBenefitCategory> {
  final int id;
  final String name;
  final String? description;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  @j.JsonKey(name: 'benefits_header')
  final String benefitsHeader;
  @j.JsonKey(name: 'benefits_row_header')
  final String benefitsRowHeader;
  final String? disclaimer;
  @j.JsonKey(name: 'parameter_list')
  final String? parametersList;
  final int sequence;
  @j.JsonKey(name: 'parameter_header')
  final String parameterHeader;
  @j.JsonKey(name: 'share_text')
  final String? shareText;
  @j.JsonKey(name: 'is_share', defaultValue: 0)
  final int? isShare;

  ProductBenefitCategory({
    required this.id,
    required this.name,
    this.description,
    required this.sectionId,
    required this.benefitsHeader,
    required this.benefitsRowHeader,
    this.disclaimer,
    this.parametersList,
    required this.sequence,
    required this.parameterHeader,
    required this.shareText,
    this.isShare,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductBenefitCategoryCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      sectionId: Value(sectionId),
      benefitsHeader: Value(benefitsHeader),
      benefitsRowHeader: Value(benefitsRowHeader),
      disclaimer: Value(disclaimer),
      parametersList: Value(parametersList),
      sequence: Value(sequence),
      parameterHeader: Value(parameterHeader),
      shareText: Value(shareText),
      isShare: Value(isShare),
    ).toColumns(nullToAbsent);
  }

  bool get isSharable => isShare != 0;

  String get shareTxt => shareText ?? "";

  factory ProductBenefitCategory.fromJson(Map<String, dynamic> json) => _$ProductBenefitCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBenefitCategoryToJson(this);
}
