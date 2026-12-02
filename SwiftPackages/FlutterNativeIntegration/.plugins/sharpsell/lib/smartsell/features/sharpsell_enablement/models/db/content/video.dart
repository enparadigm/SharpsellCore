import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/util/get_youtube_thumbnail_url_command.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

part 'video.g.dart';

@j.JsonSerializable()
class Video implements Insertable<Video>, Content {
  final int id;
  final String name;
  @j.JsonKey(name: 'share_text')
  final String? shareText;
  final String? description;
  @j.JsonKey(name: 'reg_name')
  final String? regName;
  @j.JsonKey(name: 'reg_share_text')
  final String? regShareText;
  @j.JsonKey(name: 'reg_description')
  final String? regDescription;
  @j.JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  @j.JsonKey(name: 'thumbnail_md5_hash')
  final String thumbnailMd5Hash;
  @j.JsonKey(name: 'image_version')
  final int imageVersion;
  @j.JsonKey(name: 'video_url')
  final String videoUrl;
  @j.JsonKey(name: 'language_id')
  final int languageId;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  Video({
    required this.id,
    required this.name,
    this.shareText,
    this.description,
    this.regName,
    this.regShareText,
    this.regDescription,
    required this.thumbnailUrl,
    required this.thumbnailMd5Hash,
    required this.imageVersion,
    required this.videoUrl,
    required this.languageId,
    required this.createdAt,
    this.updatedAt,
  });

  factory Video.fromJson(Map<String, dynamic> json) => _$VideoFromJson(json);

  Map<String, dynamic> toJson() => _$VideoToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaVideosCompanion(
      id: Value(id),
      name: Value(name),
      shareText: Value(shareText),
      description: Value(description),
      regName: Value(regName),
      regShareText: Value(regShareText),
      regDescription: Value(regDescription),
      thumbnailUrl: Value(thumbnailUrl),
      thumbnailMd5Hash: Value(thumbnailMd5Hash),
      imageVersion: Value(imageVersion),
      videoUrl: Value(videoUrl),
      languageId: Value(languageId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }

  @override
  int getLanguageId() {
    return languageId;
  }

  @override
  String getName() {
    return name;
  }

  @override
  String getNameForLanguage(int appLanguageId) {
    if (languageId == appLanguageId) {
      final String? regName = this.regName;
      if (regName != null && regName.isNotEmpty) {
        return regName;
      }
    }
    return name;
  }

  @override
  String getThumbnailUrl() {
    if (isS3Video()) {
      return thumbnailUrl ?? "";
    } else {
      return GetYoutubeThumbnailUrlCommand().run(videoUrl);
    }
  }

  bool isS3Video(){
    if (videoUrl.contains('.mp4') || videoUrl.contains('m3u8')) {
      return true;
    }
    return false;
  }

  @override
  ContentType getType() {
    return ContentType.video;
  }

  @override
  String getFileDownloadUrl() {
    return getThumbnailUrl();
  }
}
