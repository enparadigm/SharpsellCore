// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'streaming.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StreamId {

 String get id;
/// Create a copy of StreamId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamIdCopyWith<StreamId> get copyWith => _$StreamIdCopyWithImpl<StreamId>(this as StreamId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StreamId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamId&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as StreamId;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as StreamId;
  return 'StreamId(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $StreamIdCopyWith<$Res>  {
  factory $StreamIdCopyWith(StreamId value, $Res Function(StreamId) _then) = _$StreamIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$StreamIdCopyWithImpl<$Res>
    implements $StreamIdCopyWith<$Res> {
  _$StreamIdCopyWithImpl(this._self, this._then);

  final StreamId _self;
  final $Res Function(StreamId) _then;

/// Create a copy of StreamId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(StreamId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamId].
extension StreamIdPatterns on StreamId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamId value)  $default,){
final _that = this;
switch (_that) {
case _StreamId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamId value)?  $default,){
final _that = this;
switch (_that) {
case _StreamId() when $default != null:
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
case _StreamId() when $default != null:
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
case _StreamId():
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
case _StreamId() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _StreamId extends StreamId {
  const _StreamId(this.id): super._();
  

@override final  String id;

/// Create a copy of StreamId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamIdCopyWith<_StreamId> get copyWith => __$StreamIdCopyWithImpl<_StreamId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamId&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'StreamId(id: $id)';
}


}

/// @nodoc
abstract mixin class _$StreamIdCopyWith<$Res> implements $StreamIdCopyWith<$Res> {
  factory _$StreamIdCopyWith(_StreamId value, $Res Function(_StreamId) _then) = __$StreamIdCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$StreamIdCopyWithImpl<$Res>
    implements _$StreamIdCopyWith<$Res> {
  __$StreamIdCopyWithImpl(this._self, this._then);

  final _StreamId _self;
  final $Res Function(_StreamId) _then;

/// Create a copy of StreamId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_StreamId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$RecordingId {

 String get id;
/// Create a copy of RecordingId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordingIdCopyWith<RecordingId> get copyWith => _$RecordingIdCopyWithImpl<RecordingId>(this as RecordingId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordingId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingId&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as RecordingId;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as RecordingId;
  return 'RecordingId(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $RecordingIdCopyWith<$Res>  {
  factory $RecordingIdCopyWith(RecordingId value, $Res Function(RecordingId) _then) = _$RecordingIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$RecordingIdCopyWithImpl<$Res>
    implements $RecordingIdCopyWith<$Res> {
  _$RecordingIdCopyWithImpl(this._self, this._then);

  final RecordingId _self;
  final $Res Function(RecordingId) _then;

/// Create a copy of RecordingId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(RecordingId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordingId].
extension RecordingIdPatterns on RecordingId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordingId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordingId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordingId value)  $default,){
final _that = this;
switch (_that) {
case _RecordingId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordingId value)?  $default,){
final _that = this;
switch (_that) {
case _RecordingId() when $default != null:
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
case _RecordingId() when $default != null:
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
case _RecordingId():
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
case _RecordingId() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _RecordingId extends RecordingId {
  const _RecordingId(this.id): super._();
  

@override final  String id;

/// Create a copy of RecordingId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordingIdCopyWith<_RecordingId> get copyWith => __$RecordingIdCopyWithImpl<_RecordingId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordingId&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'RecordingId(id: $id)';
}


}

/// @nodoc
abstract mixin class _$RecordingIdCopyWith<$Res> implements $RecordingIdCopyWith<$Res> {
  factory _$RecordingIdCopyWith(_RecordingId value, $Res Function(_RecordingId) _then) = __$RecordingIdCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$RecordingIdCopyWithImpl<$Res>
    implements _$RecordingIdCopyWith<$Res> {
  __$RecordingIdCopyWithImpl(this._self, this._then);

  final _RecordingId _self;
  final $Res Function(_RecordingId) _then;

/// Create a copy of RecordingId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_RecordingId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StreamingSettings {

 StreamingVideoSettings? get video; StreamingAudioSettings? get audio; StreamingLayout? get layout; int? get maxDuration;
/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamingSettingsCopyWith<StreamingSettings> get copyWith => _$StreamingSettingsCopyWithImpl<StreamingSettings>(this as StreamingSettings, _$identity);

  /// Serializes this StreamingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StreamingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingSettings&&(identical(other.video, _this.video) || other.video == _this.video)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.layout, _this.layout) || other.layout == _this.layout)&&(identical(other.maxDuration, _this.maxDuration) || other.maxDuration == _this.maxDuration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StreamingSettings;
  return Object.hash(runtimeType,_this.video,_this.audio,_this.layout,_this.maxDuration);
}

@override
String toString() {
  final _this = this as StreamingSettings;
  return 'StreamingSettings(video: ${_this.video}, audio: ${_this.audio}, layout: ${_this.layout}, maxDuration: ${_this.maxDuration})';
}


}

/// @nodoc
abstract mixin class $StreamingSettingsCopyWith<$Res>  {
  factory $StreamingSettingsCopyWith(StreamingSettings value, $Res Function(StreamingSettings) _then) = _$StreamingSettingsCopyWithImpl;
@useResult
$Res call({
 StreamingVideoSettings? video, StreamingAudioSettings? audio, StreamingLayout? layout, int? maxDuration
});


$StreamingVideoSettingsCopyWith<$Res>? get video;$StreamingAudioSettingsCopyWith<$Res>? get audio;$StreamingLayoutCopyWith<$Res>? get layout;

}
/// @nodoc
class _$StreamingSettingsCopyWithImpl<$Res>
    implements $StreamingSettingsCopyWith<$Res> {
  _$StreamingSettingsCopyWithImpl(this._self, this._then);

  final StreamingSettings _self;
  final $Res Function(StreamingSettings) _then;

/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? video = freezed,Object? audio = freezed,Object? layout = freezed,Object? maxDuration = freezed,}) {
  return _then(StreamingSettings(
video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as StreamingVideoSettings?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as StreamingAudioSettings?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,maxDuration: freezed == maxDuration ? _self.maxDuration : maxDuration // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingVideoSettingsCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $StreamingVideoSettingsCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingAudioSettingsCopyWith<$Res>? get audio {
    if (_self.audio == null) {
    return null;
  }

  return $StreamingAudioSettingsCopyWith<$Res>(_self.audio!, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}
}


/// Adds pattern-matching-related methods to [StreamingSettings].
extension StreamingSettingsPatterns on StreamingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamingSettings value)  $default,){
final _that = this;
switch (_that) {
case _StreamingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _StreamingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StreamingVideoSettings? video,  StreamingAudioSettings? audio,  StreamingLayout? layout,  int? maxDuration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamingSettings() when $default != null:
return $default(_that.video,_that.audio,_that.layout,_that.maxDuration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StreamingVideoSettings? video,  StreamingAudioSettings? audio,  StreamingLayout? layout,  int? maxDuration)  $default,) {final _that = this;
switch (_that) {
case _StreamingSettings():
return $default(_that.video,_that.audio,_that.layout,_that.maxDuration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StreamingVideoSettings? video,  StreamingAudioSettings? audio,  StreamingLayout? layout,  int? maxDuration)?  $default,) {final _that = this;
switch (_that) {
case _StreamingSettings() when $default != null:
return $default(_that.video,_that.audio,_that.layout,_that.maxDuration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamingSettings implements StreamingSettings {
  const _StreamingSettings({this.video, this.audio, this.layout, this.maxDuration});
  factory _StreamingSettings.fromJson(Map<String, dynamic> json) => _$StreamingSettingsFromJson(json);

@override final  StreamingVideoSettings? video;
@override final  StreamingAudioSettings? audio;
@override final  StreamingLayout? layout;
@override final  int? maxDuration;

/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamingSettingsCopyWith<_StreamingSettings> get copyWith => __$StreamingSettingsCopyWithImpl<_StreamingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamingSettings&&(identical(other.video, video) || other.video == video)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.maxDuration, maxDuration) || other.maxDuration == maxDuration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,video,audio,layout,maxDuration);
}

@override
String toString() {
    return 'StreamingSettings(video: $video, audio: $audio, layout: $layout, maxDuration: $maxDuration)';
}


}

/// @nodoc
abstract mixin class _$StreamingSettingsCopyWith<$Res> implements $StreamingSettingsCopyWith<$Res> {
  factory _$StreamingSettingsCopyWith(_StreamingSettings value, $Res Function(_StreamingSettings) _then) = __$StreamingSettingsCopyWithImpl;
@override @useResult
$Res call({
 StreamingVideoSettings? video, StreamingAudioSettings? audio, StreamingLayout? layout, int? maxDuration
});


@override $StreamingVideoSettingsCopyWith<$Res>? get video;@override $StreamingAudioSettingsCopyWith<$Res>? get audio;@override $StreamingLayoutCopyWith<$Res>? get layout;

}
/// @nodoc
class __$StreamingSettingsCopyWithImpl<$Res>
    implements _$StreamingSettingsCopyWith<$Res> {
  __$StreamingSettingsCopyWithImpl(this._self, this._then);

  final _StreamingSettings _self;
  final $Res Function(_StreamingSettings) _then;

/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? video = freezed,Object? audio = freezed,Object? layout = freezed,Object? maxDuration = freezed,}) {
  return _then(_StreamingSettings(
video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as StreamingVideoSettings?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as StreamingAudioSettings?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,maxDuration: freezed == maxDuration ? _self.maxDuration : maxDuration // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingVideoSettingsCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $StreamingVideoSettingsCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingAudioSettingsCopyWith<$Res>? get audio {
    if (_self.audio == null) {
    return null;
  }

  return $StreamingAudioSettingsCopyWith<$Res>(_self.audio!, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of StreamingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}
}

/// @nodoc
mixin _$StreamingSettingsUpdate {

 StreamingLayout? get layout;
/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamingSettingsUpdateCopyWith<StreamingSettingsUpdate> get copyWith => _$StreamingSettingsUpdateCopyWithImpl<StreamingSettingsUpdate>(this as StreamingSettingsUpdate, _$identity);

  /// Serializes this StreamingSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StreamingSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingSettingsUpdate&&(identical(other.layout, _this.layout) || other.layout == _this.layout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StreamingSettingsUpdate;
  return Object.hash(runtimeType,_this.layout);
}

@override
String toString() {
  final _this = this as StreamingSettingsUpdate;
  return 'StreamingSettingsUpdate(layout: ${_this.layout})';
}


}

/// @nodoc
abstract mixin class $StreamingSettingsUpdateCopyWith<$Res>  {
  factory $StreamingSettingsUpdateCopyWith(StreamingSettingsUpdate value, $Res Function(StreamingSettingsUpdate) _then) = _$StreamingSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 StreamingLayout? layout
});


$StreamingLayoutCopyWith<$Res>? get layout;

}
/// @nodoc
class _$StreamingSettingsUpdateCopyWithImpl<$Res>
    implements $StreamingSettingsUpdateCopyWith<$Res> {
  _$StreamingSettingsUpdateCopyWithImpl(this._self, this._then);

  final StreamingSettingsUpdate _self;
  final $Res Function(StreamingSettingsUpdate) _then;

/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? layout = freezed,}) {
  return _then(StreamingSettingsUpdate.set(
layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,
  ));
}
/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}
}


