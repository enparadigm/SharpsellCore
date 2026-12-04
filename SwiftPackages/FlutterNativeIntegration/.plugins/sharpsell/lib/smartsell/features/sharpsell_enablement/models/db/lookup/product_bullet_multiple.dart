import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_bullet_multiple.g.dart';

@j.JsonSerializable()
class ProductBulletMultiple implements Insertable<ProductBulletMultiple> {
  final int id;
  final String header;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  @j.JsonKey(name: 'header_description')
  final String? headerDescription;
  final String points;
  final String? disclaimer;
  final int sequence;
  @j.JsonKey(name: 'share_text')
  final String? shareText;
  @j.JsonKey(name: 'is_share', defaultValue: 0)
  final int? isShare;

  ProductBulletMultiple({
    required this.id,
    required this.header,
    required this.sectionId,
    this.headerDescription,
    required this.points,
    this.disclaimer,
    required this.sequence,
    required this.shareText,
    this.isShare,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductBulletlistMultipleCompanion(
      id: Value(id),
      header: Value(header),
      sectionId: Value(sectionId),
      headerDescription: Value(headerDescription),
      points: Value(points),
      disclaimer: Value(disclaimer),
      sequence: Value(sequence),
      shareText: Value(shareText),
      isShare: Value(isShare),
    ).toColumns(nullToAbsent);
  }

  bool get isSharable => isShare != 0;

  String get shareTxt => shareText ?? "";

  factory ProductBulletMultiple.fromJson(Map<String, dynamic> json) => _$ProductBulletMultipleFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBulletMultipleToJson(this);

  List<String> get bulletPoints {
    return (json.decode(points) as List<dynamic>).cast<String>();
  }
}
