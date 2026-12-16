import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'section_to_presentation.g.dart';

@j.JsonSerializable()
class SectionToPresentation
    implements Insertable<SectionToPresentation> {
  @j.JsonKey(name: 'presentation_id')
  final int presentationId;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  @j.JsonKey(name: 'default_position')
  final int defaultPosition;
  @j.JsonKey(name: 'mandatory')
  final int mandatory;
  @j.JsonKey(name: 'selected_by_default')
  final int selectedByDefault;
  @j.JsonKey(name: 'position_fixed')
  final int positionFixed;

  SectionToPresentation({
    required this.presentationId,
    required this.sectionId,
    required this.defaultPosition,
    required this.mandatory,
    required this.selectedByDefault,
    required this.positionFixed,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupMappingSectionToPresentationCompanion(
      presentationId: Value(presentationId),
      sectionId: Value(sectionId),
      defaultPosition: Value(defaultPosition),
      mandatory: Value(mandatory),
      selectedByDefault: Value(selectedByDefault),
      positionFixed: Value(positionFixed),
    ).toColumns(nullToAbsent);
  }

  factory SectionToPresentation.fromJson(Map<String, dynamic> json) =>
      _$SectionToPresentationFromJson(json);

  Map<String, dynamic> toJson() => _$SectionToPresentationToJson(this);

  bool get isMandatory => mandatory == 1;

  bool get isSelectedByDefault => selectedByDefault == 1;

  bool get isPositionFixed => positionFixed == 1;

  int get defaultIndex => defaultPosition - 1;
}