/// Adds pattern-matching-related methods to [StreamingSettingsUpdate].
extension StreamingSettingsUpdatePatterns on StreamingSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _StreamingSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _StreamingSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _StreamingSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _StreamingSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _StreamingSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StreamingLayout? layout)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamingSettingsUpdate() when set != null:
return set(_that.layout);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StreamingLayout? layout)  set,}) {final _that = this;
switch (_that) {
case _StreamingSettingsUpdate():
return set(_that.layout);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StreamingLayout? layout)?  set,}) {final _that = this;
switch (_that) {
case _StreamingSettingsUpdate() when set != null:
return set(_that.layout);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _StreamingSettingsUpdate implements StreamingSettingsUpdate {
  const _StreamingSettingsUpdate({this.layout});
  

@override final  StreamingLayout? layout;

/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamingSettingsUpdateCopyWith<_StreamingSettingsUpdate> get copyWith => __$StreamingSettingsUpdateCopyWithImpl<_StreamingSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamingSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamingSettingsUpdate&&(identical(other.layout, layout) || other.layout == layout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,layout);
}

@override
String toString() {
    return 'StreamingSettingsUpdate.set(layout: $layout)';
}


}

/// @nodoc
abstract mixin class _$StreamingSettingsUpdateCopyWith<$Res> implements $StreamingSettingsUpdateCopyWith<$Res> {
  factory _$StreamingSettingsUpdateCopyWith(_StreamingSettingsUpdate value, $Res Function(_StreamingSettingsUpdate) _then) = __$StreamingSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 StreamingLayout? layout
});


@override $StreamingLayoutCopyWith<$Res>? get layout;

}
/// @nodoc
class __$StreamingSettingsUpdateCopyWithImpl<$Res>
    implements _$StreamingSettingsUpdateCopyWith<$Res> {
  __$StreamingSettingsUpdateCopyWithImpl(this._self, this._then);

  final _StreamingSettingsUpdate _self;
  final $Res Function(_StreamingSettingsUpdate) _then;

/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? layout = freezed,}) {
  return _then(_StreamingSettingsUpdate(
layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,
  ));
}

/// Create a copy of StreamingSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}
}


/// @nodoc
mixin _$StreamingVideoSettings {

 int? get width; int? get height; int? get fps; int? get bitrate; String? get backgroundColor;
/// Create a copy of StreamingVideoSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamingVideoSettingsCopyWith<StreamingVideoSettings> get copyWith => _$StreamingVideoSettingsCopyWithImpl<StreamingVideoSettings>(this as StreamingVideoSettings, _$identity);

  /// Serializes this StreamingVideoSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StreamingVideoSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingVideoSettings&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.fps, _this.fps) || other.fps == _this.fps)&&(identical(other.bitrate, _this.bitrate) || other.bitrate == _this.bitrate)&&(identical(other.backgroundColor, _this.backgroundColor) || other.backgroundColor == _this.backgroundColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StreamingVideoSettings;
  return Object.hash(runtimeType,_this.width,_this.height,_this.fps,_this.bitrate,_this.backgroundColor);
}

@override
String toString() {
  final _this = this as StreamingVideoSettings;
  return 'StreamingVideoSettings(width: ${_this.width}, height: ${_this.height}, fps: ${_this.fps}, bitrate: ${_this.bitrate}, backgroundColor: ${_this.backgroundColor})';
}


}

