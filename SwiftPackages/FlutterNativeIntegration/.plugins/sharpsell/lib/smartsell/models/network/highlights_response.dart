import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
part 'highlights_response.g.dart';

@JsonSerializable()
class HighlightsResponse {
  final String message;
  final HighlightResponseData data;

  HighlightsResponse({required this.message, required this.data});

  factory HighlightsResponse.fromJson(Map<String, dynamic> json) =>
      _$HighlightsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HighlightsResponseToJson(this);
}

@JsonSerializable()
class HighlightResponseData {
  @JsonKey(name: "highlights", defaultValue: [])
  final List<Highlight> highlights;
  final int count;

  HighlightResponseData({required this.highlights, required this.count});

  factory HighlightResponseData.fromJson(Map<String, dynamic> json) =>
      _$HighlightResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$HighlightResponseDataToJson(this);
}

@JsonSerializable()
class Highlight {
  final int id;
  final String name;
  @JsonKey(name: "image_url")
  final String imageUrl;
  final String headline;
  @JsonKey(name: "target_url")
  final String targetUrl;
  final String priority;
  final String state;
  final String tags;
  @JsonKey(name: "created_at")
  final String createdAt;
  @JsonKey(name: "updated_at")
  final String updatedAt;
  @JsonKey(name: "app_link_id")
  int? appLinkId;
  @JsonKey(name: "app_link")
  AppLinkResponse? appLink;

  Highlight({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.headline,
    required this.targetUrl,
    required this.priority,
    required this.state,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
    this.appLinkId,
    this.appLink,
  });

  factory Highlight.fromJson(Map<String, dynamic> json) =>
      _$HighlightFromJson(json);

  Map<String, dynamic> toJson() => _$HighlightToJson(this);
}
