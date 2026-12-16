// Package imports:
import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'private_share_response.g.dart';

@JsonSerializable()
class PrivateShareResponse extends CommonValidationErrorResponse {
  @JsonKey(name: "data")
  PrivateShareData? privateShareData; // Made nullable

  PrivateShareResponse({
    this.privateShareData, // Nullable parameter
  });

  factory PrivateShareResponse.fromJson(Map<String, dynamic> json) =>
      _$PrivateShareResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PrivateShareResponseToJson(this);
}

@JsonSerializable()
class PrivateShareData {
  @JsonKey(name: "httpStatus")
  String httpStatus;
  @JsonKey(name: "message")
  String message;
  @JsonKey(name: "deviceId")
  String deviceId;
  @JsonKey(name: "tokenizedId")
  String tokenizedId;
  @JsonKey(name: "status")
  String status;

  PrivateShareData({
    required this.httpStatus,
    required this.message,
    required this.deviceId,
    required this.tokenizedId,
    required this.status,
  });

  factory PrivateShareData.fromJson(Map<String, dynamic> json) =>
      _$PrivateShareDataFromJson(json);

  Map<String, dynamic> toJson() => _$PrivateShareDataToJson(this);
}
