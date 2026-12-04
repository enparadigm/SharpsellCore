import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_category.g.dart';

@j.JsonSerializable()
class ProductCategory implements Insertable<ProductCategory> {
  final int id;
  final String name;
  final int sequence;

  ProductCategory({
    required this.id,
    required this.name,
    required this.sequence,
  });

  ProductCategory.dummyAll({
    this.id = -1,
    this.name = 'All',
    this.sequence = -1,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductCategoryCompanion(
      id: Value(id),
      name: Value(name),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductCategoryToJson(this);
}
