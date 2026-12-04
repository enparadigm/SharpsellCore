// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publishing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublishingSettings {

 MicrophonePublishingSettings get microphone; CameraPublishingSettings get camera;@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, CustomAudioPublishingSettings> get customAudio;@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, CustomVideoPublishingSettings> get customVideo;



@override
bool operator ==(Object other) {
  final _this = this as PublishingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishingSettings&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PublishingSettings;
  return Object.hash(runtimeType,_this.microphone,_this.camera,const DeepCollectionEquality().hash(_this.customAudio),const DeepCollectionEquality().hash(_this.customVideo));
}

@override
String toString() {
  final _this = this as PublishingSettings;
  return 'PublishingSettings(microphone: ${_this.microphone}, camera: ${_this.camera}, customAudio: ${_this.customAudio}, customVideo: ${_this.customVideo})';
}


}




/// Adds pattern-matching-related methods to [PublishingSettings].
extension PublishingSettingsPatterns on PublishingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishingSettings value)  $default,){
final _that = this;
switch (_that) {
case _PublishingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _PublishingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MicrophonePublishingSettings microphone,  CameraPublishingSettings camera, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, CustomAudioPublishingSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, CustomVideoPublishingSettings> customVideo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishingSettings() when $default != null:
return $default(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MicrophonePublishingSettings microphone,  CameraPublishingSettings camera, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, CustomAudioPublishingSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, CustomVideoPublishingSettings> customVideo)  $default,) {final _that = this;
switch (_that) {
case _PublishingSettings():
return $default(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MicrophonePublishingSettings microphone,  CameraPublishingSettings camera, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, CustomAudioPublishingSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, CustomVideoPublishingSettings> customVideo)?  $default,) {final _that = this;
switch (_that) {
case _PublishingSettings() when $default != null:
return $default(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _PublishingSettings implements PublishingSettings {
  const _PublishingSettings({required this.microphone, required this.camera, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) required  Map<CustomTrackName, CustomAudioPublishingSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) required  Map<CustomTrackName, CustomVideoPublishingSettings> customVideo}): _customAudio = customAudio,_customVideo = customVideo;
  factory _PublishingSettings.fromJson(Map<String, dynamic> json) => _$PublishingSettingsFromJson(json);

@override final  MicrophonePublishingSettings microphone;
@override final  CameraPublishingSettings camera;
 final  Map<CustomTrackName, CustomAudioPublishingSettings> _customAudio;
@override@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, CustomAudioPublishingSettings> get customAudio {
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customAudio);
}

 final  Map<CustomTrackName, CustomVideoPublishingSettings> _customVideo;
@override@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, CustomVideoPublishingSettings> get customVideo {
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customVideo);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishingSettings&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.camera, camera) || other.camera == camera)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,microphone,camera,const DeepCollectionEquality().hash(_customAudio),const DeepCollectionEquality().hash(_customVideo));
}

@override
String toString() {
    return 'PublishingSettings(microphone: $microphone, camera: $camera, customAudio: $customAudio, customVideo: $customVideo)';
}


}




/// @nodoc
mixin _$PublishingSettingsUpdate {

 Update<MicrophonePublishingSettingsUpdate>? get microphone; Update<CameraPublishingSettingsUpdate>? get camera;@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? get customAudio;@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? get customVideo;
/// Create a copy of PublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishingSettingsUpdateCopyWith<PublishingSettingsUpdate> get copyWith => _$PublishingSettingsUpdateCopyWithImpl<PublishingSettingsUpdate>(this as PublishingSettingsUpdate, _$identity);

  /// Serializes this PublishingSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PublishingSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishingSettingsUpdate&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PublishingSettingsUpdate;
  return Object.hash(runtimeType,_this.microphone,_this.camera,const DeepCollectionEquality().hash(_this.customAudio),const DeepCollectionEquality().hash(_this.customVideo));
}

@override
String toString() {
  final _this = this as PublishingSettingsUpdate;
  return 'PublishingSettingsUpdate(microphone: ${_this.microphone}, camera: ${_this.camera}, customAudio: ${_this.customAudio}, customVideo: ${_this.customVideo})';
}


}

/// @nodoc
abstract mixin class $PublishingSettingsUpdateCopyWith<$Res>  {
  factory $PublishingSettingsUpdateCopyWith(PublishingSettingsUpdate value, $Res Function(PublishingSettingsUpdate) _then) = _$PublishingSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<MicrophonePublishingSettingsUpdate>? microphone, Update<CameraPublishingSettingsUpdate>? camera,@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio,@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo
});




}
/// @nodoc
class _$PublishingSettingsUpdateCopyWithImpl<$Res>
    implements $PublishingSettingsUpdateCopyWith<$Res> {
  _$PublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final PublishingSettingsUpdate _self;
  final $Res Function(PublishingSettingsUpdate) _then;

/// Create a copy of PublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? microphone = freezed,Object? camera = freezed,Object? customAudio = freezed,Object? customVideo = freezed,}) {
  return _then(PublishingSettingsUpdate.set(
microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<MicrophonePublishingSettingsUpdate>?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<CameraPublishingSettingsUpdate>?,customAudio: freezed == customAudio ? _self.customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>?,customVideo: freezed == customVideo ? _self.customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PublishingSettingsUpdate].
extension PublishingSettingsUpdatePatterns on PublishingSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PublishingSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PublishingSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _PublishingSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PublishingSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _PublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<MicrophonePublishingSettingsUpdate>? microphone,  Update<CameraPublishingSettingsUpdate>? camera, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishingSettingsUpdate() when set != null:
return set(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<MicrophonePublishingSettingsUpdate>? microphone,  Update<CameraPublishingSettingsUpdate>? camera, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo)  set,}) {final _that = this;
switch (_that) {
case _PublishingSettingsUpdate():
return set(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<MicrophonePublishingSettingsUpdate>? microphone,  Update<CameraPublishingSettingsUpdate>? camera, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo)?  set,}) {final _that = this;
switch (_that) {
case _PublishingSettingsUpdate() when set != null:
return set(_that.microphone,_that.camera,_that.customAudio,_that.customVideo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _PublishingSettingsUpdate implements PublishingSettingsUpdate {
  const _PublishingSettingsUpdate({this.microphone, this.camera, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo}): _customAudio = customAudio,_customVideo = customVideo;
  

@override final  Update<MicrophonePublishingSettingsUpdate>? microphone;
@override final  Update<CameraPublishingSettingsUpdate>? camera;
 final  Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? _customAudio;
@override@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? get customAudio {
  final value = _customAudio;
  if (value == null) return null;
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? _customVideo;
@override@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? get customVideo {
  final value = _customVideo;
  if (value == null) return null;
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of PublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishingSettingsUpdateCopyWith<_PublishingSettingsUpdate> get copyWith => __$PublishingSettingsUpdateCopyWithImpl<_PublishingSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishingSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishingSettingsUpdate&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.camera, camera) || other.camera == camera)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,microphone,camera,const DeepCollectionEquality().hash(_customAudio),const DeepCollectionEquality().hash(_customVideo));
}

@override
String toString() {
    return 'PublishingSettingsUpdate.set(microphone: $microphone, camera: $camera, customAudio: $customAudio, customVideo: $customVideo)';
}


}

/// @nodoc
abstract mixin class _$PublishingSettingsUpdateCopyWith<$Res> implements $PublishingSettingsUpdateCopyWith<$Res> {
  factory _$PublishingSettingsUpdateCopyWith(_PublishingSettingsUpdate value, $Res Function(_PublishingSettingsUpdate) _then) = __$PublishingSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<MicrophonePublishingSettingsUpdate>? microphone, Update<CameraPublishingSettingsUpdate>? camera,@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>? customAudio,@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>? customVideo
});




}
/// @nodoc
class __$PublishingSettingsUpdateCopyWithImpl<$Res>
    implements _$PublishingSettingsUpdateCopyWith<$Res> {
  __$PublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final _PublishingSettingsUpdate _self;
  final $Res Function(_PublishingSettingsUpdate) _then;

/// Create a copy of PublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? microphone = freezed,Object? camera = freezed,Object? customAudio = freezed,Object? customVideo = freezed,}) {
  return _then(_PublishingSettingsUpdate(
microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<MicrophonePublishingSettingsUpdate>?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<CameraPublishingSettingsUpdate>?,customAudio: freezed == customAudio ? _self._customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, CustomAudioPublishingSettingsUpdate>?,customVideo: freezed == customVideo ? _self._customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, CustomVideoPublishingSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$MicrophonePublishingSettings {

 bool get isPublishing; AudioSendSettings get sendSettings;

  /// Serializes this MicrophonePublishingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicrophonePublishingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicrophonePublishingSettings&&(identical(other.isPublishing, _this.isPublishing) || other.isPublishing == _this.isPublishing)&&(identical(other.sendSettings, _this.sendSettings) || other.sendSettings == _this.sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicrophonePublishingSettings;
  return Object.hash(runtimeType,_this.isPublishing,_this.sendSettings);
}

@override
String toString() {
  final _this = this as MicrophonePublishingSettings;
  return 'MicrophonePublishingSettings(isPublishing: ${_this.isPublishing}, sendSettings: ${_this.sendSettings})';
}


}




/// Adds pattern-matching-related methods to [MicrophonePublishingSettings].
extension MicrophonePublishingSettingsPatterns on MicrophonePublishingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicrophonePublishingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicrophonePublishingSettings value)  $default,){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicrophonePublishingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isPublishing,  AudioSendSettings sendSettings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettings() when $default != null:
return $default(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isPublishing,  AudioSendSettings sendSettings)  $default,) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettings():
return $default(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isPublishing,  AudioSendSettings sendSettings)?  $default,) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettings() when $default != null:
return $default(_that.isPublishing,_that.sendSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MicrophonePublishingSettings implements MicrophonePublishingSettings {
  const _MicrophonePublishingSettings({required this.isPublishing, required this.sendSettings});
  factory _MicrophonePublishingSettings.fromJson(Map<String, dynamic> json) => _$MicrophonePublishingSettingsFromJson(json);

@override final  bool isPublishing;
@override final  AudioSendSettings sendSettings;


@override
Map<String, dynamic> toJson() {
  return _$MicrophonePublishingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrophonePublishingSettings&&(identical(other.isPublishing, isPublishing) || other.isPublishing == isPublishing)&&(identical(other.sendSettings, sendSettings) || other.sendSettings == sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isPublishing,sendSettings);
}

@override
String toString() {
    return 'MicrophonePublishingSettings(isPublishing: $isPublishing, sendSettings: $sendSettings)';
}


}




/// @nodoc
mixin _$MicrophonePublishingSettingsUpdate {

 Update<bool>? get isPublishing; Update<VideoSendSettingsUpdate>? get encodings;
/// Create a copy of MicrophonePublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicrophonePublishingSettingsUpdateCopyWith<MicrophonePublishingSettingsUpdate> get copyWith => _$MicrophonePublishingSettingsUpdateCopyWithImpl<MicrophonePublishingSettingsUpdate>(this as MicrophonePublishingSettingsUpdate, _$identity);

  /// Serializes this MicrophonePublishingSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicrophonePublishingSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicrophonePublishingSettingsUpdate&&(identical(other.isPublishing, _this.isPublishing) || other.isPublishing == _this.isPublishing)&&(identical(other.encodings, _this.encodings) || other.encodings == _this.encodings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicrophonePublishingSettingsUpdate;
  return Object.hash(runtimeType,_this.isPublishing,_this.encodings);
}

@override
String toString() {
  final _this = this as MicrophonePublishingSettingsUpdate;
  return 'MicrophonePublishingSettingsUpdate(isPublishing: ${_this.isPublishing}, encodings: ${_this.encodings})';
}


}