/// @nodoc
abstract mixin class $StreamingVideoSettingsCopyWith<$Res>  {
  factory $StreamingVideoSettingsCopyWith(StreamingVideoSettings value, $Res Function(StreamingVideoSettings) _then) = _$StreamingVideoSettingsCopyWithImpl;
@useResult
$Res call({
 int? width, int? height, int? fps, int? bitrate, String? backgroundColor
});




}
/// @nodoc
class _$StreamingVideoSettingsCopyWithImpl<$Res>
    implements $StreamingVideoSettingsCopyWith<$Res> {
  _$StreamingVideoSettingsCopyWithImpl(this._self, this._then);

  final StreamingVideoSettings _self;
  final $Res Function(StreamingVideoSettings) _then;

/// Create a copy of StreamingVideoSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? width = freezed,Object? height = freezed,Object? fps = freezed,Object? bitrate = freezed,Object? backgroundColor = freezed,}) {
  return _then(StreamingVideoSettings(
width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,fps: freezed == fps ? _self.fps : fps // ignore: cast_nullable_to_non_nullable
as int?,bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as int?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamingVideoSettings].
extension StreamingVideoSettingsPatterns on StreamingVideoSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamingVideoSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamingVideoSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamingVideoSettings value)  $default,){
final _that = this;
switch (_that) {
case _StreamingVideoSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamingVideoSettings value)?  $default,){
final _that = this;
switch (_that) {
case _StreamingVideoSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? width,  int? height,  int? fps,  int? bitrate,  String? backgroundColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamingVideoSettings() when $default != null:
return $default(_that.width,_that.height,_that.fps,_that.bitrate,_that.backgroundColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? width,  int? height,  int? fps,  int? bitrate,  String? backgroundColor)  $default,) {final _that = this;
switch (_that) {
case _StreamingVideoSettings():
return $default(_that.width,_that.height,_that.fps,_that.bitrate,_that.backgroundColor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? width,  int? height,  int? fps,  int? bitrate,  String? backgroundColor)?  $default,) {final _that = this;
switch (_that) {
case _StreamingVideoSettings() when $default != null:
return $default(_that.width,_that.height,_that.fps,_that.bitrate,_that.backgroundColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamingVideoSettings implements StreamingVideoSettings {
  const _StreamingVideoSettings({this.width, this.height, this.fps, this.bitrate, this.backgroundColor});
  factory _StreamingVideoSettings.fromJson(Map<String, dynamic> json) => _$StreamingVideoSettingsFromJson(json);

@override final  int? width;
@override final  int? height;
@override final  int? fps;
@override final  int? bitrate;
@override final  String? backgroundColor;

/// Create a copy of StreamingVideoSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamingVideoSettingsCopyWith<_StreamingVideoSettings> get copyWith => __$StreamingVideoSettingsCopyWithImpl<_StreamingVideoSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamingVideoSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamingVideoSettings&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.fps, fps) || other.fps == fps)&&(identical(other.bitrate, bitrate) || other.bitrate == bitrate)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,width,height,fps,bitrate,backgroundColor);
}

@override
String toString() {
    return 'StreamingVideoSettings(width: $width, height: $height, fps: $fps, bitrate: $bitrate, backgroundColor: $backgroundColor)';
}


}

/// @nodoc
abstract mixin class _$StreamingVideoSettingsCopyWith<$Res> implements $StreamingVideoSettingsCopyWith<$Res> {
  factory _$StreamingVideoSettingsCopyWith(_StreamingVideoSettings value, $Res Function(_StreamingVideoSettings) _then) = __$StreamingVideoSettingsCopyWithImpl;
@override @useResult
$Res call({
 int? width, int? height, int? fps, int? bitrate, String? backgroundColor
});




}
/// @nodoc
class __$StreamingVideoSettingsCopyWithImpl<$Res>
    implements _$StreamingVideoSettingsCopyWith<$Res> {
  __$StreamingVideoSettingsCopyWithImpl(this._self, this._then);

  final _StreamingVideoSettings _self;
  final $Res Function(_StreamingVideoSettings) _then;

/// Create a copy of StreamingVideoSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? width = freezed,Object? height = freezed,Object? fps = freezed,Object? bitrate = freezed,Object? backgroundColor = freezed,}) {
  return _then(_StreamingVideoSettings(
width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,fps: freezed == fps ? _self.fps : fps // ignore: cast_nullable_to_non_nullable
as int?,bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as int?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StreamingAudioSettings {

 int? get bitrate;
/// Create a copy of StreamingAudioSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamingAudioSettingsCopyWith<StreamingAudioSettings> get copyWith => _$StreamingAudioSettingsCopyWithImpl<StreamingAudioSettings>(this as StreamingAudioSettings, _$identity);

  /// Serializes this StreamingAudioSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StreamingAudioSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingAudioSettings&&(identical(other.bitrate, _this.bitrate) || other.bitrate == _this.bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StreamingAudioSettings;
  return Object.hash(runtimeType,_this.bitrate);
}

@override
String toString() {
  final _this = this as StreamingAudioSettings;
  return 'StreamingAudioSettings(bitrate: ${_this.bitrate})';
}


}

/// @nodoc
abstract mixin class $StreamingAudioSettingsCopyWith<$Res>  {
  factory $StreamingAudioSettingsCopyWith(StreamingAudioSettings value, $Res Function(StreamingAudioSettings) _then) = _$StreamingAudioSettingsCopyWithImpl;
@useResult
$Res call({
 int? bitrate
});




}
/// @nodoc
class _$StreamingAudioSettingsCopyWithImpl<$Res>
    implements $StreamingAudioSettingsCopyWith<$Res> {
  _$StreamingAudioSettingsCopyWithImpl(this._self, this._then);

  final StreamingAudioSettings _self;
  final $Res Function(StreamingAudioSettings) _then;

/// Create a copy of StreamingAudioSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bitrate = freezed,}) {
  return _then(StreamingAudioSettings(
bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamingAudioSettings].
extension StreamingAudioSettingsPatterns on StreamingAudioSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamingAudioSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamingAudioSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamingAudioSettings value)  $default,){
final _that = this;
switch (_that) {
case _StreamingAudioSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamingAudioSettings value)?  $default,){
final _that = this;
switch (_that) {
case _StreamingAudioSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? bitrate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamingAudioSettings() when $default != null:
return $default(_that.bitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? bitrate)  $default,) {final _that = this;
switch (_that) {
case _StreamingAudioSettings():
return $default(_that.bitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? bitrate)?  $default,) {final _that = this;
switch (_that) {
case _StreamingAudioSettings() when $default != null:
return $default(_that.bitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamingAudioSettings implements StreamingAudioSettings {
  const _StreamingAudioSettings({this.bitrate});
  factory _StreamingAudioSettings.fromJson(Map<String, dynamic> json) => _$StreamingAudioSettingsFromJson(json);

@override final  int? bitrate;

/// Create a copy of StreamingAudioSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamingAudioSettingsCopyWith<_StreamingAudioSettings> get copyWith => __$StreamingAudioSettingsCopyWithImpl<_StreamingAudioSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamingAudioSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamingAudioSettings&&(identical(other.bitrate, bitrate) || other.bitrate == bitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bitrate);
}

@override
String toString() {
    return 'StreamingAudioSettings(bitrate: $bitrate)';
}


}

/// @nodoc
abstract mixin class _$StreamingAudioSettingsCopyWith<$Res> implements $StreamingAudioSettingsCopyWith<$Res> {
  factory _$StreamingAudioSettingsCopyWith(_StreamingAudioSettings value, $Res Function(_StreamingAudioSettings) _then) = __$StreamingAudioSettingsCopyWithImpl;
@override @useResult
$Res call({
 int? bitrate
});




}
/// @nodoc
class __$StreamingAudioSettingsCopyWithImpl<$Res>
    implements _$StreamingAudioSettingsCopyWith<$Res> {
  __$StreamingAudioSettingsCopyWithImpl(this._self, this._then);

  final _StreamingAudioSettings _self;
  final $Res Function(_StreamingAudioSettings) _then;

/// Create a copy of StreamingAudioSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bitrate = freezed,}) {
  return _then(_StreamingAudioSettings(
bitrate: freezed == bitrate ? _self.bitrate : bitrate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

StreamingLayout _$StreamingLayoutFromJson(
  Map<String, dynamic> json
) {
        switch (json['preset']) {
                  case 'default':
          return _DefaultLayout.fromJson(
            json
          );
                case 'audio-only':
          return _AudioOnlyLayout.fromJson(
            json
          );
                case 'raw-tracks-audio-only':
          return _RawTracksAudioOnlyLayout.fromJson(
            json
          );
                case 'single-participant':
          return _SingleParticipantLayout.fromJson(
            json
          );
                case 'active-participant':
          return _ActiveParticipantLayout.fromJson(
            json
          );
                case 'portrait':
          return _PortraitLayout.fromJson(
            json
          );
                case 'custom':
          return _CustomLayout.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'preset',
  'StreamingLayout',
  'Invalid union type "${json['preset']}"!'
);
        }
      
}

/// @nodoc
mixin _$StreamingLayout {



  /// Serializes this StreamingLayout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamingLayout);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StreamingLayout()';
}


}

/// @nodoc
class $StreamingLayoutCopyWith<$Res>  {
$StreamingLayoutCopyWith(StreamingLayout _, $Res Function(StreamingLayout) __);
}


/// Adds pattern-matching-related methods to [StreamingLayout].
extension StreamingLayoutPatterns on StreamingLayout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _DefaultLayout value)?  defaultLayout,TResult Function( _AudioOnlyLayout value)?  audioOnly,TResult Function( _RawTracksAudioOnlyLayout value)?  rawTracksAudioOnly,TResult Function( _SingleParticipantLayout value)?  singleParticipant,TResult Function( _ActiveParticipantLayout value)?  activeParticipant,TResult Function( _PortraitLayout value)?  portrait,TResult Function( _CustomLayout value)?  custom,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DefaultLayout() when defaultLayout != null:
return defaultLayout(_that);case _AudioOnlyLayout() when audioOnly != null:
return audioOnly(_that);case _RawTracksAudioOnlyLayout() when rawTracksAudioOnly != null:
return rawTracksAudioOnly(_that);case _SingleParticipantLayout() when singleParticipant != null:
return singleParticipant(_that);case _ActiveParticipantLayout() when activeParticipant != null:
return activeParticipant(_that);case _PortraitLayout() when portrait != null:
return portrait(_that);case _CustomLayout() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _DefaultLayout value)  defaultLayout,required TResult Function( _AudioOnlyLayout value)  audioOnly,required TResult Function( _RawTracksAudioOnlyLayout value)  rawTracksAudioOnly,required TResult Function( _SingleParticipantLayout value)  singleParticipant,required TResult Function( _ActiveParticipantLayout value)  activeParticipant,required TResult Function( _PortraitLayout value)  portrait,required TResult Function( _CustomLayout value)  custom,}){
final _that = this;
switch (_that) {
case _DefaultLayout():
return defaultLayout(_that);case _AudioOnlyLayout():
return audioOnly(_that);case _RawTracksAudioOnlyLayout():
return rawTracksAudioOnly(_that);case _SingleParticipantLayout():
return singleParticipant(_that);case _ActiveParticipantLayout():
return activeParticipant(_that);case _PortraitLayout():
return portrait(_that);case _CustomLayout():
return custom(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _DefaultLayout value)?  defaultLayout,TResult? Function( _AudioOnlyLayout value)?  audioOnly,TResult? Function( _RawTracksAudioOnlyLayout value)?  rawTracksAudioOnly,TResult? Function( _SingleParticipantLayout value)?  singleParticipant,TResult? Function( _ActiveParticipantLayout value)?  activeParticipant,TResult? Function( _PortraitLayout value)?  portrait,TResult? Function( _CustomLayout value)?  custom,}){
final _that = this;
switch (_that) {
case _DefaultLayout() when defaultLayout != null:
return defaultLayout(_that);case _AudioOnlyLayout() when audioOnly != null:
return audioOnly(_that);case _RawTracksAudioOnlyLayout() when rawTracksAudioOnly != null:
return rawTracksAudioOnly(_that);case _SingleParticipantLayout() when singleParticipant != null:
return singleParticipant(_that);case _ActiveParticipantLayout() when activeParticipant != null:
return activeParticipant(_that);case _PortraitLayout() when portrait != null:
return portrait(_that);case _CustomLayout() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? maxCamStreams)?  defaultLayout,TResult Function()?  audioOnly,TResult Function()?  rawTracksAudioOnly,TResult Function(@JsonKey(name: 'sessionId')  ParticipantId participant)?  singleParticipant,TResult Function()?  activeParticipant,TResult Function( PortraitVariant? variant,  int? maxCamStreams)?  portrait,TResult Function( String compositionId,  Map<String, CompositionParamValue>? compositionParams,  Map<String, String>? sessionAssets)?  custom,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DefaultLayout() when defaultLayout != null:
return defaultLayout(_that.maxCamStreams);case _AudioOnlyLayout() when audioOnly != null:
return audioOnly();case _RawTracksAudioOnlyLayout() when rawTracksAudioOnly != null:
return rawTracksAudioOnly();case _SingleParticipantLayout() when singleParticipant != null:
return singleParticipant(_that.participant);case _ActiveParticipantLayout() when activeParticipant != null:
return activeParticipant();case _PortraitLayout() when portrait != null:
return portrait(_that.variant,_that.maxCamStreams);case _CustomLayout() when custom != null:
return custom(_that.compositionId,_that.compositionParams,_that.sessionAssets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? maxCamStreams)  defaultLayout,required TResult Function()  audioOnly,required TResult Function()  rawTracksAudioOnly,required TResult Function(@JsonKey(name: 'sessionId')  ParticipantId participant)  singleParticipant,required TResult Function()  activeParticipant,required TResult Function( PortraitVariant? variant,  int? maxCamStreams)  portrait,required TResult Function( String compositionId,  Map<String, CompositionParamValue>? compositionParams,  Map<String, String>? sessionAssets)  custom,}) {final _that = this;
switch (_that) {
case _DefaultLayout():
return defaultLayout(_that.maxCamStreams);case _AudioOnlyLayout():
return audioOnly();case _RawTracksAudioOnlyLayout():
return rawTracksAudioOnly();case _SingleParticipantLayout():
return singleParticipant(_that.participant);case _ActiveParticipantLayout():
return activeParticipant();case _PortraitLayout():
return portrait(_that.variant,_that.maxCamStreams);case _CustomLayout():
return custom(_that.compositionId,_that.compositionParams,_that.sessionAssets);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? maxCamStreams)?  defaultLayout,TResult? Function()?  audioOnly,TResult? Function()?  rawTracksAudioOnly,TResult? Function(@JsonKey(name: 'sessionId')  ParticipantId participant)?  singleParticipant,TResult? Function()?  activeParticipant,TResult? Function( PortraitVariant? variant,  int? maxCamStreams)?  portrait,TResult? Function( String compositionId,  Map<String, CompositionParamValue>? compositionParams,  Map<String, String>? sessionAssets)?  custom,}) {final _that = this;
switch (_that) {
case _DefaultLayout() when defaultLayout != null:
return defaultLayout(_that.maxCamStreams);case _AudioOnlyLayout() when audioOnly != null:
return audioOnly();case _RawTracksAudioOnlyLayout() when rawTracksAudioOnly != null:
return rawTracksAudioOnly();case _SingleParticipantLayout() when singleParticipant != null:
return singleParticipant(_that.participant);case _ActiveParticipantLayout() when activeParticipant != null:
return activeParticipant();case _PortraitLayout() when portrait != null:
return portrait(_that.variant,_that.maxCamStreams);case _CustomLayout() when custom != null:
return custom(_that.compositionId,_that.compositionParams,_that.sessionAssets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DefaultLayout implements StreamingLayout {
  const _DefaultLayout({this.maxCamStreams,  String? $type}): $type = $type ?? 'default';
  factory _DefaultLayout.fromJson(Map<String, dynamic> json) => _$DefaultLayoutFromJson(json);

/// Specifies how many cameras to include in the grid.
///
/// Default: 20, which is also the maximum number of cameras in a grid. This maximum may be increased in the future.
 final  int? maxCamStreams;

@JsonKey(name: 'preset')
final String $type;


/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DefaultLayoutCopyWith<_DefaultLayout> get copyWith => __$DefaultLayoutCopyWithImpl<_DefaultLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DefaultLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DefaultLayout&&(identical(other.maxCamStreams, maxCamStreams) || other.maxCamStreams == maxCamStreams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxCamStreams);
}

@override
String toString() {
    return 'StreamingLayout.defaultLayout(maxCamStreams: $maxCamStreams)';
}


}

/// @nodoc
abstract mixin class _$DefaultLayoutCopyWith<$Res> implements $StreamingLayoutCopyWith<$Res> {
  factory _$DefaultLayoutCopyWith(_DefaultLayout value, $Res Function(_DefaultLayout) _then) = __$DefaultLayoutCopyWithImpl;
@useResult
$Res call({
 int? maxCamStreams
});




}
/// @nodoc
class __$DefaultLayoutCopyWithImpl<$Res>
    implements _$DefaultLayoutCopyWith<$Res> {
  __$DefaultLayoutCopyWithImpl(this._self, this._then);

  final _DefaultLayout _self;
  final $Res Function(_DefaultLayout) _then;

/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxCamStreams = freezed,}) {
  return _then(_DefaultLayout(
maxCamStreams: freezed == maxCamStreams ? _self.maxCamStreams : maxCamStreams // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _AudioOnlyLayout implements StreamingLayout {
  const _AudioOnlyLayout({ String? $type}): $type = $type ?? 'audio-only';
  factory _AudioOnlyLayout.fromJson(Map<String, dynamic> json) => _$AudioOnlyLayoutFromJson(json);



@JsonKey(name: 'preset')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$AudioOnlyLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioOnlyLayout);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StreamingLayout.audioOnly()';
}


}




/// @nodoc
@JsonSerializable()

class _RawTracksAudioOnlyLayout implements StreamingLayout {
  const _RawTracksAudioOnlyLayout({ String? $type}): $type = $type ?? 'raw-tracks-audio-only';
  factory _RawTracksAudioOnlyLayout.fromJson(Map<String, dynamic> json) => _$RawTracksAudioOnlyLayoutFromJson(json);



@JsonKey(name: 'preset')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$RawTracksAudioOnlyLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RawTracksAudioOnlyLayout);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StreamingLayout.rawTracksAudioOnly()';
}


}




/// @nodoc
@JsonSerializable()

class _SingleParticipantLayout implements StreamingLayout {
  const _SingleParticipantLayout({@JsonKey(name: 'sessionId') required this.participant,  String? $type}): $type = $type ?? 'single-participant';
  factory _SingleParticipantLayout.fromJson(Map<String, dynamic> json) => _$SingleParticipantLayoutFromJson(json);

@JsonKey(name: 'sessionId') final  ParticipantId participant;

@JsonKey(name: 'preset')
final String $type;


/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SingleParticipantLayoutCopyWith<_SingleParticipantLayout> get copyWith => __$SingleParticipantLayoutCopyWithImpl<_SingleParticipantLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SingleParticipantLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SingleParticipantLayout&&(identical(other.participant, participant) || other.participant == participant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participant);
}

@override
String toString() {
    return 'StreamingLayout.singleParticipant(participant: $participant)';
}


}

/// @nodoc
abstract mixin class _$SingleParticipantLayoutCopyWith<$Res> implements $StreamingLayoutCopyWith<$Res> {
  factory _$SingleParticipantLayoutCopyWith(_SingleParticipantLayout value, $Res Function(_SingleParticipantLayout) _then) = __$SingleParticipantLayoutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'sessionId') ParticipantId participant
});


$ParticipantIdCopyWith<$Res> get participant;

}
/// @nodoc
class __$SingleParticipantLayoutCopyWithImpl<$Res>
    implements _$SingleParticipantLayoutCopyWith<$Res> {
  __$SingleParticipantLayoutCopyWithImpl(this._self, this._then);

  final _SingleParticipantLayout _self;
  final $Res Function(_SingleParticipantLayout) _then;

/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? participant = null,}) {
  return _then(_SingleParticipantLayout(
participant: null == participant ? _self.participant : participant // ignore: cast_nullable_to_non_nullable
as ParticipantId,
  ));
}

