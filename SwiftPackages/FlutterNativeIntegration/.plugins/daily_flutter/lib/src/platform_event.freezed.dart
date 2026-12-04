// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlatformEvent {

 VideoTrackUpdate get update;
/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformEventCopyWith<PlatformEvent> get copyWith => _$PlatformEventCopyWithImpl<PlatformEvent>(this as PlatformEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlatformEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformEvent&&(identical(other.update, _this.update) || other.update == _this.update));
}


@override
int get hashCode {
  final _this = this as PlatformEvent;
  return Object.hash(runtimeType,_this.update);
}

@override
String toString() {
  final _this = this as PlatformEvent;
  return 'PlatformEvent(update: ${_this.update})';
}


}

/// @nodoc
abstract mixin class $PlatformEventCopyWith<$Res>  {
  factory $PlatformEventCopyWith(PlatformEvent value, $Res Function(PlatformEvent) _then) = _$PlatformEventCopyWithImpl;
@useResult
$Res call({
 VideoTrackUpdate update
});


$VideoTrackUpdateCopyWith<$Res> get update;

}
/// @nodoc
class _$PlatformEventCopyWithImpl<$Res>
    implements $PlatformEventCopyWith<$Res> {
  _$PlatformEventCopyWithImpl(this._self, this._then);

  final PlatformEvent _self;
  final $Res Function(PlatformEvent) _then;

/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? update = null,}) {
  return _then(PlatformEvent.videoTrackUpdated(
null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as VideoTrackUpdate,
  ));
}
/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoTrackUpdateCopyWith<$Res> get update {
  
  return $VideoTrackUpdateCopyWith<$Res>(_self.update, (value) {
    return _then(_self.copyWith(update: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlatformEvent].
extension PlatformEventPatterns on PlatformEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoTrackUpdatedEvent value)?  videoTrackUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent() when videoTrackUpdated != null:
return videoTrackUpdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoTrackUpdatedEvent value)  videoTrackUpdated,}){
final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent():
return videoTrackUpdated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoTrackUpdatedEvent value)?  videoTrackUpdated,}){
final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent() when videoTrackUpdated != null:
return videoTrackUpdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VideoTrackUpdate update)?  videoTrackUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent() when videoTrackUpdated != null:
return videoTrackUpdated(_that.update);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VideoTrackUpdate update)  videoTrackUpdated,}) {final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent():
return videoTrackUpdated(_that.update);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VideoTrackUpdate update)?  videoTrackUpdated,}) {final _that = this;
switch (_that) {
case _VideoTrackUpdatedEvent() when videoTrackUpdated != null:
return videoTrackUpdated(_that.update);case _:
  return null;

}
}

}

/// @nodoc


class _VideoTrackUpdatedEvent implements PlatformEvent {
  const _VideoTrackUpdatedEvent(this.update);
  

@override final  VideoTrackUpdate update;

/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoTrackUpdatedEventCopyWith<_VideoTrackUpdatedEvent> get copyWith => __$VideoTrackUpdatedEventCopyWithImpl<_VideoTrackUpdatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoTrackUpdatedEvent&&(identical(other.update, update) || other.update == update));
}


@override
int get hashCode {
    return Object.hash(runtimeType,update);
}

@override
String toString() {
    return 'PlatformEvent.videoTrackUpdated(update: $update)';
}


}

/// @nodoc
abstract mixin class _$VideoTrackUpdatedEventCopyWith<$Res> implements $PlatformEventCopyWith<$Res> {
  factory _$VideoTrackUpdatedEventCopyWith(_VideoTrackUpdatedEvent value, $Res Function(_VideoTrackUpdatedEvent) _then) = __$VideoTrackUpdatedEventCopyWithImpl;
@override @useResult
$Res call({
 VideoTrackUpdate update
});


@override $VideoTrackUpdateCopyWith<$Res> get update;

}
/// @nodoc
class __$VideoTrackUpdatedEventCopyWithImpl<$Res>
    implements _$VideoTrackUpdatedEventCopyWith<$Res> {
  __$VideoTrackUpdatedEventCopyWithImpl(this._self, this._then);

  final _VideoTrackUpdatedEvent _self;
  final $Res Function(_VideoTrackUpdatedEvent) _then;

/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? update = null,}) {
  return _then(_VideoTrackUpdatedEvent(
null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as VideoTrackUpdate,
  ));
}

/// Create a copy of PlatformEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoTrackUpdateCopyWith<$Res> get update {
  
  return $VideoTrackUpdateCopyWith<$Res>(_self.update, (value) {
    return _then(_self.copyWith(update: value));
  });
}
}