/// @nodoc
abstract mixin class $MicrophonePublishingSettingsUpdateCopyWith<$Res>  {
  factory $MicrophonePublishingSettingsUpdateCopyWith(MicrophonePublishingSettingsUpdate value, $Res Function(MicrophonePublishingSettingsUpdate) _then) = _$MicrophonePublishingSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<bool>? isPublishing, Update<VideoSendSettingsUpdate>? encodings
});




}
/// @nodoc
class _$MicrophonePublishingSettingsUpdateCopyWithImpl<$Res>
    implements $MicrophonePublishingSettingsUpdateCopyWith<$Res> {
  _$MicrophonePublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final MicrophonePublishingSettingsUpdate _self;
  final $Res Function(MicrophonePublishingSettingsUpdate) _then;

/// Create a copy of MicrophonePublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isPublishing = freezed,Object? encodings = freezed,}) {
  return _then(MicrophonePublishingSettingsUpdate.set(
isPublishing: freezed == isPublishing ? _self.isPublishing : isPublishing // ignore: cast_nullable_to_non_nullable
as Update<bool>?,encodings: freezed == encodings ? _self.encodings : encodings // ignore: cast_nullable_to_non_nullable
as Update<VideoSendSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MicrophonePublishingSettingsUpdate].
extension MicrophonePublishingSettingsUpdatePatterns on MicrophonePublishingSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MicrophonePublishingSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MicrophonePublishingSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MicrophonePublishingSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? encodings)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate() when set != null:
return set(_that.isPublishing,_that.encodings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? encodings)  set,}) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate():
return set(_that.isPublishing,_that.encodings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? encodings)?  set,}) {final _that = this;
switch (_that) {
case _MicrophonePublishingSettingsUpdate() when set != null:
return set(_that.isPublishing,_that.encodings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _MicrophonePublishingSettingsUpdate implements MicrophonePublishingSettingsUpdate {
  const _MicrophonePublishingSettingsUpdate({this.isPublishing, this.encodings});
  

@override final  Update<bool>? isPublishing;
@override final  Update<VideoSendSettingsUpdate>? encodings;

/// Create a copy of MicrophonePublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicrophonePublishingSettingsUpdateCopyWith<_MicrophonePublishingSettingsUpdate> get copyWith => __$MicrophonePublishingSettingsUpdateCopyWithImpl<_MicrophonePublishingSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MicrophonePublishingSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrophonePublishingSettingsUpdate&&(identical(other.isPublishing, isPublishing) || other.isPublishing == isPublishing)&&(identical(other.encodings, encodings) || other.encodings == encodings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isPublishing,encodings);
}

@override
String toString() {
    return 'MicrophonePublishingSettingsUpdate.set(isPublishing: $isPublishing, encodings: $encodings)';
}


}

/// @nodoc
abstract mixin class _$MicrophonePublishingSettingsUpdateCopyWith<$Res> implements $MicrophonePublishingSettingsUpdateCopyWith<$Res> {
  factory _$MicrophonePublishingSettingsUpdateCopyWith(_MicrophonePublishingSettingsUpdate value, $Res Function(_MicrophonePublishingSettingsUpdate) _then) = __$MicrophonePublishingSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<bool>? isPublishing, Update<VideoSendSettingsUpdate>? encodings
});




}
/// @nodoc
class __$MicrophonePublishingSettingsUpdateCopyWithImpl<$Res>
    implements _$MicrophonePublishingSettingsUpdateCopyWith<$Res> {
  __$MicrophonePublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final _MicrophonePublishingSettingsUpdate _self;
  final $Res Function(_MicrophonePublishingSettingsUpdate) _then;

/// Create a copy of MicrophonePublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isPublishing = freezed,Object? encodings = freezed,}) {
  return _then(_MicrophonePublishingSettingsUpdate(
isPublishing: freezed == isPublishing ? _self.isPublishing : isPublishing // ignore: cast_nullable_to_non_nullable
as Update<bool>?,encodings: freezed == encodings ? _self.encodings : encodings // ignore: cast_nullable_to_non_nullable
as Update<VideoSendSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$AudioSendSettings {

/// Default: [AudioSendSettingsChannelConfig.mono].
 AudioSendSettingsChannelConfig get channelConfig;/// Audio bitrate in bits/s. Defined by the platform if not set.
 int? get bitrate;

  /// Serializes this AudioSendSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSendSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSendSettings&&(identical(other.channelConfig, _this.channelConfig) || other.channelConfig == _this.channelConfig)&&(identical(other.bitrate, _this.bitrate) || other.bitrate == _this.bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSendSettings;
  return Object.hash(runtimeType,_this.channelConfig,_this.bitrate);
}

@override
String toString() {
  final _this = this as AudioSendSettings;
  return 'AudioSendSettings(channelConfig: ${_this.channelConfig}, bitrate: ${_this.bitrate})';
}


}




/// Adds pattern-matching-related methods to [AudioSendSettings].
extension AudioSendSettingsPatterns on AudioSendSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSendSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSendSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSendSettings value)  $default,){
final _that = this;
switch (_that) {
case _AudioSendSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSendSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSendSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSendSettingsChannelConfig channelConfig,  int? bitrate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSendSettings() when $default != null:
return $default(_that.channelConfig,_that.bitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSendSettingsChannelConfig channelConfig,  int? bitrate)  $default,) {final _that = this;
switch (_that) {
case _AudioSendSettings():
return $default(_that.channelConfig,_that.bitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSendSettingsChannelConfig channelConfig,  int? bitrate)?  $default,) {final _that = this;
switch (_that) {
case _AudioSendSettings() when $default != null:
return $default(_that.channelConfig,_that.bitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSendSettings implements AudioSendSettings {
  const _AudioSendSettings({required this.channelConfig, this.bitrate});
  factory _AudioSendSettings.fromJson(Map<String, dynamic> json) => _$AudioSendSettingsFromJson(json);

/// Default: [AudioSendSettingsChannelConfig.mono].
@override final  AudioSendSettingsChannelConfig channelConfig;
/// Audio bitrate in bits/s. Defined by the platform if not set.
@override final  int? bitrate;


@override
Map<String, dynamic> toJson() {
  return _$AudioSendSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSendSettings&&(identical(other.channelConfig, channelConfig) || other.channelConfig == channelConfig)&&(identical(other.bitrate, bitrate) || other.bitrate == bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,channelConfig,bitrate);
}

@override
String toString() {
    return 'AudioSendSettings(channelConfig: $channelConfig, bitrate: $bitrate)';
}


}




/// @nodoc
mixin _$AudioSendSettingsUpdate {

/// Default: [AudioSendSettingsChannelConfig.mono].
 AudioSendSettingsChannelConfigUpdate? get channelConfig;/// Audio bitrate in bits/s. Defined by the platform if not set.
 Update<int>? get bitrate;
/// Create a copy of AudioSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSendSettingsUpdateCopyWith<AudioSendSettingsUpdate> get copyWith => _$AudioSendSettingsUpdateCopyWithImpl<AudioSendSettingsUpdate>(this as AudioSendSettingsUpdate, _$identity);

  /// Serializes this AudioSendSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSendSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSendSettingsUpdate&&(identical(other.channelConfig, _this.channelConfig) || other.channelConfig == _this.channelConfig)&&(identical(other.bitrate, _this.bitrate) || other.bitrate == _this.bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSendSettingsUpdate;
  return Object.hash(runtimeType,_this.channelConfig,_this.bitrate);
}

@override
String toString() {
  final _this = this as AudioSendSettingsUpdate;
  return 'AudioSendSettingsUpdate(channelConfig: ${_this.channelConfig}, bitrate: ${_this.bitrate})';
}


}

/// @nodoc
abstract mixin class $AudioSendSettingsUpdateCopyWith<$Res>  {
  factory $AudioSendSettingsUpdateCopyWith(AudioSendSettingsUpdate value, $Res Function(AudioSendSettingsUpdate) _then) = _$AudioSendSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 AudioSendSettingsChannelConfigUpdate? channelConfig, Update<int>? bitrate
});




}
/// @nodoc
class _$AudioSendSettingsUpdateCopyWithImpl<$Res>
    implements $AudioSendSettingsUpdateCopyWith<$Res> {
  _$AudioSendSettingsUpdateCopyWithImpl(this._self, this._then);

  final AudioSendSettingsUpdate _self;
  final $Res Function(AudioSendSettingsUpdate) _then;

/// Create a copy of AudioSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channelConfig = freezed,Object? bitrate = freezed,}) {
  return _then(AudioSendSettingsUpdate.set(
channelConfig: freezed == channelConfig ? _self.channelConfig : channelConfig // ignore: cast_nullable_to_non_nullable
as AudioSendSettingsChannelConfigUpdate?,bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSendSettingsUpdate].
extension AudioSendSettingsUpdatePatterns on AudioSendSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AudioSendSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AudioSendSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AudioSendSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AudioSendSettingsChannelConfigUpdate? channelConfig,  Update<int>? bitrate)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate() when set != null:
return set(_that.channelConfig,_that.bitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AudioSendSettingsChannelConfigUpdate? channelConfig,  Update<int>? bitrate)  set,}) {final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate():
return set(_that.channelConfig,_that.bitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AudioSendSettingsChannelConfigUpdate? channelConfig,  Update<int>? bitrate)?  set,}) {final _that = this;
switch (_that) {
case _AudioSendSettingsUpdate() when set != null:
return set(_that.channelConfig,_that.bitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _AudioSendSettingsUpdate implements AudioSendSettingsUpdate {
  const _AudioSendSettingsUpdate({this.channelConfig, this.bitrate});
  

/// Default: [AudioSendSettingsChannelConfig.mono].
@override final  AudioSendSettingsChannelConfigUpdate? channelConfig;
/// Audio bitrate in bits/s. Defined by the platform if not set.
@override final  Update<int>? bitrate;

/// Create a copy of AudioSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSendSettingsUpdateCopyWith<_AudioSendSettingsUpdate> get copyWith => __$AudioSendSettingsUpdateCopyWithImpl<_AudioSendSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSendSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSendSettingsUpdate&&(identical(other.channelConfig, channelConfig) || other.channelConfig == channelConfig)&&(identical(other.bitrate, bitrate) || other.bitrate == bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,channelConfig,bitrate);
}

@override
String toString() {
    return 'AudioSendSettingsUpdate.set(channelConfig: $channelConfig, bitrate: $bitrate)';
}


}

/// @nodoc
abstract mixin class _$AudioSendSettingsUpdateCopyWith<$Res> implements $AudioSendSettingsUpdateCopyWith<$Res> {
  factory _$AudioSendSettingsUpdateCopyWith(_AudioSendSettingsUpdate value, $Res Function(_AudioSendSettingsUpdate) _then) = __$AudioSendSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 AudioSendSettingsChannelConfigUpdate? channelConfig, Update<int>? bitrate
});




}
/// @nodoc
class __$AudioSendSettingsUpdateCopyWithImpl<$Res>
    implements _$AudioSendSettingsUpdateCopyWith<$Res> {
  __$AudioSendSettingsUpdateCopyWithImpl(this._self, this._then);

  final _AudioSendSettingsUpdate _self;
  final $Res Function(_AudioSendSettingsUpdate) _then;

/// Create a copy of AudioSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channelConfig = freezed,Object? bitrate = freezed,}) {
  return _then(_AudioSendSettingsUpdate(
channelConfig: freezed == channelConfig ? _self.channelConfig : channelConfig // ignore: cast_nullable_to_non_nullable
as AudioSendSettingsChannelConfigUpdate?,bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,
  ));
}


}


