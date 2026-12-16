// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'devices.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceId {

 String get id;
/// Create a copy of DeviceId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceIdCopyWith<DeviceId> get copyWith => _$DeviceIdCopyWithImpl<DeviceId>(this as DeviceId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceId&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as DeviceId;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as DeviceId;
  return 'DeviceId(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DeviceIdCopyWith<$Res>  {
  factory $DeviceIdCopyWith(DeviceId value, $Res Function(DeviceId) _then) = _$DeviceIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeviceIdCopyWithImpl<$Res>
    implements $DeviceIdCopyWith<$Res> {
  _$DeviceIdCopyWithImpl(this._self, this._then);

  final DeviceId _self;
  final $Res Function(DeviceId) _then;

/// Create a copy of DeviceId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(DeviceId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceId].
extension DeviceIdPatterns on DeviceId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceId value)  $default,){
final _that = this;
switch (_that) {
case _DeviceId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceId value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceId() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id)  $default,) {final _that = this;
switch (_that) {
case _DeviceId():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id)?  $default,) {final _that = this;
switch (_that) {
case _DeviceId() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceId extends DeviceId {
  const _DeviceId(this.id): super._();
  

@override final  String id;

/// Create a copy of DeviceId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceIdCopyWith<_DeviceId> get copyWith => __$DeviceIdCopyWithImpl<_DeviceId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceId&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DeviceId(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeviceIdCopyWith<$Res> implements $DeviceIdCopyWith<$Res> {
  factory _$DeviceIdCopyWith(_DeviceId value, $Res Function(_DeviceId) _then) = __$DeviceIdCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeviceIdCopyWithImpl<$Res>
    implements _$DeviceIdCopyWith<$Res> {
  __$DeviceIdCopyWithImpl(this._self, this._then);

  final _DeviceId _self;
  final $Res Function(_DeviceId) _then;

/// Create a copy of DeviceId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeviceId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DeviceGroupId {

 String get id;
/// Create a copy of DeviceGroupId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceGroupIdCopyWith<DeviceGroupId> get copyWith => _$DeviceGroupIdCopyWithImpl<DeviceGroupId>(this as DeviceGroupId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceGroupId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceGroupId&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as DeviceGroupId;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as DeviceGroupId;
  return 'DeviceGroupId(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DeviceGroupIdCopyWith<$Res>  {
  factory $DeviceGroupIdCopyWith(DeviceGroupId value, $Res Function(DeviceGroupId) _then) = _$DeviceGroupIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeviceGroupIdCopyWithImpl<$Res>
    implements $DeviceGroupIdCopyWith<$Res> {
  _$DeviceGroupIdCopyWithImpl(this._self, this._then);

  final DeviceGroupId _self;
  final $Res Function(DeviceGroupId) _then;

/// Create a copy of DeviceGroupId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(DeviceGroupId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceGroupId].
extension DeviceGroupIdPatterns on DeviceGroupId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceGroupId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceGroupId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceGroupId value)  $default,){
final _that = this;
switch (_that) {
case _DeviceGroupId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceGroupId value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceGroupId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceGroupId() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id)  $default,) {final _that = this;
switch (_that) {
case _DeviceGroupId():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id)?  $default,) {final _that = this;
switch (_that) {
case _DeviceGroupId() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceGroupId extends DeviceGroupId {
  const _DeviceGroupId(this.id): super._();
  

@override final  String id;

/// Create a copy of DeviceGroupId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceGroupIdCopyWith<_DeviceGroupId> get copyWith => __$DeviceGroupIdCopyWithImpl<_DeviceGroupId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceGroupId&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DeviceGroupId(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeviceGroupIdCopyWith<$Res> implements $DeviceGroupIdCopyWith<$Res> {
  factory _$DeviceGroupIdCopyWith(_DeviceGroupId value, $Res Function(_DeviceGroupId) _then) = __$DeviceGroupIdCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeviceGroupIdCopyWithImpl<$Res>
    implements _$DeviceGroupIdCopyWith<$Res> {
  __$DeviceGroupIdCopyWithImpl(this._self, this._then);

  final _DeviceGroupId _self;
  final $Res Function(_DeviceGroupId) _then;

/// Create a copy of DeviceGroupId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeviceGroupId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Devices {

/// List of all available camera devices.
 List<Device> get camera;/// List of all available input audio devices.
 List<Device> get microphone;/// List of all available output audio devices.
 List<Device> get speaker;/// List of all available input/output audio devices.
 List<Device> get audio;
/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicesCopyWith<Devices> get copyWith => _$DevicesCopyWithImpl<Devices>(this as Devices, _$identity);

  /// Serializes this Devices to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Devices;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Devices&&const DeepCollectionEquality().equals(other.camera, _this.camera)&&const DeepCollectionEquality().equals(other.microphone, _this.microphone)&&const DeepCollectionEquality().equals(other.speaker, _this.speaker)&&const DeepCollectionEquality().equals(other.audio, _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Devices;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.camera),const DeepCollectionEquality().hash(_this.microphone),const DeepCollectionEquality().hash(_this.speaker),const DeepCollectionEquality().hash(_this.audio));
}

@override
String toString() {
  final _this = this as Devices;
  return 'Devices(camera: ${_this.camera}, microphone: ${_this.microphone}, speaker: ${_this.speaker}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $DevicesCopyWith<$Res>  {
  factory $DevicesCopyWith(Devices value, $Res Function(Devices) _then) = _$DevicesCopyWithImpl;
@useResult
$Res call({
 List<Device> camera, List<Device> microphone, List<Device> speaker, List<Device> audio
});




}
/// @nodoc
class _$DevicesCopyWithImpl<$Res>
    implements $DevicesCopyWith<$Res> {
  _$DevicesCopyWithImpl(this._self, this._then);

  final Devices _self;
  final $Res Function(Devices) _then;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = null,Object? microphone = null,Object? speaker = null,Object? audio = null,}) {
  return _then(Devices(
camera: null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as List<Device>,microphone: null == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as List<Device>,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as List<Device>,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as List<Device>,
  ));
}

}


/// Adds pattern-matching-related methods to [Devices].
extension DevicesPatterns on Devices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Devices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Devices() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Devices value)  $default,){
final _that = this;
switch (_that) {
case _Devices():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Devices value)?  $default,){
final _that = this;
switch (_that) {
case _Devices() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Device> camera,  List<Device> microphone,  List<Device> speaker,  List<Device> audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Devices() when $default != null:
return $default(_that.camera,_that.microphone,_that.speaker,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Device> camera,  List<Device> microphone,  List<Device> speaker,  List<Device> audio)  $default,) {final _that = this;
switch (_that) {
case _Devices():
return $default(_that.camera,_that.microphone,_that.speaker,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Device> camera,  List<Device> microphone,  List<Device> speaker,  List<Device> audio)?  $default,) {final _that = this;
switch (_that) {
case _Devices() when $default != null:
return $default(_that.camera,_that.microphone,_that.speaker,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Devices extends Devices {
  const _Devices({required  List<Device> camera, required  List<Device> microphone, required  List<Device> speaker, required  List<Device> audio}): _camera = camera,_microphone = microphone,_speaker = speaker,_audio = audio,super._();
  factory _Devices.fromJson(Map<String, dynamic> json) => _$DevicesFromJson(json);

/// List of all available camera devices.
 final  List<Device> _camera;
/// List of all available camera devices.
@override List<Device> get camera {
  if (_camera is EqualUnmodifiableListView) return _camera;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_camera);
}

/// List of all available input audio devices.
 final  List<Device> _microphone;
/// List of all available input audio devices.
@override List<Device> get microphone {
  if (_microphone is EqualUnmodifiableListView) return _microphone;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_microphone);
}

/// List of all available output audio devices.
 final  List<Device> _speaker;
/// List of all available output audio devices.
@override List<Device> get speaker {
  if (_speaker is EqualUnmodifiableListView) return _speaker;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_speaker);
}

/// List of all available input/output audio devices.
 final  List<Device> _audio;
/// List of all available input/output audio devices.
@override List<Device> get audio {
  if (_audio is EqualUnmodifiableListView) return _audio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audio);
}


/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DevicesCopyWith<_Devices> get copyWith => __$DevicesCopyWithImpl<_Devices>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DevicesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Devices&&const DeepCollectionEquality().equals(other.camera, _camera)&&const DeepCollectionEquality().equals(other.microphone, _microphone)&&const DeepCollectionEquality().equals(other.speaker, _speaker)&&const DeepCollectionEquality().equals(other.audio, _audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_camera),const DeepCollectionEquality().hash(_microphone),const DeepCollectionEquality().hash(_speaker),const DeepCollectionEquality().hash(_audio));
}

@override
String toString() {
    return 'Devices(camera: $camera, microphone: $microphone, speaker: $speaker, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$DevicesCopyWith<$Res> implements $DevicesCopyWith<$Res> {
  factory _$DevicesCopyWith(_Devices value, $Res Function(_Devices) _then) = __$DevicesCopyWithImpl;
@override @useResult
$Res call({
 List<Device> camera, List<Device> microphone, List<Device> speaker, List<Device> audio
});




}
/// @nodoc
class __$DevicesCopyWithImpl<$Res>
    implements _$DevicesCopyWith<$Res> {
  __$DevicesCopyWithImpl(this._self, this._then);

  final _Devices _self;
  final $Res Function(_Devices) _then;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = null,Object? microphone = null,Object? speaker = null,Object? audio = null,}) {
  return _then(_Devices(
camera: null == camera ? _self._camera : camera // ignore: cast_nullable_to_non_nullable
as List<Device>,microphone: null == microphone ? _self._microphone : microphone // ignore: cast_nullable_to_non_nullable
as List<Device>,speaker: null == speaker ? _self._speaker : speaker // ignore: cast_nullable_to_non_nullable
as List<Device>,audio: null == audio ? _self._audio : audio // ignore: cast_nullable_to_non_nullable
as List<Device>,
  ));
}


}


