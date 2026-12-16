// Package imports:
import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';

part 'app_links_response.g.dart';

@JsonSerializable()
class AppLinksResponse {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  AppLinkData data;

  AppLinksResponse({
    required this.message,
    required this.data,
  });

  AppLinksResponse copyWith({
    String? message,
    required AppLinkData data,
  }) =>
      AppLinksResponse(
        message: message ?? this.message,
        data: data,
      );

  factory AppLinksResponse.fromJson(Map<String, dynamic> json) => _$AppLinksResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AppLinksResponseToJson(this);
}

@JsonSerializable()
class AppLinkData {
  @JsonKey(name: "app_links")
  List<AppLinkResponse> appLinks;
  @JsonKey(name: "count", defaultValue: 0)
  int? totalCount;

  AppLinkData({
    required this.appLinks,
    this.totalCount,
  });

  factory AppLinkData.fromJson(Map<String, dynamic> json) => _$AppLinkDataFromJson(json);

  Map<String, dynamic> toJson() => _$AppLinkDataToJson(this);
}
