import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

part 'user_response.g.dart';

@JsonSerializable()
class GetUserResponse {
  GetUserResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  bool success;
  String message;
  @JsonKey(name: "data")
  GetUserResponseData data;

  GetUserResponse copyWith({
    bool? success,
    String? message,
    GetUserResponseData? data,
  }) =>
      GetUserResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetUserResponse.fromJson(Map<String, dynamic> json) =>
      _$GetUserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserResponseToJson(this);
}

///This is response data of /v1/user api
@JsonSerializable()
class GetUserResponseData {
  GetUserResponseData({
    required this.homeScreenLayout,
    required this.user,
    required this.metaRules,
    required this.activePlugins,
  });

  @JsonKey(name: "home_screen_layout_v2")
  NewHomeScreenLayout homeScreenLayout;
  User user;
  @JsonKey(name: "meta_rules")
  List<MetaRule> metaRules;
  @JsonKey(name: "active_plugins")
  List<ActivePlugin?> activePlugins;

  GetUserResponseData copyWith({
    NewHomeScreenLayout? homeScreenLayout,
    User? user,
    List<MetaRule>? metaRules,
    List<ActivePlugin?>? activePlugins,
  }) =>
      GetUserResponseData(
        homeScreenLayout: homeScreenLayout ?? this.homeScreenLayout,
        user: user ?? this.user,
        metaRules: metaRules ?? this.metaRules,
        activePlugins: activePlugins ?? this.activePlugins,
      );

  factory GetUserResponseData.fromJson(Map<String, dynamic> json) =>
      _$GetUserResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserResponseDataToJson(this);
}
