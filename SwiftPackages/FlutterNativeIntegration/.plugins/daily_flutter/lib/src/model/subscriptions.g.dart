// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'subscriptions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionSettings _$SubscriptionSettingsFromJson(
  Map<String, dynamic> json,
) => _SubscriptionSettings(
  profile: SubscriptionProfile.fromJson(json['profile'] as String),
  media: MediaSubscriptionSettings.fromJson(
    json['media'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SubscriptionSettingsToJson(
  _SubscriptionSettings instance,
) => <String, dynamic>{
  'profile': instance.profile.toJson(),
  'media': instance.media.toJson(),
};

Map<String, dynamic> _$SubscriptionSettingsUpdateToJson(
  _SubscriptionSettingsUpdate instance,
) => <String, dynamic>{
  'profile': ?instance.profile?.toJson(),
  'media': ?instance.media?.toJson(),
};

_MediaSubscriptionSettings _$MediaSubscriptionSettingsFromJson(
  Map<String, dynamic> json,
) => _MediaSubscriptionSettings(
  camera: VideoSubscriptionSettings.fromJson(
    json['camera'] as Map<String, dynamic>,
  ),
  screenVideo: VideoSubscriptionSettings.fromJson(
    json['screenVideo'] as Map<String, dynamic>,
  ),
  microphone: AudioSubscriptionSettings.fromJson(
    json['microphone'] as Map<String, dynamic>,
  ),
  screenAudio: AudioSubscriptionSettings.fromJson(
    json['screenAudio'] as Map<String, dynamic>,
  ),
  customAudio: _customAudioMapFromJson(
    json['customAudio'] as Map<String, dynamic>?,
  ),
  customVideo: _customVideoMapFromJson(
    json['customVideo'] as Map<String, dynamic>?,
  ),
);

Map<String, dynamic> _$MediaSubscriptionSettingsToJson(
  _MediaSubscriptionSettings instance,
) => <String, dynamic>{
  'camera': instance.camera.toJson(),
  'screenVideo': instance.screenVideo.toJson(),
  'microphone': instance.microphone.toJson(),
  'screenAudio': instance.screenAudio.toJson(),
  'customAudio': _customAudioMapToJson(instance.customAudio),
  'customVideo': _customVideoMapToJson(instance.customVideo),
};

Map<String, dynamic> _$MediaSubscriptionSettingsUpdateToJson(
  _MediaSubscriptionSettingsUpdate instance,
) => <String, dynamic>{
  'camera': ?instance.camera?.toJson(),
  'screenVideo': ?instance.screenVideo?.toJson(),
  'microphone': ?instance.microphone?.toJson(),
  'screenAudio': ?instance.screenAudio?.toJson(),
  'customAudio': ?_customAudioMapToJsonUpdate(instance.customAudio),
  'customVideo': ?_customVideoMapToJsonUpdate(instance.customVideo),
};

_AudioSubscriptionSettingsValue _$AudioSubscriptionSettingsValueFromJson(
  Map<String, dynamic> json,
) => _AudioSubscriptionSettingsValue(
  subscriptionState: $enumDecode(
    _$SubscriptionStateEnumMap,
    json['subscriptionState'],
  ),
);

Map<String, dynamic> _$AudioSubscriptionSettingsValueToJson(
  _AudioSubscriptionSettingsValue instance,
) => <String, dynamic>{
  'subscriptionState': _$SubscriptionStateEnumMap[instance.subscriptionState]!,
};

const _$SubscriptionStateEnumMap = {
  SubscriptionState.subscribed: 'subscribed',
  SubscriptionState.unsubscribed: 'unsubscribed',
  SubscriptionState.staged: 'staged',
};

Map<String, dynamic> _$AudioSubscriptionSettingsUpdateValueToJson(
  _AudioSubscriptionSettingsUpdateValue instance,
) => <String, dynamic>{
  'subscriptionState':
      ?_$SubscriptionStateUpdateEnumMap[instance.subscriptionState],
};

const _$SubscriptionStateUpdateEnumMap = {
  SubscriptionStateUpdate.fromDefaults: 'fromDefaults',
  SubscriptionStateUpdate.subscribed: 'subscribed',
  SubscriptionStateUpdate.unsubscribed: 'unsubscribed',
  SubscriptionStateUpdate.staged: 'staged',
};

_VideoSubscriptionSettingsValue _$VideoSubscriptionSettingsValueFromJson(
  Map<String, dynamic> json,
) => _VideoSubscriptionSettingsValue(
  subscriptionState: $enumDecode(
    _$SubscriptionStateEnumMap,
    json['subscriptionState'],
  ),
  receiveSettings: VideoReceiveSettings.fromJson(
    json['receiveSettings'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$VideoSubscriptionSettingsValueToJson(
  _VideoSubscriptionSettingsValue instance,
) => <String, dynamic>{
  'subscriptionState': _$SubscriptionStateEnumMap[instance.subscriptionState]!,
  'receiveSettings': instance.receiveSettings.toJson(),
};

Map<String, dynamic> _$VideoSubscriptionSettingsUpdateValueToJson(
  _VideoSubscriptionSettingsUpdateValue instance,
) => <String, dynamic>{
  'subscriptionState':
      ?_$SubscriptionStateUpdateEnumMap[instance.subscriptionState],
  'receiveSettings': ?instance.receiveSettings?.toJson(),
};

_VideoReceiveSettingsValue _$VideoReceiveSettingsValueFromJson(
  Map<String, dynamic> json,
) => _VideoReceiveSettingsValue(
  maxQuality: $enumDecode(
    _$VideoReceiveSettingsMaxQualityEnumMap,
    json['maxQuality'],
  ),
);

Map<String, dynamic> _$VideoReceiveSettingsValueToJson(
  _VideoReceiveSettingsValue instance,
) => <String, dynamic>{
  'maxQuality': _$VideoReceiveSettingsMaxQualityEnumMap[instance.maxQuality]!,
};

const _$VideoReceiveSettingsMaxQualityEnumMap = {
  VideoReceiveSettingsMaxQuality.low: 'low',
  VideoReceiveSettingsMaxQuality.medium: 'medium',
  VideoReceiveSettingsMaxQuality.high: 'high',
};

Map<String, dynamic> _$VideoReceiveSettingsUpdateValueToJson(
  _VideoReceiveSettingsUpdateValue instance,
) => <String, dynamic>{
  'maxQuality':
      ?_$VideoReceiveSettingsMaxQualityUpdateEnumMap[instance.maxQuality],
};

const _$VideoReceiveSettingsMaxQualityUpdateEnumMap = {
  VideoReceiveSettingsMaxQualityUpdate.fromDefaults: 'fromDefaults',
  VideoReceiveSettingsMaxQualityUpdate.low: 'low',
  VideoReceiveSettingsMaxQualityUpdate.medium: 'medium',
  VideoReceiveSettingsMaxQualityUpdate.high: 'high',
};
