import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'refresh_response.g.dart';

@JsonSerializable()
class RefreshApiResponse {
  RefreshApiResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  bool success;
  String message;
  @JsonKey(name: "data")
  RefreshResponseData data;

  RefreshApiResponse copyWith({
    bool? success,
    String? message,
    RefreshResponseData? data,
  }) =>
      RefreshApiResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory RefreshApiResponse.fromJson(Map<String, dynamic> json) => _$RefreshApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshApiResponseToJson(this);
}

@JsonSerializable()
class RefreshResponseData {
  RefreshResponseData({
    required this.accessToken,
    required this.refreshToken,
    required this.clientMeta,
  });

  @JsonKey(name: "access_token")
  String accessToken;
  @JsonKey(name: "refresh_token")
  String refreshToken;
  @JsonKey(name: "client_metadata")
  Map<String, dynamic>? clientMeta;

  RefreshResponseData copyWith({
    String? accessToken,
    String? refreshToken,
    Map<String, dynamic>? clientMeta,
  }) =>
      RefreshResponseData(
        accessToken: accessToken ?? this.accessToken,
        refreshToken: refreshToken ?? this.refreshToken,
        clientMeta: clientMeta ?? this.clientMeta,
      );

  factory RefreshResponseData.fromJson(Map<String, dynamic> json) => _$RefreshResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshResponseDataToJson(this);
}
