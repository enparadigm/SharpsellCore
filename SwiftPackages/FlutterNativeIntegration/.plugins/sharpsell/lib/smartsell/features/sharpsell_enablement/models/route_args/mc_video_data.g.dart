// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mc_video_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

McVideoData _$McVideoDataFromJson(Map<String, dynamic> json) => McVideoData(
      video: Video.fromJson(json['video'] as Map<String, dynamic>),
      isConfidential: json['isConfidential'] as bool,
      isScreenshotEnabled: json['isScreenshotEnabled'] as bool,
      contentSource: json['contentSource'] as String,
      language: json['language'] as String,
    );

Map<String, dynamic> _$McVideoDataToJson(McVideoData instance) =>
    <String, dynamic>{
      'video': instance.video,
      'isConfidential': instance.isConfidential,
      'isScreenshotEnabled': instance.isScreenshotEnabled,
      'contentSource': instance.contentSource,
      'language': instance.language,
    };