/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res> get participant {
  
  return $ParticipantIdCopyWith<$Res>(_self.participant, (value) {
    return _then(_self.copyWith(participant: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class _ActiveParticipantLayout implements StreamingLayout {
  const _ActiveParticipantLayout({ String? $type}): $type = $type ?? 'active-participant';
  factory _ActiveParticipantLayout.fromJson(Map<String, dynamic> json) => _$ActiveParticipantLayoutFromJson(json);



@JsonKey(name: 'preset')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$ActiveParticipantLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveParticipantLayout);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StreamingLayout.activeParticipant()';
}


}




/// @nodoc
@JsonSerializable()

class _PortraitLayout implements StreamingLayout {
  const _PortraitLayout({this.variant, this.maxCamStreams,  String? $type}): $type = $type ?? 'portrait';
  factory _PortraitLayout.fromJson(Map<String, dynamic> json) => _$PortraitLayoutFromJson(json);

 final  PortraitVariant? variant;
 final  int? maxCamStreams;

@JsonKey(name: 'preset')
final String $type;


/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortraitLayoutCopyWith<_PortraitLayout> get copyWith => __$PortraitLayoutCopyWithImpl<_PortraitLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortraitLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortraitLayout&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.maxCamStreams, maxCamStreams) || other.maxCamStreams == maxCamStreams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,variant,maxCamStreams);
}

@override
String toString() {
    return 'StreamingLayout.portrait(variant: $variant, maxCamStreams: $maxCamStreams)';
}


}

