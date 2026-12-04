// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_link_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppLinkResponse _$AppLinkResponseFromJson(Map<String, dynamic> json) =>
    AppLinkResponse(
      appLinkId: json['app_link_id'] as int,
      appLinkCode: json['app_link_code'] as String,
      name: json['name'] as String,
      displayName: json['display_name'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      updatedBy: json['updated_by'] as String?,
      createdBy: json['created_by'] as String?,
      nativeUrl: json['native_url'] as String,
      isNativeSameDomain: json['is_native_same_domain'] as bool,
      isNativeOpenInternal: json['is_native_open_internal'] as bool,
      isNativeShareEnabled: json['is_native_share_enabled'] as bool,
      isNativeShareProspectDataEnabled:
          json['is_native_share_prospect_data_enabled'] as bool,
      nativeShareText: json['native_share_text'] as String,
      isWebSameAsNative: json['is_web_same_as_native'] as bool,
      webUrl: json['web_url'] as String,
      isWebSameDomain: json['is_web_same_domain'] as bool,
      isWebOpenInternal: json['is_web_open_internal'] as bool,
      isAllowTopUrlRedirection: json['is_allow_top_url_redirection'] as bool,
      isWebShareEnabled: json['is_web_share_enabled'] as bool,
      isWebShareProspectDataEnabled:
          json['is_web_share_prospect_data_enabled'] as bool,
      webShareText: json['web_share_text'] as String,
    );

Map<String, dynamic> _$AppLinkResponseToJson(AppLinkResponse instance) {
  final val = <String, dynamic>{
    'app_link_id': instance.appLinkId,
    'app_link_code': instance.appLinkCode,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('display_name', instance.displayName);
  writeNotNull('updated_at', instance.updatedAt?.toIso8601String());
  writeNotNull('created_at', instance.createdAt?.toIso8601String());
  writeNotNull('updated_by', instance.updatedBy);
  writeNotNull('created_by', instance.createdBy);
  val['native_url'] = instance.nativeUrl;
  val['is_native_same_domain'] = instance.isNativeSameDomain;
  val['is_native_open_internal'] = instance.isNativeOpenInternal;
  val['is_native_share_enabled'] = instance.isNativeShareEnabled;
  val['is_native_share_prospect_data_enabled'] =
      instance.isNativeShareProspectDataEnabled;
  val['native_share_text'] = instance.nativeShareText;
  val['is_web_same_as_native'] = instance.isWebSameAsNative;
  val['web_url'] = instance.webUrl;
  val['is_web_same_domain'] = instance.isWebSameDomain;
  val['is_web_open_internal'] = instance.isWebOpenInternal;
  val['is_allow_top_url_redirection'] = instance.isAllowTopUrlRedirection;
  val['is_web_share_enabled'] = instance.isWebShareEnabled;
  val['is_web_share_prospect_data_enabled'] =
      instance.isWebShareProspectDataEnabled;
  val['web_share_text'] = instance.webShareText;
  val['name'] = instance.name;
  return val;
}
