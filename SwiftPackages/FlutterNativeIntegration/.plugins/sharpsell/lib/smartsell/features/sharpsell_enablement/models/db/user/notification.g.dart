// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
      notificationData: NotificationData.fromJson(
          json['notification_data'] as Map<String, dynamic>),
      createdAt: json['created_at'] as int,
    );

Map<String, dynamic> _$NotificationToJson(Notification instance) =>
    <String, dynamic>{
      'notification_data': instance.notificationData,
      'created_at': instance.createdAt,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      title: json['title'] as String,
      message: json['message'] as String,
      smartsellSdk: json['smart_sell_sdk'] as String?,
      smartskillSdk: json['smartskill_sdk'] as String?,
      actionTarget: json['action_target'] as String?,
      actionText: json['action_text'] as String?,
      extraData: json['extra_data'] as String?,
      url: json['url'] as String?,
      id: json['id'] as String?,
      courseId: json['course_id'] as String?,
      directoryId: json['directory_id'] as String?,
      topicId: json['topic_id'] as String?,
      subTopicId: json['sub_topic_id'] as String?,
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'smart_sell_sdk': instance.smartsellSdk,
      'smartskill_sdk': instance.smartskillSdk,
      'action_target': instance.actionTarget,
      'action_text': instance.actionText,
      'extra_data': instance.extraData,
      'url': instance.url,
      'id': instance.id,
      'course_id': instance.courseId,
      'directory_id': instance.directoryId,
      'topic_id': instance.topicId,
      'sub_topic_id': instance.subTopicId,
    };
