// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoMediaTrackSettings {

 DeviceId? get deviceId; int get width; int get height; double get frameRate; MediaTrackFacingMode get facingMode;

  /// Serializes this VideoMediaTrackSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoMediaTrackSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoMediaTrackSettings&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.frameRate, _this.frameRate) || other.frameRate == _this.frameRate)&&(identical(other.facingMode, _this.facingMode) || other.facingMode == _this.facingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoMediaTrackSettings;
  return Object.hash(runtimeType,_this.deviceId,_this.width,_this.height,_this.frameRate,_this.facingMode);
}

@override
String toString() {
  final _this = this as VideoMediaTrackSettings;
  return 'VideoMediaTrackSettings(deviceId: ${_this.deviceId}, width: ${_this.width}, height: ${_this.height}, frameRate: ${_this.frameRate}, facingMode: ${_this.facingMode})';
}


}




/// Adds pattern-matching-related methods to [VideoMediaTrackSettings].
extension VideoMediaTrackSettingsPatterns on VideoMediaTrackSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoMediaTrackSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoMediaTrackSettings value)  $default,){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoMediaTrackSettings value)?  $default,){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceId? deviceId,  int width,  int height,  double frameRate,  MediaTrackFacingMode facingMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettings() when $default != null:
return $default(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceId? deviceId,  int width,  int height,  double frameRate,  MediaTrackFacingMode facingMode)  $default,) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettings():
return $default(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceId? deviceId,  int width,  int height,  double frameRate,  MediaTrackFacingMode facingMode)?  $default,) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettings() when $default != null:
return $default(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoMediaTrackSettings implements VideoMediaTrackSettings {
  const _VideoMediaTrackSettings({required this.deviceId, required this.width, required this.height, required this.frameRate, required this.facingMode});
  factory _VideoMediaTrackSettings.fromJson(Map<String, dynamic> json) => _$VideoMediaTrackSettingsFromJson(json);

@override final  DeviceId? deviceId;
@override final  int width;
@override final  int height;
@override final  double frameRate;
@override final  MediaTrackFacingMode facingMode;


@override
Map<String, dynamic> toJson() {
  return _$VideoMediaTrackSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoMediaTrackSettings&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.frameRate, frameRate) || other.frameRate == frameRate)&&(identical(other.facingMode, facingMode) || other.facingMode == facingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,width,height,frameRate,facingMode);
}

@override
String toString() {
    return 'VideoMediaTrackSettings(deviceId: $deviceId, width: $width, height: $height, frameRate: $frameRate, facingMode: $facingMode)';
}


}




/// @nodoc
mixin _$VideoMediaTrackSettingsUpdate {

 Update<DeviceId>? get deviceId; Update<int>? get width; Update<int>? get height; Update<double>? get frameRate; MediaTrackFacingModeUpdate? get facingMode;
/// Create a copy of VideoMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoMediaTrackSettingsUpdateCopyWith<VideoMediaTrackSettingsUpdate> get copyWith => _$VideoMediaTrackSettingsUpdateCopyWithImpl<VideoMediaTrackSettingsUpdate>(this as VideoMediaTrackSettingsUpdate, _$identity);

  /// Serializes this VideoMediaTrackSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoMediaTrackSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoMediaTrackSettingsUpdate&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.frameRate, _this.frameRate) || other.frameRate == _this.frameRate)&&(identical(other.facingMode, _this.facingMode) || other.facingMode == _this.facingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoMediaTrackSettingsUpdate;
  return Object.hash(runtimeType,_this.deviceId,_this.width,_this.height,_this.frameRate,_this.facingMode);
}

@override
String toString() {
  final _this = this as VideoMediaTrackSettingsUpdate;
  return 'VideoMediaTrackSettingsUpdate(deviceId: ${_this.deviceId}, width: ${_this.width}, height: ${_this.height}, frameRate: ${_this.frameRate}, facingMode: ${_this.facingMode})';
}


}

