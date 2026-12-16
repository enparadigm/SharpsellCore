import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_section.g.dart';

enum SectionType { salesPitch, performance, others, faqs }

@j.JsonSerializable()
class ProductSection implements Insertable<ProductSection> {
  final int id;
  final String name;
  @j.JsonKey(name: 'sectiontype_id')
  final int sectionTypeId;

  ProductSection({
    required this.id,
    required this.name,
    required this.sectionTypeId,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductSectionCompanion(
      id: Value(id),
      name: Value(name),
      sectionTypeId: Value(sectionTypeId),
    ).toColumns(nullToAbsent);
  }

  SectionType get type {
    if (sectionTypeId == 1) {
      return SectionType.salesPitch;
    } else if (sectionTypeId == 2) {
      return SectionType.others;
    } else if (sectionTypeId == 3) {
      return SectionType.faqs;
    } else if (sectionTypeId == 4) {
      return SectionType.performance;
    }
    throw Exception("Invalid Section Type");
  }

  factory ProductSection.fromJson(Map<String, dynamic> json) =>
      _$ProductSectionFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSectionToJson(this);
}
