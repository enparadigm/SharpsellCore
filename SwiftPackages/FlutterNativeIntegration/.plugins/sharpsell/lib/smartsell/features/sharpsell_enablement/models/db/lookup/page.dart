import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'page.g.dart';

@j.JsonSerializable()
class Page implements Insertable<Page> {
  final int id;
  final String name;
  @j.JsonKey(name: 'bg_image')
  final String bgImage;
  final int height;
  final int width;

  Page({
    required this.id,
    required this.name,
    required this.bgImage,
    required this.height,
    required this.width,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupPageMasterCompanion(
      id: Value(id),
      name: Value(name),
      bgImage: Value(bgImage),
      height: Value(height),
      width: Value(width),
    ).toColumns(nullToAbsent);
  }

  factory Page.fromJson(Map<String, dynamic> json) =>
      _$PageFromJson(json);

  Map<String, dynamic> toJson() => _$PageToJson(this);
}