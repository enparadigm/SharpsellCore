import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'page_image_element.g.dart';

@j.JsonSerializable()
class PageImageElement implements Insertable<PageImageElement> {
  final int id;
  @j.JsonKey(name: 'page_id')
  final int pageId;
  @j.JsonKey(name: 'top_margin')
  final int topMargin;
  @j.JsonKey(name: 'left_margin')
  final int leftMargin;
  @j.JsonKey(name: 'width')
  final int width;
  @j.JsonKey(name: 'height')
  final int height;
  final String shape;
  @j.JsonKey(name: 'keep_aspect_ratio')
  final int keepAspectRatio;
  @j.JsonKey(name: 'profile_image')
  final int profileImage;

  PageImageElement({
    required this.id,
    required this.pageId,
    required this.topMargin,
    required this.leftMargin,
    required this.width,
    required this.height,
    required this.shape,
    required this.keepAspectRatio,
    required this.profileImage,
  });

  bool get isProfileImage => profileImage == 1;

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupPageMasterImageElementsCompanion(
      id: Value(id),
      pageId: Value(pageId),
      topMargin: Value(topMargin),
      leftMargin: Value(leftMargin),
      width: Value(width),
      height: Value(height),
      shape: Value(shape),
      keepAspectRatio: Value(keepAspectRatio),
      profileImage: Value(profileImage),
    ).toColumns(nullToAbsent);
  }

  factory PageImageElement.fromJson(Map<String, dynamic> json) =>
      _$PageImageElementFromJson(json);

  Map<String, dynamic> toJson() => _$PageImageElementToJson(this);
}
