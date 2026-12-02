// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InputSettings _$InputSettingsFromJson(Map<String, dynamic> json) =>
    _InputSettings(
      camera: CameraInputSettings.fromJson(
        json['camera'] as Map<String, dynamic>,
      ),
      microphone: MicrophoneInputSettings.fromJson(
        json['microphone'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$InputSettingsToJson(_InputSettings instance) =>
    <String, dynamic>{
      'camera': instance.camera.toJson(),
      'microphone': instance.microphone.toJson(),
    };

Map<String, dynamic> _$InputSettingsUpdateToJson(
  _InputSettingsUpdate instance,
) => <String, dynamic>{
  'camera': ?instance.camera?.toJson(),
  'microphone': ?instance.microphone?.toJson(),
};

_CameraInputSettings _$CameraInputSettingsFromJson(Map<String, dynamic> json) =>
    _CameraInputSettings(
      isEnabled: json['isEnabled'] as bool,
      settings: VideoMediaTrackSettings.fromJson(
        json['settings'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CameraInputSettingsToJson(
  _CameraInputSettings instance,
) => <String, dynamic>{
  'isEnabled': instance.isEnabled,
  'settings': instance.settings.toJson(),
};

Map<String, dynamic> _$CameraInputSettingsUpdateToJson(
  _CameraInputSettingsUpdate instance,
) => <String, dynamic>{
  'isEnabled': ?instance.isEnabled?.toJson(),
  'settings': ?instance.settings?.toJson(),
};

_MicrophoneInputSettings _$MicrophoneInputSettingsFromJson(
  Map<String, dynamic> json,
) => _MicrophoneInputSettings(
  isEnabled: json['isEnabled'] as bool,
  settings: AudioMediaTrackSettings.fromJson(
    json['settings'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$MicrophoneInputSettingsToJson(
  _MicrophoneInputSettings instance,
) => <String, dynamic>{
  'isEnabled': instance.isEnabled,
  'settings': instance.settings.toJson(),
};

Map<String, dynamic> _$MicrophoneInputSettingsUpdateToJson(
  _MicrophoneInputSettingsUpdate instance,
) => <String, dynamic>{
  'isEnabled': ?instance.isEnabled?.toJson(),
  'settings': ?instance.settings?.toJson(),
};
