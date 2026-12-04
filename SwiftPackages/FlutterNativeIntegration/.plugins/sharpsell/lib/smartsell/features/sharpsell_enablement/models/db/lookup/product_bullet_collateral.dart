import 'dart:collection';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/util/get_youtube_thumbnail_url_command.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_bullet_collateral.g.dart';

@j.JsonSerializable()
class ProductBulletCollateral implements Insertable<ProductBulletCollateral> {
  final int id;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  @j.JsonKey(name: 'is_video')
  final int isVideo;
  @j.JsonKey(name: 'is_bullet')
  final int isBullet;
  @j.JsonKey(name: 'is_onepager')
  final int isOnePager;
  @j.JsonKey(name: 'is_brochure')
  final int isBrochure;
  @j.JsonKey(name: 'bulletlist_header')
  final String? bulletListHeader;
  @j.JsonKey(name: 'bulletlist_points')
  final String? bulletListPoints;
  @j.JsonKey(name: 'bulletlist_disclaimer')
  final String? bulletListDisclaimer;
  @j.JsonKey(name: 'video_name')
  final String? videoName;
  @j.JsonKey(name: 'video_description')
  final String? videoDescription;
  @j.JsonKey(name: 'video_button_name')
  final String? videoButtonName;
  @j.JsonKey(name: 'video_url')
  final String? videoUrl;
  @j.JsonKey(name: 'video_thumbnail_url')
  final String? videoThumbnailUrl;
  @j.JsonKey(name: 'onepager_button_name')
  final String? onePagerButtonName;
  @j.JsonKey(name: 'onepager_header')
  final String? onePagerHeader;
  @j.JsonKey(name: 'onepager_url')
  final String? onePagerUrl;
  @j.JsonKey(name: 'brochure_button_name')
  final String? brochureButtonName;
  @j.JsonKey(name: 'brochure_link')
  final String? brochureLink;
  @j.JsonKey(name: 'is_sharing_bulletlist')
  final int isSharingBulletList;
  @j.JsonKey(name: 'is_sharing_onepager')
  final int isSharingOnePager;
  @j.JsonKey(name: 'is_sharing_video')
  final int isSharingVideo;
  @j.JsonKey(name: 'is_sharing_brochure')
  final int isSharingBrochure;
  @j.JsonKey(name: 'share_bulletlist_text')
  final String? shareBulletlistText;
  @j.JsonKey(name: 'share_onepager_text')
  final String? shareOnepagerText;
  @j.JsonKey(name: 'share_video_text')
  final String? shareVideoText;
  @j.JsonKey(name: 'share_brochure_text')
  final String? shareBrochureText;
  @j.JsonKey(name: 'is_related_collateral')
  final int? isRelatedCollateral;
  @j.JsonKey(name: 'related_collateral_text')
  final String? relatedCollateralText;

