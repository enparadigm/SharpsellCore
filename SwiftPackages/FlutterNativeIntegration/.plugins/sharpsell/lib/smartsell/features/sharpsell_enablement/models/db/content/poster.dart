import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'poster.g.dart';

@j.JsonSerializable()
class Poster implements Insertable<Poster> {
  final int id;
  final String name;
  @j.JsonKey(name: 'share_text')
  final String? shareText;
  final String description;
  @j.JsonKey(name: 'reg_name')
  final String? regName;
  @j.JsonKey(name: 'reg_share_text')
  final String? regShareText;
  @j.JsonKey(name: 'reg_description')
  final String? regDescription;
  @j.JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;
  @j.JsonKey(name: 'image_url')
  final String imageUrl;
  @j.JsonKey(name: 'image_md5_hash')
  final String imageMd5Hash;
  @j.JsonKey(name: 'image_version')
  final int imageVersion;
  @j.JsonKey(name: 'language_id')
  final int languageId;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;
  final String? version;
  @j.JsonKey(name: 'json_v2')
  final Map<String, dynamic>? posterMeta;

  Poster({
    required this.id,
    required this.name,
    required this.shareText,
    required this.description,
    this.regName,
    this.regShareText,
    this.regDescription,
    required this.thumbnailUrl,
    required this.imageUrl,
    required this.imageMd5Hash,
    required this.imageVersion,
    required this.languageId,
    required this.createdAt,
    this.updatedAt,
    required this.version,
    required this.posterMeta,
  });

  factory Poster.fromJson(Map<String, dynamic> json) => _$PosterFromJson(json);

  Map<String, dynamic> toJson() => _$PosterToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaPostersCompanion(
      id: Value(id),
      name: Value(name),
      shareText: Value(shareText),
      description: Value(description),
      regName: Value(regName),
      regShareText: Value(regShareText),
      regDescription: Value(regDescription),
      thumbnailUrl: Value(thumbnailUrl),
      imageUrl: Value(imageUrl),
      imageMd5Hash: Value(imageMd5Hash),
      imageVersion: Value(imageVersion),
      languageId: Value(languageId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      version: Value(version ?? ""),
      posterMeta: Value(json.encode(posterMeta)),
    ).toColumns(nullToAbsent);
  }
}
