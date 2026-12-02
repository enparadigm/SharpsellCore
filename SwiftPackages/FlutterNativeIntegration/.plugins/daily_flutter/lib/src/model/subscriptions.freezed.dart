// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscriptions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubscriptionProfile {

 String get name;
/// Create a copy of SubscriptionProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionProfileCopyWith<SubscriptionProfile> get copyWith => _$SubscriptionProfileCopyWithImpl<SubscriptionProfile>(this as SubscriptionProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SubscriptionProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionProfile&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as SubscriptionProfile;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as SubscriptionProfile;
  return 'SubscriptionProfile(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SubscriptionProfileCopyWith<$Res>  {
  factory $SubscriptionProfileCopyWith(SubscriptionProfile value, $Res Function(SubscriptionProfile) _then) = _$SubscriptionProfileCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$SubscriptionProfileCopyWithImpl<$Res>
    implements $SubscriptionProfileCopyWith<$Res> {
  _$SubscriptionProfileCopyWithImpl(this._self, this._then);

  final SubscriptionProfile _self;
  final $Res Function(SubscriptionProfile) _then;

/// Create a copy of SubscriptionProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(SubscriptionProfile(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionProfile].
extension SubscriptionProfilePatterns on SubscriptionProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionProfile value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionProfile value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionProfile() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionProfile():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionProfile() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _SubscriptionProfile extends SubscriptionProfile {
  const _SubscriptionProfile(this.name): super._();
  

@override final  String name;

/// Create a copy of SubscriptionProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionProfileCopyWith<_SubscriptionProfile> get copyWith => __$SubscriptionProfileCopyWithImpl<_SubscriptionProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionProfile&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'SubscriptionProfile(name: $name)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionProfileCopyWith<$Res> implements $SubscriptionProfileCopyWith<$Res> {
  factory _$SubscriptionProfileCopyWith(_SubscriptionProfile value, $Res Function(_SubscriptionProfile) _then) = __$SubscriptionProfileCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$SubscriptionProfileCopyWithImpl<$Res>
    implements _$SubscriptionProfileCopyWith<$Res> {
  __$SubscriptionProfileCopyWithImpl(this._self, this._then);

  final _SubscriptionProfile _self;
  final $Res Function(_SubscriptionProfile) _then;

/// Create a copy of SubscriptionProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_SubscriptionProfile(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SubscriptionProfileUpdate {

 SubscriptionProfile get profile;



@override
bool operator ==(Object other) {
  final _this = this as SubscriptionProfileUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionProfileUpdate&&(identical(other.profile, _this.profile) || other.profile == _this.profile));
}


@override
int get hashCode {
  final _this = this as SubscriptionProfileUpdate;
  return Object.hash(runtimeType,_this.profile);
}

@override
String toString() {
  final _this = this as SubscriptionProfileUpdate;
  return 'SubscriptionProfileUpdate(profile: ${_this.profile})';
}


}




/// Adds pattern-matching-related methods to [SubscriptionProfileUpdate].
extension SubscriptionProfileUpdatePatterns on SubscriptionProfileUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SubscriptionProfileUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SubscriptionProfileUpdate value)  set,}){
final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SubscriptionProfileUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SubscriptionProfile profile)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate() when set != null:
return set(_that.profile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SubscriptionProfile profile)  set,}) {final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate():
return set(_that.profile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SubscriptionProfile profile)?  set,}) {final _that = this;
switch (_that) {
case _SubscriptionProfileUpdate() when set != null:
return set(_that.profile);case _:
  return null;

}
}

}

/// @nodoc


class _SubscriptionProfileUpdate extends SubscriptionProfileUpdate {
  const _SubscriptionProfileUpdate({required this.profile}): super._();
  

@override final  SubscriptionProfile profile;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionProfileUpdate&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile);
}

@override
String toString() {
    return 'SubscriptionProfileUpdate.set(profile: $profile)';
}


}





/// @nodoc
mixin _$SubscriptionSettings {

 SubscriptionProfile get profile; MediaSubscriptionSettings get media;

  /// Serializes this SubscriptionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionSettings&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.media, _this.media) || other.media == _this.media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionSettings;
  return Object.hash(runtimeType,_this.profile,_this.media);
}

@override
String toString() {
  final _this = this as SubscriptionSettings;
  return 'SubscriptionSettings(profile: ${_this.profile}, media: ${_this.media})';
}


}




/// Adds pattern-matching-related methods to [SubscriptionSettings].
extension SubscriptionSettingsPatterns on SubscriptionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionSettings value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SubscriptionProfile profile,  MediaSubscriptionSettings media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionSettings() when $default != null:
return $default(_that.profile,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SubscriptionProfile profile,  MediaSubscriptionSettings media)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSettings():
return $default(_that.profile,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SubscriptionProfile profile,  MediaSubscriptionSettings media)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSettings() when $default != null:
return $default(_that.profile,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionSettings implements SubscriptionSettings {
  const _SubscriptionSettings({required this.profile, required this.media});
  factory _SubscriptionSettings.fromJson(Map<String, dynamic> json) => _$SubscriptionSettingsFromJson(json);

@override final  SubscriptionProfile profile;
@override final  MediaSubscriptionSettings media;


@override
Map<String, dynamic> toJson() {
  return _$SubscriptionSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionSettings&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.media, media) || other.media == media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profile,media);
}

@override
String toString() {
    return 'SubscriptionSettings(profile: $profile, media: $media)';
}


}




