// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Config _$ConfigFromJson(Map<String, dynamic> json) => Config(
      baseUrl: json['base_url'] as String,
      env: json['env'] as String? ?? '',
      sharpsellAPIKey: json['sharpsell_api_key'] as String? ?? '',
      userUniqueId: json['user_unique_id'] as String? ?? '',
      countryCode: json['country_code'] as String? ?? '',
      fcmToken: json['fcm_token'] as String? ?? '',
      posterUrl: json['poster_url'] as String? ?? '',
      addFirebase: json['add_firebase'] as bool? ?? true,
    );

Map<String, dynamic> _$ConfigToJson(Config instance) => <String, dynamic>{
      'env': instance.env,
      'base_url': instance.baseUrl,
      'sharpsell_api_key': instance.sharpsellAPIKey,
      'poster_url': instance.posterUrl,
      'user_unique_id': instance.userUniqueId,
      'country_code': instance.countryCode,
      'fcm_token': instance.fcmToken,
      'add_firebase': instance.addFirebase,
    };
