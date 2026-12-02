import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'page_to_section.g.dart';

@j.JsonSerializable()
class PageToSection implements Insertable<PageToSection> {
  @j.JsonKey(name: 'page_id')
  final int pageId;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  @j.JsonKey(name: 'position_in_section')
  final int positionInSection;

  PageToSection({
    required this.pageId,
    required this.sectionId,
    required this.positionInSection,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupMappingPageToSectionCompanion(
      pageId: Value(pageId),
      sectionId: Value(sectionId),
      positionInSection: Value(positionInSection),
    ).toColumns(nullToAbsent);
  }

  factory PageToSection.fromJson(Map<String, dynamic> json) =>
      _$PageToSectionFromJson(json);

  Map<String, dynamic> toJson() => _$PageToSectionToJson(this);
}