/// @nodoc
mixin _$Device {

/// Identifier for the represented device that is persistent across application launches.
 DeviceId get deviceId; DeviceGroupId get groupId;/// The type of this device.
 DeviceKind get kind;/// A label describing the device, eg. "External USB Webcam"
 String get label;
/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceCopyWith<Device> get copyWith => _$DeviceCopyWithImpl<Device>(this as Device, _$identity);

  /// Serializes this Device to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Device;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Device&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Device;
  return Object.hash(runtimeType,_this.deviceId,_this.groupId,_this.kind,_this.label);
}

@override
String toString() {
  final _this = this as Device;
  return 'Device(deviceId: ${_this.deviceId}, groupId: ${_this.groupId}, kind: ${_this.kind}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $DeviceCopyWith<$Res>  {
  factory $DeviceCopyWith(Device value, $Res Function(Device) _then) = _$DeviceCopyWithImpl;
@useResult
$Res call({
 DeviceId deviceId, DeviceGroupId groupId, DeviceKind kind, String label
});


$DeviceIdCopyWith<$Res> get deviceId;$DeviceGroupIdCopyWith<$Res> get groupId;

}
/// @nodoc
class _$DeviceCopyWithImpl<$Res>
    implements $DeviceCopyWith<$Res> {
  _$DeviceCopyWithImpl(this._self, this._then);

  final Device _self;
  final $Res Function(Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? groupId = null,Object? kind = null,Object? label = null,}) {
  return _then(Device(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as DeviceId,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as DeviceGroupId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceIdCopyWith<$Res> get deviceId {
  
  return $DeviceIdCopyWith<$Res>(_self.deviceId, (value) {
    return _then(_self.copyWith(deviceId: value));
  });
}/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceGroupIdCopyWith<$Res> get groupId {
  
  return $DeviceGroupIdCopyWith<$Res>(_self.groupId, (value) {
    return _then(_self.copyWith(groupId: value));
  });
}
}


/// Adds pattern-matching-related methods to [Device].
extension DevicePatterns on Device {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Device value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Device value)  $default,){
final _that = this;
switch (_that) {
case _Device():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Device value)?  $default,){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceId deviceId,  DeviceGroupId groupId,  DeviceKind kind,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.deviceId,_that.groupId,_that.kind,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceId deviceId,  DeviceGroupId groupId,  DeviceKind kind,  String label)  $default,) {final _that = this;
switch (_that) {
case _Device():
return $default(_that.deviceId,_that.groupId,_that.kind,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceId deviceId,  DeviceGroupId groupId,  DeviceKind kind,  String label)?  $default,) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.deviceId,_that.groupId,_that.kind,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Device implements Device {
  const _Device({required this.deviceId, required this.groupId, required this.kind, required this.label});
  factory _Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

/// Identifier for the represented device that is persistent across application launches.
@override final  DeviceId deviceId;
@override final  DeviceGroupId groupId;
/// The type of this device.
@override final  DeviceKind kind;
/// A label describing the device, eg. "External USB Webcam"
@override final  String label;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceCopyWith<_Device> get copyWith => __$DeviceCopyWithImpl<_Device>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Device&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,groupId,kind,label);
}

