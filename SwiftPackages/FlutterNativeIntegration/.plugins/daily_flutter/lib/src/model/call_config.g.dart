// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'call_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StreamingEndpoint _$StreamingEndpointFromJson(Map<String, dynamic> json) =>
    _StreamingEndpoint(
      name: json['name'] as String,
      type: $enumDecode(_$StreamingEndpointTypeEnumMap, json['type']),
      config: (json['config'] as num).toInt(),
    );

Map<String, dynamic> _$StreamingEndpointToJson(_StreamingEndpoint instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$StreamingEndpointTypeEnumMap[instance.type]!,
      'config': instance.config,
    };

const _$StreamingEndpointTypeEnumMap = {
  StreamingEndpointType.hls: 'hls',
  StreamingEndpointType.rtmp: 'rtmp',
};

_CallConfig _$CallConfigFromJson(Map<String, dynamic> json) => _CallConfig(
  roomName: json['roomName'] as String,
  initialUserName: json['initialUserName'] as String?,
  userId: json['userId'] as String?,
  isOwner: json['isOwner'] as bool,
  initialCameraEnabled: json['initialCameraEnabled'] as bool,
  initialMicrophoneEnabled: json['initialMicrophoneEnabled'] as bool,
  recordingMode: RecordingMode.fromJson(json['recordingMode'] as String),
  roomExpiration: _dateTimeFromInt((json['roomExpiration'] as num?)?.toInt()),
  tokenExpiration: _durationFromInt((json['tokenExpiration'] as num?)?.toInt()),
  roomNotBefore: _dateTimeFromInt((json['roomNotBefore'] as num?)?.toInt()),
  tokenNotBefore: _dateTimeFromInt((json['tokenNotBefore'] as num?)?.toInt()),
  ejectAtRoomExpiration: json['ejectAtRoomExpiration'] as bool,
  ejectAtTokenExpiration: json['ejectAtTokenExpiration'] as bool,
  permissionsOnJoin: ParticipantPermissions.fromJson(
    json['permissionsOnJoin'] as Map<String, dynamic>,
  ),
  defaultStreamingEndpoints:
      (json['defaultStreamingEndpoints'] as List<dynamic>?)
          ?.map((e) => StreamingEndpoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  terseLoggingEnabled: json['terseLoggingEnabled'] as bool,
);

Map<String, dynamic> _$CallConfigToJson(_CallConfig instance) =>
    <String, dynamic>{
      'roomName': instance.roomName,
      'initialUserName': ?instance.initialUserName,
      'userId': ?instance.userId,
      'isOwner': instance.isOwner,
      'initialCameraEnabled': instance.initialCameraEnabled,
      'initialMicrophoneEnabled': instance.initialMicrophoneEnabled,
      'recordingMode': _$RecordingModeEnumMap[instance.recordingMode]!,
      'roomExpiration': ?instance.roomExpiration?.toIso8601String(),
      'tokenExpiration': ?instance.tokenExpiration?.inMicroseconds,
      'roomNotBefore': ?instance.roomNotBefore?.toIso8601String(),
      'tokenNotBefore': ?instance.tokenNotBefore?.toIso8601String(),
      'ejectAtRoomExpiration': instance.ejectAtRoomExpiration,
      'ejectAtTokenExpiration': instance.ejectAtTokenExpiration,
      'permissionsOnJoin': instance.permissionsOnJoin.toJson(),
      'defaultStreamingEndpoints': instance.defaultStreamingEndpoints
          .map((e) => e.toJson())
          .toList(),
      'terseLoggingEnabled': instance.terseLoggingEnabled,
    };

const _$RecordingModeEnumMap = {
  RecordingMode.cloud: 'cloud',
  RecordingMode.cloudAudioOnly: 'cloudAudioOnly',
  RecordingMode.rawTracks: 'rawTracks',
  RecordingMode.local: 'local',
  RecordingMode.off: 'off',
};
