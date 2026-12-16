import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'presentation_category.g.dart';

@j.JsonSerializable()
class PresentationCategory implements Insertable<PresentationCategory> {
  final int id;
  final String name;
  final int sequence;

  PresentationCategory({
    required this.id,
    required this.name,
    required this.sequence,
  });

  PresentationCategory.dummyAll({
    this.id = -1,
    this.name = 'All',
    this.sequence = -1,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupPresentationCategoryCompanion(
      id: Value(id),
      name: Value(name),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }

  factory PresentationCategory.fromJson(Map<String, dynamic> json) =>
      _$PresentationCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$PresentationCategoryToJson(this);
}