@override
String toString() {
    return 'Device(deviceId: $deviceId, groupId: $groupId, kind: $kind, label: $label)';
}


}

/// @nodoc
abstract mixin class _$DeviceCopyWith<$Res> implements $DeviceCopyWith<$Res> {
  factory _$DeviceCopyWith(_Device value, $Res Function(_Device) _then) = __$DeviceCopyWithImpl;
@override @useResult
$Res call({
 DeviceId deviceId, DeviceGroupId groupId, DeviceKind kind, String label
});


@override $DeviceIdCopyWith<$Res> get deviceId;@override $DeviceGroupIdCopyWith<$Res> get groupId;

}
/// @nodoc
class __$DeviceCopyWithImpl<$Res>
    implements _$DeviceCopyWith<$Res> {
  __$DeviceCopyWithImpl(this._self, this._then);

  final _Device _self;
  final $Res Function(_Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? groupId = null,Object? kind = null,Object? label = null,}) {
  return _then(_Device(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as DeviceId,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as DeviceGroupId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceIdCopyWith<$Res> get deviceId {
  
  return $DeviceIdCopyWith<$Res>(_self.deviceId, (value) {
    return _then(_self.copyWith(deviceId: value));
  });
}/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceGroupIdCopyWith<$Res> get groupId {
  
  return $DeviceGroupIdCopyWith<$Res>(_self.groupId, (value) {
    return _then(_self.copyWith(groupId: value));
  });
}
}

// dart format on