/// @nodoc
abstract mixin class _$PortraitLayoutCopyWith<$Res> implements $StreamingLayoutCopyWith<$Res> {
  factory _$PortraitLayoutCopyWith(_PortraitLayout value, $Res Function(_PortraitLayout) _then) = __$PortraitLayoutCopyWithImpl;
@useResult
$Res call({
 PortraitVariant? variant, int? maxCamStreams
});




}
/// @nodoc
class __$PortraitLayoutCopyWithImpl<$Res>
    implements _$PortraitLayoutCopyWith<$Res> {
  __$PortraitLayoutCopyWithImpl(this._self, this._then);

  final _PortraitLayout _self;
  final $Res Function(_PortraitLayout) _then;

/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? variant = freezed,Object? maxCamStreams = freezed,}) {
  return _then(_PortraitLayout(
variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as PortraitVariant?,maxCamStreams: freezed == maxCamStreams ? _self.maxCamStreams : maxCamStreams // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _CustomLayout implements StreamingLayout {
  const _CustomLayout({required this.compositionId,  Map<String, CompositionParamValue>? compositionParams,  Map<String, String>? sessionAssets,  String? $type}): _compositionParams = compositionParams,_sessionAssets = sessionAssets,$type = $type ?? 'custom';
  factory _CustomLayout.fromJson(Map<String, dynamic> json) => _$CustomLayoutFromJson(json);

 final  String compositionId;
 final  Map<String, CompositionParamValue>? _compositionParams;
 Map<String, CompositionParamValue>? get compositionParams {
  final value = _compositionParams;
  if (value == null) return null;
  if (_compositionParams is EqualUnmodifiableMapView) return _compositionParams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, String>? _sessionAssets;
 Map<String, String>? get sessionAssets {
  final value = _sessionAssets;
  if (value == null) return null;
  if (_sessionAssets is EqualUnmodifiableMapView) return _sessionAssets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


@JsonKey(name: 'preset')
final String $type;


/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomLayoutCopyWith<_CustomLayout> get copyWith => __$CustomLayoutCopyWithImpl<_CustomLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomLayout&&(identical(other.compositionId, compositionId) || other.compositionId == compositionId)&&const DeepCollectionEquality().equals(other.compositionParams, _compositionParams)&&const DeepCollectionEquality().equals(other.sessionAssets, _sessionAssets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,compositionId,const DeepCollectionEquality().hash(_compositionParams),const DeepCollectionEquality().hash(_sessionAssets));
}

@override
String toString() {
    return 'StreamingLayout.custom(compositionId: $compositionId, compositionParams: $compositionParams, sessionAssets: $sessionAssets)';
}


}

/// @nodoc
abstract mixin class _$CustomLayoutCopyWith<$Res> implements $StreamingLayoutCopyWith<$Res> {
  factory _$CustomLayoutCopyWith(_CustomLayout value, $Res Function(_CustomLayout) _then) = __$CustomLayoutCopyWithImpl;
@useResult
$Res call({
 String compositionId, Map<String, CompositionParamValue>? compositionParams, Map<String, String>? sessionAssets
});




}
/// @nodoc
class __$CustomLayoutCopyWithImpl<$Res>
    implements _$CustomLayoutCopyWith<$Res> {
  __$CustomLayoutCopyWithImpl(this._self, this._then);

  final _CustomLayout _self;
  final $Res Function(_CustomLayout) _then;

/// Create a copy of StreamingLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? compositionId = null,Object? compositionParams = freezed,Object? sessionAssets = freezed,}) {
  return _then(_CustomLayout(
compositionId: null == compositionId ? _self.compositionId : compositionId // ignore: cast_nullable_to_non_nullable
as String,compositionParams: freezed == compositionParams ? _self._compositionParams : compositionParams // ignore: cast_nullable_to_non_nullable
as Map<String, CompositionParamValue>?,sessionAssets: freezed == sessionAssets ? _self._sessionAssets : sessionAssets // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}

/// @nodoc
mixin _$CompositionParamValue {

 Object get value;



@override
bool operator ==(Object other) {
  final _this = this as CompositionParamValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompositionParamValue&&const DeepCollectionEquality().equals(other.value, _this.value));
}


@override
int get hashCode {
  final _this = this as CompositionParamValue;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as CompositionParamValue;
  return 'CompositionParamValue(value: ${_this.value})';
}


}

/// @nodoc
class $CompositionParamValueCopyWith<$Res>  {
$CompositionParamValueCopyWith(CompositionParamValue _, $Res Function(CompositionParamValue) __);
}


/// Adds pattern-matching-related methods to [CompositionParamValue].
extension CompositionParamValuePatterns on CompositionParamValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CompositionStringParamValue value)?  string,TResult Function( _CompositionNumberParamValue value)?  number,TResult Function( _CompositionBooleanParamValue value)?  boolean,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompositionStringParamValue() when string != null:
return string(_that);case _CompositionNumberParamValue() when number != null:
return number(_that);case _CompositionBooleanParamValue() when boolean != null:
return boolean(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CompositionStringParamValue value)  string,required TResult Function( _CompositionNumberParamValue value)  number,required TResult Function( _CompositionBooleanParamValue value)  boolean,}){
final _that = this;
switch (_that) {
case _CompositionStringParamValue():
return string(_that);case _CompositionNumberParamValue():
return number(_that);case _CompositionBooleanParamValue():
return boolean(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CompositionStringParamValue value)?  string,TResult? Function( _CompositionNumberParamValue value)?  number,TResult? Function( _CompositionBooleanParamValue value)?  boolean,}){
final _that = this;
switch (_that) {
case _CompositionStringParamValue() when string != null:
return string(_that);case _CompositionNumberParamValue() when number != null:
return number(_that);case _CompositionBooleanParamValue() when boolean != null:
return boolean(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String value)?  string,TResult Function( double value)?  number,TResult Function( bool value)?  boolean,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompositionStringParamValue() when string != null:
return string(_that.value);case _CompositionNumberParamValue() when number != null:
return number(_that.value);case _CompositionBooleanParamValue() when boolean != null:
return boolean(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String value)  string,required TResult Function( double value)  number,required TResult Function( bool value)  boolean,}) {final _that = this;
switch (_that) {
case _CompositionStringParamValue():
return string(_that.value);case _CompositionNumberParamValue():
return number(_that.value);case _CompositionBooleanParamValue():
return boolean(_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String value)?  string,TResult? Function( double value)?  number,TResult? Function( bool value)?  boolean,}) {final _that = this;
switch (_that) {
case _CompositionStringParamValue() when string != null:
return string(_that.value);case _CompositionNumberParamValue() when number != null:
return number(_that.value);case _CompositionBooleanParamValue() when boolean != null:
return boolean(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _CompositionStringParamValue extends CompositionParamValue {
  const _CompositionStringParamValue({required this.value}): super._();
  

@override final  String value;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompositionStringParamValueCopyWith<_CompositionStringParamValue> get copyWith => __$CompositionStringParamValueCopyWithImpl<_CompositionStringParamValue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompositionStringParamValue&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'CompositionParamValue.string(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CompositionStringParamValueCopyWith<$Res> implements $CompositionParamValueCopyWith<$Res> {
  factory _$CompositionStringParamValueCopyWith(_CompositionStringParamValue value, $Res Function(_CompositionStringParamValue) _then) = __$CompositionStringParamValueCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$CompositionStringParamValueCopyWithImpl<$Res>
    implements _$CompositionStringParamValueCopyWith<$Res> {
  __$CompositionStringParamValueCopyWithImpl(this._self, this._then);

  final _CompositionStringParamValue _self;
  final $Res Function(_CompositionStringParamValue) _then;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CompositionStringParamValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CompositionNumberParamValue extends CompositionParamValue {
  const _CompositionNumberParamValue({required this.value}): super._();
  

@override final  double value;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompositionNumberParamValueCopyWith<_CompositionNumberParamValue> get copyWith => __$CompositionNumberParamValueCopyWithImpl<_CompositionNumberParamValue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompositionNumberParamValue&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'CompositionParamValue.number(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CompositionNumberParamValueCopyWith<$Res> implements $CompositionParamValueCopyWith<$Res> {
  factory _$CompositionNumberParamValueCopyWith(_CompositionNumberParamValue value, $Res Function(_CompositionNumberParamValue) _then) = __$CompositionNumberParamValueCopyWithImpl;
@useResult
$Res call({
 double value
});




}
/// @nodoc
class __$CompositionNumberParamValueCopyWithImpl<$Res>
    implements _$CompositionNumberParamValueCopyWith<$Res> {
  __$CompositionNumberParamValueCopyWithImpl(this._self, this._then);

  final _CompositionNumberParamValue _self;
  final $Res Function(_CompositionNumberParamValue) _then;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CompositionNumberParamValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _CompositionBooleanParamValue extends CompositionParamValue {
  const _CompositionBooleanParamValue({required this.value}): super._();
  

@override final  bool value;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompositionBooleanParamValueCopyWith<_CompositionBooleanParamValue> get copyWith => __$CompositionBooleanParamValueCopyWithImpl<_CompositionBooleanParamValue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompositionBooleanParamValue&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'CompositionParamValue.boolean(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CompositionBooleanParamValueCopyWith<$Res> implements $CompositionParamValueCopyWith<$Res> {
  factory _$CompositionBooleanParamValueCopyWith(_CompositionBooleanParamValue value, $Res Function(_CompositionBooleanParamValue) _then) = __$CompositionBooleanParamValueCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$CompositionBooleanParamValueCopyWithImpl<$Res>
    implements _$CompositionBooleanParamValueCopyWith<$Res> {
  __$CompositionBooleanParamValueCopyWithImpl(this._self, this._then);

  final _CompositionBooleanParamValue _self;
  final $Res Function(_CompositionBooleanParamValue) _then;

/// Create a copy of CompositionParamValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CompositionBooleanParamValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

LiveStreamEndpoints _$LiveStreamEndpointsFromJson(
  Map<String, dynamic> json
) {
        switch (json['preset']) {
                  case 'preconfigured':
          return PreconfiguredLiveStreamEndpoints.fromJson(
            json
          );
                case 'rtmpUrls':
          return RtmpUrlsLiveStreamEndpoints.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'preset',
  'LiveStreamEndpoints',
  'Invalid union type "${json['preset']}"!'
);
        }
      
}

/// @nodoc
mixin _$LiveStreamEndpoints {



  /// Serializes this LiveStreamEndpoints to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamEndpoints);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LiveStreamEndpoints()';
}


}

/// @nodoc
class $LiveStreamEndpointsCopyWith<$Res>  {
$LiveStreamEndpointsCopyWith(LiveStreamEndpoints _, $Res Function(LiveStreamEndpoints) __);
}


/// Adds pattern-matching-related methods to [LiveStreamEndpoints].
extension LiveStreamEndpointsPatterns on LiveStreamEndpoints {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PreconfiguredLiveStreamEndpoints value)?  preconfigured,TResult Function( RtmpUrlsLiveStreamEndpoints value)?  rtmpUrls,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints() when preconfigured != null:
return preconfigured(_that);case RtmpUrlsLiveStreamEndpoints() when rtmpUrls != null:
return rtmpUrls(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PreconfiguredLiveStreamEndpoints value)  preconfigured,required TResult Function( RtmpUrlsLiveStreamEndpoints value)  rtmpUrls,}){
final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints():
return preconfigured(_that);case RtmpUrlsLiveStreamEndpoints():
return rtmpUrls(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PreconfiguredLiveStreamEndpoints value)?  preconfigured,TResult? Function( RtmpUrlsLiveStreamEndpoints value)?  rtmpUrls,}){
final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints() when preconfigured != null:
return preconfigured(_that);case RtmpUrlsLiveStreamEndpoints() when rtmpUrls != null:
return rtmpUrls(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@JsonKey(name: 'preConfiguredEndpoints')  List<String> endpoints)?  preconfigured,TResult Function(@JsonKey(name: 'rtmpUrls')  List<Uri> urls)?  rtmpUrls,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints() when preconfigured != null:
return preconfigured(_that.endpoints);case RtmpUrlsLiveStreamEndpoints() when rtmpUrls != null:
return rtmpUrls(_that.urls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@JsonKey(name: 'preConfiguredEndpoints')  List<String> endpoints)  preconfigured,required TResult Function(@JsonKey(name: 'rtmpUrls')  List<Uri> urls)  rtmpUrls,}) {final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints():
return preconfigured(_that.endpoints);case RtmpUrlsLiveStreamEndpoints():
return rtmpUrls(_that.urls);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@JsonKey(name: 'preConfiguredEndpoints')  List<String> endpoints)?  preconfigured,TResult? Function(@JsonKey(name: 'rtmpUrls')  List<Uri> urls)?  rtmpUrls,}) {final _that = this;
switch (_that) {
case PreconfiguredLiveStreamEndpoints() when preconfigured != null:
return preconfigured(_that.endpoints);case RtmpUrlsLiveStreamEndpoints() when rtmpUrls != null:
return rtmpUrls(_that.urls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PreconfiguredLiveStreamEndpoints extends LiveStreamEndpoints {
  const PreconfiguredLiveStreamEndpoints({@JsonKey(name: 'preConfiguredEndpoints') required  List<String> endpoints,  String? $type}): _endpoints = endpoints,$type = $type ?? 'preconfigured',super._();
  factory PreconfiguredLiveStreamEndpoints.fromJson(Map<String, dynamic> json) => _$PreconfiguredLiveStreamEndpointsFromJson(json);

 final  List<String> _endpoints;
@JsonKey(name: 'preConfiguredEndpoints') List<String> get endpoints {
  if (_endpoints is EqualUnmodifiableListView) return _endpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_endpoints);
}


@JsonKey(name: 'preset')
final String $type;


/// Create a copy of LiveStreamEndpoints
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreconfiguredLiveStreamEndpointsCopyWith<PreconfiguredLiveStreamEndpoints> get copyWith => _$PreconfiguredLiveStreamEndpointsCopyWithImpl<PreconfiguredLiveStreamEndpoints>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreconfiguredLiveStreamEndpointsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PreconfiguredLiveStreamEndpoints&&const DeepCollectionEquality().equals(other.endpoints, _endpoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_endpoints));
}

@override
String toString() {
    return 'LiveStreamEndpoints.preconfigured(endpoints: $endpoints)';
}


}

/// @nodoc
abstract mixin class $PreconfiguredLiveStreamEndpointsCopyWith<$Res> implements $LiveStreamEndpointsCopyWith<$Res> {
  factory $PreconfiguredLiveStreamEndpointsCopyWith(PreconfiguredLiveStreamEndpoints value, $Res Function(PreconfiguredLiveStreamEndpoints) _then) = _$PreconfiguredLiveStreamEndpointsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'preConfiguredEndpoints') List<String> endpoints
});




}
/// @nodoc
class _$PreconfiguredLiveStreamEndpointsCopyWithImpl<$Res>
    implements $PreconfiguredLiveStreamEndpointsCopyWith<$Res> {
  _$PreconfiguredLiveStreamEndpointsCopyWithImpl(this._self, this._then);

  final PreconfiguredLiveStreamEndpoints _self;
  final $Res Function(PreconfiguredLiveStreamEndpoints) _then;

/// Create a copy of LiveStreamEndpoints
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? endpoints = null,}) {
  return _then(PreconfiguredLiveStreamEndpoints(
endpoints: null == endpoints ? _self._endpoints : endpoints // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RtmpUrlsLiveStreamEndpoints extends LiveStreamEndpoints {
  const RtmpUrlsLiveStreamEndpoints({@JsonKey(name: 'rtmpUrls') required  List<Uri> urls,  String? $type}): _urls = urls,$type = $type ?? 'rtmpUrls',super._();
  factory RtmpUrlsLiveStreamEndpoints.fromJson(Map<String, dynamic> json) => _$RtmpUrlsLiveStreamEndpointsFromJson(json);

 final  List<Uri> _urls;
@JsonKey(name: 'rtmpUrls') List<Uri> get urls {
  if (_urls is EqualUnmodifiableListView) return _urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_urls);
}


@JsonKey(name: 'preset')
final String $type;


/// Create a copy of LiveStreamEndpoints
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RtmpUrlsLiveStreamEndpointsCopyWith<RtmpUrlsLiveStreamEndpoints> get copyWith => _$RtmpUrlsLiveStreamEndpointsCopyWithImpl<RtmpUrlsLiveStreamEndpoints>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RtmpUrlsLiveStreamEndpointsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RtmpUrlsLiveStreamEndpoints&&const DeepCollectionEquality().equals(other.urls, _urls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_urls));
}