/// @nodoc
mixin _$SubscriptionSettingsUpdate {

 Update<SubscriptionProfile>? get profile; Update<MediaSubscriptionSettingsUpdate>? get media;
/// Create a copy of SubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionSettingsUpdateCopyWith<SubscriptionSettingsUpdate> get copyWith => _$SubscriptionSettingsUpdateCopyWithImpl<SubscriptionSettingsUpdate>(this as SubscriptionSettingsUpdate, _$identity);

  /// Serializes this SubscriptionSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionSettingsUpdate&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.media, _this.media) || other.media == _this.media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionSettingsUpdate;
  return Object.hash(runtimeType,_this.profile,_this.media);
}

@override
String toString() {
  final _this = this as SubscriptionSettingsUpdate;
  return 'SubscriptionSettingsUpdate(profile: ${_this.profile}, media: ${_this.media})';
}


}

/// @nodoc
abstract mixin class $SubscriptionSettingsUpdateCopyWith<$Res>  {
  factory $SubscriptionSettingsUpdateCopyWith(SubscriptionSettingsUpdate value, $Res Function(SubscriptionSettingsUpdate) _then) = _$SubscriptionSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<SubscriptionProfile>? profile, Update<MediaSubscriptionSettingsUpdate>? media
});




}
/// @nodoc
class _$SubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements $SubscriptionSettingsUpdateCopyWith<$Res> {
  _$SubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final SubscriptionSettingsUpdate _self;
  final $Res Function(SubscriptionSettingsUpdate) _then;

/// Create a copy of SubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profile = freezed,Object? media = freezed,}) {
  return _then(SubscriptionSettingsUpdate.set(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Update<SubscriptionProfile>?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Update<MediaSubscriptionSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionSettingsUpdate].
extension SubscriptionSettingsUpdatePatterns on SubscriptionSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SubscriptionSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SubscriptionSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SubscriptionSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<SubscriptionProfile>? profile,  Update<MediaSubscriptionSettingsUpdate>? media)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate() when set != null:
return set(_that.profile,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<SubscriptionProfile>? profile,  Update<MediaSubscriptionSettingsUpdate>? media)  set,}) {final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate():
return set(_that.profile,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<SubscriptionProfile>? profile,  Update<MediaSubscriptionSettingsUpdate>? media)?  set,}) {final _that = this;
switch (_that) {
case _SubscriptionSettingsUpdate() when set != null:
return set(_that.profile,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _SubscriptionSettingsUpdate implements SubscriptionSettingsUpdate {
  const _SubscriptionSettingsUpdate({this.profile, this.media});
  

@override final  Update<SubscriptionProfile>? profile;
@override final  Update<MediaSubscriptionSettingsUpdate>? media;

/// Create a copy of SubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionSettingsUpdateCopyWith<_SubscriptionSettingsUpdate> get copyWith => __$SubscriptionSettingsUpdateCopyWithImpl<_SubscriptionSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionSettingsUpdate&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.media, media) || other.media == media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profile,media);
}

@override
String toString() {
    return 'SubscriptionSettingsUpdate.set(profile: $profile, media: $media)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionSettingsUpdateCopyWith<$Res> implements $SubscriptionSettingsUpdateCopyWith<$Res> {
  factory _$SubscriptionSettingsUpdateCopyWith(_SubscriptionSettingsUpdate value, $Res Function(_SubscriptionSettingsUpdate) _then) = __$SubscriptionSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<SubscriptionProfile>? profile, Update<MediaSubscriptionSettingsUpdate>? media
});




}
/// @nodoc
class __$SubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements _$SubscriptionSettingsUpdateCopyWith<$Res> {
  __$SubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final _SubscriptionSettingsUpdate _self;
  final $Res Function(_SubscriptionSettingsUpdate) _then;

/// Create a copy of SubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profile = freezed,Object? media = freezed,}) {
  return _then(_SubscriptionSettingsUpdate(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Update<SubscriptionProfile>?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Update<MediaSubscriptionSettingsUpdate>?,
  ));
}


}


/// @nodoc
mixin _$MediaSubscriptionSettings {

 VideoSubscriptionSettings get camera; VideoSubscriptionSettings get screenVideo; AudioSubscriptionSettings get microphone; AudioSubscriptionSettings get screenAudio;@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, AudioSubscriptionSettings> get customAudio;@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, VideoSubscriptionSettings> get customVideo;

  /// Serializes this MediaSubscriptionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaSubscriptionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSubscriptionSettings&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.screenVideo, _this.screenVideo) || other.screenVideo == _this.screenVideo)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.screenAudio, _this.screenAudio) || other.screenAudio == _this.screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaSubscriptionSettings;
  return Object.hash(runtimeType,_this.camera,_this.screenVideo,_this.microphone,_this.screenAudio,const DeepCollectionEquality().hash(_this.customAudio),const DeepCollectionEquality().hash(_this.customVideo));
}

@override
String toString() {
  final _this = this as MediaSubscriptionSettings;
  return 'MediaSubscriptionSettings(camera: ${_this.camera}, screenVideo: ${_this.screenVideo}, microphone: ${_this.microphone}, screenAudio: ${_this.screenAudio}, customAudio: ${_this.customAudio}, customVideo: ${_this.customVideo})';
}


}




