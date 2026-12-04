// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_faq.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductFAQ _$ProductFAQFromJson(Map<String, dynamic> json) => ProductFAQ(
      id: json['id'] as int,
      sequence: json['sequence'] as int,
      sectionId: json['section_id'] as int,
      question: json['question'] as String,
      answer: json['answer'] as String?,
      videoName: json['video_name'] as String?,
      videoDescription: json['video_description'] as String?,
      videoUrl: json['video_url'] as String?,
      videoThumbnailUrl: json['video_thumbnail_url'] as String?,
      shareText: json['share_text'] as String?,
      isShare: json['is_share'] as int? ?? 0,
    );

Map<String, dynamic> _$ProductFAQToJson(ProductFAQ instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'section_id': instance.sectionId,
      'answer': instance.answer,
      'sequence': instance.sequence,
      'video_name': instance.videoName,
      'video_description': instance.videoDescription,
      'video_url': instance.videoUrl,
      'video_thumbnail_url': instance.videoThumbnailUrl,
      'share_text': instance.shareText,
      'is_share': instance.isShare,
    };
