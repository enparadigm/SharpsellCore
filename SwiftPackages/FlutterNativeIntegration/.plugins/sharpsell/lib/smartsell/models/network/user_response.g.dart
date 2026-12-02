// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserResponse _$GetUserResponseFromJson(Map<String, dynamic> json) =>
    GetUserResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: GetUserResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetUserResponseToJson(GetUserResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

GetUserResponseData _$GetUserResponseDataFromJson(Map<String, dynamic> json) =>
    GetUserResponseData(
      homeScreenLayout: NewHomeScreenLayout.fromJson(
          json['home_screen_layout_v2'] as Map<String, dynamic>),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      metaRules: (json['meta_rules'] as List<dynamic>)
          .map((e) => MetaRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      activePlugins: (json['active_plugins'] as List<dynamic>)
          .map((e) => e == null
              ? null
              : ActivePlugin.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetUserResponseDataToJson(
        GetUserResponseData instance) =>
    <String, dynamic>{
      'home_screen_layout_v2': instance.homeScreenLayout,
      'user': instance.user,
      'meta_rules': instance.metaRules,
      'active_plugins': instance.activePlugins,
    };