/// Adds pattern-matching-related methods to [MediaSubscriptionSettings].
extension MediaSubscriptionSettingsPatterns on MediaSubscriptionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaSubscriptionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaSubscriptionSettings value)  $default,){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaSubscriptionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VideoSubscriptionSettings camera,  VideoSubscriptionSettings screenVideo,  AudioSubscriptionSettings microphone,  AudioSubscriptionSettings screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, AudioSubscriptionSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, VideoSubscriptionSettings> customVideo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettings() when $default != null:
return $default(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VideoSubscriptionSettings camera,  VideoSubscriptionSettings screenVideo,  AudioSubscriptionSettings microphone,  AudioSubscriptionSettings screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, AudioSubscriptionSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, VideoSubscriptionSettings> customVideo)  $default,) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettings():
return $default(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VideoSubscriptionSettings camera,  VideoSubscriptionSettings screenVideo,  AudioSubscriptionSettings microphone,  AudioSubscriptionSettings screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, AudioSubscriptionSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, VideoSubscriptionSettings> customVideo)?  $default,) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettings() when $default != null:
return $default(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaSubscriptionSettings implements MediaSubscriptionSettings {
  const _MediaSubscriptionSettings({required this.camera, required this.screenVideo, required this.microphone, required this.screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) required  Map<CustomTrackName, AudioSubscriptionSettings> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) required  Map<CustomTrackName, VideoSubscriptionSettings> customVideo}): _customAudio = customAudio,_customVideo = customVideo;
  factory _MediaSubscriptionSettings.fromJson(Map<String, dynamic> json) => _$MediaSubscriptionSettingsFromJson(json);

@override final  VideoSubscriptionSettings camera;
@override final  VideoSubscriptionSettings screenVideo;
@override final  AudioSubscriptionSettings microphone;
@override final  AudioSubscriptionSettings screenAudio;
 final  Map<CustomTrackName, AudioSubscriptionSettings> _customAudio;
@override@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, AudioSubscriptionSettings> get customAudio {
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customAudio);
}

 final  Map<CustomTrackName, VideoSubscriptionSettings> _customVideo;
@override@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, VideoSubscriptionSettings> get customVideo {
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customVideo);
}



@override
Map<String, dynamic> toJson() {
  return _$MediaSubscriptionSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaSubscriptionSettings&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.screenVideo, screenVideo) || other.screenVideo == screenVideo)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.screenAudio, screenAudio) || other.screenAudio == screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,screenVideo,microphone,screenAudio,const DeepCollectionEquality().hash(_customAudio),const DeepCollectionEquality().hash(_customVideo));
}

@override
String toString() {
    return 'MediaSubscriptionSettings(camera: $camera, screenVideo: $screenVideo, microphone: $microphone, screenAudio: $screenAudio, customAudio: $customAudio, customVideo: $customVideo)';
}


}




/// @nodoc
mixin _$MediaSubscriptionSettingsUpdate {

 Update<VideoSubscriptionSettingsUpdate>? get camera; Update<VideoSubscriptionSettingsUpdate>? get screenVideo; Update<AudioSubscriptionSettingsUpdate>? get microphone; Update<AudioSubscriptionSettingsUpdate>? get screenAudio;@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? get customAudio;@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? get customVideo;
/// Create a copy of MediaSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaSubscriptionSettingsUpdateCopyWith<MediaSubscriptionSettingsUpdate> get copyWith => _$MediaSubscriptionSettingsUpdateCopyWithImpl<MediaSubscriptionSettingsUpdate>(this as MediaSubscriptionSettingsUpdate, _$identity);

  /// Serializes this MediaSubscriptionSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaSubscriptionSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSubscriptionSettingsUpdate&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.screenVideo, _this.screenVideo) || other.screenVideo == _this.screenVideo)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.screenAudio, _this.screenAudio) || other.screenAudio == _this.screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaSubscriptionSettingsUpdate;
  return Object.hash(runtimeType,_this.camera,_this.screenVideo,_this.microphone,_this.screenAudio,const DeepCollectionEquality().hash(_this.customAudio),const DeepCollectionEquality().hash(_this.customVideo));
}

@override
String toString() {
  final _this = this as MediaSubscriptionSettingsUpdate;
  return 'MediaSubscriptionSettingsUpdate(camera: ${_this.camera}, screenVideo: ${_this.screenVideo}, microphone: ${_this.microphone}, screenAudio: ${_this.screenAudio}, customAudio: ${_this.customAudio}, customVideo: ${_this.customVideo})';
}


}

