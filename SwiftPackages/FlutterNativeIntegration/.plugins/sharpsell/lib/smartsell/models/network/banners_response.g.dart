// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banners_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BannersResponse _$BannersResponseFromJson(Map<String, dynamic> json) =>
    BannersResponse(
      message: json['message'] as String,
      data: BannerResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BannersResponseToJson(BannersResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data.toJson(),
    };

BannerResponseData _$BannerResponseDataFromJson(Map<String, dynamic> json) =>
    BannerResponseData(
      banners: (json['banners'] as List<dynamic>?)
              ?.map((e) => HomeBanner.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      count: json['count'] as int,
    );

Map<String, dynamic> _$BannerResponseDataToJson(BannerResponseData instance) =>
    <String, dynamic>{
      'banners': instance.banners.map((e) => e.toJson()).toList(),
      'count': instance.count,
    };

HomeBanner _$HomeBannerFromJson(Map<String, dynamic> json) => HomeBanner(
      id: json['id'] as int,
      name: json['name'] as String,
      layout: json['layout'] as String,
      designMode: json['design_mode'] as String,
      imageUrl: json['image_url'] as String,
      ctaText: json['cta_text'] as String,
      headline: json['headline'] as String,
      description: json['description'] as String,
      targetUrl: json['target_url'] as String,
      priority: json['priority'] as String,
      tags: json['tags'] as String,
      state: json['state'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      appLink: json['app_link'] == null
          ? null
          : AppLinkResponse.fromJson(json['app_link'] as Map<String, dynamic>),
      appLinkId: json['app_link_id'] as int?,
    );

Map<String, dynamic> _$HomeBannerToJson(HomeBanner instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
    'layout': instance.layout,
    'design_mode': instance.designMode,
    'image_url': instance.imageUrl,
    'cta_text': instance.ctaText,
    'headline': instance.headline,
    'description': instance.description,
    'target_url': instance.targetUrl,
    'priority': instance.priority,
    'tags': instance.tags,
    'state': instance.state,
    'created_at': instance.createdAt,
    'updated_at': instance.updatedAt,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('app_link_id', instance.appLinkId);
  writeNotNull('app_link', instance.appLink?.toJson());
  return val;
}
