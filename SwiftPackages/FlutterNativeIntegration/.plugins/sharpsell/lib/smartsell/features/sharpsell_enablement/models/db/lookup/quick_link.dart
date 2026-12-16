import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'quick_link.g.dart';

@j.JsonSerializable()
class QuickLink implements Insertable<QuickLink> {
  final String title;
  final String message;
  @j.JsonKey(name: 'action')
  final String actionText;
  final String url;
  @j.JsonKey(name: 'quick_link_id')
  final int quickLinkId;
  final int sequence;

  QuickLink({
    required this.title,
    required this.message,
    required this.actionText,
    required this.url,
    required this.quickLinkId,
    required this.sequence,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupQuickLinksCompanion(
      title: Value(title),
      message: Value(message),
      actionText: Value(actionText),
      url: Value(url),
      quickLinkId: Value(quickLinkId),
      sequence: Value(sequence),
    ).toColumns(nullToAbsent);
  }

  factory QuickLink.fromJson(Map<String, dynamic> json) =>
      _$QuickLinkFromJson(json);

  Map<String, dynamic> toJson() => _$QuickLinkToJson(this);
}
