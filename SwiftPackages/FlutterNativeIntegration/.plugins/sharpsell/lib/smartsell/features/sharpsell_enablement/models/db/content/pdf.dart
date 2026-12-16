import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

part 'pdf.g.dart';

@j.JsonSerializable()
class Pdf implements Insertable<Pdf>, Content{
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
  final String thumbnailUrl;
  @j.JsonKey(name: 'thumbnail_md5_hash')
  final String thumbnailMd5Hash;
  @j.JsonKey(name: 'image_version')
  final int imageVersion;
  @j.JsonKey(name: 'pdf_url')
  final String pdfUrl;
  @j.JsonKey(name: 'pdf_md5_hash')
  final String pdfMd5Hash;
  @j.JsonKey(name: 'pdf_version')
  final int pdfVersion;
  @j.JsonKey(name: 'language_id')
  final int languageId;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  Pdf({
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
    required this.pdfUrl,
    required this.pdfMd5Hash,
    required this.pdfVersion,
    required this.languageId,
    required this.createdAt,
    this.updatedAt,
  });

  factory Pdf.fromJson(Map<String, dynamic> json) => _$PdfFromJson(json);

  Map<String, dynamic> toJson() => _$PdfToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaPdfsCompanion(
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
      pdfUrl: Value(pdfUrl),
      pdfMd5Hash: Value(pdfMd5Hash),
      pdfVersion: Value(pdfVersion),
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
    return "$thumbnailUrl?version=$imageVersion";
  }

  @override
  ContentType getType() {
    return ContentType.pdf;
  }

  @override
  String getFileDownloadUrl() {
    return "$pdfUrl?version=$pdfVersion";
  }
}
