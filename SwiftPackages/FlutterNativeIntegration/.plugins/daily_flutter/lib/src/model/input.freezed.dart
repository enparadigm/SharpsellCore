// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InputSettings {

 CameraInputSettings get camera; MicrophoneInputSettings get microphone;

  /// Serializes this InputSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InputSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InputSettings&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InputSettings;
  return Object.hash(runtimeType,_this.camera,_this.microphone);
}

@override
String toString() {
  final _this = this as InputSettings;
  return 'InputSettings(camera: ${_this.camera}, microphone: ${_this.microphone})';
}


}




/// Adds pattern-matching-related methods to [InputSettings].
extension InputSettingsPatterns on InputSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InputSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InputSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InputSettings value)  $default,){
final _that = this;
switch (_that) {
case _InputSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InputSettings value)?  $default,){
final _that = this;
switch (_that) {
case _InputSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CameraInputSettings camera,  MicrophoneInputSettings microphone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InputSettings() when $default != null:
return $default(_that.camera,_that.microphone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CameraInputSettings camera,  MicrophoneInputSettings microphone)  $default,) {final _that = this;
switch (_that) {
case _InputSettings():
return $default(_that.camera,_that.microphone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CameraInputSettings camera,  MicrophoneInputSettings microphone)?  $default,) {final _that = this;
switch (_that) {
case _InputSettings() when $default != null:
return $default(_that.camera,_that.microphone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InputSettings implements InputSettings {
  const _InputSettings({required this.camera, required this.microphone});
  factory _InputSettings.fromJson(Map<String, dynamic> json) => _$InputSettingsFromJson(json);

@override final  CameraInputSettings camera;
@override final  MicrophoneInputSettings microphone;


@override
Map<String, dynamic> toJson() {
  return _$InputSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InputSettings&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.microphone, microphone) || other.microphone == microphone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,microphone);
}

@override
String toString() {
    return 'InputSettings(camera: $camera, microphone: $microphone)';
}


}




/// @nodoc
mixin _$InputSettingsUpdate {

 Update<CameraInputSettingsUpdate>? get camera; Update<MicrophoneInputSettingsUpdate>? get microphone;
/// Create a copy of InputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InputSettingsUpdateCopyWith<InputSettingsUpdate> get copyWith => _$InputSettingsUpdateCopyWithImpl<InputSettingsUpdate>(this as InputSettingsUpdate, _$identity);

  /// Serializes this InputSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InputSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InputSettingsUpdate&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InputSettingsUpdate;
  return Object.hash(runtimeType,_this.camera,_this.microphone);
}

@override
String toString() {
  final _this = this as InputSettingsUpdate;
  return 'InputSettingsUpdate(camera: ${_this.camera}, microphone: ${_this.microphone})';
}


}

/// @nodoc
abstract mixin class $InputSettingsUpdateCopyWith<$Res>  {
  factory $InputSettingsUpdateCopyWith(InputSettingsUpdate value, $Res Function(InputSettingsUpdate) _then) = _$InputSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<CameraInputSettingsUpdate>? camera, Update<MicrophoneInputSettingsUpdate>? microphone
});




}
/// @nodoc
class _$InputSettingsUpdateCopyWithImpl<$Res>
    implements $InputSettingsUpdateCopyWith<$Res> {
  _$InputSettingsUpdateCopyWithImpl(this._self, this._then);

  final InputSettingsUpdate _self;
  final $Res Function(InputSettingsUpdate) _then;

/// Create a copy of InputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = freezed,Object? microphone = freezed,}) {
  return _then(InputSettingsUpdate.set(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<CameraInputSettingsUpdate>?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<MicrophoneInputSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [InputSettingsUpdate].
extension InputSettingsUpdatePatterns on InputSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InputSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InputSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _InputSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InputSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _InputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<CameraInputSettingsUpdate>? camera,  Update<MicrophoneInputSettingsUpdate>? microphone)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InputSettingsUpdate() when set != null:
return set(_that.camera,_that.microphone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<CameraInputSettingsUpdate>? camera,  Update<MicrophoneInputSettingsUpdate>? microphone)  set,}) {final _that = this;
switch (_that) {
case _InputSettingsUpdate():
return set(_that.camera,_that.microphone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<CameraInputSettingsUpdate>? camera,  Update<MicrophoneInputSettingsUpdate>? microphone)?  set,}) {final _that = this;
switch (_that) {
case _InputSettingsUpdate() when set != null:
return set(_that.camera,_that.microphone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _InputSettingsUpdate implements InputSettingsUpdate {
  const _InputSettingsUpdate({this.camera, this.microphone});
  

@override final  Update<CameraInputSettingsUpdate>? camera;
@override final  Update<MicrophoneInputSettingsUpdate>? microphone;

/// Create a copy of InputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InputSettingsUpdateCopyWith<_InputSettingsUpdate> get copyWith => __$InputSettingsUpdateCopyWithImpl<_InputSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InputSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InputSettingsUpdate&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.microphone, microphone) || other.microphone == microphone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,microphone);
}

@override
String toString() {
    return 'InputSettingsUpdate.set(camera: $camera, microphone: $microphone)';
}


}

/// @nodoc
abstract mixin class _$InputSettingsUpdateCopyWith<$Res> implements $InputSettingsUpdateCopyWith<$Res> {
  factory _$InputSettingsUpdateCopyWith(_InputSettingsUpdate value, $Res Function(_InputSettingsUpdate) _then) = __$InputSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<CameraInputSettingsUpdate>? camera, Update<MicrophoneInputSettingsUpdate>? microphone
});




}
/// @nodoc
class __$InputSettingsUpdateCopyWithImpl<$Res>
    implements _$InputSettingsUpdateCopyWith<$Res> {
  __$InputSettingsUpdateCopyWithImpl(this._self, this._then);

  final _InputSettingsUpdate _self;
  final $Res Function(_InputSettingsUpdate) _then;

/// Create a copy of InputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = freezed,Object? microphone = freezed,}) {
  return _then(_InputSettingsUpdate(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<CameraInputSettingsUpdate>?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<MicrophoneInputSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$CameraInputSettings {

 bool get isEnabled; VideoMediaTrackSettings get settings;

  /// Serializes this CameraInputSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CameraInputSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraInputSettings&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CameraInputSettings;
  return Object.hash(runtimeType,_this.isEnabled,_this.settings);
}

@override
String toString() {
  final _this = this as CameraInputSettings;
  return 'CameraInputSettings(isEnabled: ${_this.isEnabled}, settings: ${_this.settings})';
}


}




/// Adds pattern-matching-related methods to [CameraInputSettings].
extension CameraInputSettingsPatterns on CameraInputSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CameraInputSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraInputSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CameraInputSettings value)  $default,){
final _that = this;
switch (_that) {
case _CameraInputSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CameraInputSettings value)?  $default,){
final _that = this;
switch (_that) {
case _CameraInputSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isEnabled,  VideoMediaTrackSettings settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraInputSettings() when $default != null:
return $default(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isEnabled,  VideoMediaTrackSettings settings)  $default,) {final _that = this;
switch (_that) {
case _CameraInputSettings():
return $default(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isEnabled,  VideoMediaTrackSettings settings)?  $default,) {final _that = this;
switch (_that) {
case _CameraInputSettings() when $default != null:
return $default(_that.isEnabled,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CameraInputSettings implements CameraInputSettings {
  const _CameraInputSettings({required this.isEnabled, required this.settings});
  factory _CameraInputSettings.fromJson(Map<String, dynamic> json) => _$CameraInputSettingsFromJson(json);

@override final  bool isEnabled;
@override final  VideoMediaTrackSettings settings;


@override
Map<String, dynamic> toJson() {
  return _$CameraInputSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraInputSettings&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isEnabled,settings);
}

@override
String toString() {
    return 'CameraInputSettings(isEnabled: $isEnabled, settings: $settings)';
}


}




/// @nodoc
mixin _$CameraInputSettingsUpdate {

 Update<bool>? get isEnabled; Update<VideoMediaTrackSettingsUpdate>? get settings;
/// Create a copy of CameraInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraInputSettingsUpdateCopyWith<CameraInputSettingsUpdate> get copyWith => _$CameraInputSettingsUpdateCopyWithImpl<CameraInputSettingsUpdate>(this as CameraInputSettingsUpdate, _$identity);

  /// Serializes this CameraInputSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CameraInputSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraInputSettingsUpdate&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CameraInputSettingsUpdate;
  return Object.hash(runtimeType,_this.isEnabled,_this.settings);
}

@override
String toString() {
  final _this = this as CameraInputSettingsUpdate;
  return 'CameraInputSettingsUpdate(isEnabled: ${_this.isEnabled}, settings: ${_this.settings})';
}


}

/// @nodoc
abstract mixin class $CameraInputSettingsUpdateCopyWith<$Res>  {
  factory $CameraInputSettingsUpdateCopyWith(CameraInputSettingsUpdate value, $Res Function(CameraInputSettingsUpdate) _then) = _$CameraInputSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<bool>? isEnabled, Update<VideoMediaTrackSettingsUpdate>? settings
});




}
/// @nodoc
class _$CameraInputSettingsUpdateCopyWithImpl<$Res>
    implements $CameraInputSettingsUpdateCopyWith<$Res> {
  _$CameraInputSettingsUpdateCopyWithImpl(this._self, this._then);

  final CameraInputSettingsUpdate _self;
  final $Res Function(CameraInputSettingsUpdate) _then;

/// Create a copy of CameraInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isEnabled = freezed,Object? settings = freezed,}) {
  return _then(CameraInputSettingsUpdate.set(
isEnabled: freezed == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as Update<bool>?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Update<VideoMediaTrackSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CameraInputSettingsUpdate].
extension CameraInputSettingsUpdatePatterns on CameraInputSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CameraInputSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CameraInputSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CameraInputSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<bool>? isEnabled,  Update<VideoMediaTrackSettingsUpdate>? settings)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate() when set != null:
return set(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<bool>? isEnabled,  Update<VideoMediaTrackSettingsUpdate>? settings)  set,}) {final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate():
return set(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<bool>? isEnabled,  Update<VideoMediaTrackSettingsUpdate>? settings)?  set,}) {final _that = this;
switch (_that) {
case _CameraInputSettingsUpdate() when set != null:
return set(_that.isEnabled,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _CameraInputSettingsUpdate implements CameraInputSettingsUpdate {
  const _CameraInputSettingsUpdate({this.isEnabled, this.settings});
  

@override final  Update<bool>? isEnabled;
@override final  Update<VideoMediaTrackSettingsUpdate>? settings;

/// Create a copy of CameraInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CameraInputSettingsUpdateCopyWith<_CameraInputSettingsUpdate> get copyWith => __$CameraInputSettingsUpdateCopyWithImpl<_CameraInputSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CameraInputSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraInputSettingsUpdate&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isEnabled,settings);
}

@override
String toString() {
    return 'CameraInputSettingsUpdate.set(isEnabled: $isEnabled, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$CameraInputSettingsUpdateCopyWith<$Res> implements $CameraInputSettingsUpdateCopyWith<$Res> {
  factory _$CameraInputSettingsUpdateCopyWith(_CameraInputSettingsUpdate value, $Res Function(_CameraInputSettingsUpdate) _then) = __$CameraInputSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<bool>? isEnabled, Update<VideoMediaTrackSettingsUpdate>? settings
});




}
/// @nodoc
class __$CameraInputSettingsUpdateCopyWithImpl<$Res>
    implements _$CameraInputSettingsUpdateCopyWith<$Res> {
  __$CameraInputSettingsUpdateCopyWithImpl(this._self, this._then);

  final _CameraInputSettingsUpdate _self;
  final $Res Function(_CameraInputSettingsUpdate) _then;

/// Create a copy of CameraInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isEnabled = freezed,Object? settings = freezed,}) {
  return _then(_CameraInputSettingsUpdate(
isEnabled: freezed == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as Update<bool>?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Update<VideoMediaTrackSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$MicrophoneInputSettings {

 bool get isEnabled; AudioMediaTrackSettings get settings;

  /// Serializes this MicrophoneInputSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicrophoneInputSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicrophoneInputSettings&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicrophoneInputSettings;
  return Object.hash(runtimeType,_this.isEnabled,_this.settings);
}

@override
String toString() {
  final _this = this as MicrophoneInputSettings;
  return 'MicrophoneInputSettings(isEnabled: ${_this.isEnabled}, settings: ${_this.settings})';
}


}




/// Adds pattern-matching-related methods to [MicrophoneInputSettings].
extension MicrophoneInputSettingsPatterns on MicrophoneInputSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicrophoneInputSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicrophoneInputSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicrophoneInputSettings value)  $default,){
final _that = this;
switch (_that) {
case _MicrophoneInputSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicrophoneInputSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MicrophoneInputSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isEnabled,  AudioMediaTrackSettings settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicrophoneInputSettings() when $default != null:
return $default(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isEnabled,  AudioMediaTrackSettings settings)  $default,) {final _that = this;
switch (_that) {
case _MicrophoneInputSettings():
return $default(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isEnabled,  AudioMediaTrackSettings settings)?  $default,) {final _that = this;
switch (_that) {
case _MicrophoneInputSettings() when $default != null:
return $default(_that.isEnabled,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MicrophoneInputSettings implements MicrophoneInputSettings {
  const _MicrophoneInputSettings({required this.isEnabled, required this.settings});
  factory _MicrophoneInputSettings.fromJson(Map<String, dynamic> json) => _$MicrophoneInputSettingsFromJson(json);

@override final  bool isEnabled;
@override final  AudioMediaTrackSettings settings;


@override
Map<String, dynamic> toJson() {
  return _$MicrophoneInputSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrophoneInputSettings&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isEnabled,settings);
}

@override
String toString() {
    return 'MicrophoneInputSettings(isEnabled: $isEnabled, settings: $settings)';
}


}




/// @nodoc
mixin _$MicrophoneInputSettingsUpdate {

 Update<bool>? get isEnabled; Update<AudioMediaTrackSettingsUpdate>? get settings;
/// Create a copy of MicrophoneInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicrophoneInputSettingsUpdateCopyWith<MicrophoneInputSettingsUpdate> get copyWith => _$MicrophoneInputSettingsUpdateCopyWithImpl<MicrophoneInputSettingsUpdate>(this as MicrophoneInputSettingsUpdate, _$identity);

  /// Serializes this MicrophoneInputSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicrophoneInputSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicrophoneInputSettingsUpdate&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicrophoneInputSettingsUpdate;
  return Object.hash(runtimeType,_this.isEnabled,_this.settings);
}

@override
String toString() {
  final _this = this as MicrophoneInputSettingsUpdate;
  return 'MicrophoneInputSettingsUpdate(isEnabled: ${_this.isEnabled}, settings: ${_this.settings})';
}


}

/// @nodoc
abstract mixin class $MicrophoneInputSettingsUpdateCopyWith<$Res>  {
  factory $MicrophoneInputSettingsUpdateCopyWith(MicrophoneInputSettingsUpdate value, $Res Function(MicrophoneInputSettingsUpdate) _then) = _$MicrophoneInputSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<bool>? isEnabled, Update<AudioMediaTrackSettingsUpdate>? settings
});




}
/// @nodoc
class _$MicrophoneInputSettingsUpdateCopyWithImpl<$Res>
    implements $MicrophoneInputSettingsUpdateCopyWith<$Res> {
  _$MicrophoneInputSettingsUpdateCopyWithImpl(this._self, this._then);

  final MicrophoneInputSettingsUpdate _self;
  final $Res Function(MicrophoneInputSettingsUpdate) _then;

/// Create a copy of MicrophoneInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isEnabled = freezed,Object? settings = freezed,}) {
  return _then(MicrophoneInputSettingsUpdate.set(
isEnabled: freezed == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as Update<bool>?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Update<AudioMediaTrackSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MicrophoneInputSettingsUpdate].
extension MicrophoneInputSettingsUpdatePatterns on MicrophoneInputSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MicrophoneInputSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MicrophoneInputSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MicrophoneInputSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<bool>? isEnabled,  Update<AudioMediaTrackSettingsUpdate>? settings)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate() when set != null:
return set(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<bool>? isEnabled,  Update<AudioMediaTrackSettingsUpdate>? settings)  set,}) {final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate():
return set(_that.isEnabled,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<bool>? isEnabled,  Update<AudioMediaTrackSettingsUpdate>? settings)?  set,}) {final _that = this;
switch (_that) {
case _MicrophoneInputSettingsUpdate() when set != null:
return set(_that.isEnabled,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _MicrophoneInputSettingsUpdate implements MicrophoneInputSettingsUpdate {
  const _MicrophoneInputSettingsUpdate({this.isEnabled, this.settings});
  

@override final  Update<bool>? isEnabled;
@override final  Update<AudioMediaTrackSettingsUpdate>? settings;

/// Create a copy of MicrophoneInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicrophoneInputSettingsUpdateCopyWith<_MicrophoneInputSettingsUpdate> get copyWith => __$MicrophoneInputSettingsUpdateCopyWithImpl<_MicrophoneInputSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MicrophoneInputSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrophoneInputSettingsUpdate&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isEnabled,settings);
}

@override
String toString() {
    return 'MicrophoneInputSettingsUpdate.set(isEnabled: $isEnabled, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$MicrophoneInputSettingsUpdateCopyWith<$Res> implements $MicrophoneInputSettingsUpdateCopyWith<$Res> {
  factory _$MicrophoneInputSettingsUpdateCopyWith(_MicrophoneInputSettingsUpdate value, $Res Function(_MicrophoneInputSettingsUpdate) _then) = __$MicrophoneInputSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<bool>? isEnabled, Update<AudioMediaTrackSettingsUpdate>? settings
});




}
/// @nodoc
class __$MicrophoneInputSettingsUpdateCopyWithImpl<$Res>
    implements _$MicrophoneInputSettingsUpdateCopyWith<$Res> {
  __$MicrophoneInputSettingsUpdateCopyWithImpl(this._self, this._then);

  final _MicrophoneInputSettingsUpdate _self;
  final $Res Function(_MicrophoneInputSettingsUpdate) _then;

/// Create a copy of MicrophoneInputSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isEnabled = freezed,Object? settings = freezed,}) {
  return _then(_MicrophoneInputSettingsUpdate(
isEnabled: freezed == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as Update<bool>?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Update<AudioMediaTrackSettingsUpdate>?,
  ));
}


}

// dart format on