  ProductBulletCollateral({
    required this.id,
    required this.sectionId,
    required this.isVideo,
    required this.isBullet,
    required this.isOnePager,
    required this.isBrochure,
    required this.bulletListHeader,
    required this.bulletListPoints,
    required this.bulletListDisclaimer,
    required this.videoName,
    required this.videoDescription,
    required this.videoButtonName,
    required this.videoUrl,
    required this.videoThumbnailUrl,
    required this.onePagerButtonName,
    required this.onePagerHeader,
    required this.onePagerUrl,
    required this.brochureButtonName,
    required this.brochureLink,
    required this.isSharingBulletList,
    required this.isSharingOnePager,
    required this.isSharingVideo,
    required this.isSharingBrochure,
    required this.shareBulletlistText,
    required this.isRelatedCollateral,
    required this.relatedCollateralText,
    required this.shareBrochureText,
    required this.shareOnepagerText,
    required this.shareVideoText,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductBulletlistCollateralCompanion(
      id: Value(id),
      sectionId: Value(sectionId),
      isVideo: Value(isVideo),
      isBullet: Value(isBullet),
      isOnePager: Value(isOnePager),
      isBrochure: Value(isBrochure),
      bulletListHeader: Value(bulletListHeader),
      bulletListPoints: Value(bulletListPoints),
      bulletListDisclaimer: Value(bulletListDisclaimer),
      videoName: Value(videoName),
      videoDescription: Value(videoDescription),
      videoButtonName: Value(videoButtonName),
      videoUrl: Value(videoUrl),
      videoThumbnailUrl: Value(videoThumbnailUrl),
      onePagerButtonName: Value(onePagerButtonName),
      onePagerHeader: Value(onePagerHeader),
      onePagerUrl: Value(onePagerUrl),
      brochureButtonName: Value(brochureButtonName),
      brochureLink: Value(brochureLink),
      isSharingBulletList: Value(isSharingBulletList),
      isSharingOnePager: Value(isSharingOnePager),
      isSharingVideo: Value(isSharingVideo),
      isSharingBrochure: Value(isSharingBrochure),
      shareBulletlistText: Value(shareBulletlistText),
      isRelatedCollateral: Value(isRelatedCollateral),
      relatedCollateralText: Value(relatedCollateralText),
      shareBrochureText: Value(shareBrochureText),
      shareOnepagerText: Value(shareOnepagerText),
      shareVideoText: Value(shareVideoText),
    ).toColumns(nullToAbsent);
  }

  List<String> get bulletPoints {
    final String? value = bulletListPoints;
    if (value == null) return [];
    return (json.decode(value) as List<dynamic>).cast<String>();
  }

  UiTypeKey get uiType {
    final _UiTypeValue currentValue = _UiTypeValue(
      isBullet: isBullet == 1,
      isVideo: isVideo == 1,
      isOnePager: isOnePager == 1,
      isBrochure: isBrochure == 1,
    );
    UiTypeKey res = UiTypeKey.empty;
    for (final element in _UiTypeValue.map.entries) {
      if (element.value == currentValue) {
        res = element.key;
        break;
      }
    }
    return res;
  }

  CollateralBulletList get bulletList => CollateralBulletList(
        header: bulletListHeader ?? "",
        points: bulletPoints,
        disclaimer: bulletListDisclaimer ?? "",
        isSharable: isSharingBulletList == 1,
        shareBulletlistText: shareBulletlistText ?? "",
        isRelatedCollateral: isRelatedCollateral ?? 0,
        relatedCollateralText: relatedCollateralText ?? "Related Collateral",
      );

  CollateralVideo get video => CollateralVideo(
        name: videoName ?? "",
        description: videoDescription ?? "",
        buttonName: videoButtonName ?? "",
        url: videoUrl ?? "",
        isSharable: isSharingVideo == 1,
        thumbnailUrl: videoThumbnailUrl ?? "",
        shareVideoText: shareVideoText ?? "",
      );

  CollateralOnePager get onePager => CollateralOnePager(
        header: onePagerHeader ?? "",
        buttonName: onePagerButtonName ?? "",
        url: onePagerUrl ?? "",
        isSharable: isSharingOnePager == 1,
        shareOnepagerText: shareOnepagerText ?? "",
      );

  CollateralBrochure get brochure => CollateralBrochure(
        buttonName: brochureButtonName ?? "",
        link: brochureLink ?? "",
        isSharable: isSharingBrochure == 1,
        shareBrochureText: shareBrochureText ?? "",
      );

  factory ProductBulletCollateral.fromJson(Map<String, dynamic> json) => _$ProductBulletCollateralFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBulletCollateralToJson(this);
}

enum UiTypeKey {
  empty,
  brochure,
  pager,
  pagerBrochure,
  video,
  videoBrochure,
  videoPager,
  videoPagerBrochure,
  bullet,
  bulletBrochure,
  bulletPager,
  bulletPagerBrochure,
  bulletVideo,
  bulletVideoBrochure,
  bulletVideoPager,
  showAll,
}

class _UiTypeValue {
  static HashMap<UiTypeKey, _UiTypeValue> map = HashMap.from({
    UiTypeKey.empty: _UiTypeValue.empty(),
    UiTypeKey.brochure: _UiTypeValue.brochure(),
    UiTypeKey.pager: _UiTypeValue.pager(),
    UiTypeKey.pagerBrochure: _UiTypeValue.pagerBrochure(),
    UiTypeKey.video: _UiTypeValue.video(),
    UiTypeKey.videoBrochure: _UiTypeValue.videoBrochure(),
    UiTypeKey.videoPager: _UiTypeValue.videoPager(),
    UiTypeKey.videoPagerBrochure: _UiTypeValue.videoPagerBrochure(),
    UiTypeKey.bullet: _UiTypeValue.bullet(),
    UiTypeKey.bulletBrochure: _UiTypeValue.bulletBrochure(),
    UiTypeKey.bulletPager: _UiTypeValue.bulletPager(),
    UiTypeKey.bulletPagerBrochure: _UiTypeValue.bulletPagerBrochure(),
    UiTypeKey.bulletVideo: _UiTypeValue.bulletVideo(),
    UiTypeKey.bulletVideoBrochure: _UiTypeValue.bulletVideoBrochure(),
    UiTypeKey.bulletVideoPager: _UiTypeValue.bulletVideoPager(),
    UiTypeKey.showAll: _UiTypeValue.showAll(),
  });

  late final bool isBullet;
  late final bool isVideo;
  late final bool isOnePager;
  late final bool isBrochure;

  _UiTypeValue({
    required this.isBullet,
    required this.isVideo,
    required this.isOnePager,
    required this.isBrochure,
  });