/// @nodoc
abstract mixin class $VideoMediaTrackSettingsUpdateCopyWith<$Res>  {
  factory $VideoMediaTrackSettingsUpdateCopyWith(VideoMediaTrackSettingsUpdate value, $Res Function(VideoMediaTrackSettingsUpdate) _then) = _$VideoMediaTrackSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<DeviceId>? deviceId, Update<int>? width, Update<int>? height, Update<double>? frameRate, MediaTrackFacingModeUpdate? facingMode
});




}
/// @nodoc
class _$VideoMediaTrackSettingsUpdateCopyWithImpl<$Res>
    implements $VideoMediaTrackSettingsUpdateCopyWith<$Res> {
  _$VideoMediaTrackSettingsUpdateCopyWithImpl(this._self, this._then);

  final VideoMediaTrackSettingsUpdate _self;
  final $Res Function(VideoMediaTrackSettingsUpdate) _then;

/// Create a copy of VideoMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = freezed,Object? width = freezed,Object? height = freezed,Object? frameRate = freezed,Object? facingMode = freezed,}) {
  return _then(VideoMediaTrackSettingsUpdate.set(
deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as Update<DeviceId>?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as Update<int>?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as Update<int>?,frameRate: freezed == frameRate ? _self.frameRate : frameRate // ignore: cast_nullable_to_non_nullable
as Update<double>?,facingMode: freezed == facingMode ? _self.facingMode : facingMode // ignore: cast_nullable_to_non_nullable
as MediaTrackFacingModeUpdate?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoMediaTrackSettingsUpdate].
extension VideoMediaTrackSettingsUpdatePatterns on VideoMediaTrackSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoMediaTrackSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoMediaTrackSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate():
return set(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoMediaTrackSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<DeviceId>? deviceId,  Update<int>? width,  Update<int>? height,  Update<double>? frameRate,  MediaTrackFacingModeUpdate? facingMode)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate() when set != null:
return set(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<DeviceId>? deviceId,  Update<int>? width,  Update<int>? height,  Update<double>? frameRate,  MediaTrackFacingModeUpdate? facingMode)  set,}) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate():
return set(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<DeviceId>? deviceId,  Update<int>? width,  Update<int>? height,  Update<double>? frameRate,  MediaTrackFacingModeUpdate? facingMode)?  set,}) {final _that = this;
switch (_that) {
case _VideoMediaTrackSettingsUpdate() when set != null:
return set(_that.deviceId,_that.width,_that.height,_that.frameRate,_that.facingMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoMediaTrackSettingsUpdate implements VideoMediaTrackSettingsUpdate {
  const _VideoMediaTrackSettingsUpdate({this.deviceId, this.width, this.height, this.frameRate, this.facingMode});
  

@override final  Update<DeviceId>? deviceId;
@override final  Update<int>? width;
@override final  Update<int>? height;
@override final  Update<double>? frameRate;
@override final  MediaTrackFacingModeUpdate? facingMode;

/// Create a copy of VideoMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoMediaTrackSettingsUpdateCopyWith<_VideoMediaTrackSettingsUpdate> get copyWith => __$VideoMediaTrackSettingsUpdateCopyWithImpl<_VideoMediaTrackSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoMediaTrackSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoMediaTrackSettingsUpdate&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.frameRate, frameRate) || other.frameRate == frameRate)&&(identical(other.facingMode, facingMode) || other.facingMode == facingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,width,height,frameRate,facingMode);
}

@override
String toString() {
    return 'VideoMediaTrackSettingsUpdate.set(deviceId: $deviceId, width: $width, height: $height, frameRate: $frameRate, facingMode: $facingMode)';
}


}

/// @nodoc
abstract mixin class _$VideoMediaTrackSettingsUpdateCopyWith<$Res> implements $VideoMediaTrackSettingsUpdateCopyWith<$Res> {
  factory _$VideoMediaTrackSettingsUpdateCopyWith(_VideoMediaTrackSettingsUpdate value, $Res Function(_VideoMediaTrackSettingsUpdate) _then) = __$VideoMediaTrackSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<DeviceId>? deviceId, Update<int>? width, Update<int>? height, Update<double>? frameRate, MediaTrackFacingModeUpdate? facingMode
});




}
/// @nodoc
class __$VideoMediaTrackSettingsUpdateCopyWithImpl<$Res>
    implements _$VideoMediaTrackSettingsUpdateCopyWith<$Res> {
  __$VideoMediaTrackSettingsUpdateCopyWithImpl(this._self, this._then);

  final _VideoMediaTrackSettingsUpdate _self;
  final $Res Function(_VideoMediaTrackSettingsUpdate) _then;

/// Create a copy of VideoMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = freezed,Object? width = freezed,Object? height = freezed,Object? frameRate = freezed,Object? facingMode = freezed,}) {
  return _then(_VideoMediaTrackSettingsUpdate(
deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as Update<DeviceId>?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as Update<int>?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as Update<int>?,frameRate: freezed == frameRate ? _self.frameRate : frameRate // ignore: cast_nullable_to_non_nullable
as Update<double>?,facingMode: freezed == facingMode ? _self.facingMode : facingMode // ignore: cast_nullable_to_non_nullable
as MediaTrackFacingModeUpdate?,
  ));
}


}


