// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoMediaTrackSettings _$VideoMediaTrackSettingsFromJson(
  Map<String, dynamic> json,
) => _VideoMediaTrackSettings(
  deviceId: json['deviceId'] == null
      ? null
      : DeviceId.fromJson(json['deviceId'] as String),
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
  frameRate: (json['frameRate'] as num).toDouble(),
  facingMode: $enumDecode(_$MediaTrackFacingModeEnumMap, json['facingMode']),
);

Map<String, dynamic> _$VideoMediaTrackSettingsToJson(
  _VideoMediaTrackSettings instance,
) => <String, dynamic>{
  'deviceId': ?instance.deviceId?.toJson(),
  'width': instance.width,
  'height': instance.height,
  'frameRate': instance.frameRate,
  'facingMode': _$MediaTrackFacingModeEnumMap[instance.facingMode]!,
};

const _$MediaTrackFacingModeEnumMap = {
  MediaTrackFacingMode.user: 'user',
  MediaTrackFacingMode.environment: 'environment',
};

Map<String, dynamic> _$VideoMediaTrackSettingsUpdateToJson(
  _VideoMediaTrackSettingsUpdate instance,
) => <String, dynamic>{
  'deviceId': ?instance.deviceId?.toJson(),
  'width': ?instance.width?.toJson(),
  'height': ?instance.height?.toJson(),
  'frameRate': ?instance.frameRate?.toJson(),
  'facingMode': ?_$MediaTrackFacingModeUpdateEnumMap[instance.facingMode],
};

const _$MediaTrackFacingModeUpdateEnumMap = {
  MediaTrackFacingModeUpdate.fromDefaults: 'fromDefaults',
  MediaTrackFacingModeUpdate.user: 'user',
  MediaTrackFacingModeUpdate.environment: 'environment',
};

_AudioMediaTrackSettings _$AudioMediaTrackSettingsFromJson(
  Map<String, dynamic> json,
) => _AudioMediaTrackSettings(
  deviceId: json['deviceId'] == null
      ? null
      : DeviceId.fromJson(json['deviceId'] as String),
);

Map<String, dynamic> _$AudioMediaTrackSettingsToJson(
  _AudioMediaTrackSettings instance,
) => <String, dynamic>{'deviceId': ?instance.deviceId?.toJson()};

Map<String, dynamic> _$AudioMediaTrackSettingsUpdateToJson(
  _AudioMediaTrackSettingsUpdate instance,
) => <String, dynamic>{'deviceId': ?instance.deviceId?.toJson()};
