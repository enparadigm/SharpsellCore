// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_bullet_collateral.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBulletCollateral _$ProductBulletCollateralFromJson(
        Map<String, dynamic> json) =>
    ProductBulletCollateral(
      id: json['id'] as int,
      sectionId: json['section_id'] as int,
      isVideo: json['is_video'] as int,
      isBullet: json['is_bullet'] as int,
      isOnePager: json['is_onepager'] as int,
      isBrochure: json['is_brochure'] as int,
      bulletListHeader: json['bulletlist_header'] as String?,
      bulletListPoints: json['bulletlist_points'] as String?,
      bulletListDisclaimer: json['bulletlist_disclaimer'] as String?,
      videoName: json['video_name'] as String?,
      videoDescription: json['video_description'] as String?,
      videoButtonName: json['video_button_name'] as String?,
      videoUrl: json['video_url'] as String?,
      videoThumbnailUrl: json['video_thumbnail_url'] as String?,
      onePagerButtonName: json['onepager_button_name'] as String?,
      onePagerHeader: json['onepager_header'] as String?,
      onePagerUrl: json['onepager_url'] as String?,
      brochureButtonName: json['brochure_button_name'] as String?,
      brochureLink: json['brochure_link'] as String?,
      isSharingBulletList: json['is_sharing_bulletlist'] as int,
      isSharingOnePager: json['is_sharing_onepager'] as int,
      isSharingVideo: json['is_sharing_video'] as int,
      isSharingBrochure: json['is_sharing_brochure'] as int,
      shareBulletlistText: json['share_bulletlist_text'] as String?,
      isRelatedCollateral: json['is_related_collateral'] as int?,
      relatedCollateralText: json['related_collateral_text'] as String?,
      shareBrochureText: json['share_brochure_text'] as String?,
      shareOnepagerText: json['share_onepager_text'] as String?,
      shareVideoText: json['share_video_text'] as String?,
    );

Map<String, dynamic> _$ProductBulletCollateralToJson(
        ProductBulletCollateral instance) =>
    <String, dynamic>{
      'id': instance.id,
      'section_id': instance.sectionId,
      'is_video': instance.isVideo,
      'is_bullet': instance.isBullet,
      'is_onepager': instance.isOnePager,
      'is_brochure': instance.isBrochure,
      'bulletlist_header': instance.bulletListHeader,
      'bulletlist_points': instance.bulletListPoints,
      'bulletlist_disclaimer': instance.bulletListDisclaimer,
      'video_name': instance.videoName,
      'video_description': instance.videoDescription,
      'video_button_name': instance.videoButtonName,
      'video_url': instance.videoUrl,
      'video_thumbnail_url': instance.videoThumbnailUrl,
      'onepager_button_name': instance.onePagerButtonName,
      'onepager_header': instance.onePagerHeader,
      'onepager_url': instance.onePagerUrl,
      'brochure_button_name': instance.brochureButtonName,
      'brochure_link': instance.brochureLink,
      'is_sharing_bulletlist': instance.isSharingBulletList,
      'is_sharing_onepager': instance.isSharingOnePager,
      'is_sharing_video': instance.isSharingVideo,
      'is_sharing_brochure': instance.isSharingBrochure,
      'share_bulletlist_text': instance.shareBulletlistText,
      'share_onepager_text': instance.shareOnepagerText,
      'share_video_text': instance.shareVideoText,
      'share_brochure_text': instance.shareBrochureText,
      'is_related_collateral': instance.isRelatedCollateral,
      'related_collateral_text': instance.relatedCollateralText,
    };