/// @nodoc
abstract mixin class $MediaSubscriptionSettingsUpdateCopyWith<$Res>  {
  factory $MediaSubscriptionSettingsUpdateCopyWith(MediaSubscriptionSettingsUpdate value, $Res Function(MediaSubscriptionSettingsUpdate) _then) = _$MediaSubscriptionSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<VideoSubscriptionSettingsUpdate>? camera, Update<VideoSubscriptionSettingsUpdate>? screenVideo, Update<AudioSubscriptionSettingsUpdate>? microphone, Update<AudioSubscriptionSettingsUpdate>? screenAudio,@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio,@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo
});




}
/// @nodoc
class _$MediaSubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements $MediaSubscriptionSettingsUpdateCopyWith<$Res> {
  _$MediaSubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final MediaSubscriptionSettingsUpdate _self;
  final $Res Function(MediaSubscriptionSettingsUpdate) _then;

/// Create a copy of MediaSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = freezed,Object? screenVideo = freezed,Object? microphone = freezed,Object? screenAudio = freezed,Object? customAudio = freezed,Object? customVideo = freezed,}) {
  return _then(MediaSubscriptionSettingsUpdate.set(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<VideoSubscriptionSettingsUpdate>?,screenVideo: freezed == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as Update<VideoSubscriptionSettingsUpdate>?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<AudioSubscriptionSettingsUpdate>?,screenAudio: freezed == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as Update<AudioSubscriptionSettingsUpdate>?,customAudio: freezed == customAudio ? _self.customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, AudioSubscriptionSettingsUpdate>?,customVideo: freezed == customVideo ? _self.customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, VideoSubscriptionSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaSubscriptionSettingsUpdate].
extension MediaSubscriptionSettingsUpdatePatterns on MediaSubscriptionSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MediaSubscriptionSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MediaSubscriptionSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MediaSubscriptionSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<VideoSubscriptionSettingsUpdate>? camera,  Update<VideoSubscriptionSettingsUpdate>? screenVideo,  Update<AudioSubscriptionSettingsUpdate>? microphone,  Update<AudioSubscriptionSettingsUpdate>? screenAudio, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate() when set != null:
return set(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<VideoSubscriptionSettingsUpdate>? camera,  Update<VideoSubscriptionSettingsUpdate>? screenVideo,  Update<AudioSubscriptionSettingsUpdate>? microphone,  Update<AudioSubscriptionSettingsUpdate>? screenAudio, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo)  set,}) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate():
return set(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<VideoSubscriptionSettingsUpdate>? camera,  Update<VideoSubscriptionSettingsUpdate>? screenVideo,  Update<AudioSubscriptionSettingsUpdate>? microphone,  Update<AudioSubscriptionSettingsUpdate>? screenAudio, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo)?  set,}) {final _that = this;
switch (_that) {
case _MediaSubscriptionSettingsUpdate() when set != null:
return set(_that.camera,_that.screenVideo,_that.microphone,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _MediaSubscriptionSettingsUpdate implements MediaSubscriptionSettingsUpdate {
  const _MediaSubscriptionSettingsUpdate({this.camera, this.screenVideo, this.microphone, this.screenAudio, @JsonKey(toJson: _customAudioMapToJsonUpdate)  Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio, @JsonKey(toJson: _customVideoMapToJsonUpdate)  Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo}): _customAudio = customAudio,_customVideo = customVideo;
  

@override final  Update<VideoSubscriptionSettingsUpdate>? camera;
@override final  Update<VideoSubscriptionSettingsUpdate>? screenVideo;
@override final  Update<AudioSubscriptionSettingsUpdate>? microphone;
@override final  Update<AudioSubscriptionSettingsUpdate>? screenAudio;
 final  Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? _customAudio;
@override@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? get customAudio {
  final value = _customAudio;
  if (value == null) return null;
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? _customVideo;
@override@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? get customVideo {
  final value = _customVideo;
  if (value == null) return null;
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of MediaSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaSubscriptionSettingsUpdateCopyWith<_MediaSubscriptionSettingsUpdate> get copyWith => __$MediaSubscriptionSettingsUpdateCopyWithImpl<_MediaSubscriptionSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaSubscriptionSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaSubscriptionSettingsUpdate&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.screenVideo, screenVideo) || other.screenVideo == screenVideo)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.screenAudio, screenAudio) || other.screenAudio == screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,screenVideo,microphone,screenAudio,const DeepCollectionEquality().hash(_customAudio),const DeepCollectionEquality().hash(_customVideo));
}

@override
String toString() {
    return 'MediaSubscriptionSettingsUpdate.set(camera: $camera, screenVideo: $screenVideo, microphone: $microphone, screenAudio: $screenAudio, customAudio: $customAudio, customVideo: $customVideo)';
}


}

/// @nodoc
abstract mixin class _$MediaSubscriptionSettingsUpdateCopyWith<$Res> implements $MediaSubscriptionSettingsUpdateCopyWith<$Res> {
  factory _$MediaSubscriptionSettingsUpdateCopyWith(_MediaSubscriptionSettingsUpdate value, $Res Function(_MediaSubscriptionSettingsUpdate) _then) = __$MediaSubscriptionSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<VideoSubscriptionSettingsUpdate>? camera, Update<VideoSubscriptionSettingsUpdate>? screenVideo, Update<AudioSubscriptionSettingsUpdate>? microphone, Update<AudioSubscriptionSettingsUpdate>? screenAudio,@JsonKey(toJson: _customAudioMapToJsonUpdate) Map<CustomTrackName, AudioSubscriptionSettingsUpdate>? customAudio,@JsonKey(toJson: _customVideoMapToJsonUpdate) Map<CustomTrackName, VideoSubscriptionSettingsUpdate>? customVideo
});




}
/// @nodoc
class __$MediaSubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements _$MediaSubscriptionSettingsUpdateCopyWith<$Res> {
  __$MediaSubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final _MediaSubscriptionSettingsUpdate _self;
  final $Res Function(_MediaSubscriptionSettingsUpdate) _then;

/// Create a copy of MediaSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = freezed,Object? screenVideo = freezed,Object? microphone = freezed,Object? screenAudio = freezed,Object? customAudio = freezed,Object? customVideo = freezed,}) {
  return _then(_MediaSubscriptionSettingsUpdate(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as Update<VideoSubscriptionSettingsUpdate>?,screenVideo: freezed == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as Update<VideoSubscriptionSettingsUpdate>?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as Update<AudioSubscriptionSettingsUpdate>?,screenAudio: freezed == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as Update<AudioSubscriptionSettingsUpdate>?,customAudio: freezed == customAudio ? _self._customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, AudioSubscriptionSettingsUpdate>?,customVideo: freezed == customVideo ? _self._customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, VideoSubscriptionSettingsUpdate>?,
  ));
}


}

AudioSubscriptionSettings _$AudioSubscriptionSettingsFromJson(
  Map<String, dynamic> json
) {
    return _AudioSubscriptionSettingsValue.fromJson(
      json
    );
}

/// @nodoc
mixin _$AudioSubscriptionSettings {

 SubscriptionState get subscriptionState;

  /// Serializes this AudioSubscriptionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSubscriptionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSubscriptionSettings&&(identical(other.subscriptionState, _this.subscriptionState) || other.subscriptionState == _this.subscriptionState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSubscriptionSettings;
  return Object.hash(runtimeType,_this.subscriptionState);
}