/// @nodoc
mixin _$CameraPublishingSettings {

 bool get isPublishing; VideoSendSettings get sendSettings;

  /// Serializes this CameraPublishingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CameraPublishingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraPublishingSettings&&(identical(other.isPublishing, _this.isPublishing) || other.isPublishing == _this.isPublishing)&&(identical(other.sendSettings, _this.sendSettings) || other.sendSettings == _this.sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CameraPublishingSettings;
  return Object.hash(runtimeType,_this.isPublishing,_this.sendSettings);
}

@override
String toString() {
  final _this = this as CameraPublishingSettings;
  return 'CameraPublishingSettings(isPublishing: ${_this.isPublishing}, sendSettings: ${_this.sendSettings})';
}


}




/// Adds pattern-matching-related methods to [CameraPublishingSettings].
extension CameraPublishingSettingsPatterns on CameraPublishingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CameraPublishingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraPublishingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CameraPublishingSettings value)  $default,){
final _that = this;
switch (_that) {
case _CameraPublishingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CameraPublishingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _CameraPublishingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isPublishing,  VideoSendSettings sendSettings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraPublishingSettings() when $default != null:
return $default(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isPublishing,  VideoSendSettings sendSettings)  $default,) {final _that = this;
switch (_that) {
case _CameraPublishingSettings():
return $default(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isPublishing,  VideoSendSettings sendSettings)?  $default,) {final _that = this;
switch (_that) {
case _CameraPublishingSettings() when $default != null:
return $default(_that.isPublishing,_that.sendSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CameraPublishingSettings implements CameraPublishingSettings {
  const _CameraPublishingSettings({required this.isPublishing, required this.sendSettings});
  factory _CameraPublishingSettings.fromJson(Map<String, dynamic> json) => _$CameraPublishingSettingsFromJson(json);

@override final  bool isPublishing;
@override final  VideoSendSettings sendSettings;


@override
Map<String, dynamic> toJson() {
  return _$CameraPublishingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraPublishingSettings&&(identical(other.isPublishing, isPublishing) || other.isPublishing == isPublishing)&&(identical(other.sendSettings, sendSettings) || other.sendSettings == sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isPublishing,sendSettings);
}

@override
String toString() {
    return 'CameraPublishingSettings(isPublishing: $isPublishing, sendSettings: $sendSettings)';
}


}




/// @nodoc
mixin _$CameraPublishingSettingsUpdate {

 Update<bool>? get isPublishing; Update<VideoSendSettingsUpdate>? get sendSettings;
/// Create a copy of CameraPublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraPublishingSettingsUpdateCopyWith<CameraPublishingSettingsUpdate> get copyWith => _$CameraPublishingSettingsUpdateCopyWithImpl<CameraPublishingSettingsUpdate>(this as CameraPublishingSettingsUpdate, _$identity);

  /// Serializes this CameraPublishingSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CameraPublishingSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraPublishingSettingsUpdate&&(identical(other.isPublishing, _this.isPublishing) || other.isPublishing == _this.isPublishing)&&(identical(other.sendSettings, _this.sendSettings) || other.sendSettings == _this.sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CameraPublishingSettingsUpdate;
  return Object.hash(runtimeType,_this.isPublishing,_this.sendSettings);
}

@override
String toString() {
  final _this = this as CameraPublishingSettingsUpdate;
  return 'CameraPublishingSettingsUpdate(isPublishing: ${_this.isPublishing}, sendSettings: ${_this.sendSettings})';
}


}

/// @nodoc
abstract mixin class $CameraPublishingSettingsUpdateCopyWith<$Res>  {
  factory $CameraPublishingSettingsUpdateCopyWith(CameraPublishingSettingsUpdate value, $Res Function(CameraPublishingSettingsUpdate) _then) = _$CameraPublishingSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<bool>? isPublishing, Update<VideoSendSettingsUpdate>? sendSettings
});




}
/// @nodoc
class _$CameraPublishingSettingsUpdateCopyWithImpl<$Res>
    implements $CameraPublishingSettingsUpdateCopyWith<$Res> {
  _$CameraPublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final CameraPublishingSettingsUpdate _self;
  final $Res Function(CameraPublishingSettingsUpdate) _then;

/// Create a copy of CameraPublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isPublishing = freezed,Object? sendSettings = freezed,}) {
  return _then(CameraPublishingSettingsUpdate.set(
isPublishing: freezed == isPublishing ? _self.isPublishing : isPublishing // ignore: cast_nullable_to_non_nullable
as Update<bool>?,sendSettings: freezed == sendSettings ? _self.sendSettings : sendSettings // ignore: cast_nullable_to_non_nullable
as Update<VideoSendSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CameraPublishingSettingsUpdate].
extension CameraPublishingSettingsUpdatePatterns on CameraPublishingSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CameraPublishingSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CameraPublishingSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CameraPublishingSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? sendSettings)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate() when set != null:
return set(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? sendSettings)  set,}) {final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate():
return set(_that.isPublishing,_that.sendSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<bool>? isPublishing,  Update<VideoSendSettingsUpdate>? sendSettings)?  set,}) {final _that = this;
switch (_that) {
case _CameraPublishingSettingsUpdate() when set != null:
return set(_that.isPublishing,_that.sendSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _CameraPublishingSettingsUpdate implements CameraPublishingSettingsUpdate {
  const _CameraPublishingSettingsUpdate({this.isPublishing, this.sendSettings});
  

@override final  Update<bool>? isPublishing;
@override final  Update<VideoSendSettingsUpdate>? sendSettings;

/// Create a copy of CameraPublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CameraPublishingSettingsUpdateCopyWith<_CameraPublishingSettingsUpdate> get copyWith => __$CameraPublishingSettingsUpdateCopyWithImpl<_CameraPublishingSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CameraPublishingSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraPublishingSettingsUpdate&&(identical(other.isPublishing, isPublishing) || other.isPublishing == isPublishing)&&(identical(other.sendSettings, sendSettings) || other.sendSettings == sendSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isPublishing,sendSettings);
}

@override
String toString() {
    return 'CameraPublishingSettingsUpdate.set(isPublishing: $isPublishing, sendSettings: $sendSettings)';
}


}

/// @nodoc
abstract mixin class _$CameraPublishingSettingsUpdateCopyWith<$Res> implements $CameraPublishingSettingsUpdateCopyWith<$Res> {
  factory _$CameraPublishingSettingsUpdateCopyWith(_CameraPublishingSettingsUpdate value, $Res Function(_CameraPublishingSettingsUpdate) _then) = __$CameraPublishingSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<bool>? isPublishing, Update<VideoSendSettingsUpdate>? sendSettings
});




}
/// @nodoc
class __$CameraPublishingSettingsUpdateCopyWithImpl<$Res>
    implements _$CameraPublishingSettingsUpdateCopyWith<$Res> {
  __$CameraPublishingSettingsUpdateCopyWithImpl(this._self, this._then);

  final _CameraPublishingSettingsUpdate _self;
  final $Res Function(_CameraPublishingSettingsUpdate) _then;

/// Create a copy of CameraPublishingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isPublishing = freezed,Object? sendSettings = freezed,}) {
  return _then(_CameraPublishingSettingsUpdate(
isPublishing: freezed == isPublishing ? _self.isPublishing : isPublishing // ignore: cast_nullable_to_non_nullable
as Update<bool>?,sendSettings: freezed == sendSettings ? _self.sendSettings : sendSettings // ignore: cast_nullable_to_non_nullable
as Update<VideoSendSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$VideoSendSettings {

 VideoSendSettingsMaxQuality get maxQuality; VideoEncodingSettingsConfigsByQuality get encodings;/// Whether Daily may adapt the layers being sent to the network conditions (adaptive bitrate).
///
/// On by default: when the connection allows, more bitrate is sent, at the cost of more CPU to
/// encode it.
 bool get allowAdaptiveLayers;/// The codec the track is preferably sent with, or `null` if none is preferred.
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) VideoSendSettingsCodecName? get preferredCodec;/// The bitrate, in bits/s, the video encoder starts sending at before bandwidth estimation
/// adapts it.
 int get startBitrate;/// A cap, in bits/s, on the bitrate adaptive bitrate can ramp up to, or `null` if there is none.
 int? get adaptiveLayerMaxBitrate;

  /// Serializes this VideoSendSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSendSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSendSettings&&(identical(other.maxQuality, _this.maxQuality) || other.maxQuality == _this.maxQuality)&&(identical(other.encodings, _this.encodings) || other.encodings == _this.encodings)&&(identical(other.allowAdaptiveLayers, _this.allowAdaptiveLayers) || other.allowAdaptiveLayers == _this.allowAdaptiveLayers)&&(identical(other.preferredCodec, _this.preferredCodec) || other.preferredCodec == _this.preferredCodec)&&(identical(other.startBitrate, _this.startBitrate) || other.startBitrate == _this.startBitrate)&&(identical(other.adaptiveLayerMaxBitrate, _this.adaptiveLayerMaxBitrate) || other.adaptiveLayerMaxBitrate == _this.adaptiveLayerMaxBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSendSettings;
  return Object.hash(runtimeType,_this.maxQuality,_this.encodings,_this.allowAdaptiveLayers,_this.preferredCodec,_this.startBitrate,_this.adaptiveLayerMaxBitrate);
}

@override
String toString() {
  final _this = this as VideoSendSettings;
  return 'VideoSendSettings(maxQuality: ${_this.maxQuality}, encodings: ${_this.encodings}, allowAdaptiveLayers: ${_this.allowAdaptiveLayers}, preferredCodec: ${_this.preferredCodec}, startBitrate: ${_this.startBitrate}, adaptiveLayerMaxBitrate: ${_this.adaptiveLayerMaxBitrate})';
}


}




/// Adds pattern-matching-related methods to [VideoSendSettings].
extension VideoSendSettingsPatterns on VideoSendSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoSendSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSendSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoSendSettings value)  $default,){
final _that = this;
switch (_that) {
case _VideoSendSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoSendSettings value)?  $default,){
final _that = this;
switch (_that) {
case _VideoSendSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VideoSendSettingsMaxQuality maxQuality,  VideoEncodingSettingsConfigsByQuality encodings,  bool allowAdaptiveLayers, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  VideoSendSettingsCodecName? preferredCodec,  int startBitrate,  int? adaptiveLayerMaxBitrate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSendSettings() when $default != null:
return $default(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VideoSendSettingsMaxQuality maxQuality,  VideoEncodingSettingsConfigsByQuality encodings,  bool allowAdaptiveLayers, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  VideoSendSettingsCodecName? preferredCodec,  int startBitrate,  int? adaptiveLayerMaxBitrate)  $default,) {final _that = this;
switch (_that) {
case _VideoSendSettings():
return $default(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VideoSendSettingsMaxQuality maxQuality,  VideoEncodingSettingsConfigsByQuality encodings,  bool allowAdaptiveLayers, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  VideoSendSettingsCodecName? preferredCodec,  int startBitrate,  int? adaptiveLayerMaxBitrate)?  $default,) {final _that = this;
switch (_that) {
case _VideoSendSettings() when $default != null:
return $default(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoSendSettings implements VideoSendSettings {
  const _VideoSendSettings({required this.maxQuality, required this.encodings, this.allowAdaptiveLayers = true, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.preferredCodec, required this.startBitrate, this.adaptiveLayerMaxBitrate});
  factory _VideoSendSettings.fromJson(Map<String, dynamic> json) => _$VideoSendSettingsFromJson(json);

@override final  VideoSendSettingsMaxQuality maxQuality;
@override final  VideoEncodingSettingsConfigsByQuality encodings;
/// Whether Daily may adapt the layers being sent to the network conditions (adaptive bitrate).
///
/// On by default: when the connection allows, more bitrate is sent, at the cost of more CPU to
/// encode it.
@override@JsonKey() final  bool allowAdaptiveLayers;
/// The codec the track is preferably sent with, or `null` if none is preferred.
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  VideoSendSettingsCodecName? preferredCodec;
/// The bitrate, in bits/s, the video encoder starts sending at before bandwidth estimation
/// adapts it.
@override final  int startBitrate;
/// A cap, in bits/s, on the bitrate adaptive bitrate can ramp up to, or `null` if there is none.
@override final  int? adaptiveLayerMaxBitrate;


@override
Map<String, dynamic> toJson() {
  return _$VideoSendSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSendSettings&&(identical(other.maxQuality, maxQuality) || other.maxQuality == maxQuality)&&(identical(other.encodings, encodings) || other.encodings == encodings)&&(identical(other.allowAdaptiveLayers, allowAdaptiveLayers) || other.allowAdaptiveLayers == allowAdaptiveLayers)&&(identical(other.preferredCodec, preferredCodec) || other.preferredCodec == preferredCodec)&&(identical(other.startBitrate, startBitrate) || other.startBitrate == startBitrate)&&(identical(other.adaptiveLayerMaxBitrate, adaptiveLayerMaxBitrate) || other.adaptiveLayerMaxBitrate == adaptiveLayerMaxBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxQuality,encodings,allowAdaptiveLayers,preferredCodec,startBitrate,adaptiveLayerMaxBitrate);
}

@override
String toString() {
    return 'VideoSendSettings(maxQuality: $maxQuality, encodings: $encodings, allowAdaptiveLayers: $allowAdaptiveLayers, preferredCodec: $preferredCodec, startBitrate: $startBitrate, adaptiveLayerMaxBitrate: $adaptiveLayerMaxBitrate)';
}


}




/// @nodoc
mixin _$VideoSendSettingsUpdate {

/// Set the maximum quality to be used for a video track. If set to a quality level for which there are no
/// encoding setting specified, the client will use the next lower quality for which encoding setting do exist.
 VideoSendSettingsMaxQualityUpdate? get maxQuality;/// Custom encoding configuration for each of the quality settings.
///
/// Note that when encoding settings are given for a quality level, encoding settings for all lower qualities
/// must also be specified.
///
/// E.g., if settings are given for the high quality, settings for the low and medium qualities must also be given.
///
/// See [VideoEncodingSettings] for default values.
 Update<VideoEncodingSettingsConfigsByQualityUpdate>? get encodings;/// Whether Daily may adapt the layers being sent to the network conditions (adaptive bitrate).
///
/// On by default. Set it to `false` to keep to the configured [encodings], which uses less CPU
/// at the cost of the higher quality adaptive bitrate can send on a good connection.
 Update<bool>? get allowAdaptiveLayers;/// The codec to send the track with, if the call supports it. Default is
/// [VideoSendSettingsCodecNameUpdate.vp8].
///
/// Set it before joining: the codec can't change during a call.
 VideoSendSettingsCodecNameUpdate? get preferredCodec;/// The bitrate, in bits/s, the video encoder starts sending at before bandwidth estimation
/// adapts it. Must be at least 1000. Default is 1000000.
 Update<int>? get startBitrate;/// Caps, in bits/s, the bitrate adaptive bitrate can ramp up to. It never goes below 200000,
/// the lowest bitrate the adaptive layer supports. Use [IntUpdate.fromDefaults] to remove a
/// cap set before. No cap by default.
 Update<int>? get adaptiveLayerMaxBitrate;
/// Create a copy of VideoSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoSendSettingsUpdateCopyWith<VideoSendSettingsUpdate> get copyWith => _$VideoSendSettingsUpdateCopyWithImpl<VideoSendSettingsUpdate>(this as VideoSendSettingsUpdate, _$identity);

  /// Serializes this VideoSendSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSendSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSendSettingsUpdate&&(identical(other.maxQuality, _this.maxQuality) || other.maxQuality == _this.maxQuality)&&(identical(other.encodings, _this.encodings) || other.encodings == _this.encodings)&&(identical(other.allowAdaptiveLayers, _this.allowAdaptiveLayers) || other.allowAdaptiveLayers == _this.allowAdaptiveLayers)&&(identical(other.preferredCodec, _this.preferredCodec) || other.preferredCodec == _this.preferredCodec)&&(identical(other.startBitrate, _this.startBitrate) || other.startBitrate == _this.startBitrate)&&(identical(other.adaptiveLayerMaxBitrate, _this.adaptiveLayerMaxBitrate) || other.adaptiveLayerMaxBitrate == _this.adaptiveLayerMaxBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSendSettingsUpdate;
  return Object.hash(runtimeType,_this.maxQuality,_this.encodings,_this.allowAdaptiveLayers,_this.preferredCodec,_this.startBitrate,_this.adaptiveLayerMaxBitrate);
}

@override
String toString() {
  final _this = this as VideoSendSettingsUpdate;
  return 'VideoSendSettingsUpdate(maxQuality: ${_this.maxQuality}, encodings: ${_this.encodings}, allowAdaptiveLayers: ${_this.allowAdaptiveLayers}, preferredCodec: ${_this.preferredCodec}, startBitrate: ${_this.startBitrate}, adaptiveLayerMaxBitrate: ${_this.adaptiveLayerMaxBitrate})';
}


}

/// @nodoc
abstract mixin class $VideoSendSettingsUpdateCopyWith<$Res>  {
  factory $VideoSendSettingsUpdateCopyWith(VideoSendSettingsUpdate value, $Res Function(VideoSendSettingsUpdate) _then) = _$VideoSendSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 VideoSendSettingsMaxQualityUpdate? maxQuality, Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings, Update<bool>? allowAdaptiveLayers, VideoSendSettingsCodecNameUpdate? preferredCodec, Update<int>? startBitrate, Update<int>? adaptiveLayerMaxBitrate
});




}
/// @nodoc
class _$VideoSendSettingsUpdateCopyWithImpl<$Res>
    implements $VideoSendSettingsUpdateCopyWith<$Res> {
  _$VideoSendSettingsUpdateCopyWithImpl(this._self, this._then);

  final VideoSendSettingsUpdate _self;
  final $Res Function(VideoSendSettingsUpdate) _then;

/// Create a copy of VideoSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxQuality = freezed,Object? encodings = freezed,Object? allowAdaptiveLayers = freezed,Object? preferredCodec = freezed,Object? startBitrate = freezed,Object? adaptiveLayerMaxBitrate = freezed,}) {
  return _then(VideoSendSettingsUpdate.set(
maxQuality: freezed == maxQuality ? _self.maxQuality : maxQuality // ignore: cast_nullable_to_non_nullable
as VideoSendSettingsMaxQualityUpdate?,encodings: freezed == encodings ? _self.encodings : encodings // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigsByQualityUpdate>?,allowAdaptiveLayers: freezed == allowAdaptiveLayers ? _self.allowAdaptiveLayers : allowAdaptiveLayers // ignore: cast_nullable_to_non_nullable
as Update<bool>?,preferredCodec: freezed == preferredCodec ? _self.preferredCodec : preferredCodec // ignore: cast_nullable_to_non_nullable
as VideoSendSettingsCodecNameUpdate?,startBitrate: freezed == startBitrate ? _self.startBitrate : startBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,adaptiveLayerMaxBitrate: freezed == adaptiveLayerMaxBitrate ? _self.adaptiveLayerMaxBitrate : adaptiveLayerMaxBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoSendSettingsUpdate].
extension VideoSendSettingsUpdatePatterns on VideoSendSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoSendSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoSendSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoSendSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VideoSendSettingsMaxQualityUpdate? maxQuality,  Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings,  Update<bool>? allowAdaptiveLayers,  VideoSendSettingsCodecNameUpdate? preferredCodec,  Update<int>? startBitrate,  Update<int>? adaptiveLayerMaxBitrate)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate() when set != null:
return set(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VideoSendSettingsMaxQualityUpdate? maxQuality,  Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings,  Update<bool>? allowAdaptiveLayers,  VideoSendSettingsCodecNameUpdate? preferredCodec,  Update<int>? startBitrate,  Update<int>? adaptiveLayerMaxBitrate)  set,}) {final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate():
return set(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VideoSendSettingsMaxQualityUpdate? maxQuality,  Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings,  Update<bool>? allowAdaptiveLayers,  VideoSendSettingsCodecNameUpdate? preferredCodec,  Update<int>? startBitrate,  Update<int>? adaptiveLayerMaxBitrate)?  set,}) {final _that = this;
switch (_that) {
case _VideoSendSettingsUpdate() when set != null:
return set(_that.maxQuality,_that.encodings,_that.allowAdaptiveLayers,_that.preferredCodec,_that.startBitrate,_that.adaptiveLayerMaxBitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoSendSettingsUpdate implements VideoSendSettingsUpdate {
  const _VideoSendSettingsUpdate({this.maxQuality, this.encodings, this.allowAdaptiveLayers, this.preferredCodec, this.startBitrate, this.adaptiveLayerMaxBitrate});
  

/// Set the maximum quality to be used for a video track. If set to a quality level for which there are no
/// encoding setting specified, the client will use the next lower quality for which encoding setting do exist.
@override final  VideoSendSettingsMaxQualityUpdate? maxQuality;
/// Custom encoding configuration for each of the quality settings.
///
/// Note that when encoding settings are given for a quality level, encoding settings for all lower qualities
/// must also be specified.
///
/// E.g., if settings are given for the high quality, settings for the low and medium qualities must also be given.
///
/// See [VideoEncodingSettings] for default values.
@override final  Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings;
/// Whether Daily may adapt the layers being sent to the network conditions (adaptive bitrate).
///
/// On by default. Set it to `false` to keep to the configured [encodings], which uses less CPU
/// at the cost of the higher quality adaptive bitrate can send on a good connection.
@override final  Update<bool>? allowAdaptiveLayers;
/// The codec to send the track with, if the call supports it. Default is
/// [VideoSendSettingsCodecNameUpdate.vp8].
///
/// Set it before joining: the codec can't change during a call.
@override final  VideoSendSettingsCodecNameUpdate? preferredCodec;
/// The bitrate, in bits/s, the video encoder starts sending at before bandwidth estimation
/// adapts it. Must be at least 1000. Default is 1000000.
@override final  Update<int>? startBitrate;
/// Caps, in bits/s, the bitrate adaptive bitrate can ramp up to. It never goes below 200000,
/// the lowest bitrate the adaptive layer supports. Use [IntUpdate.fromDefaults] to remove a
/// cap set before. No cap by default.
@override final  Update<int>? adaptiveLayerMaxBitrate;

/// Create a copy of VideoSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoSendSettingsUpdateCopyWith<_VideoSendSettingsUpdate> get copyWith => __$VideoSendSettingsUpdateCopyWithImpl<_VideoSendSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoSendSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSendSettingsUpdate&&(identical(other.maxQuality, maxQuality) || other.maxQuality == maxQuality)&&(identical(other.encodings, encodings) || other.encodings == encodings)&&(identical(other.allowAdaptiveLayers, allowAdaptiveLayers) || other.allowAdaptiveLayers == allowAdaptiveLayers)&&(identical(other.preferredCodec, preferredCodec) || other.preferredCodec == preferredCodec)&&(identical(other.startBitrate, startBitrate) || other.startBitrate == startBitrate)&&(identical(other.adaptiveLayerMaxBitrate, adaptiveLayerMaxBitrate) || other.adaptiveLayerMaxBitrate == adaptiveLayerMaxBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxQuality,encodings,allowAdaptiveLayers,preferredCodec,startBitrate,adaptiveLayerMaxBitrate);
}

@override
String toString() {
    return 'VideoSendSettingsUpdate.set(maxQuality: $maxQuality, encodings: $encodings, allowAdaptiveLayers: $allowAdaptiveLayers, preferredCodec: $preferredCodec, startBitrate: $startBitrate, adaptiveLayerMaxBitrate: $adaptiveLayerMaxBitrate)';
}


}

/// @nodoc
abstract mixin class _$VideoSendSettingsUpdateCopyWith<$Res> implements $VideoSendSettingsUpdateCopyWith<$Res> {
  factory _$VideoSendSettingsUpdateCopyWith(_VideoSendSettingsUpdate value, $Res Function(_VideoSendSettingsUpdate) _then) = __$VideoSendSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 VideoSendSettingsMaxQualityUpdate? maxQuality, Update<VideoEncodingSettingsConfigsByQualityUpdate>? encodings, Update<bool>? allowAdaptiveLayers, VideoSendSettingsCodecNameUpdate? preferredCodec, Update<int>? startBitrate, Update<int>? adaptiveLayerMaxBitrate
});




}
/// @nodoc
class __$VideoSendSettingsUpdateCopyWithImpl<$Res>
    implements _$VideoSendSettingsUpdateCopyWith<$Res> {
  __$VideoSendSettingsUpdateCopyWithImpl(this._self, this._then);

  final _VideoSendSettingsUpdate _self;
  final $Res Function(_VideoSendSettingsUpdate) _then;

/// Create a copy of VideoSendSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxQuality = freezed,Object? encodings = freezed,Object? allowAdaptiveLayers = freezed,Object? preferredCodec = freezed,Object? startBitrate = freezed,Object? adaptiveLayerMaxBitrate = freezed,}) {
  return _then(_VideoSendSettingsUpdate(
maxQuality: freezed == maxQuality ? _self.maxQuality : maxQuality // ignore: cast_nullable_to_non_nullable
as VideoSendSettingsMaxQualityUpdate?,encodings: freezed == encodings ? _self.encodings : encodings // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigsByQualityUpdate>?,allowAdaptiveLayers: freezed == allowAdaptiveLayers ? _self.allowAdaptiveLayers : allowAdaptiveLayers // ignore: cast_nullable_to_non_nullable
as Update<bool>?,preferredCodec: freezed == preferredCodec ? _self.preferredCodec : preferredCodec // ignore: cast_nullable_to_non_nullable
as VideoSendSettingsCodecNameUpdate?,startBitrate: freezed == startBitrate ? _self.startBitrate : startBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,adaptiveLayerMaxBitrate: freezed == adaptiveLayerMaxBitrate ? _self.adaptiveLayerMaxBitrate : adaptiveLayerMaxBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,
  ));
}


}


