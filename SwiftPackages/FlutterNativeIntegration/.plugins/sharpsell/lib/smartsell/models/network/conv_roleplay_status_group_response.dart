// Package imports:
import 'package:json_annotation/json_annotation.dart';

import 'common_validation_error_response.dart';

// Project imports:
part 'conv_roleplay_status_group_response.g.dart';

@JsonSerializable()
class ConvRoleplayStatusGroupResponse extends CommonValidationErrorResponse{
  ConvRoleplayStatusGroupResponse({
    required this.data,
  });

  @JsonKey(name: "data")
  ConvRoleplayStatusGroupData data;

  ConvRoleplayStatusGroupResponse copyWith({
    bool? success,
    String? message,
    ConvRoleplayStatusGroupData? data,
  }) =>
      ConvRoleplayStatusGroupResponse(
        data: data ?? this.data,
      );

  factory ConvRoleplayStatusGroupResponse.fromJson(Map<String, dynamic> json) =>
      _$ConvRoleplayStatusGroupResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ConvRoleplayStatusGroupResponseToJson(this);
}

@JsonSerializable()
class ConvRoleplayStatusGroupData {
  ConvRoleplayStatusGroupData({
    required this.roleplayStatus,
  });

  @JsonKey(name: "roleplay_status")
  List<RoleplayStatusData> roleplayStatus;

  ConvRoleplayStatusGroupData copyWith({
    List<RoleplayStatusData>? roleplayStatus,
  }) =>
      ConvRoleplayStatusGroupData(
        roleplayStatus: roleplayStatus ?? this.roleplayStatus,
      );

  factory ConvRoleplayStatusGroupData.fromJson(Map<String, dynamic> json) =>
      _$ConvRoleplayStatusGroupDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConvRoleplayStatusGroupDataToJson(this);
}

@JsonSerializable()
class RoleplayStatusData {
  RoleplayStatusData({
    required this.identifierKey,
    required this.identifierValue,
    this.isBulkNudgeEnabled,
  });

  @JsonKey(name: "identifier_key")
  String identifierKey;
  @JsonKey(name: "identifier_value")
  String identifierValue;
  @JsonKey(name: "is_bulk_nudge_enabled")
  bool? isBulkNudgeEnabled;

  RoleplayStatusData copyWith({
    String? identifierKey,
    String? identifierValue,
    bool? isBulkNudgeEnabled,
  }) =>
      RoleplayStatusData(
        identifierKey: identifierKey ?? this.identifierKey,
        identifierValue: identifierValue ?? this.identifierValue,
        isBulkNudgeEnabled: isBulkNudgeEnabled ?? this.isBulkNudgeEnabled,
      );

  factory RoleplayStatusData.fromJson(Map<String, dynamic> json) =>
      _$RoleplayStatusDataFromJson(json);

  Map<String, dynamic> toJson() => _$RoleplayStatusDataToJson(this);
}
