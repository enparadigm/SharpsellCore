// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'call_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallStateDataInitialized _$CallStateDataInitializedFromJson(
  Map<String, dynamic> json,
) => _CallStateDataInitialized($type: json['state'] as String?);

Map<String, dynamic> _$CallStateDataInitializedToJson(
  _CallStateDataInitialized instance,
) => <String, dynamic>{'state': instance.$type};

_CallStateDataJoining _$CallStateDataJoiningFromJson(
  Map<String, dynamic> json,
) => _CallStateDataJoining($type: json['state'] as String?);

Map<String, dynamic> _$CallStateDataJoiningToJson(
  _CallStateDataJoining instance,
) => <String, dynamic>{'state': instance.$type};

_CallStateDataJoined _$CallStateDataJoinedFromJson(Map<String, dynamic> json) =>
    _CallStateDataJoined(
      callConfig: CallConfig.fromJson(
        json['callConfiguration'] as Map<String, dynamic>,
      ),
      $type: json['state'] as String?,
    );

Map<String, dynamic> _$CallStateDataJoinedToJson(
  _CallStateDataJoined instance,
) => <String, dynamic>{
  'callConfiguration': instance.callConfig.toJson(),
  'state': instance.$type,
};

_CallStateDataLeaving _$CallStateDataLeavingFromJson(
  Map<String, dynamic> json,
) => _CallStateDataLeaving($type: json['state'] as String?);

Map<String, dynamic> _$CallStateDataLeavingToJson(
  _CallStateDataLeaving instance,
) => <String, dynamic>{'state': instance.$type};

_CallStateDataLeft _$CallStateDataLeftFromJson(Map<String, dynamic> json) =>
    _CallStateDataLeft($type: json['state'] as String?);

Map<String, dynamic> _$CallStateDataLeftToJson(_CallStateDataLeft instance) =>
    <String, dynamic>{'state': instance.$type};

_MeetingSession _$MeetingSessionFromJson(Map<String, dynamic> json) =>
    _MeetingSession(id: json['id'] as String?);

Map<String, dynamic> _$MeetingSessionToJson(_MeetingSession instance) =>
    <String, dynamic>{'id': ?instance.id};

_CallJoinData _$CallJoinDataFromJson(Map<String, dynamic> json) =>
    _CallJoinData(
      meetingSession: MeetingSession.fromJson(
        json['meetingSession'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CallJoinDataToJson(_CallJoinData instance) =>
    <String, dynamic>{'meetingSession': instance.meetingSession.toJson()};