/// @nodoc
mixin _$AudioMediaTrackSettings {

 DeviceId? get deviceId;

  /// Serializes this AudioMediaTrackSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioMediaTrackSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioMediaTrackSettings&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioMediaTrackSettings;
  return Object.hash(runtimeType,_this.deviceId);
}

@override
String toString() {
  final _this = this as AudioMediaTrackSettings;
  return 'AudioMediaTrackSettings(deviceId: ${_this.deviceId})';
}


}




/// Adds pattern-matching-related methods to [AudioMediaTrackSettings].
extension AudioMediaTrackSettingsPatterns on AudioMediaTrackSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioMediaTrackSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioMediaTrackSettings value)  $default,){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioMediaTrackSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceId? deviceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettings() when $default != null:
return $default(_that.deviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceId? deviceId)  $default,) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettings():
return $default(_that.deviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceId? deviceId)?  $default,) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettings() when $default != null:
return $default(_that.deviceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioMediaTrackSettings implements AudioMediaTrackSettings {
  const _AudioMediaTrackSettings({this.deviceId});
  factory _AudioMediaTrackSettings.fromJson(Map<String, dynamic> json) => _$AudioMediaTrackSettingsFromJson(json);

@override final  DeviceId? deviceId;


@override
Map<String, dynamic> toJson() {
  return _$AudioMediaTrackSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioMediaTrackSettings&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId);
}

@override
String toString() {
    return 'AudioMediaTrackSettings(deviceId: $deviceId)';
}


}




/// @nodoc
mixin _$AudioMediaTrackSettingsUpdate {

 Update<DeviceId>? get deviceId;
/// Create a copy of AudioMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioMediaTrackSettingsUpdateCopyWith<AudioMediaTrackSettingsUpdate> get copyWith => _$AudioMediaTrackSettingsUpdateCopyWithImpl<AudioMediaTrackSettingsUpdate>(this as AudioMediaTrackSettingsUpdate, _$identity);

  /// Serializes this AudioMediaTrackSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioMediaTrackSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioMediaTrackSettingsUpdate&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioMediaTrackSettingsUpdate;
  return Object.hash(runtimeType,_this.deviceId);
}

@override
String toString() {
  final _this = this as AudioMediaTrackSettingsUpdate;
  return 'AudioMediaTrackSettingsUpdate(deviceId: ${_this.deviceId})';
}


}

