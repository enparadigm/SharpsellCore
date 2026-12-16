import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'specific_directory_content.g.dart';

@j.JsonSerializable()
class SpecificDirectoryContent implements Insertable<SpecificDirectoryContent> {
  final int id;
  @j.JsonKey(name: 'directory_id')
  final int directoryId;
  @j.JsonKey(name: 'content_id')
  final int contentId;
  @j.JsonKey(name: 'content_type_id')
  final int contentTypeId;
  final int sequence;

  SpecificDirectoryContent({
    required this.id,
    required this.directoryId,
    required this.contentId,
    required this.contentTypeId,
    required this.sequence,
  });

  factory SpecificDirectoryContent.fromJson(Map<String, dynamic> json) =>
      _$SpecificDirectoryContentFromJson(json);

  Map<String, dynamic> toJson() => _$SpecificDirectoryContentToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MappingSpecificUserDirectoryContentCompanion(
      id: Value(id),
      directoryId: Value(directoryId),
      contentId: Value(contentId),
      contentTypeId: Value(contentTypeId),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }
}
