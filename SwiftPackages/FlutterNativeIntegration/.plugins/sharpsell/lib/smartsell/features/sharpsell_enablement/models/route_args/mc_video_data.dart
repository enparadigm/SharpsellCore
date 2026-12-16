import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/video.dart';

part 'mc_video_data.g.dart';

@JsonSerializable()
class McVideoData {
  final Video video;
  final bool isConfidential;
  final bool isScreenshotEnabled;
  final String contentSource;
  final String language;

  McVideoData({
    required this.video,
    required this.isConfidential,
    required this.isScreenshotEnabled,
    required this.contentSource,
    required this.language,
  });

  factory McVideoData.fromJson(Map<String, dynamic> json) =>
      _$McVideoDataFromJson(json);

  Map<String, dynamic> toJson() => _$McVideoDataToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory McVideoData.fromString(String mcVideoData) => McVideoData.fromJson(
        json.decode(mcVideoData) as Map<String, dynamic>,
      );
}