/// @nodoc
abstract mixin class $AudioMediaTrackSettingsUpdateCopyWith<$Res>  {
  factory $AudioMediaTrackSettingsUpdateCopyWith(AudioMediaTrackSettingsUpdate value, $Res Function(AudioMediaTrackSettingsUpdate) _then) = _$AudioMediaTrackSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<DeviceId>? deviceId
});




}
/// @nodoc
class _$AudioMediaTrackSettingsUpdateCopyWithImpl<$Res>
    implements $AudioMediaTrackSettingsUpdateCopyWith<$Res> {
  _$AudioMediaTrackSettingsUpdateCopyWithImpl(this._self, this._then);

  final AudioMediaTrackSettingsUpdate _self;
  final $Res Function(AudioMediaTrackSettingsUpdate) _then;

/// Create a copy of AudioMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = freezed,}) {
  return _then(AudioMediaTrackSettingsUpdate.set(
deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as Update<DeviceId>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioMediaTrackSettingsUpdate].
extension AudioMediaTrackSettingsUpdatePatterns on AudioMediaTrackSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AudioMediaTrackSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AudioMediaTrackSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate():
return set(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AudioMediaTrackSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<DeviceId>? deviceId)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate() when set != null:
return set(_that.deviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<DeviceId>? deviceId)  set,}) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate():
return set(_that.deviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<DeviceId>? deviceId)?  set,}) {final _that = this;
switch (_that) {
case _AudioMediaTrackSettingsUpdate() when set != null:
return set(_that.deviceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _AudioMediaTrackSettingsUpdate implements AudioMediaTrackSettingsUpdate {
  const _AudioMediaTrackSettingsUpdate({this.deviceId});
  

@override final  Update<DeviceId>? deviceId;

/// Create a copy of AudioMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioMediaTrackSettingsUpdateCopyWith<_AudioMediaTrackSettingsUpdate> get copyWith => __$AudioMediaTrackSettingsUpdateCopyWithImpl<_AudioMediaTrackSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioMediaTrackSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioMediaTrackSettingsUpdate&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId);
}

@override
String toString() {
    return 'AudioMediaTrackSettingsUpdate.set(deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class _$AudioMediaTrackSettingsUpdateCopyWith<$Res> implements $AudioMediaTrackSettingsUpdateCopyWith<$Res> {
  factory _$AudioMediaTrackSettingsUpdateCopyWith(_AudioMediaTrackSettingsUpdate value, $Res Function(_AudioMediaTrackSettingsUpdate) _then) = __$AudioMediaTrackSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<DeviceId>? deviceId
});




}
/// @nodoc
class __$AudioMediaTrackSettingsUpdateCopyWithImpl<$Res>
    implements _$AudioMediaTrackSettingsUpdateCopyWith<$Res> {
  __$AudioMediaTrackSettingsUpdateCopyWithImpl(this._self, this._then);

  final _AudioMediaTrackSettingsUpdate _self;
  final $Res Function(_AudioMediaTrackSettingsUpdate) _then;

/// Create a copy of AudioMediaTrackSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = freezed,}) {
  return _then(_AudioMediaTrackSettingsUpdate(
deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as Update<DeviceId>?,
  ));
}


}

/// @nodoc
mixin _$MediaTrackDeviceIdUpdate {

 DeviceId get deviceId;



@override
bool operator ==(Object other) {
  final _this = this as MediaTrackDeviceIdUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaTrackDeviceIdUpdate&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId));
}


@override
int get hashCode {
  final _this = this as MediaTrackDeviceIdUpdate;
  return Object.hash(runtimeType,_this.deviceId);
}

@override
String toString() {
  final _this = this as MediaTrackDeviceIdUpdate;
  return 'MediaTrackDeviceIdUpdate(deviceId: ${_this.deviceId})';
}


}




/// Adds pattern-matching-related methods to [MediaTrackDeviceIdUpdate].
extension MediaTrackDeviceIdUpdatePatterns on MediaTrackDeviceIdUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MediaTrackDeviceIdUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MediaTrackDeviceIdUpdate value)  set,}){
final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate():
return set(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MediaTrackDeviceIdUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate() when set != null:
return set(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DeviceId deviceId)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate() when set != null:
return set(_that.deviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DeviceId deviceId)  set,}) {final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate():
return set(_that.deviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DeviceId deviceId)?  set,}) {final _that = this;
switch (_that) {
case _MediaTrackDeviceIdUpdate() when set != null:
return set(_that.deviceId);case _:
  return null;

}
}

}

/// @nodoc


class _MediaTrackDeviceIdUpdate extends MediaTrackDeviceIdUpdate {
  const _MediaTrackDeviceIdUpdate({required this.deviceId}): super._();
  

@override final  DeviceId deviceId;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaTrackDeviceIdUpdate&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deviceId);
}

@override
String toString() {
    return 'MediaTrackDeviceIdUpdate.set(deviceId: $deviceId)';
}


}




// dart format on
