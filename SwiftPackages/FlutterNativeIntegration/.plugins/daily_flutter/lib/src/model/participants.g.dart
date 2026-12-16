// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'participants.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParticipantCounts _$ParticipantCountsFromJson(Map<String, dynamic> json) =>
    _ParticipantCounts(
      present: (json['present'] as num).toInt(),
      hidden: (json['hidden'] as num).toInt(),
    );

Map<String, dynamic> _$ParticipantCountsToJson(_ParticipantCounts instance) =>
    <String, dynamic>{'present': instance.present, 'hidden': instance.hidden};

_Participant _$ParticipantFromJson(Map<String, dynamic> json) => _Participant(
  id: ParticipantId.fromJson(json['id'] as String),
  info: ParticipantInfo.fromJson(json['info'] as Map<String, dynamic>),
  media: json['media'] == null
      ? null
      : ParticipantMedia.fromJson(json['media'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ParticipantToJson(_Participant instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'info': instance.info.toJson(),
      'media': ?instance.media?.toJson(),
    };

_ParticipantMedia _$ParticipantMediaFromJson(Map<String, dynamic> json) =>
    _ParticipantMedia(
      camera: ParticipantVideoInfo.fromJson(
        json['camera'] as Map<String, dynamic>,
      ),
      microphone: ParticipantAudioInfo.fromJson(
        json['microphone'] as Map<String, dynamic>,
      ),
      screenVideo: ParticipantVideoInfo.fromJson(
        json['screenVideo'] as Map<String, dynamic>,
      ),
      screenAudio: ParticipantAudioInfo.fromJson(
        json['screenAudio'] as Map<String, dynamic>,
      ),
      customAudio: _customAudioMapFromJson(
        json['customAudio'] as Map<String, dynamic>?,
      ),
      customVideo: _customVideoMapFromJson(
        json['customVideo'] as Map<String, dynamic>?,
      ),
    );

Map<String, dynamic> _$ParticipantMediaToJson(_ParticipantMedia instance) =>
    <String, dynamic>{
      'camera': instance.camera.toJson(),
      'microphone': instance.microphone.toJson(),
      'screenVideo': instance.screenVideo.toJson(),
      'screenAudio': instance.screenAudio.toJson(),
      'customAudio': _customAudioMapToJson(instance.customAudio),
      'customVideo': _customVideoMapToJson(instance.customVideo),
    };

_MediaStreamTrack _$MediaStreamTrackFromJson(Map<String, dynamic> json) =>
    _MediaStreamTrack(id: json['id'] as String);

Map<String, dynamic> _$MediaStreamTrackToJson(_MediaStreamTrack instance) =>
    <String, dynamic>{'id': instance.id};

_ParticipantVideoInfo _$ParticipantVideoInfoFromJson(
  Map<String, dynamic> json,
) => _ParticipantVideoInfo(
  state: $enumDecode(_$MediaStateEnumMap, json['state']),
  subscribed: $enumDecode(_$TrackSubscriptionStateEnumMap, json['subscribed']),
  track: json['track'] == null
      ? null
      : MediaStreamTrack.fromJson(json['track'] as Map<String, dynamic>),
  offReasons: (json['offReasons'] as List<dynamic>?)
      ?.map((e) => $enumDecode(_$MediaOffReasonEnumMap, e))
      .toSet(),
);

Map<String, dynamic> _$ParticipantVideoInfoToJson(
  _ParticipantVideoInfo instance,
) => <String, dynamic>{
  'state': _$MediaStateEnumMap[instance.state]!,
  'subscribed': _$TrackSubscriptionStateEnumMap[instance.subscribed]!,
  'track': ?instance.track?.toJson(),
  'offReasons': ?instance.offReasons
      ?.map((e) => _$MediaOffReasonEnumMap[e]!)
      .toList(),
};

const _$MediaStateEnumMap = {
  MediaState.blocked: 'blocked',
  MediaState.off: 'off',
  MediaState.receivable: 'receivable',
  MediaState.loading: 'loading',
  MediaState.playable: 'playable',
  MediaState.interrupted: 'interrupted',
};

const _$TrackSubscriptionStateEnumMap = {
  TrackSubscriptionState.subscribed: 'subscribed',
  TrackSubscriptionState.staged: 'staged',
  TrackSubscriptionState.unsubscribed: 'unsubscribed',
};

const _$MediaOffReasonEnumMap = {
  MediaOffReason.user: 'user',
  MediaOffReason.remoteMute: 'remoteMute',
  MediaOffReason.bandwidth: 'bandwidth',
  MediaOffReason.sendPermission: 'sendPermission',
  MediaOffReason.receivePermission: 'receivePermission',
};

_ParticipantAudioInfo _$ParticipantAudioInfoFromJson(
  Map<String, dynamic> json,
) => _ParticipantAudioInfo(
  state: $enumDecode(_$MediaStateEnumMap, json['state']),
  subscribed: $enumDecode(_$TrackSubscriptionStateEnumMap, json['subscribed']),
  track: json['track'] == null
      ? null
      : MediaStreamTrack.fromJson(json['track'] as Map<String, dynamic>),
  offReasons: (json['offReasons'] as List<dynamic>?)
      ?.map((e) => $enumDecode(_$MediaOffReasonEnumMap, e))
      .toSet(),
);

Map<String, dynamic> _$ParticipantAudioInfoToJson(
  _ParticipantAudioInfo instance,
) => <String, dynamic>{
  'state': _$MediaStateEnumMap[instance.state]!,
  'subscribed': _$TrackSubscriptionStateEnumMap[instance.subscribed]!,
  'track': ?instance.track?.toJson(),
  'offReasons': ?instance.offReasons
      ?.map((e) => _$MediaOffReasonEnumMap[e]!)
      .toList(),
};

_ParticipantInfo _$ParticipantInfoFromJson(Map<String, dynamic> json) =>
    _ParticipantInfo(
      joinedAt: dateTimeFromJson((json['joinedAt'] as num).toInt()),
      isLocal: json['isLocal'] as bool,
      isOwner: json['isOwner'] as bool,
      userId: json['userId'] as String?,
      username: json['userName'] as String?,
      permissions: json['permissions'] == null
          ? null
          : ParticipantPermissions.fromJson(
              json['permissions'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ParticipantInfoToJson(_ParticipantInfo instance) =>
    <String, dynamic>{
      'joinedAt': ?dateTimeToJson(instance.joinedAt),
      'isLocal': instance.isLocal,
      'isOwner': instance.isOwner,
      'userId': ?instance.userId,
      'userName': ?instance.username,
      'permissions': ?instance.permissions?.toJson(),
    };

_ParticipantPermissions _$ParticipantPermissionsFromJson(
  Map<String, dynamic> json,
) => _ParticipantPermissions(
  hasPresence: json['hasPresence'] as bool,
  canSend: (json['canSend'] as List<dynamic>)
      .map((e) => $enumDecode(_$CanSendPermissionEnumMap, e))
      .toSet(),
  canAdmin: (json['canAdmin'] as List<dynamic>)
      .map((e) => $enumDecode(_$CanAdminPermissionEnumMap, e))
      .toSet(),
  canReceive: CanReceivePermission.fromJson(
    json['canReceive'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ParticipantPermissionsToJson(
  _ParticipantPermissions instance,
) => <String, dynamic>{
  'hasPresence': instance.hasPresence,
  'canSend': instance.canSend.map((e) => e.toJson()).toList(),
  'canAdmin': instance.canAdmin.map((e) => e.toJson()).toList(),
  'canReceive': instance.canReceive.toJson(),
};

const _$CanSendPermissionEnumMap = {
  CanSendPermission.camera: 'camera',
  CanSendPermission.microphone: 'microphone',
  CanSendPermission.screenVideo: 'screenVideo',
  CanSendPermission.screenAudio: 'screenAudio',
  CanSendPermission.customVideo: 'customVideo',
  CanSendPermission.customAudio: 'customAudio',
};

const _$CanAdminPermissionEnumMap = {
  CanAdminPermission.participants: 'participants',
  CanAdminPermission.streaming: 'streaming',
  CanAdminPermission.transcription: 'transcription',
};

_CanReceivePermission _$CanReceivePermissionFromJson(
  Map<String, dynamic> json,
) => _CanReceivePermission(
  base: CanReceiveMediaPermissionFull.fromJson(
    json['base'] as Map<String, dynamic>,
  ),
  byUserId: (json['byUserId'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(
      k,
      CanReceiveMediaPermissionPartial.fromJson(e as Map<String, dynamic>),
    ),
  ),
  byParticipantId: (json['byParticipantId'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(
      k,
      CanReceiveMediaPermissionPartial.fromJson(e as Map<String, dynamic>),
    ),
  ),
);

Map<String, dynamic> _$CanReceivePermissionToJson(
  _CanReceivePermission instance,
) => <String, dynamic>{
  'base': instance.base.toJson(),
  'byUserId': ?instance.byUserId?.map((k, e) => MapEntry(k, e.toJson())),
  'byParticipantId': ?instance.byParticipantId?.map(
    (k, e) => MapEntry(k, e.toJson()),
  ),
};

_CanReceiveMediaPermissionFull _$CanReceiveMediaPermissionFullFromJson(
  Map<String, dynamic> json,
) => _CanReceiveMediaPermissionFull(
  camera: json['camera'] as bool,
  microphone: json['microphone'] as bool,
  screenVideo: json['screenVideo'] as bool,
  screenAudio: json['screenAudio'] as bool,
  customVideo: Map<String, bool>.from(json['customVideo'] as Map),
  customAudio: Map<String, bool>.from(json['customAudio'] as Map),
);

Map<String, dynamic> _$CanReceiveMediaPermissionFullToJson(
  _CanReceiveMediaPermissionFull instance,
) => <String, dynamic>{
  'camera': instance.camera,
  'microphone': instance.microphone,
  'screenVideo': instance.screenVideo,
  'screenAudio': instance.screenAudio,
  'customVideo': instance.customVideo,
  'customAudio': instance.customAudio,
};

_CanReceiveMediaPermissionPartial _$CanReceiveMediaPermissionPartialFromJson(
  Map<String, dynamic> json,
) => _CanReceiveMediaPermissionPartial(
  camera: json['camera'] as bool?,
  microphone: json['microphone'] as bool?,
  screenVideo: json['screenVideo'] as bool?,
  screenAudio: json['screenAudio'] as bool?,
  customVideo: (json['customVideo'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as bool),
  ),
  customAudio: (json['customAudio'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as bool),
  ),
);

Map<String, dynamic> _$CanReceiveMediaPermissionPartialToJson(
  _CanReceiveMediaPermissionPartial instance,
) => <String, dynamic>{
  'camera': ?instance.camera,
  'microphone': ?instance.microphone,
  'screenVideo': ?instance.screenVideo,
  'screenAudio': ?instance.screenAudio,
  'customVideo': ?instance.customVideo,
  'customAudio': ?instance.customAudio,
};

Map<String, dynamic> _$RemoteParticipantUpdateToJson(
  _RemoteParticipantUpdate instance,
) => <String, dynamic>{
  'permissions': ?instance.permissions?.toJson(),
  'inputsEnabled': ?instance.inputsEnabled?.toJson(),
};

Map<String, dynamic> _$ParticipantPermissionsUpdateToJson(
  _ParticipantPermissionsUpdate instance,
) => <String, dynamic>{
  'hasPresence': ?instance.hasPresence?.toJson(),
  'canSend': ?instance.canSend?.toJson(),
  'canAdmin': ?instance.canAdmin?.toJson(),
  'canReceive': ?instance.canReceive?.toJson(),
};

Map<String, dynamic> _$RemoteInputsEnabledUpdateToJson(
  _RemoteInputsEnabledUpdate instance,
) => <String, dynamic>{
  'microphone': ?instance.microphone,
  'camera': ?instance.camera,
  'screenShare': ?instance.screenShare,
};

Map<String, dynamic> _$CanReceivePermissionUpdateToJson(
  _CanReceivePermissionUpdate instance,
) => <String, dynamic>{
  'base': ?instance.base?.toJson(),
  'byUserId': ?instance.byUserId?.map((k, e) => MapEntry(k, e.toJson())),
  'byParticipantId': ?instance.byParticipantId?.map(
    (k, e) => MapEntry(k, e.toJson()),
  ),
};