@override
String toString() {
    return 'LiveStreamEndpoints.rtmpUrls(urls: $urls)';
}


}

/// @nodoc
abstract mixin class $RtmpUrlsLiveStreamEndpointsCopyWith<$Res> implements $LiveStreamEndpointsCopyWith<$Res> {
  factory $RtmpUrlsLiveStreamEndpointsCopyWith(RtmpUrlsLiveStreamEndpoints value, $Res Function(RtmpUrlsLiveStreamEndpoints) _then) = _$RtmpUrlsLiveStreamEndpointsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'rtmpUrls') List<Uri> urls
});




}
/// @nodoc
class _$RtmpUrlsLiveStreamEndpointsCopyWithImpl<$Res>
    implements $RtmpUrlsLiveStreamEndpointsCopyWith<$Res> {
  _$RtmpUrlsLiveStreamEndpointsCopyWithImpl(this._self, this._then);

  final RtmpUrlsLiveStreamEndpoints _self;
  final $Res Function(RtmpUrlsLiveStreamEndpoints) _then;

/// Create a copy of LiveStreamEndpoints
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? urls = null,}) {
  return _then(RtmpUrlsLiveStreamEndpoints(
urls: null == urls ? _self._urls : urls // ignore: cast_nullable_to_non_nullable
as List<Uri>,
  ));
}


}


