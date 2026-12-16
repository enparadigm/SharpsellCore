import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'directory_language.g.dart';

@j.JsonSerializable()
class DirectoryLanguage implements Insertable<DirectoryLanguage> {
  @j.JsonKey(name: 'directory_id')
  final int directoryId;
  @j.JsonKey(name: 'language_id')
  final int languageId;
  final String name;
  final String? description;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  DirectoryLanguage({
    required this.directoryId,
    required this.languageId,
    required this.name,
    this.description,
    required this.createdAt,
    this.updatedAt,
  });

  factory DirectoryLanguage.fromJson(Map<String, dynamic> json) =>
      _$DirectoryLanguageFromJson(json);

  Map<String, dynamic> toJson() => _$DirectoryLanguageToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaDirectoriesLanguageCompanion(
      directoryId: Value(directoryId),
      languageId: Value(languageId),
      name: Value(name),
      description: Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }
}