/// @nodoc
mixin _$VideoEncodingSettingsConfigsByQuality {

 VideoEncodingSettingsConfig get low; VideoEncodingSettingsConfig? get medium; VideoEncodingSettingsConfig? get high;

  /// Serializes this VideoEncodingSettingsConfigsByQuality to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoEncodingSettingsConfigsByQuality;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettingsConfigsByQuality&&(identical(other.low, _this.low) || other.low == _this.low)&&(identical(other.medium, _this.medium) || other.medium == _this.medium)&&(identical(other.high, _this.high) || other.high == _this.high));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoEncodingSettingsConfigsByQuality;
  return Object.hash(runtimeType,_this.low,_this.medium,_this.high);
}

@override
String toString() {
  final _this = this as VideoEncodingSettingsConfigsByQuality;
  return 'VideoEncodingSettingsConfigsByQuality(low: ${_this.low}, medium: ${_this.medium}, high: ${_this.high})';
}


}




/// Adds pattern-matching-related methods to [VideoEncodingSettingsConfigsByQuality].
extension VideoEncodingSettingsConfigsByQualityPatterns on VideoEncodingSettingsConfigsByQuality {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoEncodingSettingsConfigsByQuality value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoEncodingSettingsConfigsByQuality value)  $default,){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoEncodingSettingsConfigsByQuality value)?  $default,){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VideoEncodingSettingsConfig low,  VideoEncodingSettingsConfig? medium,  VideoEncodingSettingsConfig? high)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality() when $default != null:
return $default(_that.low,_that.medium,_that.high);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VideoEncodingSettingsConfig low,  VideoEncodingSettingsConfig? medium,  VideoEncodingSettingsConfig? high)  $default,) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality():
return $default(_that.low,_that.medium,_that.high);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VideoEncodingSettingsConfig low,  VideoEncodingSettingsConfig? medium,  VideoEncodingSettingsConfig? high)?  $default,) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQuality() when $default != null:
return $default(_that.low,_that.medium,_that.high);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoEncodingSettingsConfigsByQuality implements VideoEncodingSettingsConfigsByQuality {
  const _VideoEncodingSettingsConfigsByQuality({required this.low, this.medium, this.high});
  factory _VideoEncodingSettingsConfigsByQuality.fromJson(Map<String, dynamic> json) => _$VideoEncodingSettingsConfigsByQualityFromJson(json);

@override final  VideoEncodingSettingsConfig low;
@override final  VideoEncodingSettingsConfig? medium;
@override final  VideoEncodingSettingsConfig? high;


@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsConfigsByQualityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsConfigsByQuality&&(identical(other.low, low) || other.low == low)&&(identical(other.medium, medium) || other.medium == medium)&&(identical(other.high, high) || other.high == high));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,low,medium,high);
}

