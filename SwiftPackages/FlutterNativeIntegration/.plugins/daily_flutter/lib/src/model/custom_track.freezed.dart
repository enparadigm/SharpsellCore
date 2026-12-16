// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_track.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomTrackName {

 String get name;
/// Create a copy of CustomTrackName
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomTrackNameCopyWith<CustomTrackName> get copyWith => _$CustomTrackNameCopyWithImpl<CustomTrackName>(this as CustomTrackName, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomTrackName;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomTrackName&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as CustomTrackName;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as CustomTrackName;
  return 'CustomTrackName(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CustomTrackNameCopyWith<$Res>  {
  factory $CustomTrackNameCopyWith(CustomTrackName value, $Res Function(CustomTrackName) _then) = _$CustomTrackNameCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$CustomTrackNameCopyWithImpl<$Res>
    implements $CustomTrackNameCopyWith<$Res> {
  _$CustomTrackNameCopyWithImpl(this._self, this._then);

  final CustomTrackName _self;
  final $Res Function(CustomTrackName) _then;

/// Create a copy of CustomTrackName
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(CustomTrackName(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomTrackName].
extension CustomTrackNamePatterns on CustomTrackName {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomTrackName value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomTrackName() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomTrackName value)  $default,){
final _that = this;
switch (_that) {
case _CustomTrackName():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomTrackName value)?  $default,){
final _that = this;
switch (_that) {
case _CustomTrackName() when $default != null:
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
case _CustomTrackName() when $default != null:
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
case _CustomTrackName():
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
case _CustomTrackName() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _CustomTrackName extends CustomTrackName {
  const _CustomTrackName(this.name): super._();
  

@override final  String name;

/// Create a copy of CustomTrackName
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomTrackNameCopyWith<_CustomTrackName> get copyWith => __$CustomTrackNameCopyWithImpl<_CustomTrackName>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomTrackName&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'CustomTrackName(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CustomTrackNameCopyWith<$Res> implements $CustomTrackNameCopyWith<$Res> {
  factory _$CustomTrackNameCopyWith(_CustomTrackName value, $Res Function(_CustomTrackName) _then) = __$CustomTrackNameCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$CustomTrackNameCopyWithImpl<$Res>
    implements _$CustomTrackNameCopyWith<$Res> {
  __$CustomTrackNameCopyWithImpl(this._self, this._then);

  final _CustomTrackName _self;
  final $Res Function(_CustomTrackName) _then;

/// Create a copy of CustomTrackName
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_CustomTrackName(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
