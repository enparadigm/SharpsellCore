// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'publishing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublishingSettings _$PublishingSettingsFromJson(Map<String, dynamic> json) =>
    _PublishingSettings(
      microphone: MicrophonePublishingSettings.fromJson(
        json['microphone'] as Map<String, dynamic>,
      ),
      camera: CameraPublishingSettings.fromJson(
        json['camera'] as Map<String, dynamic>,
      ),
      customAudio: _customAudioMapFromJson(
        json['customAudio'] as Map<String, dynamic>?,
      ),
      customVideo: _customVideoMapFromJson(
        json['customVideo'] as Map<String, dynamic>?,
      ),
    );

Map<String, dynamic> _$PublishingSettingsUpdateToJson(
  _PublishingSettingsUpdate instance,
) => <String, dynamic>{
  'microphone': ?instance.microphone?.toJson(),
  'camera': ?instance.camera?.toJson(),
  'customAudio': ?_customAudioMapToJsonUpdate(instance.customAudio),
  'customVideo': ?_customVideoMapToJsonUpdate(instance.customVideo),
};

_MicrophonePublishingSettings _$MicrophonePublishingSettingsFromJson(
  Map<String, dynamic> json,
) => _MicrophonePublishingSettings(
  isPublishing: json['isPublishing'] as bool,
  sendSettings: AudioSendSettings.fromJson(
    json['sendSettings'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$MicrophonePublishingSettingsToJson(
  _MicrophonePublishingSettings instance,
) => <String, dynamic>{
  'isPublishing': instance.isPublishing,
  'sendSettings': instance.sendSettings.toJson(),
};

Map<String, dynamic> _$MicrophonePublishingSettingsUpdateToJson(
  _MicrophonePublishingSettingsUpdate instance,
) => <String, dynamic>{
  'isPublishing': ?instance.isPublishing?.toJson(),
  'encodings': ?instance.encodings?.toJson(),
};

_AudioSendSettings _$AudioSendSettingsFromJson(Map<String, dynamic> json) =>
    _AudioSendSettings(
      channelConfig: $enumDecode(
        _$AudioSendSettingsChannelConfigEnumMap,
        json['channelConfig'],
      ),
      bitrate: (json['bitrate'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AudioSendSettingsToJson(_AudioSendSettings instance) =>
    <String, dynamic>{
      'channelConfig':
          _$AudioSendSettingsChannelConfigEnumMap[instance.channelConfig]!,
      'bitrate': ?instance.bitrate,
    };

const _$AudioSendSettingsChannelConfigEnumMap = {
  AudioSendSettingsChannelConfig.mono: 'mono',
  AudioSendSettingsChannelConfig.stereo: 'stereo',
};

Map<String, dynamic> _$AudioSendSettingsUpdateToJson(
  _AudioSendSettingsUpdate instance,
) => <String, dynamic>{
  'channelConfig':
      ?_$AudioSendSettingsChannelConfigUpdateEnumMap[instance.channelConfig],
  'bitrate': ?instance.bitrate?.toJson(),
};

const _$AudioSendSettingsChannelConfigUpdateEnumMap = {
  AudioSendSettingsChannelConfigUpdate.fromDefaults: 'fromDefaults',
  AudioSendSettingsChannelConfigUpdate.mono: 'mono',
  AudioSendSettingsChannelConfigUpdate.stereo: 'stereo',
};

_CameraPublishingSettings _$CameraPublishingSettingsFromJson(
  Map<String, dynamic> json,
) => _CameraPublishingSettings(
  isPublishing: json['isPublishing'] as bool,
  sendSettings: VideoSendSettings.fromJson(
    json['sendSettings'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CameraPublishingSettingsToJson(
  _CameraPublishingSettings instance,
) => <String, dynamic>{
  'isPublishing': instance.isPublishing,
  'sendSettings': instance.sendSettings.toJson(),
};

Map<String, dynamic> _$CameraPublishingSettingsUpdateToJson(
  _CameraPublishingSettingsUpdate instance,
) => <String, dynamic>{
  'isPublishing': ?instance.isPublishing?.toJson(),
  'sendSettings': ?instance.sendSettings?.toJson(),
};

_VideoSendSettings _$VideoSendSettingsFromJson(Map<String, dynamic> json) =>
    _VideoSendSettings(
      maxQuality: $enumDecode(
        _$VideoSendSettingsMaxQualityEnumMap,
        json['maxQuality'],
      ),
      encodings: VideoEncodingSettingsConfigsByQuality.fromJson(
        json['encodings'] as Map<String, dynamic>,
      ),
      allowAdaptiveLayers: json['allowAdaptiveLayers'] as bool? ?? true,
      preferredCodec: $enumDecodeNullable(
        _$VideoSendSettingsCodecNameEnumMap,
        json['preferredCodec'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      startBitrate: (json['startBitrate'] as num).toInt(),
      adaptiveLayerMaxBitrate: (json['adaptiveLayerMaxBitrate'] as num?)
          ?.toInt(),
    );

Map<String, dynamic> _$VideoSendSettingsToJson(_VideoSendSettings instance) =>
    <String, dynamic>{
      'maxQuality': _$VideoSendSettingsMaxQualityEnumMap[instance.maxQuality]!,
      'encodings': instance.encodings.toJson(),
      'allowAdaptiveLayers': instance.allowAdaptiveLayers,
      'preferredCodec':
          ?_$VideoSendSettingsCodecNameEnumMap[instance.preferredCodec],
      'startBitrate': instance.startBitrate,
      'adaptiveLayerMaxBitrate': ?instance.adaptiveLayerMaxBitrate,
    };

const _$VideoSendSettingsMaxQualityEnumMap = {
  VideoSendSettingsMaxQuality.low: 'low',
  VideoSendSettingsMaxQuality.medium: 'medium',
  VideoSendSettingsMaxQuality.high: 'high',
};

const _$VideoSendSettingsCodecNameEnumMap = {
  VideoSendSettingsCodecName.vp8: 'VP8',
  VideoSendSettingsCodecName.vp9: 'VP9',
  VideoSendSettingsCodecName.h264: 'H264',
};

Map<String, dynamic> _$VideoSendSettingsUpdateToJson(
  _VideoSendSettingsUpdate instance,
) => <String, dynamic>{
  'maxQuality':
      ?_$VideoSendSettingsMaxQualityUpdateEnumMap[instance.maxQuality],
  'encodings': ?instance.encodings?.toJson(),
  'allowAdaptiveLayers': ?instance.allowAdaptiveLayers?.toJson(),
  'preferredCodec':
      ?_$VideoSendSettingsCodecNameUpdateEnumMap[instance.preferredCodec],
  'startBitrate': ?instance.startBitrate?.toJson(),
  'adaptiveLayerMaxBitrate': ?instance.adaptiveLayerMaxBitrate?.toJson(),
};

const _$VideoSendSettingsMaxQualityUpdateEnumMap = {
  VideoSendSettingsMaxQualityUpdate.fromDefaults: 'fromDefaults',
  VideoSendSettingsMaxQualityUpdate.low: 'low',
  VideoSendSettingsMaxQualityUpdate.medium: 'medium',
  VideoSendSettingsMaxQualityUpdate.high: 'high',
};

const _$VideoSendSettingsCodecNameUpdateEnumMap = {
  VideoSendSettingsCodecNameUpdate.fromDefaults: 'fromDefaults',
  VideoSendSettingsCodecNameUpdate.vp8: 'VP8',
  VideoSendSettingsCodecNameUpdate.vp9: 'VP9',
  VideoSendSettingsCodecNameUpdate.h264: 'H264',
};

_VideoEncodingSettingsConfigsByQuality
_$VideoEncodingSettingsConfigsByQualityFromJson(Map<String, dynamic> json) =>
    _VideoEncodingSettingsConfigsByQuality(
      low: VideoEncodingSettingsConfig.fromJson(
        json['low'] as Map<String, dynamic>,
      ),
      medium: json['medium'] == null
          ? null
          : VideoEncodingSettingsConfig.fromJson(
              json['medium'] as Map<String, dynamic>,
            ),
      high: json['high'] == null
          ? null
          : VideoEncodingSettingsConfig.fromJson(
              json['high'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$VideoEncodingSettingsConfigsByQualityToJson(
  _VideoEncodingSettingsConfigsByQuality instance,
) => <String, dynamic>{
  'low': instance.low.toJson(),
  'medium': ?instance.medium?.toJson(),
  'high': ?instance.high?.toJson(),
};

Map<String, dynamic> _$VideoEncodingSettingsConfigsByQualityUpdateToJson(
  _VideoEncodingSettingsConfigsByQualityUpdate instance,
) => <String, dynamic>{
  'low': ?instance.low?.toJson(),
  'medium': ?instance.medium?.toJson(),
  'high': ?instance.high?.toJson(),
};

Map<String, dynamic> _$VideoEncodingSettings_ModeToJson(
  _VideoEncodingSettings_Mode instance,
) => <String, dynamic>{
  'mode': _$VideoEncodingSettingsModeEnumMap[instance.mode]!,
  'runtimeType': instance.$type,
};

const _$VideoEncodingSettingsModeEnumMap = {
  VideoEncodingSettingsMode.iOSOptimized: 'iOSOptimized',
};

Map<String, dynamic> _$VideoEncodingSettings_ConfigToJson(
  _VideoEncodingSettings_Config instance,
) => <String, dynamic>{
  'config': instance.config.toJson(),
  'runtimeType': instance.$type,
};

Map<String, dynamic> _$VideoEncodingSettingsUpdateModeToJson(
  _VideoEncodingSettingsUpdateMode instance,
) => <String, dynamic>{
  'mode': _$VideoEncodingSettingsModeUpdateEnumMap[instance.mode]!,
  'runtimeType': instance.$type,
};

const _$VideoEncodingSettingsModeUpdateEnumMap = {
  VideoEncodingSettingsModeUpdate.fromDefaults: 'fromDefaults',
  VideoEncodingSettingsModeUpdate.iOSOptimized: 'iOSOptimized',
};

Map<String, dynamic> _$VideoEncodingSettingsUpdateToJson(
  _VideoEncodingSettingsUpdate instance,
) => <String, dynamic>{
  'config': instance.config.toJson(),
  'runtimeType': instance.$type,
};

_VideoEncodingSettingsConfig _$VideoEncodingSettingsConfigFromJson(
  Map<String, dynamic> json,
) => _VideoEncodingSettingsConfig(
  maxBitrate: (json['maxBitrate'] as num).toInt(),
  maxFramerate: (json['maxFramerate'] as num).toDouble(),
  scaleResolutionDownBy: (json['scaleResolutionDownBy'] as num).toDouble(),
);

Map<String, dynamic> _$VideoEncodingSettingsConfigToJson(
  _VideoEncodingSettingsConfig instance,
) => <String, dynamic>{
  'maxBitrate': instance.maxBitrate,
  'maxFramerate': instance.maxFramerate,
  'scaleResolutionDownBy': instance.scaleResolutionDownBy,
};

Map<String, dynamic> _$VideoEncodingSettingsConfigUpdateToJson(
  _VideoEncodingSettingsConfigUpdate instance,
) => <String, dynamic>{
  'maxBitrate': ?instance.maxBitrate?.toJson(),
  'maxFrameRate': ?instance.maxFrameRate?.toJson(),
  'scaleResolutionDownBy': ?instance.scaleResolutionDownBy?.toJson(),
};