@override
String toString() {
    return 'VideoEncodingSettingsConfigsByQuality(low: $low, medium: $medium, high: $high)';
}


}




/// @nodoc
mixin _$VideoEncodingSettingsConfigsByQualityUpdate {

 Update<VideoEncodingSettingsConfigUpdate>? get low; Update<VideoEncodingSettingsConfigUpdate>? get medium; Update<VideoEncodingSettingsConfigUpdate>? get high;
/// Create a copy of VideoEncodingSettingsConfigsByQualityUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<VideoEncodingSettingsConfigsByQualityUpdate> get copyWith => _$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl<VideoEncodingSettingsConfigsByQualityUpdate>(this as VideoEncodingSettingsConfigsByQualityUpdate, _$identity);

  /// Serializes this VideoEncodingSettingsConfigsByQualityUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoEncodingSettingsConfigsByQualityUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettingsConfigsByQualityUpdate&&(identical(other.low, _this.low) || other.low == _this.low)&&(identical(other.medium, _this.medium) || other.medium == _this.medium)&&(identical(other.high, _this.high) || other.high == _this.high));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoEncodingSettingsConfigsByQualityUpdate;
  return Object.hash(runtimeType,_this.low,_this.medium,_this.high);
}

@override
String toString() {
  final _this = this as VideoEncodingSettingsConfigsByQualityUpdate;
  return 'VideoEncodingSettingsConfigsByQualityUpdate(low: ${_this.low}, medium: ${_this.medium}, high: ${_this.high})';
}


}