/// @nodoc
mixin _$VideoTrackUpdate {

 String get trackId; double get width; double get height; int get rotation;
/// Create a copy of VideoTrackUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoTrackUpdateCopyWith<VideoTrackUpdate> get copyWith => _$VideoTrackUpdateCopyWithImpl<VideoTrackUpdate>(this as VideoTrackUpdate, _$identity);

  /// Serializes this VideoTrackUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoTrackUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoTrackUpdate&&(identical(other.trackId, _this.trackId) || other.trackId == _this.trackId)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.rotation, _this.rotation) || other.rotation == _this.rotation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoTrackUpdate;
  return Object.hash(runtimeType,_this.trackId,_this.width,_this.height,_this.rotation);
}

@override
String toString() {
  final _this = this as VideoTrackUpdate;
  return 'VideoTrackUpdate(trackId: ${_this.trackId}, width: ${_this.width}, height: ${_this.height}, rotation: ${_this.rotation})';
}


}

/// @nodoc
abstract mixin class $VideoTrackUpdateCopyWith<$Res>  {
  factory $VideoTrackUpdateCopyWith(VideoTrackUpdate value, $Res Function(VideoTrackUpdate) _then) = _$VideoTrackUpdateCopyWithImpl;
@useResult
$Res call({
 String trackId, double width, double height, int rotation
});




}
/// @nodoc
class _$VideoTrackUpdateCopyWithImpl<$Res>
    implements $VideoTrackUpdateCopyWith<$Res> {
  _$VideoTrackUpdateCopyWithImpl(this._self, this._then);

  final VideoTrackUpdate _self;
  final $Res Function(VideoTrackUpdate) _then;

/// Create a copy of VideoTrackUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trackId = null,Object? width = null,Object? height = null,Object? rotation = null,}) {
  return _then(VideoTrackUpdate(
null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as String,null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoTrackUpdate].
extension VideoTrackUpdatePatterns on VideoTrackUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoTrackUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoTrackUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoTrackUpdate value)  $default,){
final _that = this;
switch (_that) {
case _VideoTrackUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoTrackUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _VideoTrackUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String trackId,  double width,  double height,  int rotation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoTrackUpdate() when $default != null:
return $default(_that.trackId,_that.width,_that.height,_that.rotation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String trackId,  double width,  double height,  int rotation)  $default,) {final _that = this;
switch (_that) {
case _VideoTrackUpdate():
return $default(_that.trackId,_that.width,_that.height,_that.rotation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String trackId,  double width,  double height,  int rotation)?  $default,) {final _that = this;
switch (_that) {
case _VideoTrackUpdate() when $default != null:
return $default(_that.trackId,_that.width,_that.height,_that.rotation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoTrackUpdate implements VideoTrackUpdate {
  const _VideoTrackUpdate(this.trackId, this.width, this.height, this.rotation);
  factory _VideoTrackUpdate.fromJson(Map<String, dynamic> json) => _$VideoTrackUpdateFromJson(json);

@override final  String trackId;
@override final  double width;
@override final  double height;
@override final  int rotation;

/// Create a copy of VideoTrackUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoTrackUpdateCopyWith<_VideoTrackUpdate> get copyWith => __$VideoTrackUpdateCopyWithImpl<_VideoTrackUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoTrackUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoTrackUpdate&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.rotation, rotation) || other.rotation == rotation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,trackId,width,height,rotation);
}

@override
String toString() {
    return 'VideoTrackUpdate(trackId: $trackId, width: $width, height: $height, rotation: $rotation)';
}


}

/// @nodoc
abstract mixin class _$VideoTrackUpdateCopyWith<$Res> implements $VideoTrackUpdateCopyWith<$Res> {
  factory _$VideoTrackUpdateCopyWith(_VideoTrackUpdate value, $Res Function(_VideoTrackUpdate) _then) = __$VideoTrackUpdateCopyWithImpl;
@override @useResult
$Res call({
 String trackId, double width, double height, int rotation
});




}
/// @nodoc
class __$VideoTrackUpdateCopyWithImpl<$Res>
    implements _$VideoTrackUpdateCopyWith<$Res> {
  __$VideoTrackUpdateCopyWithImpl(this._self, this._then);

  final _VideoTrackUpdate _self;
  final $Res Function(_VideoTrackUpdate) _then;

/// Create a copy of VideoTrackUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trackId = null,Object? width = null,Object? height = null,Object? rotation = null,}) {
  return _then(_VideoTrackUpdate(
null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as String,null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
