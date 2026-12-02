// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefreshApiResponse _$RefreshApiResponseFromJson(Map<String, dynamic> json) =>
    RefreshApiResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: RefreshResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RefreshApiResponseToJson(RefreshApiResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

RefreshResponseData _$RefreshResponseDataFromJson(Map<String, dynamic> json) =>
    RefreshResponseData(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      clientMeta: json['client_metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$RefreshResponseDataToJson(RefreshResponseData instance) {
  final val = <String, dynamic>{
    'access_token': instance.accessToken,
    'refresh_token': instance.refreshToken,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('client_metadata', instance.clientMeta);
  return val;
}
