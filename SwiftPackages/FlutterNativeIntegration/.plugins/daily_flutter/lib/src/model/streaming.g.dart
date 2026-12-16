// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'streaming.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StreamingSettings _$StreamingSettingsFromJson(
  Map<String, dynamic> json,
) => _StreamingSettings(
  video: json['video'] == null
      ? null
      : StreamingVideoSettings.fromJson(json['video'] as Map<String, dynamic>),
  audio: json['audio'] == null
      ? null
      : StreamingAudioSettings.fromJson(json['audio'] as Map<String, dynamic>),
  layout: json['layout'] == null
      ? null
      : StreamingLayout.fromJson(json['layout'] as Map<String, dynamic>),
  maxDuration: (json['maxDuration'] as num?)?.toInt(),
);

Map<String, dynamic> _$StreamingSettingsToJson(_StreamingSettings instance) =>
    <String, dynamic>{
      'video': ?instance.video?.toJson(),
      'audio': ?instance.audio?.toJson(),
      'layout': ?instance.layout?.toJson(),
      'maxDuration': ?instance.maxDuration,
    };

Map<String, dynamic> _$StreamingSettingsUpdateToJson(
  _StreamingSettingsUpdate instance,
) => <String, dynamic>{'layout': ?instance.layout?.toJson()};

_StreamingVideoSettings _$StreamingVideoSettingsFromJson(
  Map<String, dynamic> json,
) => _StreamingVideoSettings(
  width: (json['width'] as num?)?.toInt(),
  height: (json['height'] as num?)?.toInt(),
  fps: (json['fps'] as num?)?.toInt(),
  bitrate: (json['bitrate'] as num?)?.toInt(),
  backgroundColor: json['backgroundColor'] as String?,
);

Map<String, dynamic> _$StreamingVideoSettingsToJson(
  _StreamingVideoSettings instance,
) => <String, dynamic>{
  'width': ?instance.width,
  'height': ?instance.height,
  'fps': ?instance.fps,
  'bitrate': ?instance.bitrate,
  'backgroundColor': ?instance.backgroundColor,
};

_StreamingAudioSettings _$StreamingAudioSettingsFromJson(
  Map<String, dynamic> json,
) => _StreamingAudioSettings(bitrate: (json['bitrate'] as num?)?.toInt());

Map<String, dynamic> _$StreamingAudioSettingsToJson(
  _StreamingAudioSettings instance,
) => <String, dynamic>{'bitrate': ?instance.bitrate};

_DefaultLayout _$DefaultLayoutFromJson(Map<String, dynamic> json) =>
    _DefaultLayout(
      maxCamStreams: (json['maxCamStreams'] as num?)?.toInt(),
      $type: json['preset'] as String?,
    );

Map<String, dynamic> _$DefaultLayoutToJson(_DefaultLayout instance) =>
    <String, dynamic>{
      'maxCamStreams': ?instance.maxCamStreams,
      'preset': instance.$type,
    };

_AudioOnlyLayout _$AudioOnlyLayoutFromJson(Map<String, dynamic> json) =>
    _AudioOnlyLayout($type: json['preset'] as String?);

Map<String, dynamic> _$AudioOnlyLayoutToJson(_AudioOnlyLayout instance) =>
    <String, dynamic>{'preset': instance.$type};

_RawTracksAudioOnlyLayout _$RawTracksAudioOnlyLayoutFromJson(
  Map<String, dynamic> json,
) => _RawTracksAudioOnlyLayout($type: json['preset'] as String?);

Map<String, dynamic> _$RawTracksAudioOnlyLayoutToJson(
  _RawTracksAudioOnlyLayout instance,
) => <String, dynamic>{'preset': instance.$type};

_SingleParticipantLayout _$SingleParticipantLayoutFromJson(
  Map<String, dynamic> json,
) => _SingleParticipantLayout(
  participant: ParticipantId.fromJson(json['sessionId'] as String),
  $type: json['preset'] as String?,
);

Map<String, dynamic> _$SingleParticipantLayoutToJson(
  _SingleParticipantLayout instance,
) => <String, dynamic>{
  'sessionId': instance.participant.toJson(),
  'preset': instance.$type,
};

_ActiveParticipantLayout _$ActiveParticipantLayoutFromJson(
  Map<String, dynamic> json,
) => _ActiveParticipantLayout($type: json['preset'] as String?);

Map<String, dynamic> _$ActiveParticipantLayoutToJson(
  _ActiveParticipantLayout instance,
) => <String, dynamic>{'preset': instance.$type};

