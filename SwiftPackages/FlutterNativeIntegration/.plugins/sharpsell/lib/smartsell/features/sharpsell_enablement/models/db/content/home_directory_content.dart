import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'home_directory_content.g.dart';

@j.JsonSerializable()
class HomeDirectoryContent implements Insertable<HomeDirectoryContent> {
  final int id;
  @j.JsonKey(name: 'content_id')
  final int contentId;
  @j.JsonKey(name: 'content_type_id')
  final int contentTypeId;
  final int sequence;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  HomeDirectoryContent({
    required this.id,
    required this.contentId,
    required this.contentTypeId,
    required this.sequence,
    required this.createdAt,
    this.updatedAt,
  });

  factory HomeDirectoryContent.fromJson(Map<String, dynamic> json) =>
      _$HomeDirectoryContentFromJson(json);

  Map<String, dynamic> toJson() => _$HomeDirectoryContentToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MappingUserHomeDirectoryContentCompanion(
      id: Value(id),
      contentId: Value(contentId),
      contentTypeId: Value(contentTypeId),
      sequence: Value(sequence),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }
}
