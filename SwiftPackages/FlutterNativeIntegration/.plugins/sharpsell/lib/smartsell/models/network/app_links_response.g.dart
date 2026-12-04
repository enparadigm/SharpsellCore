// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_links_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppLinksResponse _$AppLinksResponseFromJson(Map<String, dynamic> json) => AppLinksResponse(
      message: json['message'] as String?,
      data: AppLinkData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AppLinksResponseToJson(AppLinksResponse instance) => <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

AppLinkData _$AppLinkDataFromJson(Map<String, dynamic> json) => AppLinkData(
      appLinks:
          (json['app_links'] as List<dynamic>).map((e) => AppLinkResponse.fromJson(e as Map<String, dynamic>)).toList(),
      totalCount: json['count'] as int? ?? 0,
    );

Map<String, dynamic> _$AppLinkDataToJson(AppLinkData instance) => <String, dynamic>{
      'app_links': instance.appLinks,
      'count': instance.totalCount,
    };