/// @nodoc
mixin _$RecordingStatus {

/// The id of the recording file.
 RecordingId? get recordingId;/// The participant who started the recording.
 ParticipantId? get startedBy;/// Specifies how the participants' videos are laid out in the stream.
 StreamingLayout? get layout;/// The identifier of the streaming instance.
 StreamId get streamId;
/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordingStatusCopyWith<RecordingStatus> get copyWith => _$RecordingStatusCopyWithImpl<RecordingStatus>(this as RecordingStatus, _$identity);

  /// Serializes this RecordingStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecordingStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingStatus&&(identical(other.recordingId, _this.recordingId) || other.recordingId == _this.recordingId)&&(identical(other.startedBy, _this.startedBy) || other.startedBy == _this.startedBy)&&(identical(other.layout, _this.layout) || other.layout == _this.layout)&&(identical(other.streamId, _this.streamId) || other.streamId == _this.streamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecordingStatus;
  return Object.hash(runtimeType,_this.recordingId,_this.startedBy,_this.layout,_this.streamId);
}

@override
String toString() {
  final _this = this as RecordingStatus;
  return 'RecordingStatus(recordingId: ${_this.recordingId}, startedBy: ${_this.startedBy}, layout: ${_this.layout}, streamId: ${_this.streamId})';
}


}

