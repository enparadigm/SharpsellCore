import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'language.g.dart';

@j.JsonSerializable()
class Language implements Insertable<Language> {
  final int id;
  final String language;
  @j.JsonKey(name: 'reg_language')
  final String? regLanguage;
  @j.JsonKey(name: 'short_language')
  final String shortLanguage;
  final int sequence;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  Language({
    required this.id,
    required this.language,
    this.regLanguage,
    required this.shortLanguage,
    required this.sequence,
    required this.createdAt,
    this.updatedAt,
  });

  factory Language.fromJson(Map<String, dynamic> json) =>
      _$LanguageFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaLanguagesCompanion(
      id: Value(id),
      language: Value(language),
      regLanguage: Value(regLanguage),
      shortLanguage: Value(shortLanguage),
      sequence: Value(sequence),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }
}
