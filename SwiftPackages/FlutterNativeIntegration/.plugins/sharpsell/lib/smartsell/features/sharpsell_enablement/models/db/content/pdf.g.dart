// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pdf.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pdf _$PdfFromJson(Map<String, dynamic> json) => Pdf(
      id: json['id'] as int,
      name: json['name'] as String,
      shareText: json['share_text'] as String?,
      description: json['description'] as String?,
      regName: json['reg_name'] as String?,
      regShareText: json['reg_share_text'] as String?,
      regDescription: json['reg_description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String,
      thumbnailMd5Hash: json['thumbnail_md5_hash'] as String,
      imageVersion: json['image_version'] as int,
      pdfUrl: json['pdf_url'] as String,
      pdfMd5Hash: json['pdf_md5_hash'] as String,
      pdfVersion: json['pdf_version'] as int,
      languageId: json['language_id'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PdfToJson(Pdf instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'share_text': instance.shareText,
      'description': instance.description,
      'reg_name': instance.regName,
      'reg_share_text': instance.regShareText,
      'reg_description': instance.regDescription,
      'thumbnail_url': instance.thumbnailUrl,
      'thumbnail_md5_hash': instance.thumbnailMd5Hash,
      'image_version': instance.imageVersion,
      'pdf_url': instance.pdfUrl,
      'pdf_md5_hash': instance.pdfMd5Hash,
      'pdf_version': instance.pdfVersion,
      'language_id': instance.languageId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