_PortraitLayout _$PortraitLayoutFromJson(Map<String, dynamic> json) =>
    _PortraitLayout(
      variant: $enumDecodeNullable(_$PortraitVariantEnumMap, json['variant']),
      maxCamStreams: (json['maxCamStreams'] as num?)?.toInt(),
      $type: json['preset'] as String?,
    );

Map<String, dynamic> _$PortraitLayoutToJson(_PortraitLayout instance) =>
    <String, dynamic>{
      'variant': ?_$PortraitVariantEnumMap[instance.variant],
      'maxCamStreams': ?instance.maxCamStreams,
      'preset': instance.$type,
    };

const _$PortraitVariantEnumMap = {
  PortraitVariant.vertical: 'vertical',
  PortraitVariant.inset: 'inset',
};

_CustomLayout _$CustomLayoutFromJson(Map<String, dynamic> json) =>
    _CustomLayout(
      compositionId: json['compositionId'] as String,
      compositionParams: (json['compositionParams'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, CompositionParamValue.fromJson(e))),
      sessionAssets: (json['sessionAssets'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      $type: json['preset'] as String?,
    );

Map<String, dynamic> _$CustomLayoutToJson(_CustomLayout instance) =>
    <String, dynamic>{
      'compositionId': instance.compositionId,
      'compositionParams': ?instance.compositionParams?.map(
        (k, e) => MapEntry(k, e.toJson()),
      ),
      'sessionAssets': ?instance.sessionAssets,
      'preset': instance.$type,
    };

PreconfiguredLiveStreamEndpoints _$PreconfiguredLiveStreamEndpointsFromJson(
  Map<String, dynamic> json,
) => PreconfiguredLiveStreamEndpoints(
  endpoints: (json['preConfiguredEndpoints'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  $type: json['preset'] as String?,
);

Map<String, dynamic> _$PreconfiguredLiveStreamEndpointsToJson(
  PreconfiguredLiveStreamEndpoints instance,
) => <String, dynamic>{
  'preConfiguredEndpoints': instance.endpoints,
  'preset': instance.$type,
};

RtmpUrlsLiveStreamEndpoints _$RtmpUrlsLiveStreamEndpointsFromJson(
  Map<String, dynamic> json,
) => RtmpUrlsLiveStreamEndpoints(
  urls: (json['rtmpUrls'] as List<dynamic>)
      .map((e) => Uri.parse(e as String))
      .toList(),
  $type: json['preset'] as String?,
);

Map<String, dynamic> _$RtmpUrlsLiveStreamEndpointsToJson(
  RtmpUrlsLiveStreamEndpoints instance,
) => <String, dynamic>{
  'rtmpUrls': instance.urls.map((e) => e.toString()).toList(),
  'preset': instance.$type,
};

_RecordingStatus _$RecordingStatusFromJson(Map<String, dynamic> json) =>
    _RecordingStatus(
      recordingId: json['recordingId'] == null
          ? null
          : RecordingId.fromJson(json['recordingId'] as String),
      startedBy: json['startedBy'] == null
          ? null
          : ParticipantId.fromJson(json['startedBy'] as String),
      layout: json['layout'] == null
          ? null
          : StreamingLayout.fromJson(json['layout'] as Map<String, dynamic>),
      streamId: StreamId.fromJson(json['streamId'] as String),
    );

Map<String, dynamic> _$RecordingStatusToJson(_RecordingStatus instance) =>
    <String, dynamic>{
      'recordingId': ?instance.recordingId?.toJson(),
      'startedBy': ?instance.startedBy?.toJson(),
      'layout': ?instance.layout?.toJson(),
      'streamId': instance.streamId.toJson(),
    };

_LiveStreamStatus _$LiveStreamStatusFromJson(Map<String, dynamic> json) =>
    _LiveStreamStatus(
      startedBy: json['startedBy'] == null
          ? null
          : ParticipantId.fromJson(json['startedBy'] as String),
      layout: json['layout'] == null
          ? null
          : StreamingLayout.fromJson(json['layout'] as Map<String, dynamic>),
      streamId: StreamId.fromJson(json['streamId'] as String),
    );

Map<String, dynamic> _$LiveStreamStatusToJson(_LiveStreamStatus instance) =>
    <String, dynamic>{
      'startedBy': ?instance.startedBy?.toJson(),
      'layout': ?instance.layout?.toJson(),
      'streamId': instance.streamId.toJson(),
    };