/// @nodoc
abstract mixin class $VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res>  {
  factory $VideoEncodingSettingsConfigsByQualityUpdateCopyWith(VideoEncodingSettingsConfigsByQualityUpdate value, $Res Function(VideoEncodingSettingsConfigsByQualityUpdate) _then) = _$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl;
@useResult
$Res call({
 Update<VideoEncodingSettingsConfigUpdate>? low, Update<VideoEncodingSettingsConfigUpdate>? medium, Update<VideoEncodingSettingsConfigUpdate>? high
});




}
/// @nodoc
class _$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl<$Res>
    implements $VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> {
  _$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl(this._self, this._then);

  final VideoEncodingSettingsConfigsByQualityUpdate _self;
  final $Res Function(VideoEncodingSettingsConfigsByQualityUpdate) _then;

/// Create a copy of VideoEncodingSettingsConfigsByQualityUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? low = freezed,Object? medium = freezed,Object? high = freezed,}) {
  return _then(VideoEncodingSettingsConfigsByQualityUpdate.set(
low: freezed == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,medium: freezed == medium ? _self.medium : medium // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,high: freezed == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoEncodingSettingsConfigsByQualityUpdate].
extension VideoEncodingSettingsConfigsByQualityUpdatePatterns on VideoEncodingSettingsConfigsByQualityUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoEncodingSettingsConfigsByQualityUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoEncodingSettingsConfigsByQualityUpdate value)  set,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoEncodingSettingsConfigsByQualityUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<VideoEncodingSettingsConfigUpdate>? low,  Update<VideoEncodingSettingsConfigUpdate>? medium,  Update<VideoEncodingSettingsConfigUpdate>? high)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate() when set != null:
return set(_that.low,_that.medium,_that.high);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<VideoEncodingSettingsConfigUpdate>? low,  Update<VideoEncodingSettingsConfigUpdate>? medium,  Update<VideoEncodingSettingsConfigUpdate>? high)  set,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate():
return set(_that.low,_that.medium,_that.high);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<VideoEncodingSettingsConfigUpdate>? low,  Update<VideoEncodingSettingsConfigUpdate>? medium,  Update<VideoEncodingSettingsConfigUpdate>? high)?  set,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigsByQualityUpdate() when set != null:
return set(_that.low,_that.medium,_that.high);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettingsConfigsByQualityUpdate implements VideoEncodingSettingsConfigsByQualityUpdate {
  const _VideoEncodingSettingsConfigsByQualityUpdate({this.low, this.medium, this.high});
  

@override final  Update<VideoEncodingSettingsConfigUpdate>? low;
@override final  Update<VideoEncodingSettingsConfigUpdate>? medium;
@override final  Update<VideoEncodingSettingsConfigUpdate>? high;

/// Create a copy of VideoEncodingSettingsConfigsByQualityUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<_VideoEncodingSettingsConfigsByQualityUpdate> get copyWith => __$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl<_VideoEncodingSettingsConfigsByQualityUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsConfigsByQualityUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsConfigsByQualityUpdate&&(identical(other.low, low) || other.low == low)&&(identical(other.medium, medium) || other.medium == medium)&&(identical(other.high, high) || other.high == high));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,low,medium,high);
}

@override
String toString() {
    return 'VideoEncodingSettingsConfigsByQualityUpdate.set(low: $low, medium: $medium, high: $high)';
}


}

/// @nodoc
abstract mixin class _$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> implements $VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> {
  factory _$VideoEncodingSettingsConfigsByQualityUpdateCopyWith(_VideoEncodingSettingsConfigsByQualityUpdate value, $Res Function(_VideoEncodingSettingsConfigsByQualityUpdate) _then) = __$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<VideoEncodingSettingsConfigUpdate>? low, Update<VideoEncodingSettingsConfigUpdate>? medium, Update<VideoEncodingSettingsConfigUpdate>? high
});




}
/// @nodoc
class __$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl<$Res>
    implements _$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> {
  __$VideoEncodingSettingsConfigsByQualityUpdateCopyWithImpl(this._self, this._then);

  final _VideoEncodingSettingsConfigsByQualityUpdate _self;
  final $Res Function(_VideoEncodingSettingsConfigsByQualityUpdate) _then;

/// Create a copy of VideoEncodingSettingsConfigsByQualityUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? low = freezed,Object? medium = freezed,Object? high = freezed,}) {
  return _then(_VideoEncodingSettingsConfigsByQualityUpdate(
low: freezed == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,medium: freezed == medium ? _self.medium : medium // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,high: freezed == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as Update<VideoEncodingSettingsConfigUpdate>?,
  ));
}


}

