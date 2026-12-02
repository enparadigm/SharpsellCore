// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mc_pdf_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

McPdfData _$McPdfDataFromJson(Map<String, dynamic> json) => McPdfData(
      pdf: Pdf.fromJson(json['pdf'] as Map<String, dynamic>),
      isConfidential: json['isConfidential'] as bool,
      isScreenshotEnabled: json['isScreenshotEnabled'] as bool,
      contentSource: json['contentSource'] as String,
      language: json['language'] as String,
    );

Map<String, dynamic> _$McPdfDataToJson(McPdfData instance) => <String, dynamic>{
      'pdf': instance.pdf.toJson(),
      'isConfidential': instance.isConfidential,
      'isScreenshotEnabled': instance.isScreenshotEnabled,
      'contentSource': instance.contentSource,
      'language': instance.language,
    };
