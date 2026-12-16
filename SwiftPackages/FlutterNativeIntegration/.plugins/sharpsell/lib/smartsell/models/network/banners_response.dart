import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
part 'banners_response.g.dart';

@JsonSerializable()
class BannersResponse {
  final String message;
  final BannerResponseData data;

  BannersResponse({required this.message, required this.data});

  factory BannersResponse.fromJson(Map<String, dynamic> json) =>
      _$BannersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BannersResponseToJson(this);
}

@JsonSerializable()
class BannerResponseData {
  @JsonKey(name: "banners", defaultValue: [])
  final List<HomeBanner> banners;
  final int count;

  BannerResponseData({required this.banners, required this.count});

  factory BannerResponseData.fromJson(Map<String, dynamic> json) =>
      _$BannerResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$BannerResponseDataToJson(this);
}

@JsonSerializable()
class HomeBanner {
  final int id;
  final String name;
  final String layout;
  @JsonKey(name: "design_mode")
  final String designMode;
  @JsonKey(name: "image_url")
  final String imageUrl;
  @JsonKey(name: "cta_text")
  final String ctaText;
  final String headline;
  final String description;
  @JsonKey(name: "target_url")
  final String targetUrl;
  final String priority;
  final String tags;
  final String state;
  @JsonKey(name: "created_at")
  final String createdAt;
  @JsonKey(name: "updated_at")
  final String updatedAt;
  @JsonKey(name: "app_link_id")
  int? appLinkId;
  @JsonKey(name: "app_link")
  AppLinkResponse? appLink;

  HomeBanner({
    required this.id,
    required this.name,
    required this.layout,
    required this.designMode,
    required this.imageUrl,
    required this.ctaText,
    required this.headline,
    required this.description,
    required this.targetUrl,
    required this.priority,
    required this.tags,
    required this.state,
    required this.createdAt,
    required this.updatedAt,
    this.appLink,
    this.appLinkId,
  });

  factory HomeBanner.fromJson(Map<String, dynamic> json) =>
      _$HomeBannerFromJson(json);

  Map<String, dynamic> toJson() => _$HomeBannerToJson(this);
}