@override
String toString() {
  final _this = this as AudioSubscriptionSettings;
  return 'AudioSubscriptionSettings(subscriptionState: ${_this.subscriptionState})';
}


}




/// Adds pattern-matching-related methods to [AudioSubscriptionSettings].
extension AudioSubscriptionSettingsPatterns on AudioSubscriptionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSubscriptionSettingsValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSubscriptionSettingsValue value)  $default,){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSubscriptionSettingsValue value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SubscriptionState subscriptionState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue() when $default != null:
return $default(_that.subscriptionState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SubscriptionState subscriptionState)  $default,) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue():
return $default(_that.subscriptionState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SubscriptionState subscriptionState)?  $default,) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsValue() when $default != null:
return $default(_that.subscriptionState);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSubscriptionSettingsValue implements AudioSubscriptionSettings {
  const _AudioSubscriptionSettingsValue({required this.subscriptionState});
  factory _AudioSubscriptionSettingsValue.fromJson(Map<String, dynamic> json) => _$AudioSubscriptionSettingsValueFromJson(json);

@override final  SubscriptionState subscriptionState;


@override
Map<String, dynamic> toJson() {
  return _$AudioSubscriptionSettingsValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSubscriptionSettingsValue&&(identical(other.subscriptionState, subscriptionState) || other.subscriptionState == subscriptionState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subscriptionState);
}

@override
String toString() {
    return 'AudioSubscriptionSettings(subscriptionState: $subscriptionState)';
}


}




/// @nodoc
mixin _$AudioSubscriptionSettingsUpdate {

 SubscriptionStateUpdate? get subscriptionState;
/// Create a copy of AudioSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSubscriptionSettingsUpdateCopyWith<AudioSubscriptionSettingsUpdate> get copyWith => _$AudioSubscriptionSettingsUpdateCopyWithImpl<AudioSubscriptionSettingsUpdate>(this as AudioSubscriptionSettingsUpdate, _$identity);

  /// Serializes this AudioSubscriptionSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSubscriptionSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSubscriptionSettingsUpdate&&(identical(other.subscriptionState, _this.subscriptionState) || other.subscriptionState == _this.subscriptionState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSubscriptionSettingsUpdate;
  return Object.hash(runtimeType,_this.subscriptionState);
}

@override
String toString() {
  final _this = this as AudioSubscriptionSettingsUpdate;
  return 'AudioSubscriptionSettingsUpdate(subscriptionState: ${_this.subscriptionState})';
}


}

/// @nodoc
abstract mixin class $AudioSubscriptionSettingsUpdateCopyWith<$Res>  {
  factory $AudioSubscriptionSettingsUpdateCopyWith(AudioSubscriptionSettingsUpdate value, $Res Function(AudioSubscriptionSettingsUpdate) _then) = _$AudioSubscriptionSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 SubscriptionStateUpdate? subscriptionState
});




}
/// @nodoc
class _$AudioSubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements $AudioSubscriptionSettingsUpdateCopyWith<$Res> {
  _$AudioSubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final AudioSubscriptionSettingsUpdate _self;
  final $Res Function(AudioSubscriptionSettingsUpdate) _then;

/// Create a copy of AudioSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subscriptionState = freezed,}) {
  return _then(AudioSubscriptionSettingsUpdate.set(
subscriptionState: freezed == subscriptionState ? _self.subscriptionState : subscriptionState // ignore: cast_nullable_to_non_nullable
as SubscriptionStateUpdate?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSubscriptionSettingsUpdate].
extension AudioSubscriptionSettingsUpdatePatterns on AudioSubscriptionSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AudioSubscriptionSettingsUpdateValue value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AudioSubscriptionSettingsUpdateValue value)  set,}){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AudioSubscriptionSettingsUpdateValue value)?  set,}){
final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SubscriptionStateUpdate? subscriptionState)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue() when set != null:
return set(_that.subscriptionState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SubscriptionStateUpdate? subscriptionState)  set,}) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue():
return set(_that.subscriptionState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SubscriptionStateUpdate? subscriptionState)?  set,}) {final _that = this;
switch (_that) {
case _AudioSubscriptionSettingsUpdateValue() when set != null:
return set(_that.subscriptionState);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _AudioSubscriptionSettingsUpdateValue implements AudioSubscriptionSettingsUpdate {
  const _AudioSubscriptionSettingsUpdateValue({this.subscriptionState});
  

@override final  SubscriptionStateUpdate? subscriptionState;

/// Create a copy of AudioSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSubscriptionSettingsUpdateValueCopyWith<_AudioSubscriptionSettingsUpdateValue> get copyWith => __$AudioSubscriptionSettingsUpdateValueCopyWithImpl<_AudioSubscriptionSettingsUpdateValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSubscriptionSettingsUpdateValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSubscriptionSettingsUpdateValue&&(identical(other.subscriptionState, subscriptionState) || other.subscriptionState == subscriptionState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subscriptionState);
}

@override
String toString() {
    return 'AudioSubscriptionSettingsUpdate.set(subscriptionState: $subscriptionState)';
}


}

/// @nodoc
abstract mixin class _$AudioSubscriptionSettingsUpdateValueCopyWith<$Res> implements $AudioSubscriptionSettingsUpdateCopyWith<$Res> {
  factory _$AudioSubscriptionSettingsUpdateValueCopyWith(_AudioSubscriptionSettingsUpdateValue value, $Res Function(_AudioSubscriptionSettingsUpdateValue) _then) = __$AudioSubscriptionSettingsUpdateValueCopyWithImpl;
@override @useResult
$Res call({
 SubscriptionStateUpdate? subscriptionState
});




}
/// @nodoc
class __$AudioSubscriptionSettingsUpdateValueCopyWithImpl<$Res>
    implements _$AudioSubscriptionSettingsUpdateValueCopyWith<$Res> {
  __$AudioSubscriptionSettingsUpdateValueCopyWithImpl(this._self, this._then);

  final _AudioSubscriptionSettingsUpdateValue _self;
  final $Res Function(_AudioSubscriptionSettingsUpdateValue) _then;

/// Create a copy of AudioSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subscriptionState = freezed,}) {
  return _then(_AudioSubscriptionSettingsUpdateValue(
subscriptionState: freezed == subscriptionState ? _self.subscriptionState : subscriptionState // ignore: cast_nullable_to_non_nullable
as SubscriptionStateUpdate?,
  ));
}


}

