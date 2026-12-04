import 'package:json_annotation/json_annotation.dart';

part 'app_link_response.g.dart';

@JsonSerializable()
class AppLinkResponse {
  @JsonKey(name: "app_link_id")
  final int appLinkId;
  @JsonKey(name: "app_link_code")
  final String appLinkCode;
  @JsonKey(name: "display_name")
  final String? displayName;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_by")
  final String? updatedBy;
  @JsonKey(name: "created_by")
  final String? createdBy;
  @JsonKey(name: "native_url")
  final String nativeUrl;
  @JsonKey(name: "is_native_same_domain")
  final bool isNativeSameDomain;
  @JsonKey(name: "is_native_open_internal")
  final bool isNativeOpenInternal;
  @JsonKey(name: "is_native_share_enabled")
  final bool isNativeShareEnabled;
  @JsonKey(name: "is_native_share_prospect_data_enabled")
  final bool isNativeShareProspectDataEnabled;
  @JsonKey(name: "native_share_text")
  final String nativeShareText;
  @JsonKey(name: "is_web_same_as_native")
  final bool isWebSameAsNative;
  @JsonKey(name: "web_url")
  final String webUrl;
  @JsonKey(name: "is_web_same_domain")
  final bool isWebSameDomain;
  @JsonKey(name: "is_web_open_internal")
  final bool isWebOpenInternal;
  @JsonKey(name: "is_allow_top_url_redirection")
  final bool isAllowTopUrlRedirection;
  @JsonKey(name: "is_web_share_enabled")
  final bool isWebShareEnabled;
  @JsonKey(name: "is_web_share_prospect_data_enabled")
  final bool isWebShareProspectDataEnabled;
  @JsonKey(name: "web_share_text")
  final String webShareText;
  final String name;

  AppLinkResponse({
    required this.appLinkId,
    required this.appLinkCode,
    required this.name,
    this.displayName,
    required this.createdAt,
    this.updatedAt,
    this.updatedBy,
    required this.createdBy,
    required this.nativeUrl,
    required this.isNativeSameDomain,
    required this.isNativeOpenInternal,
    required this.isNativeShareEnabled,
    required this.isNativeShareProspectDataEnabled,
    required this.nativeShareText,
    required this.isWebSameAsNative,
    required this.webUrl,
    required this.isWebSameDomain,
    required this.isWebOpenInternal,
    required this.isAllowTopUrlRedirection,
    required this.isWebShareEnabled,
    required this.isWebShareProspectDataEnabled,
    required this.webShareText,
  });

  factory AppLinkResponse.fromJson(Map<String, dynamic> json) => _$AppLinkResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AppLinkResponseToJson(this);
}
