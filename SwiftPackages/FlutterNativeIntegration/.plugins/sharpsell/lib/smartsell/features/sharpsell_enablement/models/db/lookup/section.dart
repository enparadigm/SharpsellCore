import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'section.g.dart';

@j.JsonSerializable()
class Section implements Insertable<Section> {
  final int id;
  final String name;
  @j.JsonKey(name: 'overview_name')
  final String? overviewName;

  Section({
    required this.id,
    required this.name,
    this.overviewName,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupSectionMasterCompanion(
      id: Value(id),
      name: Value(name),
      overviewName: Value(overviewName),
    ).toColumns(nullToAbsent);
  }

  factory Section.fromJson(Map<String, dynamic> json) =>
      _$SectionFromJson(json);

  Map<String, dynamic> toJson() => _$SectionToJson(this);
}