VideoSubscriptionSettings _$VideoSubscriptionSettingsFromJson(
  Map<String, dynamic> json
) {
    return _VideoSubscriptionSettingsValue.fromJson(
      json
    );
}

/// @nodoc
mixin _$VideoSubscriptionSettings {

 SubscriptionState get subscriptionState; VideoReceiveSettings get receiveSettings;

  /// Serializes this VideoSubscriptionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSubscriptionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSubscriptionSettings&&(identical(other.subscriptionState, _this.subscriptionState) || other.subscriptionState == _this.subscriptionState)&&(identical(other.receiveSettings, _this.receiveSettings) || other.receiveSettings == _this.receiveSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSubscriptionSettings;
  return Object.hash(runtimeType,_this.subscriptionState,_this.receiveSettings);
}

@override
String toString() {
  final _this = this as VideoSubscriptionSettings;
  return 'VideoSubscriptionSettings(subscriptionState: ${_this.subscriptionState}, receiveSettings: ${_this.receiveSettings})';
}


}




/// Adds pattern-matching-related methods to [VideoSubscriptionSettings].
extension VideoSubscriptionSettingsPatterns on VideoSubscriptionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoSubscriptionSettingsValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoSubscriptionSettingsValue value)  $default,){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoSubscriptionSettingsValue value)?  $default,){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SubscriptionState subscriptionState,  VideoReceiveSettings receiveSettings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue() when $default != null:
return $default(_that.subscriptionState,_that.receiveSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SubscriptionState subscriptionState,  VideoReceiveSettings receiveSettings)  $default,) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue():
return $default(_that.subscriptionState,_that.receiveSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SubscriptionState subscriptionState,  VideoReceiveSettings receiveSettings)?  $default,) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsValue() when $default != null:
return $default(_that.subscriptionState,_that.receiveSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoSubscriptionSettingsValue implements VideoSubscriptionSettings {
  const _VideoSubscriptionSettingsValue({required this.subscriptionState, required this.receiveSettings});
  factory _VideoSubscriptionSettingsValue.fromJson(Map<String, dynamic> json) => _$VideoSubscriptionSettingsValueFromJson(json);

@override final  SubscriptionState subscriptionState;
@override final  VideoReceiveSettings receiveSettings;


@override
Map<String, dynamic> toJson() {
  return _$VideoSubscriptionSettingsValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSubscriptionSettingsValue&&(identical(other.subscriptionState, subscriptionState) || other.subscriptionState == subscriptionState)&&(identical(other.receiveSettings, receiveSettings) || other.receiveSettings == receiveSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subscriptionState,receiveSettings);
}

@override
String toString() {
    return 'VideoSubscriptionSettings(subscriptionState: $subscriptionState, receiveSettings: $receiveSettings)';
}


}




/// @nodoc
mixin _$VideoSubscriptionSettingsUpdate {

 SubscriptionStateUpdate? get subscriptionState; Update<VideoReceiveSettingsUpdate>? get receiveSettings;
/// Create a copy of VideoSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoSubscriptionSettingsUpdateCopyWith<VideoSubscriptionSettingsUpdate> get copyWith => _$VideoSubscriptionSettingsUpdateCopyWithImpl<VideoSubscriptionSettingsUpdate>(this as VideoSubscriptionSettingsUpdate, _$identity);

  /// Serializes this VideoSubscriptionSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSubscriptionSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSubscriptionSettingsUpdate&&(identical(other.subscriptionState, _this.subscriptionState) || other.subscriptionState == _this.subscriptionState)&&(identical(other.receiveSettings, _this.receiveSettings) || other.receiveSettings == _this.receiveSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSubscriptionSettingsUpdate;
  return Object.hash(runtimeType,_this.subscriptionState,_this.receiveSettings);
}

@override
String toString() {
  final _this = this as VideoSubscriptionSettingsUpdate;
  return 'VideoSubscriptionSettingsUpdate(subscriptionState: ${_this.subscriptionState}, receiveSettings: ${_this.receiveSettings})';
}


}

