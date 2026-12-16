import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'poster_text_element.g.dart';

@j.JsonSerializable()
class PosterTextElement implements Insertable<PosterTextElement> {
  final int id;
  @j.JsonKey(name: 'poster_id')
  final int posterId;
  @j.JsonKey(name: 'default_value')
  final String defaultValue;
  @j.JsonKey(name: 'on_by_default')
  final int onByDefault;
  @j.JsonKey(name: 'top_margin')
  final int topMargin;
  @j.JsonKey(name: 'left_margin')
  final int leftMargin;
  @j.JsonKey(name: 'right_margin')
  final int rightMargin;
  @j.JsonKey(name: 'text_alignment')
  final String textAlignment;
  @j.JsonKey(name: 'font_family')
  final String fontFamily;
  @j.JsonKey(name: 'font_size')
  final int fontSize;
  @j.JsonKey(name: 'font_color')
  final String fontColor;
  @j.JsonKey(name: 'created_at')
  final String createdAt;
  @j.JsonKey(name: 'updated_at')
  final String? updatedAt;

  PosterTextElement({
    required this.id,
    required this.posterId,
    required this.defaultValue,
    required this.onByDefault,
    required this.topMargin,
    required this.leftMargin,
    required this.rightMargin,
    required this.textAlignment,
    required this.fontFamily,
    required this.fontSize,
    required this.fontColor,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PosterTextElement.fromJson(Map<String, dynamic> json) =>
      _$PosterTextElementFromJson(json);

  Map<String, dynamic> toJson() => _$PosterTextElementToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MetaPostersTextElementsCompanion(
      id: Value(id),
      posterId: Value(posterId),
      defaultValue: Value(defaultValue),
      onByDefault: Value(onByDefault),
      topMargin: Value(topMargin),
      leftMargin: Value(leftMargin),
      rightMargin: Value(rightMargin),
      textAlignment: Value(textAlignment),
      fontFamily: Value(fontFamily),
      fontSize: Value(fontSize),
      fontColor: Value(fontColor),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    ).toColumns(nullToAbsent);
  }
}
