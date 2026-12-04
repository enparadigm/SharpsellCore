import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'poster_image_element.g.dart';

@j.JsonSerializable()
class PosterImageElement implements Insertable<PosterImageElement> {
  final int id;
  @j.JsonKey(name: 'poster_id')
  final int posterId;
  @j.JsonKey(name: 'on_by_default')
  final int onByDefault;
  @j.JsonKey(name: 'top_margin')
  final int topMargin;
  @j.JsonKey(name: 'left_margin')
  final int leftMargin;
  @j.JsonKey(name: 'width')
  final int width;
  @j.JsonKey(name: 'height')
  final int height;
  @j.JsonKey(name: 'shape')
  final String shape;
  @j.JsonKey(name: 'keep_aspect_ratio')
  final int keepAspectRatio;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  PosterImageElement({
    required this.id,
    required this.posterId,
    required this.onByDefault,
    required this.topMargin,
    required this.leftMargin,
    required this.width,
    required this.height,
    required this.shape,
    required this.keepAspectRatio,
    required this.createdAt,
    this.updatedAt,
  });

  factory PosterImageElement.fromJson(Map<String, dynamic> json) =>
      _$PosterImageElementFromJson(json);

  Map<String, dynamic> toJson() => _$PosterImageElementToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaPostersImageElementsCompanion(
      id: Value(id),
      posterId: Value(posterId),
      onByDefault: Value(onByDefault),
      topMargin: Value(topMargin),
      leftMargin: Value(leftMargin),
      width: Value(width),
      height: Value(height),
      shape: Value(shape),
      keepAspectRatio: Value(keepAspectRatio),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }
}