/// @nodoc
abstract mixin class $VideoSubscriptionSettingsUpdateCopyWith<$Res>  {
  factory $VideoSubscriptionSettingsUpdateCopyWith(VideoSubscriptionSettingsUpdate value, $Res Function(VideoSubscriptionSettingsUpdate) _then) = _$VideoSubscriptionSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 SubscriptionStateUpdate? subscriptionState, Update<VideoReceiveSettingsUpdate>? receiveSettings
});




}
/// @nodoc
class _$VideoSubscriptionSettingsUpdateCopyWithImpl<$Res>
    implements $VideoSubscriptionSettingsUpdateCopyWith<$Res> {
  _$VideoSubscriptionSettingsUpdateCopyWithImpl(this._self, this._then);

  final VideoSubscriptionSettingsUpdate _self;
  final $Res Function(VideoSubscriptionSettingsUpdate) _then;

/// Create a copy of VideoSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subscriptionState = freezed,Object? receiveSettings = freezed,}) {
  return _then(VideoSubscriptionSettingsUpdate.set(
subscriptionState: freezed == subscriptionState ? _self.subscriptionState : subscriptionState // ignore: cast_nullable_to_non_nullable
as SubscriptionStateUpdate?,receiveSettings: freezed == receiveSettings ? _self.receiveSettings : receiveSettings // ignore: cast_nullable_to_non_nullable
as Update<VideoReceiveSettingsUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoSubscriptionSettingsUpdate].
extension VideoSubscriptionSettingsUpdatePatterns on VideoSubscriptionSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoSubscriptionSettingsUpdateValue value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoSubscriptionSettingsUpdateValue value)  set,}){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoSubscriptionSettingsUpdateValue value)?  set,}){
final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SubscriptionStateUpdate? subscriptionState,  Update<VideoReceiveSettingsUpdate>? receiveSettings)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue() when set != null:
return set(_that.subscriptionState,_that.receiveSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SubscriptionStateUpdate? subscriptionState,  Update<VideoReceiveSettingsUpdate>? receiveSettings)  set,}) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue():
return set(_that.subscriptionState,_that.receiveSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SubscriptionStateUpdate? subscriptionState,  Update<VideoReceiveSettingsUpdate>? receiveSettings)?  set,}) {final _that = this;
switch (_that) {
case _VideoSubscriptionSettingsUpdateValue() when set != null:
return set(_that.subscriptionState,_that.receiveSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoSubscriptionSettingsUpdateValue implements VideoSubscriptionSettingsUpdate {
  const _VideoSubscriptionSettingsUpdateValue({this.subscriptionState, this.receiveSettings});
  

@override final  SubscriptionStateUpdate? subscriptionState;
@override final  Update<VideoReceiveSettingsUpdate>? receiveSettings;

/// Create a copy of VideoSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoSubscriptionSettingsUpdateValueCopyWith<_VideoSubscriptionSettingsUpdateValue> get copyWith => __$VideoSubscriptionSettingsUpdateValueCopyWithImpl<_VideoSubscriptionSettingsUpdateValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoSubscriptionSettingsUpdateValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSubscriptionSettingsUpdateValue&&(identical(other.subscriptionState, subscriptionState) || other.subscriptionState == subscriptionState)&&(identical(other.receiveSettings, receiveSettings) || other.receiveSettings == receiveSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subscriptionState,receiveSettings);
}

@override
String toString() {
    return 'VideoSubscriptionSettingsUpdate.set(subscriptionState: $subscriptionState, receiveSettings: $receiveSettings)';
}


}

/// @nodoc
abstract mixin class _$VideoSubscriptionSettingsUpdateValueCopyWith<$Res> implements $VideoSubscriptionSettingsUpdateCopyWith<$Res> {
  factory _$VideoSubscriptionSettingsUpdateValueCopyWith(_VideoSubscriptionSettingsUpdateValue value, $Res Function(_VideoSubscriptionSettingsUpdateValue) _then) = __$VideoSubscriptionSettingsUpdateValueCopyWithImpl;
@override @useResult
$Res call({
 SubscriptionStateUpdate? subscriptionState, Update<VideoReceiveSettingsUpdate>? receiveSettings
});




}
/// @nodoc
class __$VideoSubscriptionSettingsUpdateValueCopyWithImpl<$Res>
    implements _$VideoSubscriptionSettingsUpdateValueCopyWith<$Res> {
  __$VideoSubscriptionSettingsUpdateValueCopyWithImpl(this._self, this._then);

  final _VideoSubscriptionSettingsUpdateValue _self;
  final $Res Function(_VideoSubscriptionSettingsUpdateValue) _then;

/// Create a copy of VideoSubscriptionSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subscriptionState = freezed,Object? receiveSettings = freezed,}) {
  return _then(_VideoSubscriptionSettingsUpdateValue(
subscriptionState: freezed == subscriptionState ? _self.subscriptionState : subscriptionState // ignore: cast_nullable_to_non_nullable
as SubscriptionStateUpdate?,receiveSettings: freezed == receiveSettings ? _self.receiveSettings : receiveSettings // ignore: cast_nullable_to_non_nullable
as Update<VideoReceiveSettingsUpdate>?,
  ));
}


}

VideoReceiveSettings _$VideoReceiveSettingsFromJson(
  Map<String, dynamic> json
) {
    return _VideoReceiveSettingsValue.fromJson(
      json
    );
}

/// @nodoc
mixin _$VideoReceiveSettings {

 VideoReceiveSettingsMaxQuality get maxQuality;

  /// Serializes this VideoReceiveSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoReceiveSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoReceiveSettings&&(identical(other.maxQuality, _this.maxQuality) || other.maxQuality == _this.maxQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoReceiveSettings;
  return Object.hash(runtimeType,_this.maxQuality);
}

@override
String toString() {
  final _this = this as VideoReceiveSettings;
  return 'VideoReceiveSettings(maxQuality: ${_this.maxQuality})';
}


}




