import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_section_mapping.g.dart';

@j.JsonSerializable()
class ProductSectionMapping implements Insertable<ProductSectionMapping> {
  @j.JsonKey(name: 'product_id')
  final int productId;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  final int sequence;

  ProductSectionMapping({
    required this.productId,
    required this.sectionId,
    required this.sequence,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupMappingProductSectionCompanion(
      productId: Value(productId),
      sectionId: Value(sectionId),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }

  factory ProductSectionMapping.fromJson(Map<String, dynamic> json) =>
      _$ProductSectionMappingFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSectionMappingToJson(this);
}
