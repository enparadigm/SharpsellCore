// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conv_roleplay_status_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConvRoleplayStatusGroupResponse _$ConvRoleplayStatusGroupResponseFromJson(
        Map<String, dynamic> json) =>
    ConvRoleplayStatusGroupResponse(
      data: ConvRoleplayStatusGroupData.fromJson(
          json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ConvRoleplayStatusGroupResponseToJson(
        ConvRoleplayStatusGroupResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

ConvRoleplayStatusGroupData _$ConvRoleplayStatusGroupDataFromJson(
        Map<String, dynamic> json) =>
    ConvRoleplayStatusGroupData(
      roleplayStatus: (json['roleplay_status'] as List<dynamic>)
          .map((e) => RoleplayStatusData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConvRoleplayStatusGroupDataToJson(
        ConvRoleplayStatusGroupData instance) =>
    <String, dynamic>{
      'roleplay_status': instance.roleplayStatus,
    };

RoleplayStatusData _$RoleplayStatusDataFromJson(Map<String, dynamic> json) =>
    RoleplayStatusData(
      identifierKey: json['identifier_key'] as String,
      identifierValue: json['identifier_value'] as String,
      isBulkNudgeEnabled: json['is_bulk_nudge_enabled'] as bool?,
    );

Map<String, dynamic> _$RoleplayStatusDataToJson(RoleplayStatusData instance) =>
    <String, dynamic>{
      'identifier_key': instance.identifierKey,
      'identifier_value': instance.identifierValue,
      'is_bulk_nudge_enabled': instance.isBulkNudgeEnabled,
    };