/// @nodoc
mixin _$VideoEncodingSettings {



  /// Serializes this VideoEncodingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettings);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VideoEncodingSettings()';
}


}




/// Adds pattern-matching-related methods to [VideoEncodingSettings].
extension VideoEncodingSettingsPatterns on VideoEncodingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoEncodingSettings_Mode value)?  mode,TResult Function( _VideoEncodingSettings_Config value)?  config,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode() when mode != null:
return mode(_that);case _VideoEncodingSettings_Config() when config != null:
return config(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoEncodingSettings_Mode value)  mode,required TResult Function( _VideoEncodingSettings_Config value)  config,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode():
return mode(_that);case _VideoEncodingSettings_Config():
return config(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoEncodingSettings_Mode value)?  mode,TResult? Function( _VideoEncodingSettings_Config value)?  config,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode() when mode != null:
return mode(_that);case _VideoEncodingSettings_Config() when config != null:
return config(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VideoEncodingSettingsMode mode)?  mode,TResult Function( VideoEncodingSettingsConfigsByQuality config)?  config,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode() when mode != null:
return mode(_that.mode);case _VideoEncodingSettings_Config() when config != null:
return config(_that.config);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VideoEncodingSettingsMode mode)  mode,required TResult Function( VideoEncodingSettingsConfigsByQuality config)  config,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode():
return mode(_that.mode);case _VideoEncodingSettings_Config():
return config(_that.config);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VideoEncodingSettingsMode mode)?  mode,TResult? Function( VideoEncodingSettingsConfigsByQuality config)?  config,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettings_Mode() when mode != null:
return mode(_that.mode);case _VideoEncodingSettings_Config() when config != null:
return config(_that.config);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettings_Mode implements VideoEncodingSettings {
  const _VideoEncodingSettings_Mode(this.mode, { String? $type}): $type = $type ?? 'mode';
  

 final  VideoEncodingSettingsMode mode;

@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettings_ModeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettings_Mode&&(identical(other.mode, mode) || other.mode == mode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'VideoEncodingSettings.mode(mode: $mode)';
}


}




/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettings_Config implements VideoEncodingSettings {
  const _VideoEncodingSettings_Config(this.config, { String? $type}): $type = $type ?? 'config';
  

 final  VideoEncodingSettingsConfigsByQuality config;

@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettings_ConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettings_Config&&(identical(other.config, config) || other.config == config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'VideoEncodingSettings.config(config: $config)';
}


}




/// @nodoc
mixin _$VideoEncodingSettingsUpdate {



  /// Serializes this VideoEncodingSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettingsUpdate);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VideoEncodingSettingsUpdate()';
}


}

/// @nodoc
class $VideoEncodingSettingsUpdateCopyWith<$Res>  {
$VideoEncodingSettingsUpdateCopyWith(VideoEncodingSettingsUpdate _, $Res Function(VideoEncodingSettingsUpdate) __);
}


/// Adds pattern-matching-related methods to [VideoEncodingSettingsUpdate].
extension VideoEncodingSettingsUpdatePatterns on VideoEncodingSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoEncodingSettingsUpdateMode value)?  mode,TResult Function( _VideoEncodingSettingsUpdate value)?  config,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode() when mode != null:
return mode(_that);case _VideoEncodingSettingsUpdate() when config != null:
return config(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoEncodingSettingsUpdateMode value)  mode,required TResult Function( _VideoEncodingSettingsUpdate value)  config,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode():
return mode(_that);case _VideoEncodingSettingsUpdate():
return config(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoEncodingSettingsUpdateMode value)?  mode,TResult? Function( _VideoEncodingSettingsUpdate value)?  config,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode() when mode != null:
return mode(_that);case _VideoEncodingSettingsUpdate() when config != null:
return config(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VideoEncodingSettingsModeUpdate mode)?  mode,TResult Function( VideoEncodingSettingsConfigsByQualityUpdate config)?  config,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode() when mode != null:
return mode(_that.mode);case _VideoEncodingSettingsUpdate() when config != null:
return config(_that.config);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VideoEncodingSettingsModeUpdate mode)  mode,required TResult Function( VideoEncodingSettingsConfigsByQualityUpdate config)  config,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode():
return mode(_that.mode);case _VideoEncodingSettingsUpdate():
return config(_that.config);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VideoEncodingSettingsModeUpdate mode)?  mode,TResult? Function( VideoEncodingSettingsConfigsByQualityUpdate config)?  config,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsUpdateMode() when mode != null:
return mode(_that.mode);case _VideoEncodingSettingsUpdate() when config != null:
return config(_that.config);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettingsUpdateMode implements VideoEncodingSettingsUpdate {
  const _VideoEncodingSettingsUpdateMode(this.mode, { String? $type}): $type = $type ?? 'mode';
  

 final  VideoEncodingSettingsModeUpdate mode;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of VideoEncodingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoEncodingSettingsUpdateModeCopyWith<_VideoEncodingSettingsUpdateMode> get copyWith => __$VideoEncodingSettingsUpdateModeCopyWithImpl<_VideoEncodingSettingsUpdateMode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsUpdateModeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsUpdateMode&&(identical(other.mode, mode) || other.mode == mode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'VideoEncodingSettingsUpdate.mode(mode: $mode)';
}


}

/// @nodoc
abstract mixin class _$VideoEncodingSettingsUpdateModeCopyWith<$Res> implements $VideoEncodingSettingsUpdateCopyWith<$Res> {
  factory _$VideoEncodingSettingsUpdateModeCopyWith(_VideoEncodingSettingsUpdateMode value, $Res Function(_VideoEncodingSettingsUpdateMode) _then) = __$VideoEncodingSettingsUpdateModeCopyWithImpl;
@useResult
$Res call({
 VideoEncodingSettingsModeUpdate mode
});




}
/// @nodoc
class __$VideoEncodingSettingsUpdateModeCopyWithImpl<$Res>
    implements _$VideoEncodingSettingsUpdateModeCopyWith<$Res> {
  __$VideoEncodingSettingsUpdateModeCopyWithImpl(this._self, this._then);

  final _VideoEncodingSettingsUpdateMode _self;
  final $Res Function(_VideoEncodingSettingsUpdateMode) _then;

/// Create a copy of VideoEncodingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(_VideoEncodingSettingsUpdateMode(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as VideoEncodingSettingsModeUpdate,
  ));
}


}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettingsUpdate implements VideoEncodingSettingsUpdate {
  const _VideoEncodingSettingsUpdate(this.config, { String? $type}): $type = $type ?? 'config';
  

 final  VideoEncodingSettingsConfigsByQualityUpdate config;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of VideoEncodingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoEncodingSettingsUpdateCopyWith<_VideoEncodingSettingsUpdate> get copyWith => __$VideoEncodingSettingsUpdateCopyWithImpl<_VideoEncodingSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsUpdate&&(identical(other.config, config) || other.config == config));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'VideoEncodingSettingsUpdate.config(config: $config)';
}


}

/// @nodoc
abstract mixin class _$VideoEncodingSettingsUpdateCopyWith<$Res> implements $VideoEncodingSettingsUpdateCopyWith<$Res> {
  factory _$VideoEncodingSettingsUpdateCopyWith(_VideoEncodingSettingsUpdate value, $Res Function(_VideoEncodingSettingsUpdate) _then) = __$VideoEncodingSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 VideoEncodingSettingsConfigsByQualityUpdate config
});


$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> get config;

}
/// @nodoc
class __$VideoEncodingSettingsUpdateCopyWithImpl<$Res>
    implements _$VideoEncodingSettingsUpdateCopyWith<$Res> {
  __$VideoEncodingSettingsUpdateCopyWithImpl(this._self, this._then);

  final _VideoEncodingSettingsUpdate _self;
  final $Res Function(_VideoEncodingSettingsUpdate) _then;

/// Create a copy of VideoEncodingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(_VideoEncodingSettingsUpdate(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as VideoEncodingSettingsConfigsByQualityUpdate,
  ));
}

/// Create a copy of VideoEncodingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res> get config {
  
  return $VideoEncodingSettingsConfigsByQualityUpdateCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// @nodoc
mixin _$VideoEncodingSettingsConfig {

/// Maximum bandwidth (bits/s) that the encoding is permitted to use for a track it encodes.
 int get maxBitrate;/// Maximum frame rate (frames/s) that can be used to send the encoded data.
 double get maxFramerate;/// Factor by which to scale down the track's frame resolution.
 double get scaleResolutionDownBy;

  /// Serializes this VideoEncodingSettingsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoEncodingSettingsConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettingsConfig&&(identical(other.maxBitrate, _this.maxBitrate) || other.maxBitrate == _this.maxBitrate)&&(identical(other.maxFramerate, _this.maxFramerate) || other.maxFramerate == _this.maxFramerate)&&(identical(other.scaleResolutionDownBy, _this.scaleResolutionDownBy) || other.scaleResolutionDownBy == _this.scaleResolutionDownBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoEncodingSettingsConfig;
  return Object.hash(runtimeType,_this.maxBitrate,_this.maxFramerate,_this.scaleResolutionDownBy);
}

@override
String toString() {
  final _this = this as VideoEncodingSettingsConfig;
  return 'VideoEncodingSettingsConfig(maxBitrate: ${_this.maxBitrate}, maxFramerate: ${_this.maxFramerate}, scaleResolutionDownBy: ${_this.scaleResolutionDownBy})';
}


}