  _UiTypeValue.empty()
      : this(
          isBullet: false,
          isVideo: false,
          isOnePager: false,
          isBrochure: false,
        );

  _UiTypeValue.brochure()
      : this(
          isBullet: false,
          isVideo: false,
          isOnePager: false,
          isBrochure: true,
        );

  _UiTypeValue.pager()
      : this(
          isBullet: false,
          isVideo: false,
          isOnePager: true,
          isBrochure: false,
        );

  _UiTypeValue.pagerBrochure()
      : this(
          isBullet: false,
          isVideo: false,
          isOnePager: true,
          isBrochure: true,
        );

  _UiTypeValue.video()
      : this(
          isBullet: false,
          isVideo: true,
          isOnePager: false,
          isBrochure: false,
        );

  _UiTypeValue.videoBrochure()
      : this(
          isBullet: false,
          isVideo: true,
          isOnePager: false,
          isBrochure: true,
        );

  _UiTypeValue.videoPager()
      : this(
          isBullet: false,
          isVideo: true,
          isOnePager: true,
          isBrochure: false,
        );

  _UiTypeValue.videoPagerBrochure()
      : this(
          isBullet: false,
          isVideo: true,
          isOnePager: true,
          isBrochure: true,
        );

  _UiTypeValue.bullet()
      : this(
          isBullet: true,
          isVideo: false,
          isOnePager: false,
          isBrochure: false,
        );

  _UiTypeValue.bulletBrochure()
      : this(
          isBullet: true,
          isVideo: false,
          isOnePager: false,
          isBrochure: true,
        );

  _UiTypeValue.bulletPager()
      : this(
          isBullet: true,
          isVideo: false,
          isOnePager: true,
          isBrochure: false,
        );

  _UiTypeValue.bulletPagerBrochure()
      : this(
          isBullet: true,
          isVideo: false,
          isOnePager: true,
          isBrochure: true,
        );

  _UiTypeValue.bulletVideo()
      : this(
          isBullet: true,
          isVideo: true,
          isOnePager: false,
          isBrochure: false,
        );

  _UiTypeValue.bulletVideoBrochure()
      : this(
          isBullet: true,
          isVideo: true,
          isOnePager: false,
          isBrochure: true,
        );

  _UiTypeValue.bulletVideoPager()
      : this(
          isBullet: true,
          isVideo: true,
          isOnePager: true,
          isBrochure: false,
        );

  _UiTypeValue.showAll()
      : this(
          isBullet: true,
          isVideo: true,
          isOnePager: true,
          isBrochure: true,
        );

  @override
  bool operator ==(Object other) => identical(this, other) || other is _UiTypeValue && runtimeType == other.runtimeType && isBullet == other.isBullet && isVideo == other.isVideo && isOnePager == other.isOnePager && isBrochure == other.isBrochure;

  @override
  int get hashCode => isBullet.hashCode ^ isVideo.hashCode ^ isOnePager.hashCode ^ isBrochure.hashCode;
}

class CollateralBulletList {
  final String header;
  final List<String> points;
  final String disclaimer;
  final bool isSharable;
  final String shareBulletlistText;
  final int isRelatedCollateral;
  final String relatedCollateralText;

  CollateralBulletList({
    required this.header,
    required this.points,
    required this.disclaimer,
    required this.isSharable,
    required this.shareBulletlistText,
    required this.isRelatedCollateral,
    required this.relatedCollateralText,
  });
}

class CollateralVideo {
  final String name;
  final String description;
  final String buttonName;
  final String url;
  final bool isSharable;
  final String thumbnailUrl;
  final String shareVideoText;

  CollateralVideo({
    required this.name,
    required this.description,
    required this.buttonName,
    required this.url,
    required this.isSharable,
    required this.thumbnailUrl,
    required this.shareVideoText,
  });

  String get videoThumbnailUrl {
    if (url.contains('.mp4') || url.contains('.m3u8')) {
      return thumbnailUrl;
    } else {
      return GetYoutubeThumbnailUrlCommand().run(url);
    }
  }
}

class CollateralOnePager {
  final String header;
  final String url;
  final bool isSharable;
  final String buttonName;
  final String shareOnepagerText;

  CollateralOnePager({
    required this.header,
    required this.url,
    required this.isSharable,
    required this.buttonName,
    required this.shareOnepagerText,
  });

  bool get isPdf => url.endsWith('.pdf');
}

class CollateralBrochure {
  final String buttonName;
  final String link;
  final bool isSharable;
  final bool? isPdfLink;
  final String shareBrochureText;

  CollateralBrochure({
    required this.buttonName,
    required this.link,
    required this.isSharable,
    this.isPdfLink,
    required this.shareBrochureText,
  });

  bool get isPdf => isPdfLink ?? link.endsWith('.pdf');
}
