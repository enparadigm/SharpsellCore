import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/pdf.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/video.dart';

part 'mc_pdf_data.g.dart';

@JsonSerializable()
class McPdfData {
  final Pdf pdf;
  final bool isConfidential;
  final bool isScreenshotEnabled;
  final String contentSource;
  final String language;

  McPdfData({
    required this.pdf,
    required this.isConfidential,
    required this.isScreenshotEnabled,
    required this.contentSource,
    required this.language,
  });

  factory McPdfData.fromJson(Map<String, dynamic> json) =>
      _$McPdfDataFromJson(json);

  Map<String, dynamic> toJson() => _$McPdfDataToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory McPdfData.fromString(String mcPdfData) => McPdfData.fromJson(
        json.decode(mcPdfData) as Map<String, dynamic>,
      );
}