/// Adds pattern-matching-related methods to [VideoEncodingSettingsConfig].
extension VideoEncodingSettingsConfigPatterns on VideoEncodingSettingsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoEncodingSettingsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoEncodingSettingsConfig value)  $default,){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoEncodingSettingsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int maxBitrate,  double maxFramerate,  double scaleResolutionDownBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig() when $default != null:
return $default(_that.maxBitrate,_that.maxFramerate,_that.scaleResolutionDownBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int maxBitrate,  double maxFramerate,  double scaleResolutionDownBy)  $default,) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig():
return $default(_that.maxBitrate,_that.maxFramerate,_that.scaleResolutionDownBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int maxBitrate,  double maxFramerate,  double scaleResolutionDownBy)?  $default,) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfig() when $default != null:
return $default(_that.maxBitrate,_that.maxFramerate,_that.scaleResolutionDownBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoEncodingSettingsConfig implements VideoEncodingSettingsConfig {
  const _VideoEncodingSettingsConfig({required this.maxBitrate, required this.maxFramerate, required this.scaleResolutionDownBy});
  factory _VideoEncodingSettingsConfig.fromJson(Map<String, dynamic> json) => _$VideoEncodingSettingsConfigFromJson(json);

/// Maximum bandwidth (bits/s) that the encoding is permitted to use for a track it encodes.
@override final  int maxBitrate;
/// Maximum frame rate (frames/s) that can be used to send the encoded data.
@override final  double maxFramerate;
/// Factor by which to scale down the track's frame resolution.
@override final  double scaleResolutionDownBy;


@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsConfig&&(identical(other.maxBitrate, maxBitrate) || other.maxBitrate == maxBitrate)&&(identical(other.maxFramerate, maxFramerate) || other.maxFramerate == maxFramerate)&&(identical(other.scaleResolutionDownBy, scaleResolutionDownBy) || other.scaleResolutionDownBy == scaleResolutionDownBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxBitrate,maxFramerate,scaleResolutionDownBy);
}

@override
String toString() {
    return 'VideoEncodingSettingsConfig(maxBitrate: $maxBitrate, maxFramerate: $maxFramerate, scaleResolutionDownBy: $scaleResolutionDownBy)';
}


}




/// @nodoc
mixin _$VideoEncodingSettingsConfigUpdate {

 Update<int>? get maxBitrate; Update<double>? get maxFrameRate; Update<double>? get scaleResolutionDownBy;
/// Create a copy of VideoEncodingSettingsConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoEncodingSettingsConfigUpdateCopyWith<VideoEncodingSettingsConfigUpdate> get copyWith => _$VideoEncodingSettingsConfigUpdateCopyWithImpl<VideoEncodingSettingsConfigUpdate>(this as VideoEncodingSettingsConfigUpdate, _$identity);

  /// Serializes this VideoEncodingSettingsConfigUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoEncodingSettingsConfigUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEncodingSettingsConfigUpdate&&(identical(other.maxBitrate, _this.maxBitrate) || other.maxBitrate == _this.maxBitrate)&&(identical(other.maxFrameRate, _this.maxFrameRate) || other.maxFrameRate == _this.maxFrameRate)&&(identical(other.scaleResolutionDownBy, _this.scaleResolutionDownBy) || other.scaleResolutionDownBy == _this.scaleResolutionDownBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoEncodingSettingsConfigUpdate;
  return Object.hash(runtimeType,_this.maxBitrate,_this.maxFrameRate,_this.scaleResolutionDownBy);
}

@override
String toString() {
  final _this = this as VideoEncodingSettingsConfigUpdate;
  return 'VideoEncodingSettingsConfigUpdate(maxBitrate: ${_this.maxBitrate}, maxFrameRate: ${_this.maxFrameRate}, scaleResolutionDownBy: ${_this.scaleResolutionDownBy})';
}


}

/// @nodoc
abstract mixin class $VideoEncodingSettingsConfigUpdateCopyWith<$Res>  {
  factory $VideoEncodingSettingsConfigUpdateCopyWith(VideoEncodingSettingsConfigUpdate value, $Res Function(VideoEncodingSettingsConfigUpdate) _then) = _$VideoEncodingSettingsConfigUpdateCopyWithImpl;
@useResult
$Res call({
 Update<int>? maxBitrate, Update<double>? maxFrameRate, Update<double>? scaleResolutionDownBy
});




}
/// @nodoc
class _$VideoEncodingSettingsConfigUpdateCopyWithImpl<$Res>
    implements $VideoEncodingSettingsConfigUpdateCopyWith<$Res> {
  _$VideoEncodingSettingsConfigUpdateCopyWithImpl(this._self, this._then);

  final VideoEncodingSettingsConfigUpdate _self;
  final $Res Function(VideoEncodingSettingsConfigUpdate) _then;

/// Create a copy of VideoEncodingSettingsConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxBitrate = freezed,Object? maxFrameRate = freezed,Object? scaleResolutionDownBy = freezed,}) {
  return _then(VideoEncodingSettingsConfigUpdate.set(
maxBitrate: freezed == maxBitrate ? _self.maxBitrate : maxBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,maxFrameRate: freezed == maxFrameRate ? _self.maxFrameRate : maxFrameRate // ignore: cast_nullable_to_non_nullable
as Update<double>?,scaleResolutionDownBy: freezed == scaleResolutionDownBy ? _self.scaleResolutionDownBy : scaleResolutionDownBy // ignore: cast_nullable_to_non_nullable
as Update<double>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoEncodingSettingsConfigUpdate].
extension VideoEncodingSettingsConfigUpdatePatterns on VideoEncodingSettingsConfigUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoEncodingSettingsConfigUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoEncodingSettingsConfigUpdate value)  set,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoEncodingSettingsConfigUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<int>? maxBitrate,  Update<double>? maxFrameRate,  Update<double>? scaleResolutionDownBy)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate() when set != null:
return set(_that.maxBitrate,_that.maxFrameRate,_that.scaleResolutionDownBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<int>? maxBitrate,  Update<double>? maxFrameRate,  Update<double>? scaleResolutionDownBy)  set,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate():
return set(_that.maxBitrate,_that.maxFrameRate,_that.scaleResolutionDownBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<int>? maxBitrate,  Update<double>? maxFrameRate,  Update<double>? scaleResolutionDownBy)?  set,}) {final _that = this;
switch (_that) {
case _VideoEncodingSettingsConfigUpdate() when set != null:
return set(_that.maxBitrate,_that.maxFrameRate,_that.scaleResolutionDownBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoEncodingSettingsConfigUpdate implements VideoEncodingSettingsConfigUpdate {
  const _VideoEncodingSettingsConfigUpdate({this.maxBitrate, this.maxFrameRate, this.scaleResolutionDownBy});
  

@override final  Update<int>? maxBitrate;
@override final  Update<double>? maxFrameRate;
@override final  Update<double>? scaleResolutionDownBy;

/// Create a copy of VideoEncodingSettingsConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoEncodingSettingsConfigUpdateCopyWith<_VideoEncodingSettingsConfigUpdate> get copyWith => __$VideoEncodingSettingsConfigUpdateCopyWithImpl<_VideoEncodingSettingsConfigUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoEncodingSettingsConfigUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEncodingSettingsConfigUpdate&&(identical(other.maxBitrate, maxBitrate) || other.maxBitrate == maxBitrate)&&(identical(other.maxFrameRate, maxFrameRate) || other.maxFrameRate == maxFrameRate)&&(identical(other.scaleResolutionDownBy, scaleResolutionDownBy) || other.scaleResolutionDownBy == scaleResolutionDownBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxBitrate,maxFrameRate,scaleResolutionDownBy);
}

@override
String toString() {
    return 'VideoEncodingSettingsConfigUpdate.set(maxBitrate: $maxBitrate, maxFrameRate: $maxFrameRate, scaleResolutionDownBy: $scaleResolutionDownBy)';
}


}

/// @nodoc
abstract mixin class _$VideoEncodingSettingsConfigUpdateCopyWith<$Res> implements $VideoEncodingSettingsConfigUpdateCopyWith<$Res> {
  factory _$VideoEncodingSettingsConfigUpdateCopyWith(_VideoEncodingSettingsConfigUpdate value, $Res Function(_VideoEncodingSettingsConfigUpdate) _then) = __$VideoEncodingSettingsConfigUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<int>? maxBitrate, Update<double>? maxFrameRate, Update<double>? scaleResolutionDownBy
});




}
/// @nodoc
class __$VideoEncodingSettingsConfigUpdateCopyWithImpl<$Res>
    implements _$VideoEncodingSettingsConfigUpdateCopyWith<$Res> {
  __$VideoEncodingSettingsConfigUpdateCopyWithImpl(this._self, this._then);

  final _VideoEncodingSettingsConfigUpdate _self;
  final $Res Function(_VideoEncodingSettingsConfigUpdate) _then;

/// Create a copy of VideoEncodingSettingsConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxBitrate = freezed,Object? maxFrameRate = freezed,Object? scaleResolutionDownBy = freezed,}) {
  return _then(_VideoEncodingSettingsConfigUpdate(
maxBitrate: freezed == maxBitrate ? _self.maxBitrate : maxBitrate // ignore: cast_nullable_to_non_nullable
as Update<int>?,maxFrameRate: freezed == maxFrameRate ? _self.maxFrameRate : maxFrameRate // ignore: cast_nullable_to_non_nullable
as Update<double>?,scaleResolutionDownBy: freezed == scaleResolutionDownBy ? _self.scaleResolutionDownBy : scaleResolutionDownBy // ignore: cast_nullable_to_non_nullable
as Update<double>?,
  ));
}


}

// dart format on
