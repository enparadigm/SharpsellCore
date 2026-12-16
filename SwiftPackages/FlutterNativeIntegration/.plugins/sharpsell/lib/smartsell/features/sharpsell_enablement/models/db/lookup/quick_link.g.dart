// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuickLink _$QuickLinkFromJson(Map<String, dynamic> json) => QuickLink(
      title: json['title'] as String,
      message: json['message'] as String,
      actionText: json['action'] as String,
      url: json['url'] as String,
      quickLinkId: json['quick_link_id'] as int,
      sequence: json['sequence'] as int,
    );

Map<String, dynamic> _$QuickLinkToJson(QuickLink instance) => <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'action': instance.actionText,
      'url': instance.url,
      'quick_link_id': instance.quickLinkId,
      'sequence': instance.sequence,
    };
