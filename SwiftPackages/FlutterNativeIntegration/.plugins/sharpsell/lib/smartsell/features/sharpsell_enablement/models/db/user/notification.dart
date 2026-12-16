import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'notification.g.dart';

@j.JsonSerializable()
class Notification implements Insertable<Notification> {
  @j.JsonKey(name: 'notification_data')
  final NotificationData notificationData;
  @j.JsonKey(name: 'created_at')
  final int createdAt;

  Notification({required this.notificationData, required this.createdAt});

  factory Notification.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationToJson(this);

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return NotificationHistoryCompanion(
      notificationData: Value(notificationData),
      createdAt: Value(createdAt),
    ).toColumns(nullToAbsent);
  }
}

@j.JsonSerializable()
class NotificationData {
  final String title;
  final String message;
  @j.JsonKey(name: 'smart_sell_sdk')
  final String? smartsellSdk;
  @j.JsonKey(name: 'smartskill_sdk')
  final String? smartskillSdk;
  @j.JsonKey(name: 'action_target')
  final String? actionTarget;
  @j.JsonKey(name: 'action_text')
  final String? actionText;
  @j.JsonKey(name: 'extra_data')
  final String? extraData;
  final String? url;
  final String? id;
  @j.JsonKey(name: 'course_id')
  final String? courseId;
  @j.JsonKey(name: 'directory_id')
  final String? directoryId;
  @j.JsonKey(name: 'topic_id')
  final String? topicId;
  @j.JsonKey(name: 'sub_topic_id')
  final String? subTopicId;

  NotificationData({
    required this.title,
    required this.message,
    this.smartsellSdk,
    this.smartskillSdk,
    this.actionTarget,
    this.actionText,
    this.extraData,
    this.url,
    this.id,
    this.courseId,
    this.directoryId,
    this.topicId,
    this.subTopicId,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) => _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);

  @override
  String toString() => json.encode(toJson());

  static NotificationData? parseNotificationJson(String notificationJson) {
    NotificationData? data;
    try {
      data = NotificationData.fromJson(json.decode(notificationJson) as Map<String, dynamic>);
    } catch (e) {
      Log.e('Notification => Incorrect notification json : $e');
    }
    return data;
  }
}

class NotificationDataConverter extends TypeConverter<NotificationData, String> {
  const NotificationDataConverter();

  @override
  NotificationData? mapToDart(String? fromDb) {
    if (fromDb == null) {
      return null;
    }
    return NotificationData.fromJson(json.decode(fromDb) as Map<String, dynamic>);
  }

  @override
  String? mapToSql(NotificationData? value) {
    if (value == null) {
      return null;
    }
    return json.encode(value.toJson());
  }

  @override
  NotificationData fromSql(String fromDb) {
    // TODO: implement fromSql
    throw UnimplementedError();
  }

  @override
  String toSql(NotificationData value) {
    // TODO: implement toSql
    throw UnimplementedError();
  }
}
