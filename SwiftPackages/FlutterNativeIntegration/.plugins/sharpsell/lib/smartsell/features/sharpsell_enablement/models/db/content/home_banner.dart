import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'home_banner.g.dart';

@j.JsonSerializable()
class HomeBanner implements Insertable<HomeBanner> {
  @j.JsonKey(name: 'item_id')
  final int itemId;
  @j.JsonKey(name: 'item_type')
  final int itemType;
  final String title;
  final String description;
  @j.JsonKey(name: 'carosel_type')
  final String carouselType;
  @j.JsonKey(name: 'action_target')
  final String actionTarget;
  @j.JsonKey(name: 'action_text')
  final String actionText;
  @j.JsonKey(name: 'extra_data')
  final int extraData;
  @j.JsonKey(name: 'image_url')
  final String imageUrl;

  HomeBanner({
    required this.itemId,
    required this.itemType,
    required this.title,
    required this.description,
    required this.carouselType,
    required this.actionTarget,
    required this.actionText,
    required this.extraData,
    required this.imageUrl,
  });

  factory HomeBanner.fromJson(Map<String, dynamic> json) =>
      _$HomeBannerFromJson(json);

  Map<String, dynamic> toJson() => _$HomeBannerToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MappingUserHomeBannerCompanion(
      itemId: Value(itemId),
      itemType: Value(itemType),
      title: Value(title),
      description: Value(description),
      carouselType: Value(carouselType),
      actionTarget: Value(actionTarget),
      actionText: Value(actionText),
      extraData: Value(extraData),
      imageUrl: Value(imageUrl),
    ).toColumns(nullToAbsent);
  }
}
