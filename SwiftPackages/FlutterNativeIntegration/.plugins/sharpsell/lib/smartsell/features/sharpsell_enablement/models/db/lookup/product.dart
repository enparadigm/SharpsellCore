import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product.g.dart';

@j.JsonSerializable()
class Product implements Insertable<Product> {
  final int id;
  final String name;
  @j.JsonKey(name: 'category_id')
  final int categoryId;
  final int sequence;

  Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.sequence,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductCompanion(
      id: Value(id),
      name: Value(name),
      categoryId: Value(categoryId),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}
