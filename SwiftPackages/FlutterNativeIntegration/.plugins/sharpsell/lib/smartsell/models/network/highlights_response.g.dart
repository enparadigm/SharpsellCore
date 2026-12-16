// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'highlights_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HighlightsResponse _$HighlightsResponseFromJson(Map<String, dynamic> json) =>
    HighlightsResponse(
      message: json['message'] as String,
      data:
          HighlightResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HighlightsResponseToJson(HighlightsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

HighlightResponseData _$HighlightResponseDataFromJson(
        Map<String, dynamic> json) =>
    HighlightResponseData(
      highlights: (json['highlights'] as List<dynamic>?)
              ?.map((e) => Highlight.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      count: json['count'] as int,
    );

Map<String, dynamic> _$HighlightResponseDataToJson(
        HighlightResponseData instance) =>
    <String, dynamic>{
      'highlights': instance.highlights,
      'count': instance.count,
    };

Highlight _$HighlightFromJson(Map<String, dynamic> json) => Highlight(
      id: json['id'] as int,
      name: json['name'] as String,
      imageUrl: json['image_url'] as String,
      headline: json['headline'] as String,
      targetUrl: json['target_url'] as String,
      priority: json['priority'] as String,
      state: json['state'] as String,
      tags: json['tags'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      appLinkId: json['app_link_id'] as int?,
      appLink: json['app_link'] == null
          ? null
          : AppLinkResponse.fromJson(json['app_link'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HighlightToJson(Highlight instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image_url': instance.imageUrl,
      'headline': instance.headline,
      'target_url': instance.targetUrl,
      'priority': instance.priority,
      'state': instance.state,
      'tags': instance.tags,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
