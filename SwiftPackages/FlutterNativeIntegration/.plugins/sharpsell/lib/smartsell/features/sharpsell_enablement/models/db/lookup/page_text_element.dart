import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'page_text_element.g.dart';

@j.JsonSerializable()
class PageTextElement implements Insertable<PageTextElement> {
  final int id;
  @j.JsonKey(name: 'page_id')
  final int pageId;
  @j.JsonKey(name: 'default_value')
  final String defaultValue;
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

  PageTextElement({
    required this.id,
    required this.pageId,
    required this.defaultValue,
    required this.topMargin,
    required this.leftMargin,
    required this.rightMargin,
    required this.textAlignment,
    required this.fontFamily,
    required this.fontSize,
    required this.fontColor,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupPageMasterTextElementsCompanion(
      id: Value(id),
      pageId: Value(pageId),
      defaultValue: Value(defaultValue),
      topMargin: Value(topMargin),
      leftMargin: Value(leftMargin),
      rightMargin: Value(rightMargin),
      textAlignment: Value(textAlignment),
      fontFamily: Value(fontFamily),
      fontSize: Value(fontSize),
      fontColor: Value(fontColor),
    ).toColumns(nullToAbsent);
  }

  factory PageTextElement.fromJson(Map<String, dynamic> json) =>
      _$PageTextElementFromJson(json);

  Map<String, dynamic> toJson() => _$PageTextElementToJson(this);
}