/// @nodoc
abstract mixin class $RecordingStatusCopyWith<$Res>  {
  factory $RecordingStatusCopyWith(RecordingStatus value, $Res Function(RecordingStatus) _then) = _$RecordingStatusCopyWithImpl;
@useResult
$Res call({
 RecordingId? recordingId, ParticipantId? startedBy, StreamingLayout? layout, StreamId streamId
});


$RecordingIdCopyWith<$Res>? get recordingId;$ParticipantIdCopyWith<$Res>? get startedBy;$StreamingLayoutCopyWith<$Res>? get layout;$StreamIdCopyWith<$Res> get streamId;

}
/// @nodoc
class _$RecordingStatusCopyWithImpl<$Res>
    implements $RecordingStatusCopyWith<$Res> {
  _$RecordingStatusCopyWithImpl(this._self, this._then);

  final RecordingStatus _self;
  final $Res Function(RecordingStatus) _then;

/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recordingId = freezed,Object? startedBy = freezed,Object? layout = freezed,Object? streamId = null,}) {
  return _then(RecordingStatus(
recordingId: freezed == recordingId ? _self.recordingId : recordingId // ignore: cast_nullable_to_non_nullable
as RecordingId?,startedBy: freezed == startedBy ? _self.startedBy : startedBy // ignore: cast_nullable_to_non_nullable
as ParticipantId?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,streamId: null == streamId ? _self.streamId : streamId // ignore: cast_nullable_to_non_nullable
as StreamId,
  ));
}
/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordingIdCopyWith<$Res>? get recordingId {
    if (_self.recordingId == null) {
    return null;
  }

  return $RecordingIdCopyWith<$Res>(_self.recordingId!, (value) {
    return _then(_self.copyWith(recordingId: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res>? get startedBy {
    if (_self.startedBy == null) {
    return null;
  }

  return $ParticipantIdCopyWith<$Res>(_self.startedBy!, (value) {
    return _then(_self.copyWith(startedBy: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamIdCopyWith<$Res> get streamId {
  
  return $StreamIdCopyWith<$Res>(_self.streamId, (value) {
    return _then(_self.copyWith(streamId: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecordingStatus].
extension RecordingStatusPatterns on RecordingStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordingStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordingStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordingStatus value)  $default,){
final _that = this;
switch (_that) {
case _RecordingStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordingStatus value)?  $default,){
final _that = this;
switch (_that) {
case _RecordingStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecordingId? recordingId,  ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordingStatus() when $default != null:
return $default(_that.recordingId,_that.startedBy,_that.layout,_that.streamId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecordingId? recordingId,  ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)  $default,) {final _that = this;
switch (_that) {
case _RecordingStatus():
return $default(_that.recordingId,_that.startedBy,_that.layout,_that.streamId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecordingId? recordingId,  ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)?  $default,) {final _that = this;
switch (_that) {
case _RecordingStatus() when $default != null:
return $default(_that.recordingId,_that.startedBy,_that.layout,_that.streamId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecordingStatus extends RecordingStatus {
  const _RecordingStatus({this.recordingId, this.startedBy, this.layout, required this.streamId}): super._();
  factory _RecordingStatus.fromJson(Map<String, dynamic> json) => _$RecordingStatusFromJson(json);

/// The id of the recording file.
@override final  RecordingId? recordingId;
/// The participant who started the recording.
@override final  ParticipantId? startedBy;
/// Specifies how the participants' videos are laid out in the stream.
@override final  StreamingLayout? layout;
/// The identifier of the streaming instance.
@override final  StreamId streamId;

/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordingStatusCopyWith<_RecordingStatus> get copyWith => __$RecordingStatusCopyWithImpl<_RecordingStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecordingStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordingStatus&&(identical(other.recordingId, recordingId) || other.recordingId == recordingId)&&(identical(other.startedBy, startedBy) || other.startedBy == startedBy)&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.streamId, streamId) || other.streamId == streamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recordingId,startedBy,layout,streamId);
}

@override
String toString() {
    return 'RecordingStatus(recordingId: $recordingId, startedBy: $startedBy, layout: $layout, streamId: $streamId)';
}


}

/// @nodoc
abstract mixin class _$RecordingStatusCopyWith<$Res> implements $RecordingStatusCopyWith<$Res> {
  factory _$RecordingStatusCopyWith(_RecordingStatus value, $Res Function(_RecordingStatus) _then) = __$RecordingStatusCopyWithImpl;
@override @useResult
$Res call({
 RecordingId? recordingId, ParticipantId? startedBy, StreamingLayout? layout, StreamId streamId
});


@override $RecordingIdCopyWith<$Res>? get recordingId;@override $ParticipantIdCopyWith<$Res>? get startedBy;@override $StreamingLayoutCopyWith<$Res>? get layout;@override $StreamIdCopyWith<$Res> get streamId;

}
/// @nodoc
class __$RecordingStatusCopyWithImpl<$Res>
    implements _$RecordingStatusCopyWith<$Res> {
  __$RecordingStatusCopyWithImpl(this._self, this._then);

  final _RecordingStatus _self;
  final $Res Function(_RecordingStatus) _then;

/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recordingId = freezed,Object? startedBy = freezed,Object? layout = freezed,Object? streamId = null,}) {
  return _then(_RecordingStatus(
recordingId: freezed == recordingId ? _self.recordingId : recordingId // ignore: cast_nullable_to_non_nullable
as RecordingId?,startedBy: freezed == startedBy ? _self.startedBy : startedBy // ignore: cast_nullable_to_non_nullable
as ParticipantId?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,streamId: null == streamId ? _self.streamId : streamId // ignore: cast_nullable_to_non_nullable
as StreamId,
  ));
}

/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordingIdCopyWith<$Res>? get recordingId {
    if (_self.recordingId == null) {
    return null;
  }

  return $RecordingIdCopyWith<$Res>(_self.recordingId!, (value) {
    return _then(_self.copyWith(recordingId: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res>? get startedBy {
    if (_self.startedBy == null) {
    return null;
  }

  return $ParticipantIdCopyWith<$Res>(_self.startedBy!, (value) {
    return _then(_self.copyWith(startedBy: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of RecordingStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamIdCopyWith<$Res> get streamId {
  
  return $StreamIdCopyWith<$Res>(_self.streamId, (value) {
    return _then(_self.copyWith(streamId: value));
  });
}
}


/// @nodoc
mixin _$LiveStreamStatus {

/// The participant who started the stream.
 ParticipantId? get startedBy;/// Specifies how the participants' videos are laid out in the stream.
 StreamingLayout? get layout;/// The identifier of the live streaming instance.
 StreamId get streamId;
/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveStreamStatusCopyWith<LiveStreamStatus> get copyWith => _$LiveStreamStatusCopyWithImpl<LiveStreamStatus>(this as LiveStreamStatus, _$identity);

  /// Serializes this LiveStreamStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LiveStreamStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamStatus&&(identical(other.startedBy, _this.startedBy) || other.startedBy == _this.startedBy)&&(identical(other.layout, _this.layout) || other.layout == _this.layout)&&(identical(other.streamId, _this.streamId) || other.streamId == _this.streamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LiveStreamStatus;
  return Object.hash(runtimeType,_this.startedBy,_this.layout,_this.streamId);
}

@override
String toString() {
  final _this = this as LiveStreamStatus;
  return 'LiveStreamStatus(startedBy: ${_this.startedBy}, layout: ${_this.layout}, streamId: ${_this.streamId})';
}


}

/// @nodoc
abstract mixin class $LiveStreamStatusCopyWith<$Res>  {
  factory $LiveStreamStatusCopyWith(LiveStreamStatus value, $Res Function(LiveStreamStatus) _then) = _$LiveStreamStatusCopyWithImpl;
@useResult
$Res call({
 ParticipantId? startedBy, StreamingLayout? layout, StreamId streamId
});


$ParticipantIdCopyWith<$Res>? get startedBy;$StreamingLayoutCopyWith<$Res>? get layout;$StreamIdCopyWith<$Res> get streamId;

}
/// @nodoc
class _$LiveStreamStatusCopyWithImpl<$Res>
    implements $LiveStreamStatusCopyWith<$Res> {
  _$LiveStreamStatusCopyWithImpl(this._self, this._then);

  final LiveStreamStatus _self;
  final $Res Function(LiveStreamStatus) _then;

/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startedBy = freezed,Object? layout = freezed,Object? streamId = null,}) {
  return _then(LiveStreamStatus(
startedBy: freezed == startedBy ? _self.startedBy : startedBy // ignore: cast_nullable_to_non_nullable
as ParticipantId?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,streamId: null == streamId ? _self.streamId : streamId // ignore: cast_nullable_to_non_nullable
as StreamId,
  ));
}
/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res>? get startedBy {
    if (_self.startedBy == null) {
    return null;
  }

  return $ParticipantIdCopyWith<$Res>(_self.startedBy!, (value) {
    return _then(_self.copyWith(startedBy: value));
  });
}/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamIdCopyWith<$Res> get streamId {
  
  return $StreamIdCopyWith<$Res>(_self.streamId, (value) {
    return _then(_self.copyWith(streamId: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveStreamStatus].
extension LiveStreamStatusPatterns on LiveStreamStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveStreamStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveStreamStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveStreamStatus value)  $default,){
final _that = this;
switch (_that) {
case _LiveStreamStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveStreamStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LiveStreamStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveStreamStatus() when $default != null:
return $default(_that.startedBy,_that.layout,_that.streamId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)  $default,) {final _that = this;
switch (_that) {
case _LiveStreamStatus():
return $default(_that.startedBy,_that.layout,_that.streamId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParticipantId? startedBy,  StreamingLayout? layout,  StreamId streamId)?  $default,) {final _that = this;
switch (_that) {
case _LiveStreamStatus() when $default != null:
return $default(_that.startedBy,_that.layout,_that.streamId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveStreamStatus implements LiveStreamStatus {
  const _LiveStreamStatus({this.startedBy, this.layout, required this.streamId});
  factory _LiveStreamStatus.fromJson(Map<String, dynamic> json) => _$LiveStreamStatusFromJson(json);

/// The participant who started the stream.
@override final  ParticipantId? startedBy;
/// Specifies how the participants' videos are laid out in the stream.
@override final  StreamingLayout? layout;
/// The identifier of the live streaming instance.
@override final  StreamId streamId;

/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveStreamStatusCopyWith<_LiveStreamStatus> get copyWith => __$LiveStreamStatusCopyWithImpl<_LiveStreamStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveStreamStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveStreamStatus&&(identical(other.startedBy, startedBy) || other.startedBy == startedBy)&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.streamId, streamId) || other.streamId == streamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startedBy,layout,streamId);
}

@override
String toString() {
    return 'LiveStreamStatus(startedBy: $startedBy, layout: $layout, streamId: $streamId)';
}


}

/// @nodoc
abstract mixin class _$LiveStreamStatusCopyWith<$Res> implements $LiveStreamStatusCopyWith<$Res> {
  factory _$LiveStreamStatusCopyWith(_LiveStreamStatus value, $Res Function(_LiveStreamStatus) _then) = __$LiveStreamStatusCopyWithImpl;
@override @useResult
$Res call({
 ParticipantId? startedBy, StreamingLayout? layout, StreamId streamId
});


@override $ParticipantIdCopyWith<$Res>? get startedBy;@override $StreamingLayoutCopyWith<$Res>? get layout;@override $StreamIdCopyWith<$Res> get streamId;

}
/// @nodoc
class __$LiveStreamStatusCopyWithImpl<$Res>
    implements _$LiveStreamStatusCopyWith<$Res> {
  __$LiveStreamStatusCopyWithImpl(this._self, this._then);

  final _LiveStreamStatus _self;
  final $Res Function(_LiveStreamStatus) _then;

/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startedBy = freezed,Object? layout = freezed,Object? streamId = null,}) {
  return _then(_LiveStreamStatus(
startedBy: freezed == startedBy ? _self.startedBy : startedBy // ignore: cast_nullable_to_non_nullable
as ParticipantId?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as StreamingLayout?,streamId: null == streamId ? _self.streamId : streamId // ignore: cast_nullable_to_non_nullable
as StreamId,
  ));
}

/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res>? get startedBy {
    if (_self.startedBy == null) {
    return null;
  }

  return $ParticipantIdCopyWith<$Res>(_self.startedBy!, (value) {
    return _then(_self.copyWith(startedBy: value));
  });
}/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamingLayoutCopyWith<$Res>? get layout {
    if (_self.layout == null) {
    return null;
  }

  return $StreamingLayoutCopyWith<$Res>(_self.layout!, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of LiveStreamStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamIdCopyWith<$Res> get streamId {
  
  return $StreamIdCopyWith<$Res>(_self.streamId, (value) {
    return _then(_self.copyWith(streamId: value));
  });
}
}

// dart format on
