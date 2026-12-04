// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamingEndpoint {

 String get name; StreamingEndpointType get type; int get config;
/// Create a copy of StreamingEndpoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamingEndpointCopyWith<StreamingEndpoint> get copyWith => _$StreamingEndpointCopyWithImpl<StreamingEndpoint>(this as StreamingEndpoint, _$identity);

  /// Serializes this StreamingEndpoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StreamingEndpoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingEndpoint&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.config, _this.config) || other.config == _this.config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StreamingEndpoint;
  return Object.hash(runtimeType,_this.name,_this.type,_this.config);
}

@override
String toString() {
  final _this = this as StreamingEndpoint;
  return 'StreamingEndpoint(name: ${_this.name}, type: ${_this.type}, config: ${_this.config})';
}


}

/// @nodoc
abstract mixin class $StreamingEndpointCopyWith<$Res>  {
  factory $StreamingEndpointCopyWith(StreamingEndpoint value, $Res Function(StreamingEndpoint) _then) = _$StreamingEndpointCopyWithImpl;
@useResult
$Res call({
 String name, StreamingEndpointType type, int config
});




}
/// @nodoc
class _$StreamingEndpointCopyWithImpl<$Res>
    implements $StreamingEndpointCopyWith<$Res> {
  _$StreamingEndpointCopyWithImpl(this._self, this._then);

  final StreamingEndpoint _self;
  final $Res Function(StreamingEndpoint) _then;

/// Create a copy of StreamingEndpoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? config = null,}) {
  return _then(StreamingEndpoint(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StreamingEndpointType,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamingEndpoint].
extension StreamingEndpointPatterns on StreamingEndpoint {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamingEndpoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamingEndpoint() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamingEndpoint value)  $default,){
final _that = this;
switch (_that) {
case _StreamingEndpoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamingEndpoint value)?  $default,){
final _that = this;
switch (_that) {
case _StreamingEndpoint() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  StreamingEndpointType type,  int config)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamingEndpoint() when $default != null:
return $default(_that.name,_that.type,_that.config);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  StreamingEndpointType type,  int config)  $default,) {final _that = this;
switch (_that) {
case _StreamingEndpoint():
return $default(_that.name,_that.type,_that.config);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  StreamingEndpointType type,  int config)?  $default,) {final _that = this;
switch (_that) {
case _StreamingEndpoint() when $default != null:
return $default(_that.name,_that.type,_that.config);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamingEndpoint implements StreamingEndpoint {
  const _StreamingEndpoint({required this.name, required this.type, required this.config});
  factory _StreamingEndpoint.fromJson(Map<String, dynamic> json) => _$StreamingEndpointFromJson(json);

@override final  String name;
@override final  StreamingEndpointType type;
@override final  int config;

/// Create a copy of StreamingEndpoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamingEndpointCopyWith<_StreamingEndpoint> get copyWith => __$StreamingEndpointCopyWithImpl<_StreamingEndpoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamingEndpointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamingEndpoint&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.config, config) || other.config == config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,type,config);
}

@override
String toString() {
    return 'StreamingEndpoint(name: $name, type: $type, config: $config)';
}


}

/// @nodoc
abstract mixin class _$StreamingEndpointCopyWith<$Res> implements $StreamingEndpointCopyWith<$Res> {
  factory _$StreamingEndpointCopyWith(_StreamingEndpoint value, $Res Function(_StreamingEndpoint) _then) = __$StreamingEndpointCopyWithImpl;
@override @useResult
$Res call({
 String name, StreamingEndpointType type, int config
});




}
/// @nodoc
class __$StreamingEndpointCopyWithImpl<$Res>
    implements _$StreamingEndpointCopyWith<$Res> {
  __$StreamingEndpointCopyWithImpl(this._self, this._then);

  final _StreamingEndpoint _self;
  final $Res Function(_StreamingEndpoint) _then;

/// Create a copy of StreamingEndpoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? config = null,}) {
  return _then(_StreamingEndpoint(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StreamingEndpointType,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CallConfig {

/// The name of the room.
 String get roomName;/// An optional displayed username that clients will initially assigned when connecting to the room. Clients can
/// change their username using [CallClient.setUsername].
 String? get initialUserName;/// The current user's ID.
 String? get userId;/// Whether the current user is the owner of this room.
///
/// See [Meeting owner privileges](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-owner-privileges).
 bool get isOwner;/// Whether participants' camera will initially be enabled by default when joining the room.
 bool get initialCameraEnabled;/// Whether participants' microphone will initially be enabled by default when joining the room.
 bool get initialMicrophoneEnabled;/// The recording mode set for the room.
///
/// See [recording documentation](https://docs.daily.co/guides/products/live-streaming-recording/recording-calls-with-the-daily-api) for more information.
 RecordingMode get recordingMode;/// If set, users will be unable to join the room after this time.
@JsonKey(fromJson: _dateTimeFromInt) DateTime? get roomExpiration;/// If set, tokens to enter private rooms expire after this duration.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
@JsonKey(fromJson: _durationFromInt) Duration? get tokenExpiration;/// If set, the room cannot be entered before this time.
@JsonKey(fromJson: _dateTimeFromInt) DateTime? get roomNotBefore;/// If set, tokens to enter private rooms cannot be used before this time.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
@JsonKey(fromJson: _dateTimeFromInt) DateTime? get tokenNotBefore;/// Whether or not all users are ejected from the room when it expires.
 bool get ejectAtRoomExpiration;/// Whether or not a user that entered a private room using a token will be ejected when their token expires.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
 bool get ejectAtTokenExpiration;/// Initial default permissions for a non-meeting-owner participant joining a call.
 ParticipantPermissions get permissionsOnJoin;/// Default streaming endpoints for the room.
///
/// See [StreamingSettings].
 List<StreamingEndpoint> get defaultStreamingEndpoints;/// If true, logging is limited to reduce performance overhead.
 bool get terseLoggingEnabled;
/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallConfigCopyWith<CallConfig> get copyWith => _$CallConfigCopyWithImpl<CallConfig>(this as CallConfig, _$identity);

  /// Serializes this CallConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallConfig&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.initialUserName, _this.initialUserName) || other.initialUserName == _this.initialUserName)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner)&&(identical(other.initialCameraEnabled, _this.initialCameraEnabled) || other.initialCameraEnabled == _this.initialCameraEnabled)&&(identical(other.initialMicrophoneEnabled, _this.initialMicrophoneEnabled) || other.initialMicrophoneEnabled == _this.initialMicrophoneEnabled)&&(identical(other.recordingMode, _this.recordingMode) || other.recordingMode == _this.recordingMode)&&(identical(other.roomExpiration, _this.roomExpiration) || other.roomExpiration == _this.roomExpiration)&&(identical(other.tokenExpiration, _this.tokenExpiration) || other.tokenExpiration == _this.tokenExpiration)&&(identical(other.roomNotBefore, _this.roomNotBefore) || other.roomNotBefore == _this.roomNotBefore)&&(identical(other.tokenNotBefore, _this.tokenNotBefore) || other.tokenNotBefore == _this.tokenNotBefore)&&(identical(other.ejectAtRoomExpiration, _this.ejectAtRoomExpiration) || other.ejectAtRoomExpiration == _this.ejectAtRoomExpiration)&&(identical(other.ejectAtTokenExpiration, _this.ejectAtTokenExpiration) || other.ejectAtTokenExpiration == _this.ejectAtTokenExpiration)&&(identical(other.permissionsOnJoin, _this.permissionsOnJoin) || other.permissionsOnJoin == _this.permissionsOnJoin)&&const DeepCollectionEquality().equals(other.defaultStreamingEndpoints, _this.defaultStreamingEndpoints)&&(identical(other.terseLoggingEnabled, _this.terseLoggingEnabled) || other.terseLoggingEnabled == _this.terseLoggingEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallConfig;
  return Object.hash(runtimeType,_this.roomName,_this.initialUserName,_this.userId,_this.isOwner,_this.initialCameraEnabled,_this.initialMicrophoneEnabled,_this.recordingMode,_this.roomExpiration,_this.tokenExpiration,_this.roomNotBefore,_this.tokenNotBefore,_this.ejectAtRoomExpiration,_this.ejectAtTokenExpiration,_this.permissionsOnJoin,const DeepCollectionEquality().hash(_this.defaultStreamingEndpoints),_this.terseLoggingEnabled);
}

@override
String toString() {
  final _this = this as CallConfig;
  return 'CallConfig(roomName: ${_this.roomName}, initialUserName: ${_this.initialUserName}, userId: ${_this.userId}, isOwner: ${_this.isOwner}, initialCameraEnabled: ${_this.initialCameraEnabled}, initialMicrophoneEnabled: ${_this.initialMicrophoneEnabled}, recordingMode: ${_this.recordingMode}, roomExpiration: ${_this.roomExpiration}, tokenExpiration: ${_this.tokenExpiration}, roomNotBefore: ${_this.roomNotBefore}, tokenNotBefore: ${_this.tokenNotBefore}, ejectAtRoomExpiration: ${_this.ejectAtRoomExpiration}, ejectAtTokenExpiration: ${_this.ejectAtTokenExpiration}, permissionsOnJoin: ${_this.permissionsOnJoin}, defaultStreamingEndpoints: ${_this.defaultStreamingEndpoints}, terseLoggingEnabled: ${_this.terseLoggingEnabled})';
}


}

/// @nodoc
abstract mixin class $CallConfigCopyWith<$Res>  {
  factory $CallConfigCopyWith(CallConfig value, $Res Function(CallConfig) _then) = _$CallConfigCopyWithImpl;
@useResult
$Res call({
 String roomName, String? initialUserName, String? userId, bool isOwner, bool initialCameraEnabled, bool initialMicrophoneEnabled, RecordingMode recordingMode,@JsonKey(fromJson: _dateTimeFromInt) DateTime? roomExpiration,@JsonKey(fromJson: _durationFromInt) Duration? tokenExpiration,@JsonKey(fromJson: _dateTimeFromInt) DateTime? roomNotBefore,@JsonKey(fromJson: _dateTimeFromInt) DateTime? tokenNotBefore, bool ejectAtRoomExpiration, bool ejectAtTokenExpiration, ParticipantPermissions permissionsOnJoin, List<StreamingEndpoint> defaultStreamingEndpoints, bool terseLoggingEnabled
});


$ParticipantPermissionsCopyWith<$Res> get permissionsOnJoin;

}
/// @nodoc
class _$CallConfigCopyWithImpl<$Res>
    implements $CallConfigCopyWith<$Res> {
  _$CallConfigCopyWithImpl(this._self, this._then);

  final CallConfig _self;
  final $Res Function(CallConfig) _then;

/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roomName = null,Object? initialUserName = freezed,Object? userId = freezed,Object? isOwner = null,Object? initialCameraEnabled = null,Object? initialMicrophoneEnabled = null,Object? recordingMode = null,Object? roomExpiration = freezed,Object? tokenExpiration = freezed,Object? roomNotBefore = freezed,Object? tokenNotBefore = freezed,Object? ejectAtRoomExpiration = null,Object? ejectAtTokenExpiration = null,Object? permissionsOnJoin = null,Object? defaultStreamingEndpoints = null,Object? terseLoggingEnabled = null,}) {
  return _then(CallConfig(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,initialUserName: freezed == initialUserName ? _self.initialUserName : initialUserName // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,initialCameraEnabled: null == initialCameraEnabled ? _self.initialCameraEnabled : initialCameraEnabled // ignore: cast_nullable_to_non_nullable
as bool,initialMicrophoneEnabled: null == initialMicrophoneEnabled ? _self.initialMicrophoneEnabled : initialMicrophoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,recordingMode: null == recordingMode ? _self.recordingMode : recordingMode // ignore: cast_nullable_to_non_nullable
as RecordingMode,roomExpiration: freezed == roomExpiration ? _self.roomExpiration : roomExpiration // ignore: cast_nullable_to_non_nullable
as DateTime?,tokenExpiration: freezed == tokenExpiration ? _self.tokenExpiration : tokenExpiration // ignore: cast_nullable_to_non_nullable
as Duration?,roomNotBefore: freezed == roomNotBefore ? _self.roomNotBefore : roomNotBefore // ignore: cast_nullable_to_non_nullable
as DateTime?,tokenNotBefore: freezed == tokenNotBefore ? _self.tokenNotBefore : tokenNotBefore // ignore: cast_nullable_to_non_nullable
as DateTime?,ejectAtRoomExpiration: null == ejectAtRoomExpiration ? _self.ejectAtRoomExpiration : ejectAtRoomExpiration // ignore: cast_nullable_to_non_nullable
as bool,ejectAtTokenExpiration: null == ejectAtTokenExpiration ? _self.ejectAtTokenExpiration : ejectAtTokenExpiration // ignore: cast_nullable_to_non_nullable
as bool,permissionsOnJoin: null == permissionsOnJoin ? _self.permissionsOnJoin : permissionsOnJoin // ignore: cast_nullable_to_non_nullable
as ParticipantPermissions,defaultStreamingEndpoints: null == defaultStreamingEndpoints ? _self.defaultStreamingEndpoints : defaultStreamingEndpoints // ignore: cast_nullable_to_non_nullable
as List<StreamingEndpoint>,terseLoggingEnabled: null == terseLoggingEnabled ? _self.terseLoggingEnabled : terseLoggingEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantPermissionsCopyWith<$Res> get permissionsOnJoin {
  
  return $ParticipantPermissionsCopyWith<$Res>(_self.permissionsOnJoin, (value) {
    return _then(_self.copyWith(permissionsOnJoin: value));
  });
}
}


/// Adds pattern-matching-related methods to [CallConfig].
extension CallConfigPatterns on CallConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallConfig value)  $default,){
final _that = this;
switch (_that) {
case _CallConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallConfig value)?  $default,){
final _that = this;
switch (_that) {
case _CallConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roomName,  String? initialUserName,  String? userId,  bool isOwner,  bool initialCameraEnabled,  bool initialMicrophoneEnabled,  RecordingMode recordingMode, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomExpiration, @JsonKey(fromJson: _durationFromInt)  Duration? tokenExpiration, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomNotBefore, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? tokenNotBefore,  bool ejectAtRoomExpiration,  bool ejectAtTokenExpiration,  ParticipantPermissions permissionsOnJoin,  List<StreamingEndpoint> defaultStreamingEndpoints,  bool terseLoggingEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallConfig() when $default != null:
return $default(_that.roomName,_that.initialUserName,_that.userId,_that.isOwner,_that.initialCameraEnabled,_that.initialMicrophoneEnabled,_that.recordingMode,_that.roomExpiration,_that.tokenExpiration,_that.roomNotBefore,_that.tokenNotBefore,_that.ejectAtRoomExpiration,_that.ejectAtTokenExpiration,_that.permissionsOnJoin,_that.defaultStreamingEndpoints,_that.terseLoggingEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roomName,  String? initialUserName,  String? userId,  bool isOwner,  bool initialCameraEnabled,  bool initialMicrophoneEnabled,  RecordingMode recordingMode, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomExpiration, @JsonKey(fromJson: _durationFromInt)  Duration? tokenExpiration, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomNotBefore, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? tokenNotBefore,  bool ejectAtRoomExpiration,  bool ejectAtTokenExpiration,  ParticipantPermissions permissionsOnJoin,  List<StreamingEndpoint> defaultStreamingEndpoints,  bool terseLoggingEnabled)  $default,) {final _that = this;
switch (_that) {
case _CallConfig():
return $default(_that.roomName,_that.initialUserName,_that.userId,_that.isOwner,_that.initialCameraEnabled,_that.initialMicrophoneEnabled,_that.recordingMode,_that.roomExpiration,_that.tokenExpiration,_that.roomNotBefore,_that.tokenNotBefore,_that.ejectAtRoomExpiration,_that.ejectAtTokenExpiration,_that.permissionsOnJoin,_that.defaultStreamingEndpoints,_that.terseLoggingEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roomName,  String? initialUserName,  String? userId,  bool isOwner,  bool initialCameraEnabled,  bool initialMicrophoneEnabled,  RecordingMode recordingMode, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomExpiration, @JsonKey(fromJson: _durationFromInt)  Duration? tokenExpiration, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? roomNotBefore, @JsonKey(fromJson: _dateTimeFromInt)  DateTime? tokenNotBefore,  bool ejectAtRoomExpiration,  bool ejectAtTokenExpiration,  ParticipantPermissions permissionsOnJoin,  List<StreamingEndpoint> defaultStreamingEndpoints,  bool terseLoggingEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CallConfig() when $default != null:
return $default(_that.roomName,_that.initialUserName,_that.userId,_that.isOwner,_that.initialCameraEnabled,_that.initialMicrophoneEnabled,_that.recordingMode,_that.roomExpiration,_that.tokenExpiration,_that.roomNotBefore,_that.tokenNotBefore,_that.ejectAtRoomExpiration,_that.ejectAtTokenExpiration,_that.permissionsOnJoin,_that.defaultStreamingEndpoints,_that.terseLoggingEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallConfig implements CallConfig {
  const _CallConfig({required this.roomName, this.initialUserName, this.userId, required this.isOwner, required this.initialCameraEnabled, required this.initialMicrophoneEnabled, required this.recordingMode, @JsonKey(fromJson: _dateTimeFromInt) this.roomExpiration, @JsonKey(fromJson: _durationFromInt) this.tokenExpiration, @JsonKey(fromJson: _dateTimeFromInt) this.roomNotBefore, @JsonKey(fromJson: _dateTimeFromInt) this.tokenNotBefore, required this.ejectAtRoomExpiration, required this.ejectAtTokenExpiration, required this.permissionsOnJoin,  List<StreamingEndpoint> defaultStreamingEndpoints = const [], required this.terseLoggingEnabled}): _defaultStreamingEndpoints = defaultStreamingEndpoints;
  factory _CallConfig.fromJson(Map<String, dynamic> json) => _$CallConfigFromJson(json);

/// The name of the room.
@override final  String roomName;
/// An optional displayed username that clients will initially assigned when connecting to the room. Clients can
/// change their username using [CallClient.setUsername].
@override final  String? initialUserName;
/// The current user's ID.
@override final  String? userId;
/// Whether the current user is the owner of this room.
///
/// See [Meeting owner privileges](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-owner-privileges).
@override final  bool isOwner;
/// Whether participants' camera will initially be enabled by default when joining the room.
@override final  bool initialCameraEnabled;
/// Whether participants' microphone will initially be enabled by default when joining the room.
@override final  bool initialMicrophoneEnabled;
/// The recording mode set for the room.
///
/// See [recording documentation](https://docs.daily.co/guides/products/live-streaming-recording/recording-calls-with-the-daily-api) for more information.
@override final  RecordingMode recordingMode;
/// If set, users will be unable to join the room after this time.
@override@JsonKey(fromJson: _dateTimeFromInt) final  DateTime? roomExpiration;
/// If set, tokens to enter private rooms expire after this duration.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
@override@JsonKey(fromJson: _durationFromInt) final  Duration? tokenExpiration;
/// If set, the room cannot be entered before this time.
@override@JsonKey(fromJson: _dateTimeFromInt) final  DateTime? roomNotBefore;
/// If set, tokens to enter private rooms cannot be used before this time.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
@override@JsonKey(fromJson: _dateTimeFromInt) final  DateTime? tokenNotBefore;
/// Whether or not all users are ejected from the room when it expires.
@override final  bool ejectAtRoomExpiration;
/// Whether or not a user that entered a private room using a token will be ejected when their token expires.
///
/// See [Meeting tokens](https://docs.daily.co/guides/configurations-and-settings/controlling-who-joins-a-meeting#meeting-tokens).
@override final  bool ejectAtTokenExpiration;
/// Initial default permissions for a non-meeting-owner participant joining a call.
@override final  ParticipantPermissions permissionsOnJoin;
/// Default streaming endpoints for the room.
///
/// See [StreamingSettings].
 final  List<StreamingEndpoint> _defaultStreamingEndpoints;
/// Default streaming endpoints for the room.
///
/// See [StreamingSettings].
@override@JsonKey() List<StreamingEndpoint> get defaultStreamingEndpoints {
  if (_defaultStreamingEndpoints is EqualUnmodifiableListView) return _defaultStreamingEndpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultStreamingEndpoints);
}

/// If true, logging is limited to reduce performance overhead.
@override final  bool terseLoggingEnabled;

/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallConfigCopyWith<_CallConfig> get copyWith => __$CallConfigCopyWithImpl<_CallConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallConfig&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.initialUserName, initialUserName) || other.initialUserName == initialUserName)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.initialCameraEnabled, initialCameraEnabled) || other.initialCameraEnabled == initialCameraEnabled)&&(identical(other.initialMicrophoneEnabled, initialMicrophoneEnabled) || other.initialMicrophoneEnabled == initialMicrophoneEnabled)&&(identical(other.recordingMode, recordingMode) || other.recordingMode == recordingMode)&&(identical(other.roomExpiration, roomExpiration) || other.roomExpiration == roomExpiration)&&(identical(other.tokenExpiration, tokenExpiration) || other.tokenExpiration == tokenExpiration)&&(identical(other.roomNotBefore, roomNotBefore) || other.roomNotBefore == roomNotBefore)&&(identical(other.tokenNotBefore, tokenNotBefore) || other.tokenNotBefore == tokenNotBefore)&&(identical(other.ejectAtRoomExpiration, ejectAtRoomExpiration) || other.ejectAtRoomExpiration == ejectAtRoomExpiration)&&(identical(other.ejectAtTokenExpiration, ejectAtTokenExpiration) || other.ejectAtTokenExpiration == ejectAtTokenExpiration)&&(identical(other.permissionsOnJoin, permissionsOnJoin) || other.permissionsOnJoin == permissionsOnJoin)&&const DeepCollectionEquality().equals(other.defaultStreamingEndpoints, _defaultStreamingEndpoints)&&(identical(other.terseLoggingEnabled, terseLoggingEnabled) || other.terseLoggingEnabled == terseLoggingEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roomName,initialUserName,userId,isOwner,initialCameraEnabled,initialMicrophoneEnabled,recordingMode,roomExpiration,tokenExpiration,roomNotBefore,tokenNotBefore,ejectAtRoomExpiration,ejectAtTokenExpiration,permissionsOnJoin,const DeepCollectionEquality().hash(_defaultStreamingEndpoints),terseLoggingEnabled);
}

@override
String toString() {
    return 'CallConfig(roomName: $roomName, initialUserName: $initialUserName, userId: $userId, isOwner: $isOwner, initialCameraEnabled: $initialCameraEnabled, initialMicrophoneEnabled: $initialMicrophoneEnabled, recordingMode: $recordingMode, roomExpiration: $roomExpiration, tokenExpiration: $tokenExpiration, roomNotBefore: $roomNotBefore, tokenNotBefore: $tokenNotBefore, ejectAtRoomExpiration: $ejectAtRoomExpiration, ejectAtTokenExpiration: $ejectAtTokenExpiration, permissionsOnJoin: $permissionsOnJoin, defaultStreamingEndpoints: $defaultStreamingEndpoints, terseLoggingEnabled: $terseLoggingEnabled)';
}


}

/// @nodoc
abstract mixin class _$CallConfigCopyWith<$Res> implements $CallConfigCopyWith<$Res> {
  factory _$CallConfigCopyWith(_CallConfig value, $Res Function(_CallConfig) _then) = __$CallConfigCopyWithImpl;
@override @useResult
$Res call({
 String roomName, String? initialUserName, String? userId, bool isOwner, bool initialCameraEnabled, bool initialMicrophoneEnabled, RecordingMode recordingMode,@JsonKey(fromJson: _dateTimeFromInt) DateTime? roomExpiration,@JsonKey(fromJson: _durationFromInt) Duration? tokenExpiration,@JsonKey(fromJson: _dateTimeFromInt) DateTime? roomNotBefore,@JsonKey(fromJson: _dateTimeFromInt) DateTime? tokenNotBefore, bool ejectAtRoomExpiration, bool ejectAtTokenExpiration, ParticipantPermissions permissionsOnJoin, List<StreamingEndpoint> defaultStreamingEndpoints, bool terseLoggingEnabled
});


@override $ParticipantPermissionsCopyWith<$Res> get permissionsOnJoin;

}
/// @nodoc
class __$CallConfigCopyWithImpl<$Res>
    implements _$CallConfigCopyWith<$Res> {
  __$CallConfigCopyWithImpl(this._self, this._then);

  final _CallConfig _self;
  final $Res Function(_CallConfig) _then;

/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roomName = null,Object? initialUserName = freezed,Object? userId = freezed,Object? isOwner = null,Object? initialCameraEnabled = null,Object? initialMicrophoneEnabled = null,Object? recordingMode = null,Object? roomExpiration = freezed,Object? tokenExpiration = freezed,Object? roomNotBefore = freezed,Object? tokenNotBefore = freezed,Object? ejectAtRoomExpiration = null,Object? ejectAtTokenExpiration = null,Object? permissionsOnJoin = null,Object? defaultStreamingEndpoints = null,Object? terseLoggingEnabled = null,}) {
  return _then(_CallConfig(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,initialUserName: freezed == initialUserName ? _self.initialUserName : initialUserName // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,initialCameraEnabled: null == initialCameraEnabled ? _self.initialCameraEnabled : initialCameraEnabled // ignore: cast_nullable_to_non_nullable
as bool,initialMicrophoneEnabled: null == initialMicrophoneEnabled ? _self.initialMicrophoneEnabled : initialMicrophoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,recordingMode: null == recordingMode ? _self.recordingMode : recordingMode // ignore: cast_nullable_to_non_nullable
as RecordingMode,roomExpiration: freezed == roomExpiration ? _self.roomExpiration : roomExpiration // ignore: cast_nullable_to_non_nullable
as DateTime?,tokenExpiration: freezed == tokenExpiration ? _self.tokenExpiration : tokenExpiration // ignore: cast_nullable_to_non_nullable
as Duration?,roomNotBefore: freezed == roomNotBefore ? _self.roomNotBefore : roomNotBefore // ignore: cast_nullable_to_non_nullable
as DateTime?,tokenNotBefore: freezed == tokenNotBefore ? _self.tokenNotBefore : tokenNotBefore // ignore: cast_nullable_to_non_nullable
as DateTime?,ejectAtRoomExpiration: null == ejectAtRoomExpiration ? _self.ejectAtRoomExpiration : ejectAtRoomExpiration // ignore: cast_nullable_to_non_nullable
as bool,ejectAtTokenExpiration: null == ejectAtTokenExpiration ? _self.ejectAtTokenExpiration : ejectAtTokenExpiration // ignore: cast_nullable_to_non_nullable
as bool,permissionsOnJoin: null == permissionsOnJoin ? _self.permissionsOnJoin : permissionsOnJoin // ignore: cast_nullable_to_non_nullable
as ParticipantPermissions,defaultStreamingEndpoints: null == defaultStreamingEndpoints ? _self._defaultStreamingEndpoints : defaultStreamingEndpoints // ignore: cast_nullable_to_non_nullable
as List<StreamingEndpoint>,terseLoggingEnabled: null == terseLoggingEnabled ? _self.terseLoggingEnabled : terseLoggingEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CallConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantPermissionsCopyWith<$Res> get permissionsOnJoin {
  
  return $ParticipantPermissionsCopyWith<$Res>(_self.permissionsOnJoin, (value) {
    return _then(_self.copyWith(permissionsOnJoin: value));
  });
}
}

// dart format on
