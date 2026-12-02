import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'directory.g.dart';

@j.JsonSerializable()
class Directory implements Insertable<Directory> {
  final int id;
  final String name;
  final String? description;
  @j.JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;
  @j.JsonKey(name: 'thumbnail_md5_hash')
  final String thumbnailMd5Hash;
  @j.JsonKey(name: 'image_version')
  final int imageVersion;
  @j.JsonKey(name: 'display_type_id')
  final int displayTypeId;
  final int confidential;
  final int screenshot;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  Directory({
    required this.id,
    required this.name,
    this.description,
    required this.thumbnailUrl,
    required this.thumbnailMd5Hash,
    required this.imageVersion,
    required this.displayTypeId,
    required this.confidential,
    required this.screenshot,
    required this.createdAt,
    this.updatedAt,
  });

  factory Directory.fromJson(Map<String, dynamic> json) =>
      _$DirectoryFromJson(json);

  Map<String, dynamic> toJson() => _$DirectoryToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaDirectoriesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      thumbnailUrl: Value(thumbnailUrl),
      thumbnailMd5Hash: Value(thumbnailMd5Hash),
      imageVersion: Value(imageVersion),
      displayTypeId: Value(displayTypeId),
      confidential: Value(confidential),
      screenshot: Value(screenshot),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }

  bool get isConfidential => confidential == 1;

  bool get isScreenshotEnabled => screenshot == 1;
}