/// Adds pattern-matching-related methods to [VideoReceiveSettings].
extension VideoReceiveSettingsPatterns on VideoReceiveSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoReceiveSettingsValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoReceiveSettingsValue value)  $default,){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoReceiveSettingsValue value)?  $default,){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VideoReceiveSettingsMaxQuality maxQuality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue() when $default != null:
return $default(_that.maxQuality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VideoReceiveSettingsMaxQuality maxQuality)  $default,) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue():
return $default(_that.maxQuality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VideoReceiveSettingsMaxQuality maxQuality)?  $default,) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsValue() when $default != null:
return $default(_that.maxQuality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoReceiveSettingsValue implements VideoReceiveSettings {
  const _VideoReceiveSettingsValue({required this.maxQuality});
  factory _VideoReceiveSettingsValue.fromJson(Map<String, dynamic> json) => _$VideoReceiveSettingsValueFromJson(json);

@override final  VideoReceiveSettingsMaxQuality maxQuality;


@override
Map<String, dynamic> toJson() {
  return _$VideoReceiveSettingsValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoReceiveSettingsValue&&(identical(other.maxQuality, maxQuality) || other.maxQuality == maxQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxQuality);
}

@override
String toString() {
    return 'VideoReceiveSettings(maxQuality: $maxQuality)';
}


}




/// @nodoc
mixin _$VideoReceiveSettingsUpdate {

/// Updates video receiving subscription settings for a remote participant or profile with specific values.
 VideoReceiveSettingsMaxQualityUpdate? get maxQuality;
/// Create a copy of VideoReceiveSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoReceiveSettingsUpdateCopyWith<VideoReceiveSettingsUpdate> get copyWith => _$VideoReceiveSettingsUpdateCopyWithImpl<VideoReceiveSettingsUpdate>(this as VideoReceiveSettingsUpdate, _$identity);

  /// Serializes this VideoReceiveSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoReceiveSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoReceiveSettingsUpdate&&(identical(other.maxQuality, _this.maxQuality) || other.maxQuality == _this.maxQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoReceiveSettingsUpdate;
  return Object.hash(runtimeType,_this.maxQuality);
}

@override
String toString() {
  final _this = this as VideoReceiveSettingsUpdate;
  return 'VideoReceiveSettingsUpdate(maxQuality: ${_this.maxQuality})';
}


}

/// @nodoc
abstract mixin class $VideoReceiveSettingsUpdateCopyWith<$Res>  {
  factory $VideoReceiveSettingsUpdateCopyWith(VideoReceiveSettingsUpdate value, $Res Function(VideoReceiveSettingsUpdate) _then) = _$VideoReceiveSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 VideoReceiveSettingsMaxQualityUpdate? maxQuality
});




}
/// @nodoc
class _$VideoReceiveSettingsUpdateCopyWithImpl<$Res>
    implements $VideoReceiveSettingsUpdateCopyWith<$Res> {
  _$VideoReceiveSettingsUpdateCopyWithImpl(this._self, this._then);

  final VideoReceiveSettingsUpdate _self;
  final $Res Function(VideoReceiveSettingsUpdate) _then;

/// Create a copy of VideoReceiveSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxQuality = freezed,}) {
  return _then(VideoReceiveSettingsUpdate.set(
maxQuality: freezed == maxQuality ? _self.maxQuality : maxQuality // ignore: cast_nullable_to_non_nullable
as VideoReceiveSettingsMaxQualityUpdate?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoReceiveSettingsUpdate].
extension VideoReceiveSettingsUpdatePatterns on VideoReceiveSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _VideoReceiveSettingsUpdateValue value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _VideoReceiveSettingsUpdateValue value)  set,}){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _VideoReceiveSettingsUpdateValue value)?  set,}){
final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VideoReceiveSettingsMaxQualityUpdate? maxQuality)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue() when set != null:
return set(_that.maxQuality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VideoReceiveSettingsMaxQualityUpdate? maxQuality)  set,}) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue():
return set(_that.maxQuality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VideoReceiveSettingsMaxQualityUpdate? maxQuality)?  set,}) {final _that = this;
switch (_that) {
case _VideoReceiveSettingsUpdateValue() when set != null:
return set(_that.maxQuality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _VideoReceiveSettingsUpdateValue implements VideoReceiveSettingsUpdate {
  const _VideoReceiveSettingsUpdateValue({this.maxQuality});
  

/// Updates video receiving subscription settings for a remote participant or profile with specific values.
@override final  VideoReceiveSettingsMaxQualityUpdate? maxQuality;

/// Create a copy of VideoReceiveSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoReceiveSettingsUpdateValueCopyWith<_VideoReceiveSettingsUpdateValue> get copyWith => __$VideoReceiveSettingsUpdateValueCopyWithImpl<_VideoReceiveSettingsUpdateValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoReceiveSettingsUpdateValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoReceiveSettingsUpdateValue&&(identical(other.maxQuality, maxQuality) || other.maxQuality == maxQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxQuality);
}

@override
String toString() {
    return 'VideoReceiveSettingsUpdate.set(maxQuality: $maxQuality)';
}


}

/// @nodoc
abstract mixin class _$VideoReceiveSettingsUpdateValueCopyWith<$Res> implements $VideoReceiveSettingsUpdateCopyWith<$Res> {
  factory _$VideoReceiveSettingsUpdateValueCopyWith(_VideoReceiveSettingsUpdateValue value, $Res Function(_VideoReceiveSettingsUpdateValue) _then) = __$VideoReceiveSettingsUpdateValueCopyWithImpl;
@override @useResult
$Res call({
 VideoReceiveSettingsMaxQualityUpdate? maxQuality
});




}
/// @nodoc
class __$VideoReceiveSettingsUpdateValueCopyWithImpl<$Res>
    implements _$VideoReceiveSettingsUpdateValueCopyWith<$Res> {
  __$VideoReceiveSettingsUpdateValueCopyWithImpl(this._self, this._then);

  final _VideoReceiveSettingsUpdateValue _self;
  final $Res Function(_VideoReceiveSettingsUpdateValue) _then;

/// Create a copy of VideoReceiveSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxQuality = freezed,}) {
  return _then(_VideoReceiveSettingsUpdateValue(
maxQuality: freezed == maxQuality ? _self.maxQuality : maxQuality // ignore: cast_nullable_to_non_nullable
as VideoReceiveSettingsMaxQualityUpdate?,
  ));
}


}

// dart format on
