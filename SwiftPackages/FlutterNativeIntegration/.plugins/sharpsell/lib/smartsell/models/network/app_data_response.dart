import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

part 'app_data_response.g.dart';

@JsonSerializable()
class AppDataResponse {
  final int code;

  // @JsonKey(name: "app_data")
  // final SharpsellAppData appData;
  @JsonKey(name: "content_version")
  final ContentVersion contentVersion;

  AppDataResponse({
    required this.code,
    required this.contentVersion,
  });

  factory AppDataResponse.fromJson(Map<String, dynamic> json) => _$AppDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AppDataResponseToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory AppDataResponse.fromString(String appDataResponse) => AppDataResponse.fromJson(json.decode(appDataResponse) as Map<String, dynamic>);
}

// @JsonSerializable()
// class SharpsellAppData {
//   @JsonKey(name: "killable")
//   final int killAble;
//   @JsonKey(name: "warnable")
//   final int warnAble;
//
//   SharpsellAppData({
//     required this.killAble,
//     required this.warnAble,
//   });
//
//   factory SharpsellAppData.fromJson(Map<String, dynamic> json) => _$SharpsellAppDataFromJson(json);
//
//   Map<String, dynamic> toJson() => _$SharpsellAppDataToJson(this);
//
//   bool get isWarnAble => warnAble == 1 && !Config.isSdk;
//
//   bool get isKillAble => killAble == 1 && !Config.isSdk;
// }

@JsonSerializable()
class ContentVersion {
  @JsonKey(name: "meta_content_version")
  final int metaContentVersion;

  ContentVersion({
    required this.metaContentVersion,
  });

  factory ContentVersion.fromJson(Map<String, dynamic> json) => _$ContentVersionFromJson(json);

  Map<String, dynamic> toJson() => _$ContentVersionToJson(this);
}
