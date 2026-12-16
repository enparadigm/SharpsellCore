// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeBanner _$HomeBannerFromJson(Map<String, dynamic> json) => HomeBanner(
      itemId: json['item_id'] as int,
      itemType: json['item_type'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      carouselType: json['carosel_type'] as String,
      actionTarget: json['action_target'] as String,
      actionText: json['action_text'] as String,
      extraData: json['extra_data'] as int,
      imageUrl: json['image_url'] as String,
    );

Map<String, dynamic> _$HomeBannerToJson(HomeBanner instance) =>
    <String, dynamic>{
      'item_id': instance.itemId,
      'item_type': instance.itemType,
      'title': instance.title,
      'description': instance.description,
      'carosel_type': instance.carouselType,
      'action_target': instance.actionTarget,
      'action_text': instance.actionText,
      'extra_data': instance.extraData,
      'image_url': instance.imageUrl,
    };
