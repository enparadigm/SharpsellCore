// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'participants.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParticipantCounts {

 int get present; int get hidden;

  /// Serializes this ParticipantCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantCounts&&(identical(other.present, _this.present) || other.present == _this.present)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantCounts;
  return Object.hash(runtimeType,_this.present,_this.hidden);
}

@override
String toString() {
  final _this = this as ParticipantCounts;
  return 'ParticipantCounts(present: ${_this.present}, hidden: ${_this.hidden})';
}


}




/// Adds pattern-matching-related methods to [ParticipantCounts].
extension ParticipantCountsPatterns on ParticipantCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantCounts value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantCounts value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int present,  int hidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantCounts() when $default != null:
return $default(_that.present,_that.hidden);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int present,  int hidden)  $default,) {final _that = this;
switch (_that) {
case _ParticipantCounts():
return $default(_that.present,_that.hidden);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int present,  int hidden)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantCounts() when $default != null:
return $default(_that.present,_that.hidden);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantCounts implements ParticipantCounts {
  const _ParticipantCounts({required this.present, required this.hidden});
  factory _ParticipantCounts.fromJson(Map<String, dynamic> json) => _$ParticipantCountsFromJson(json);

@override final  int present;
@override final  int hidden;


@override
Map<String, dynamic> toJson() {
  return _$ParticipantCountsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantCounts&&(identical(other.present, present) || other.present == present)&&(identical(other.hidden, hidden) || other.hidden == hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,present,hidden);
}

@override
String toString() {
    return 'ParticipantCounts(present: $present, hidden: $hidden)';
}


}




/// @nodoc
mixin _$Participants {

/// The local participant.
 Participant get local;/// The set of remote participants (excluding the local participant).
@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> get remote;/// The set of all participants (including the local participant).
@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> get all;
/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantsCopyWith<Participants> get copyWith => _$ParticipantsCopyWithImpl<Participants>(this as Participants, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Participants;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Participants&&(identical(other.local, _this.local) || other.local == _this.local)&&const DeepCollectionEquality().equals(other.remote, _this.remote)&&const DeepCollectionEquality().equals(other.all, _this.all));
}


@override
int get hashCode {
  final _this = this as Participants;
  return Object.hash(runtimeType,_this.local,const DeepCollectionEquality().hash(_this.remote),const DeepCollectionEquality().hash(_this.all));
}

@override
String toString() {
  final _this = this as Participants;
  return 'Participants(local: ${_this.local}, remote: ${_this.remote}, all: ${_this.all})';
}


}

/// @nodoc
abstract mixin class $ParticipantsCopyWith<$Res>  {
  factory $ParticipantsCopyWith(Participants value, $Res Function(Participants) _then) = _$ParticipantsCopyWithImpl;
@useResult
$Res call({
 Participant local,@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> remote,@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> all
});


$ParticipantCopyWith<$Res> get local;

}
/// @nodoc
class _$ParticipantsCopyWithImpl<$Res>
    implements $ParticipantsCopyWith<$Res> {
  _$ParticipantsCopyWithImpl(this._self, this._then);

  final Participants _self;
  final $Res Function(Participants) _then;

/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? local = null,Object? remote = null,Object? all = null,}) {
  return _then(Participants(
local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as Participant,remote: null == remote ? _self.remote : remote // ignore: cast_nullable_to_non_nullable
as Map<ParticipantId, Participant>,all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as Map<ParticipantId, Participant>,
  ));
}
/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantCopyWith<$Res> get local {
  
  return $ParticipantCopyWith<$Res>(_self.local, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// Adds pattern-matching-related methods to [Participants].
extension ParticipantsPatterns on Participants {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Participants value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Participants() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Participants value)  $default,){
final _that = this;
switch (_that) {
case _Participants():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Participants value)?  $default,){
final _that = this;
switch (_that) {
case _Participants() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Participant local, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> remote, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> all)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Participants() when $default != null:
return $default(_that.local,_that.remote,_that.all);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Participant local, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> remote, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> all)  $default,) {final _that = this;
switch (_that) {
case _Participants():
return $default(_that.local,_that.remote,_that.all);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Participant local, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> remote, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> all)?  $default,) {final _that = this;
switch (_that) {
case _Participants() when $default != null:
return $default(_that.local,_that.remote,_that.all);case _:
  return null;

}
}

}

/// @nodoc


class _Participants extends Participants {
  const _Participants({required this.local, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> remote = const {}, @JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson)  Map<ParticipantId, Participant> all = const {}}): _remote = remote,_all = all,super._();
  

/// The local participant.
@override final  Participant local;
/// The set of remote participants (excluding the local participant).
 final  Map<ParticipantId, Participant> _remote;
/// The set of remote participants (excluding the local participant).
@override@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> get remote {
  if (_remote is EqualUnmodifiableMapView) return _remote;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_remote);
}

/// The set of all participants (including the local participant).
 final  Map<ParticipantId, Participant> _all;
/// The set of all participants (including the local participant).
@override@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> get all {
  if (_all is EqualUnmodifiableMapView) return _all;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_all);
}


/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantsCopyWith<_Participants> get copyWith => __$ParticipantsCopyWithImpl<_Participants>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Participants&&(identical(other.local, local) || other.local == local)&&const DeepCollectionEquality().equals(other.remote, _remote)&&const DeepCollectionEquality().equals(other.all, _all));
}


@override
int get hashCode {
    return Object.hash(runtimeType,local,const DeepCollectionEquality().hash(_remote),const DeepCollectionEquality().hash(_all));
}

@override
String toString() {
    return 'Participants(local: $local, remote: $remote, all: $all)';
}


}

/// @nodoc
abstract mixin class _$ParticipantsCopyWith<$Res> implements $ParticipantsCopyWith<$Res> {
  factory _$ParticipantsCopyWith(_Participants value, $Res Function(_Participants) _then) = __$ParticipantsCopyWithImpl;
@override @useResult
$Res call({
 Participant local,@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> remote,@JsonKey(toJson: _participantMapToJson, fromJson: _participantMapFromJson) Map<ParticipantId, Participant> all
});


@override $ParticipantCopyWith<$Res> get local;

}
/// @nodoc
class __$ParticipantsCopyWithImpl<$Res>
    implements _$ParticipantsCopyWith<$Res> {
  __$ParticipantsCopyWithImpl(this._self, this._then);

  final _Participants _self;
  final $Res Function(_Participants) _then;

/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? local = null,Object? remote = null,Object? all = null,}) {
  return _then(_Participants(
local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as Participant,remote: null == remote ? _self._remote : remote // ignore: cast_nullable_to_non_nullable
as Map<ParticipantId, Participant>,all: null == all ? _self._all : all // ignore: cast_nullable_to_non_nullable
as Map<ParticipantId, Participant>,
  ));
}

/// Create a copy of Participants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantCopyWith<$Res> get local {
  
  return $ParticipantCopyWith<$Res>(_self.local, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// @nodoc
mixin _$Participant {

/// The unique ID of this participant. This will be the same across calls for each [CallClient] instance.
 ParticipantId get id; ParticipantInfo get info; ParticipantMedia? get media;
/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantCopyWith<Participant> get copyWith => _$ParticipantCopyWithImpl<Participant>(this as Participant, _$identity);

  /// Serializes this Participant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Participant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Participant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.info, _this.info) || other.info == _this.info)&&(identical(other.media, _this.media) || other.media == _this.media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Participant;
  return Object.hash(runtimeType,_this.id,_this.info,_this.media);
}

@override
String toString() {
  final _this = this as Participant;
  return 'Participant(id: ${_this.id}, info: ${_this.info}, media: ${_this.media})';
}


}

/// @nodoc
abstract mixin class $ParticipantCopyWith<$Res>  {
  factory $ParticipantCopyWith(Participant value, $Res Function(Participant) _then) = _$ParticipantCopyWithImpl;
@useResult
$Res call({
 ParticipantId id, ParticipantInfo info, ParticipantMedia? media
});


$ParticipantIdCopyWith<$Res> get id;$ParticipantInfoCopyWith<$Res> get info;$ParticipantMediaCopyWith<$Res>? get media;

}
/// @nodoc
class _$ParticipantCopyWithImpl<$Res>
    implements $ParticipantCopyWith<$Res> {
  _$ParticipantCopyWithImpl(this._self, this._then);

  final Participant _self;
  final $Res Function(Participant) _then;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? info = null,Object? media = freezed,}) {
  return _then(Participant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ParticipantId,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ParticipantInfo,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as ParticipantMedia?,
  ));
}
/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res> get id {
  
  return $ParticipantIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantInfoCopyWith<$Res> get info {
  
  return $ParticipantInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantMediaCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $ParticipantMediaCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}


/// Adds pattern-matching-related methods to [Participant].
extension ParticipantPatterns on Participant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Participant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Participant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Participant value)  $default,){
final _that = this;
switch (_that) {
case _Participant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Participant value)?  $default,){
final _that = this;
switch (_that) {
case _Participant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParticipantId id,  ParticipantInfo info,  ParticipantMedia? media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Participant() when $default != null:
return $default(_that.id,_that.info,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParticipantId id,  ParticipantInfo info,  ParticipantMedia? media)  $default,) {final _that = this;
switch (_that) {
case _Participant():
return $default(_that.id,_that.info,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParticipantId id,  ParticipantInfo info,  ParticipantMedia? media)?  $default,) {final _that = this;
switch (_that) {
case _Participant() when $default != null:
return $default(_that.id,_that.info,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Participant extends Participant {
  const _Participant({required this.id, required this.info, this.media}): super._();
  factory _Participant.fromJson(Map<String, dynamic> json) => _$ParticipantFromJson(json);

/// The unique ID of this participant. This will be the same across calls for each [CallClient] instance.
@override final  ParticipantId id;
@override final  ParticipantInfo info;
@override final  ParticipantMedia? media;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantCopyWith<_Participant> get copyWith => __$ParticipantCopyWithImpl<_Participant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Participant&&(identical(other.id, id) || other.id == id)&&(identical(other.info, info) || other.info == info)&&(identical(other.media, media) || other.media == media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,info,media);
}

@override
String toString() {
    return 'Participant(id: $id, info: $info, media: $media)';
}


}

/// @nodoc
abstract mixin class _$ParticipantCopyWith<$Res> implements $ParticipantCopyWith<$Res> {
  factory _$ParticipantCopyWith(_Participant value, $Res Function(_Participant) _then) = __$ParticipantCopyWithImpl;
@override @useResult
$Res call({
 ParticipantId id, ParticipantInfo info, ParticipantMedia? media
});


@override $ParticipantIdCopyWith<$Res> get id;@override $ParticipantInfoCopyWith<$Res> get info;@override $ParticipantMediaCopyWith<$Res>? get media;

}
/// @nodoc
class __$ParticipantCopyWithImpl<$Res>
    implements _$ParticipantCopyWith<$Res> {
  __$ParticipantCopyWithImpl(this._self, this._then);

  final _Participant _self;
  final $Res Function(_Participant) _then;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? info = null,Object? media = freezed,}) {
  return _then(_Participant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ParticipantId,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ParticipantInfo,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as ParticipantMedia?,
  ));
}

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<$Res> get id {
  
  return $ParticipantIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantInfoCopyWith<$Res> get info {
  
  return $ParticipantInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantMediaCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $ParticipantMediaCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}


/// @nodoc
mixin _$ParticipantMedia {

/// Information about the participant's video device input tracks.
 ParticipantVideoInfo get camera;/// Information about the participant's audio device input tracks.
 ParticipantAudioInfo get microphone;/// Information about the participant's screen sharing video tracks.
 ParticipantVideoInfo get screenVideo;/// Information about the participant's screen sharing audio tracks.
 ParticipantAudioInfo get screenAudio;/// Information about the participant's custom audio tracks.
@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, ParticipantAudioInfo> get customAudio;/// Information about the participant's custom audio tracks.
@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, ParticipantVideoInfo> get customVideo;
/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantMediaCopyWith<ParticipantMedia> get copyWith => _$ParticipantMediaCopyWithImpl<ParticipantMedia>(this as ParticipantMedia, _$identity);

  /// Serializes this ParticipantMedia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantMedia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantMedia&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.screenVideo, _this.screenVideo) || other.screenVideo == _this.screenVideo)&&(identical(other.screenAudio, _this.screenAudio) || other.screenAudio == _this.screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantMedia;
  return Object.hash(runtimeType,_this.camera,_this.microphone,_this.screenVideo,_this.screenAudio,const DeepCollectionEquality().hash(_this.customAudio),const DeepCollectionEquality().hash(_this.customVideo));
}

@override
String toString() {
  final _this = this as ParticipantMedia;
  return 'ParticipantMedia(camera: ${_this.camera}, microphone: ${_this.microphone}, screenVideo: ${_this.screenVideo}, screenAudio: ${_this.screenAudio}, customAudio: ${_this.customAudio}, customVideo: ${_this.customVideo})';
}


}

/// @nodoc
abstract mixin class $ParticipantMediaCopyWith<$Res>  {
  factory $ParticipantMediaCopyWith(ParticipantMedia value, $Res Function(ParticipantMedia) _then) = _$ParticipantMediaCopyWithImpl;
@useResult
$Res call({
 ParticipantVideoInfo camera, ParticipantAudioInfo microphone, ParticipantVideoInfo screenVideo, ParticipantAudioInfo screenAudio,@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, ParticipantAudioInfo> customAudio,@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, ParticipantVideoInfo> customVideo
});


$ParticipantVideoInfoCopyWith<$Res> get camera;$ParticipantAudioInfoCopyWith<$Res> get microphone;$ParticipantVideoInfoCopyWith<$Res> get screenVideo;$ParticipantAudioInfoCopyWith<$Res> get screenAudio;

}
/// @nodoc
class _$ParticipantMediaCopyWithImpl<$Res>
    implements $ParticipantMediaCopyWith<$Res> {
  _$ParticipantMediaCopyWithImpl(this._self, this._then);

  final ParticipantMedia _self;
  final $Res Function(ParticipantMedia) _then;

/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = null,Object? microphone = null,Object? screenVideo = null,Object? screenAudio = null,Object? customAudio = null,Object? customVideo = null,}) {
  return _then(ParticipantMedia(
camera: null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as ParticipantVideoInfo,microphone: null == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as ParticipantAudioInfo,screenVideo: null == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as ParticipantVideoInfo,screenAudio: null == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as ParticipantAudioInfo,customAudio: null == customAudio ? _self.customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, ParticipantAudioInfo>,customVideo: null == customVideo ? _self.customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, ParticipantVideoInfo>,
  ));
}
/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantVideoInfoCopyWith<$Res> get camera {
  
  return $ParticipantVideoInfoCopyWith<$Res>(_self.camera, (value) {
    return _then(_self.copyWith(camera: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantAudioInfoCopyWith<$Res> get microphone {
  
  return $ParticipantAudioInfoCopyWith<$Res>(_self.microphone, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantVideoInfoCopyWith<$Res> get screenVideo {
  
  return $ParticipantVideoInfoCopyWith<$Res>(_self.screenVideo, (value) {
    return _then(_self.copyWith(screenVideo: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantAudioInfoCopyWith<$Res> get screenAudio {
  
  return $ParticipantAudioInfoCopyWith<$Res>(_self.screenAudio, (value) {
    return _then(_self.copyWith(screenAudio: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParticipantMedia].
extension ParticipantMediaPatterns on ParticipantMedia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantMedia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantMedia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantMedia value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantMedia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantMedia value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantMedia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParticipantVideoInfo camera,  ParticipantAudioInfo microphone,  ParticipantVideoInfo screenVideo,  ParticipantAudioInfo screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, ParticipantAudioInfo> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, ParticipantVideoInfo> customVideo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantMedia() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParticipantVideoInfo camera,  ParticipantAudioInfo microphone,  ParticipantVideoInfo screenVideo,  ParticipantAudioInfo screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, ParticipantAudioInfo> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, ParticipantVideoInfo> customVideo)  $default,) {final _that = this;
switch (_that) {
case _ParticipantMedia():
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParticipantVideoInfo camera,  ParticipantAudioInfo microphone,  ParticipantVideoInfo screenVideo,  ParticipantAudioInfo screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson)  Map<CustomTrackName, ParticipantAudioInfo> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson)  Map<CustomTrackName, ParticipantVideoInfo> customVideo)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantMedia() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customAudio,_that.customVideo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantMedia implements ParticipantMedia {
  const _ParticipantMedia({required this.camera, required this.microphone, required this.screenVideo, required this.screenAudio, @JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) required  Map<CustomTrackName, ParticipantAudioInfo> customAudio, @JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) required  Map<CustomTrackName, ParticipantVideoInfo> customVideo}): _customAudio = customAudio,_customVideo = customVideo;
  factory _ParticipantMedia.fromJson(Map<String, dynamic> json) => _$ParticipantMediaFromJson(json);

/// Information about the participant's video device input tracks.
@override final  ParticipantVideoInfo camera;
/// Information about the participant's audio device input tracks.
@override final  ParticipantAudioInfo microphone;
/// Information about the participant's screen sharing video tracks.
@override final  ParticipantVideoInfo screenVideo;
/// Information about the participant's screen sharing audio tracks.
@override final  ParticipantAudioInfo screenAudio;
/// Information about the participant's custom audio tracks.
 final  Map<CustomTrackName, ParticipantAudioInfo> _customAudio;
/// Information about the participant's custom audio tracks.
@override@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, ParticipantAudioInfo> get customAudio {
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customAudio);
}

/// Information about the participant's custom audio tracks.
 final  Map<CustomTrackName, ParticipantVideoInfo> _customVideo;
/// Information about the participant's custom audio tracks.
@override@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, ParticipantVideoInfo> get customVideo {
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customVideo);
}


/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantMediaCopyWith<_ParticipantMedia> get copyWith => __$ParticipantMediaCopyWithImpl<_ParticipantMedia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantMediaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantMedia&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.screenVideo, screenVideo) || other.screenVideo == screenVideo)&&(identical(other.screenAudio, screenAudio) || other.screenAudio == screenAudio)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,microphone,screenVideo,screenAudio,const DeepCollectionEquality().hash(_customAudio),const DeepCollectionEquality().hash(_customVideo));
}

@override
String toString() {
    return 'ParticipantMedia(camera: $camera, microphone: $microphone, screenVideo: $screenVideo, screenAudio: $screenAudio, customAudio: $customAudio, customVideo: $customVideo)';
}


}

/// @nodoc
abstract mixin class _$ParticipantMediaCopyWith<$Res> implements $ParticipantMediaCopyWith<$Res> {
  factory _$ParticipantMediaCopyWith(_ParticipantMedia value, $Res Function(_ParticipantMedia) _then) = __$ParticipantMediaCopyWithImpl;
@override @useResult
$Res call({
 ParticipantVideoInfo camera, ParticipantAudioInfo microphone, ParticipantVideoInfo screenVideo, ParticipantAudioInfo screenAudio,@JsonKey(toJson: _customAudioMapToJson, fromJson: _customAudioMapFromJson) Map<CustomTrackName, ParticipantAudioInfo> customAudio,@JsonKey(toJson: _customVideoMapToJson, fromJson: _customVideoMapFromJson) Map<CustomTrackName, ParticipantVideoInfo> customVideo
});


@override $ParticipantVideoInfoCopyWith<$Res> get camera;@override $ParticipantAudioInfoCopyWith<$Res> get microphone;@override $ParticipantVideoInfoCopyWith<$Res> get screenVideo;@override $ParticipantAudioInfoCopyWith<$Res> get screenAudio;

}
/// @nodoc
class __$ParticipantMediaCopyWithImpl<$Res>
    implements _$ParticipantMediaCopyWith<$Res> {
  __$ParticipantMediaCopyWithImpl(this._self, this._then);

  final _ParticipantMedia _self;
  final $Res Function(_ParticipantMedia) _then;

/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = null,Object? microphone = null,Object? screenVideo = null,Object? screenAudio = null,Object? customAudio = null,Object? customVideo = null,}) {
  return _then(_ParticipantMedia(
camera: null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as ParticipantVideoInfo,microphone: null == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as ParticipantAudioInfo,screenVideo: null == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as ParticipantVideoInfo,screenAudio: null == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as ParticipantAudioInfo,customAudio: null == customAudio ? _self._customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, ParticipantAudioInfo>,customVideo: null == customVideo ? _self._customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<CustomTrackName, ParticipantVideoInfo>,
  ));
}

/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantVideoInfoCopyWith<$Res> get camera {
  
  return $ParticipantVideoInfoCopyWith<$Res>(_self.camera, (value) {
    return _then(_self.copyWith(camera: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantAudioInfoCopyWith<$Res> get microphone {
  
  return $ParticipantAudioInfoCopyWith<$Res>(_self.microphone, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantVideoInfoCopyWith<$Res> get screenVideo {
  
  return $ParticipantVideoInfoCopyWith<$Res>(_self.screenVideo, (value) {
    return _then(_self.copyWith(screenVideo: value));
  });
}/// Create a copy of ParticipantMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantAudioInfoCopyWith<$Res> get screenAudio {
  
  return $ParticipantAudioInfoCopyWith<$Res>(_self.screenAudio, (value) {
    return _then(_self.copyWith(screenAudio: value));
  });
}
}


/// @nodoc
mixin _$MediaStreamTrack {

 String get id;
/// Create a copy of MediaStreamTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaStreamTrackCopyWith<MediaStreamTrack> get copyWith => _$MediaStreamTrackCopyWithImpl<MediaStreamTrack>(this as MediaStreamTrack, _$identity);

  /// Serializes this MediaStreamTrack to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaStreamTrack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaStreamTrack&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaStreamTrack;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as MediaStreamTrack;
  return 'MediaStreamTrack(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $MediaStreamTrackCopyWith<$Res>  {
  factory $MediaStreamTrackCopyWith(MediaStreamTrack value, $Res Function(MediaStreamTrack) _then) = _$MediaStreamTrackCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$MediaStreamTrackCopyWithImpl<$Res>
    implements $MediaStreamTrackCopyWith<$Res> {
  _$MediaStreamTrackCopyWithImpl(this._self, this._then);

  final MediaStreamTrack _self;
  final $Res Function(MediaStreamTrack) _then;

/// Create a copy of MediaStreamTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(MediaStreamTrack(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaStreamTrack].
extension MediaStreamTrackPatterns on MediaStreamTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaStreamTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaStreamTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaStreamTrack value)  $default,){
final _that = this;
switch (_that) {
case _MediaStreamTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaStreamTrack value)?  $default,){
final _that = this;
switch (_that) {
case _MediaStreamTrack() when $default != null:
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
case _MediaStreamTrack() when $default != null:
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
case _MediaStreamTrack():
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
case _MediaStreamTrack() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaStreamTrack implements MediaStreamTrack {
  const _MediaStreamTrack({required this.id});
  factory _MediaStreamTrack.fromJson(Map<String, dynamic> json) => _$MediaStreamTrackFromJson(json);

@override final  String id;

/// Create a copy of MediaStreamTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaStreamTrackCopyWith<_MediaStreamTrack> get copyWith => __$MediaStreamTrackCopyWithImpl<_MediaStreamTrack>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaStreamTrackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaStreamTrack&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MediaStreamTrack(id: $id)';
}


}

/// @nodoc
abstract mixin class _$MediaStreamTrackCopyWith<$Res> implements $MediaStreamTrackCopyWith<$Res> {
  factory _$MediaStreamTrackCopyWith(_MediaStreamTrack value, $Res Function(_MediaStreamTrack) _then) = __$MediaStreamTrackCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$MediaStreamTrackCopyWithImpl<$Res>
    implements _$MediaStreamTrackCopyWith<$Res> {
  __$MediaStreamTrackCopyWithImpl(this._self, this._then);

  final _MediaStreamTrack _self;
  final $Res Function(_MediaStreamTrack) _then;

/// Create a copy of MediaStreamTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_MediaStreamTrack(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ParticipantVideoInfo {

 MediaState get state; TrackSubscriptionState get subscribed; MediaStreamTrack? get track; Set<MediaOffReason>? get offReasons;
/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantVideoInfoCopyWith<ParticipantVideoInfo> get copyWith => _$ParticipantVideoInfoCopyWithImpl<ParticipantVideoInfo>(this as ParticipantVideoInfo, _$identity);

  /// Serializes this ParticipantVideoInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantVideoInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantVideoInfo&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.subscribed, _this.subscribed) || other.subscribed == _this.subscribed)&&(identical(other.track, _this.track) || other.track == _this.track)&&const DeepCollectionEquality().equals(other.offReasons, _this.offReasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantVideoInfo;
  return Object.hash(runtimeType,_this.state,_this.subscribed,_this.track,const DeepCollectionEquality().hash(_this.offReasons));
}

@override
String toString() {
  final _this = this as ParticipantVideoInfo;
  return 'ParticipantVideoInfo(state: ${_this.state}, subscribed: ${_this.subscribed}, track: ${_this.track}, offReasons: ${_this.offReasons})';
}


}

/// @nodoc
abstract mixin class $ParticipantVideoInfoCopyWith<$Res>  {
  factory $ParticipantVideoInfoCopyWith(ParticipantVideoInfo value, $Res Function(ParticipantVideoInfo) _then) = _$ParticipantVideoInfoCopyWithImpl;
@useResult
$Res call({
 MediaState state, TrackSubscriptionState subscribed, MediaStreamTrack? track, Set<MediaOffReason>? offReasons
});


$MediaStreamTrackCopyWith<$Res>? get track;

}
/// @nodoc
class _$ParticipantVideoInfoCopyWithImpl<$Res>
    implements $ParticipantVideoInfoCopyWith<$Res> {
  _$ParticipantVideoInfoCopyWithImpl(this._self, this._then);

  final ParticipantVideoInfo _self;
  final $Res Function(ParticipantVideoInfo) _then;

/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? subscribed = null,Object? track = freezed,Object? offReasons = freezed,}) {
  return _then(ParticipantVideoInfo(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaState,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as TrackSubscriptionState,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as MediaStreamTrack?,offReasons: freezed == offReasons ? _self.offReasons : offReasons // ignore: cast_nullable_to_non_nullable
as Set<MediaOffReason>?,
  ));
}
/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaStreamTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $MediaStreamTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParticipantVideoInfo].
extension ParticipantVideoInfoPatterns on ParticipantVideoInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantVideoInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantVideoInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantVideoInfo value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantVideoInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantVideoInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantVideoInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantVideoInfo() when $default != null:
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)  $default,) {final _that = this;
switch (_that) {
case _ParticipantVideoInfo():
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantVideoInfo() when $default != null:
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantVideoInfo implements ParticipantVideoInfo {
  const _ParticipantVideoInfo({required this.state, required this.subscribed, required this.track, required  Set<MediaOffReason>? offReasons}): _offReasons = offReasons;
  factory _ParticipantVideoInfo.fromJson(Map<String, dynamic> json) => _$ParticipantVideoInfoFromJson(json);

@override final  MediaState state;
@override final  TrackSubscriptionState subscribed;
@override final  MediaStreamTrack? track;
 final  Set<MediaOffReason>? _offReasons;
@override Set<MediaOffReason>? get offReasons {
  final value = _offReasons;
  if (value == null) return null;
  if (_offReasons is EqualUnmodifiableSetView) return _offReasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}


/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantVideoInfoCopyWith<_ParticipantVideoInfo> get copyWith => __$ParticipantVideoInfoCopyWithImpl<_ParticipantVideoInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantVideoInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantVideoInfo&&(identical(other.state, state) || other.state == state)&&(identical(other.subscribed, subscribed) || other.subscribed == subscribed)&&(identical(other.track, track) || other.track == track)&&const DeepCollectionEquality().equals(other.offReasons, _offReasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,subscribed,track,const DeepCollectionEquality().hash(_offReasons));
}

@override
String toString() {
    return 'ParticipantVideoInfo(state: $state, subscribed: $subscribed, track: $track, offReasons: $offReasons)';
}


}

/// @nodoc
abstract mixin class _$ParticipantVideoInfoCopyWith<$Res> implements $ParticipantVideoInfoCopyWith<$Res> {
  factory _$ParticipantVideoInfoCopyWith(_ParticipantVideoInfo value, $Res Function(_ParticipantVideoInfo) _then) = __$ParticipantVideoInfoCopyWithImpl;
@override @useResult
$Res call({
 MediaState state, TrackSubscriptionState subscribed, MediaStreamTrack? track, Set<MediaOffReason>? offReasons
});


@override $MediaStreamTrackCopyWith<$Res>? get track;

}
/// @nodoc
class __$ParticipantVideoInfoCopyWithImpl<$Res>
    implements _$ParticipantVideoInfoCopyWith<$Res> {
  __$ParticipantVideoInfoCopyWithImpl(this._self, this._then);

  final _ParticipantVideoInfo _self;
  final $Res Function(_ParticipantVideoInfo) _then;

/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? subscribed = null,Object? track = freezed,Object? offReasons = freezed,}) {
  return _then(_ParticipantVideoInfo(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaState,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as TrackSubscriptionState,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as MediaStreamTrack?,offReasons: freezed == offReasons ? _self._offReasons : offReasons // ignore: cast_nullable_to_non_nullable
as Set<MediaOffReason>?,
  ));
}

/// Create a copy of ParticipantVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaStreamTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $MediaStreamTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// @nodoc
mixin _$ParticipantAudioInfo {

 MediaState get state; TrackSubscriptionState get subscribed; MediaStreamTrack? get track; Set<MediaOffReason>? get offReasons;
/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantAudioInfoCopyWith<ParticipantAudioInfo> get copyWith => _$ParticipantAudioInfoCopyWithImpl<ParticipantAudioInfo>(this as ParticipantAudioInfo, _$identity);

  /// Serializes this ParticipantAudioInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantAudioInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantAudioInfo&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.subscribed, _this.subscribed) || other.subscribed == _this.subscribed)&&(identical(other.track, _this.track) || other.track == _this.track)&&const DeepCollectionEquality().equals(other.offReasons, _this.offReasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantAudioInfo;
  return Object.hash(runtimeType,_this.state,_this.subscribed,_this.track,const DeepCollectionEquality().hash(_this.offReasons));
}

@override
String toString() {
  final _this = this as ParticipantAudioInfo;
  return 'ParticipantAudioInfo(state: ${_this.state}, subscribed: ${_this.subscribed}, track: ${_this.track}, offReasons: ${_this.offReasons})';
}


}

/// @nodoc
abstract mixin class $ParticipantAudioInfoCopyWith<$Res>  {
  factory $ParticipantAudioInfoCopyWith(ParticipantAudioInfo value, $Res Function(ParticipantAudioInfo) _then) = _$ParticipantAudioInfoCopyWithImpl;
@useResult
$Res call({
 MediaState state, TrackSubscriptionState subscribed, MediaStreamTrack? track, Set<MediaOffReason>? offReasons
});


$MediaStreamTrackCopyWith<$Res>? get track;

}
/// @nodoc
class _$ParticipantAudioInfoCopyWithImpl<$Res>
    implements $ParticipantAudioInfoCopyWith<$Res> {
  _$ParticipantAudioInfoCopyWithImpl(this._self, this._then);

  final ParticipantAudioInfo _self;
  final $Res Function(ParticipantAudioInfo) _then;

/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? subscribed = null,Object? track = freezed,Object? offReasons = freezed,}) {
  return _then(ParticipantAudioInfo(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaState,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as TrackSubscriptionState,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as MediaStreamTrack?,offReasons: freezed == offReasons ? _self.offReasons : offReasons // ignore: cast_nullable_to_non_nullable
as Set<MediaOffReason>?,
  ));
}
/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaStreamTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $MediaStreamTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParticipantAudioInfo].
extension ParticipantAudioInfoPatterns on ParticipantAudioInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantAudioInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantAudioInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantAudioInfo value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantAudioInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantAudioInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantAudioInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantAudioInfo() when $default != null:
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)  $default,) {final _that = this;
switch (_that) {
case _ParticipantAudioInfo():
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MediaState state,  TrackSubscriptionState subscribed,  MediaStreamTrack? track,  Set<MediaOffReason>? offReasons)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantAudioInfo() when $default != null:
return $default(_that.state,_that.subscribed,_that.track,_that.offReasons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantAudioInfo implements ParticipantAudioInfo {
  const _ParticipantAudioInfo({required this.state, required this.subscribed, required this.track, required  Set<MediaOffReason>? offReasons}): _offReasons = offReasons;
  factory _ParticipantAudioInfo.fromJson(Map<String, dynamic> json) => _$ParticipantAudioInfoFromJson(json);

@override final  MediaState state;
@override final  TrackSubscriptionState subscribed;
@override final  MediaStreamTrack? track;
 final  Set<MediaOffReason>? _offReasons;
@override Set<MediaOffReason>? get offReasons {
  final value = _offReasons;
  if (value == null) return null;
  if (_offReasons is EqualUnmodifiableSetView) return _offReasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}


/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantAudioInfoCopyWith<_ParticipantAudioInfo> get copyWith => __$ParticipantAudioInfoCopyWithImpl<_ParticipantAudioInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantAudioInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantAudioInfo&&(identical(other.state, state) || other.state == state)&&(identical(other.subscribed, subscribed) || other.subscribed == subscribed)&&(identical(other.track, track) || other.track == track)&&const DeepCollectionEquality().equals(other.offReasons, _offReasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,subscribed,track,const DeepCollectionEquality().hash(_offReasons));
}

@override
String toString() {
    return 'ParticipantAudioInfo(state: $state, subscribed: $subscribed, track: $track, offReasons: $offReasons)';
}


}

/// @nodoc
abstract mixin class _$ParticipantAudioInfoCopyWith<$Res> implements $ParticipantAudioInfoCopyWith<$Res> {
  factory _$ParticipantAudioInfoCopyWith(_ParticipantAudioInfo value, $Res Function(_ParticipantAudioInfo) _then) = __$ParticipantAudioInfoCopyWithImpl;
@override @useResult
$Res call({
 MediaState state, TrackSubscriptionState subscribed, MediaStreamTrack? track, Set<MediaOffReason>? offReasons
});


@override $MediaStreamTrackCopyWith<$Res>? get track;

}
/// @nodoc
class __$ParticipantAudioInfoCopyWithImpl<$Res>
    implements _$ParticipantAudioInfoCopyWith<$Res> {
  __$ParticipantAudioInfoCopyWithImpl(this._self, this._then);

  final _ParticipantAudioInfo _self;
  final $Res Function(_ParticipantAudioInfo) _then;

/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? subscribed = null,Object? track = freezed,Object? offReasons = freezed,}) {
  return _then(_ParticipantAudioInfo(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaState,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as TrackSubscriptionState,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as MediaStreamTrack?,offReasons: freezed == offReasons ? _self._offReasons : offReasons // ignore: cast_nullable_to_non_nullable
as Set<MediaOffReason>?,
  ));
}

/// Create a copy of ParticipantAudioInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaStreamTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $MediaStreamTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}

/// @nodoc
mixin _$ParticipantId {

 String get id;
/// Create a copy of ParticipantId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantIdCopyWith<ParticipantId> get copyWith => _$ParticipantIdCopyWithImpl<ParticipantId>(this as ParticipantId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParticipantId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantId&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as ParticipantId;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as ParticipantId;
  return 'ParticipantId(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $ParticipantIdCopyWith<$Res>  {
  factory $ParticipantIdCopyWith(ParticipantId value, $Res Function(ParticipantId) _then) = _$ParticipantIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$ParticipantIdCopyWithImpl<$Res>
    implements $ParticipantIdCopyWith<$Res> {
  _$ParticipantIdCopyWithImpl(this._self, this._then);

  final ParticipantId _self;
  final $Res Function(ParticipantId) _then;

/// Create a copy of ParticipantId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(ParticipantId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ParticipantId].
extension ParticipantIdPatterns on ParticipantId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantId value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantId value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantId() when $default != null:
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
case _ParticipantId() when $default != null:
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
case _ParticipantId():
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
case _ParticipantId() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _ParticipantId extends ParticipantId {
  const _ParticipantId(this.id): super._();
  

@override final  String id;

/// Create a copy of ParticipantId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantIdCopyWith<_ParticipantId> get copyWith => __$ParticipantIdCopyWithImpl<_ParticipantId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantId&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'ParticipantId(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ParticipantIdCopyWith<$Res> implements $ParticipantIdCopyWith<$Res> {
  factory _$ParticipantIdCopyWith(_ParticipantId value, $Res Function(_ParticipantId) _then) = __$ParticipantIdCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$ParticipantIdCopyWithImpl<$Res>
    implements _$ParticipantIdCopyWith<$Res> {
  __$ParticipantIdCopyWithImpl(this._self, this._then);

  final _ParticipantId _self;
  final $Res Function(_ParticipantId) _then;

/// Create a copy of ParticipantId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_ParticipantId(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ParticipantInfo {

@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson) DateTime? get joinedAt; bool get isLocal; bool get isOwner;/// Client-settable identifier for the participant
 String? get userId;@JsonKey(name: 'userName') String? get username; ParticipantPermissions? get permissions;
/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantInfoCopyWith<ParticipantInfo> get copyWith => _$ParticipantInfoCopyWithImpl<ParticipantInfo>(this as ParticipantInfo, _$identity);

  /// Serializes this ParticipantInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantInfo&&(identical(other.joinedAt, _this.joinedAt) || other.joinedAt == _this.joinedAt)&&(identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantInfo;
  return Object.hash(runtimeType,_this.joinedAt,_this.isLocal,_this.isOwner,_this.userId,_this.username,_this.permissions);
}

@override
String toString() {
  final _this = this as ParticipantInfo;
  return 'ParticipantInfo(joinedAt: ${_this.joinedAt}, isLocal: ${_this.isLocal}, isOwner: ${_this.isOwner}, userId: ${_this.userId}, username: ${_this.username}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $ParticipantInfoCopyWith<$Res>  {
  factory $ParticipantInfoCopyWith(ParticipantInfo value, $Res Function(ParticipantInfo) _then) = _$ParticipantInfoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson) DateTime? joinedAt, bool isLocal, bool isOwner, String? userId,@JsonKey(name: 'userName') String? username, ParticipantPermissions? permissions
});


$ParticipantPermissionsCopyWith<$Res>? get permissions;

}
/// @nodoc
class _$ParticipantInfoCopyWithImpl<$Res>
    implements $ParticipantInfoCopyWith<$Res> {
  _$ParticipantInfoCopyWithImpl(this._self, this._then);

  final ParticipantInfo _self;
  final $Res Function(ParticipantInfo) _then;

/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? joinedAt = freezed,Object? isLocal = null,Object? isOwner = null,Object? userId = freezed,Object? username = freezed,Object? permissions = freezed,}) {
  return _then(ParticipantInfo(
joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isLocal: null == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as ParticipantPermissions?,
  ));
}
/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantPermissionsCopyWith<$Res>? get permissions {
    if (_self.permissions == null) {
    return null;
  }

  return $ParticipantPermissionsCopyWith<$Res>(_self.permissions!, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParticipantInfo].
extension ParticipantInfoPatterns on ParticipantInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantInfo value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson)  DateTime? joinedAt,  bool isLocal,  bool isOwner,  String? userId, @JsonKey(name: 'userName')  String? username,  ParticipantPermissions? permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantInfo() when $default != null:
return $default(_that.joinedAt,_that.isLocal,_that.isOwner,_that.userId,_that.username,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson)  DateTime? joinedAt,  bool isLocal,  bool isOwner,  String? userId, @JsonKey(name: 'userName')  String? username,  ParticipantPermissions? permissions)  $default,) {final _that = this;
switch (_that) {
case _ParticipantInfo():
return $default(_that.joinedAt,_that.isLocal,_that.isOwner,_that.userId,_that.username,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson)  DateTime? joinedAt,  bool isLocal,  bool isOwner,  String? userId, @JsonKey(name: 'userName')  String? username,  ParticipantPermissions? permissions)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantInfo() when $default != null:
return $default(_that.joinedAt,_that.isLocal,_that.isOwner,_that.userId,_that.username,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantInfo implements ParticipantInfo {
   _ParticipantInfo({@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson) this.joinedAt, required this.isLocal, required this.isOwner, this.userId, @JsonKey(name: 'userName') this.username, this.permissions});
  factory _ParticipantInfo.fromJson(Map<String, dynamic> json) => _$ParticipantInfoFromJson(json);

@override@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson) final  DateTime? joinedAt;
@override final  bool isLocal;
@override final  bool isOwner;
/// Client-settable identifier for the participant
@override final  String? userId;
@override@JsonKey(name: 'userName') final  String? username;
@override final  ParticipantPermissions? permissions;

/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantInfoCopyWith<_ParticipantInfo> get copyWith => __$ParticipantInfoCopyWithImpl<_ParticipantInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantInfo&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.isLocal, isLocal) || other.isLocal == isLocal)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,joinedAt,isLocal,isOwner,userId,username,permissions);
}

@override
String toString() {
    return 'ParticipantInfo(joinedAt: $joinedAt, isLocal: $isLocal, isOwner: $isOwner, userId: $userId, username: $username, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$ParticipantInfoCopyWith<$Res> implements $ParticipantInfoCopyWith<$Res> {
  factory _$ParticipantInfoCopyWith(_ParticipantInfo value, $Res Function(_ParticipantInfo) _then) = __$ParticipantInfoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: dateTimeFromJson, toJson: dateTimeToJson) DateTime? joinedAt, bool isLocal, bool isOwner, String? userId,@JsonKey(name: 'userName') String? username, ParticipantPermissions? permissions
});


@override $ParticipantPermissionsCopyWith<$Res>? get permissions;

}
/// @nodoc
class __$ParticipantInfoCopyWithImpl<$Res>
    implements _$ParticipantInfoCopyWith<$Res> {
  __$ParticipantInfoCopyWithImpl(this._self, this._then);

  final _ParticipantInfo _self;
  final $Res Function(_ParticipantInfo) _then;

/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? joinedAt = freezed,Object? isLocal = null,Object? isOwner = null,Object? userId = freezed,Object? username = freezed,Object? permissions = freezed,}) {
  return _then(_ParticipantInfo(
joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isLocal: null == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as ParticipantPermissions?,
  ));
}

/// Create a copy of ParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipantPermissionsCopyWith<$Res>? get permissions {
    if (_self.permissions == null) {
    return null;
  }

  return $ParticipantPermissionsCopyWith<$Res>(_self.permissions!, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// @nodoc
mixin _$ParticipantPermissions {

/// Whether the participant has presence (i.e. whether they show up in others' participants()).
 bool get hasPresence;/// The kinds of media the participant is allowed to send.
 Set<CanSendPermission> get canSend;/// The kinds of admin tasks the participant is allowed to do.
 Set<CanAdminPermission> get canAdmin;/// Which media a participant is allowed to receive.
 CanReceivePermission get canReceive;
/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantPermissionsCopyWith<ParticipantPermissions> get copyWith => _$ParticipantPermissionsCopyWithImpl<ParticipantPermissions>(this as ParticipantPermissions, _$identity);

  /// Serializes this ParticipantPermissions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantPermissions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantPermissions&&(identical(other.hasPresence, _this.hasPresence) || other.hasPresence == _this.hasPresence)&&const DeepCollectionEquality().equals(other.canSend, _this.canSend)&&const DeepCollectionEquality().equals(other.canAdmin, _this.canAdmin)&&(identical(other.canReceive, _this.canReceive) || other.canReceive == _this.canReceive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantPermissions;
  return Object.hash(runtimeType,_this.hasPresence,const DeepCollectionEquality().hash(_this.canSend),const DeepCollectionEquality().hash(_this.canAdmin),_this.canReceive);
}

@override
String toString() {
  final _this = this as ParticipantPermissions;
  return 'ParticipantPermissions(hasPresence: ${_this.hasPresence}, canSend: ${_this.canSend}, canAdmin: ${_this.canAdmin}, canReceive: ${_this.canReceive})';
}


}

/// @nodoc
abstract mixin class $ParticipantPermissionsCopyWith<$Res>  {
  factory $ParticipantPermissionsCopyWith(ParticipantPermissions value, $Res Function(ParticipantPermissions) _then) = _$ParticipantPermissionsCopyWithImpl;
@useResult
$Res call({
 bool hasPresence, Set<CanSendPermission> canSend, Set<CanAdminPermission> canAdmin, CanReceivePermission canReceive
});


$CanReceivePermissionCopyWith<$Res> get canReceive;

}
/// @nodoc
class _$ParticipantPermissionsCopyWithImpl<$Res>
    implements $ParticipantPermissionsCopyWith<$Res> {
  _$ParticipantPermissionsCopyWithImpl(this._self, this._then);

  final ParticipantPermissions _self;
  final $Res Function(ParticipantPermissions) _then;

/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasPresence = null,Object? canSend = null,Object? canAdmin = null,Object? canReceive = null,}) {
  return _then(ParticipantPermissions(
hasPresence: null == hasPresence ? _self.hasPresence : hasPresence // ignore: cast_nullable_to_non_nullable
as bool,canSend: null == canSend ? _self.canSend : canSend // ignore: cast_nullable_to_non_nullable
as Set<CanSendPermission>,canAdmin: null == canAdmin ? _self.canAdmin : canAdmin // ignore: cast_nullable_to_non_nullable
as Set<CanAdminPermission>,canReceive: null == canReceive ? _self.canReceive : canReceive // ignore: cast_nullable_to_non_nullable
as CanReceivePermission,
  ));
}
/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceivePermissionCopyWith<$Res> get canReceive {
  
  return $CanReceivePermissionCopyWith<$Res>(_self.canReceive, (value) {
    return _then(_self.copyWith(canReceive: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParticipantPermissions].
extension ParticipantPermissionsPatterns on ParticipantPermissions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantPermissions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantPermissions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantPermissions value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantPermissions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantPermissions value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantPermissions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hasPresence,  Set<CanSendPermission> canSend,  Set<CanAdminPermission> canAdmin,  CanReceivePermission canReceive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantPermissions() when $default != null:
return $default(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hasPresence,  Set<CanSendPermission> canSend,  Set<CanAdminPermission> canAdmin,  CanReceivePermission canReceive)  $default,) {final _that = this;
switch (_that) {
case _ParticipantPermissions():
return $default(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hasPresence,  Set<CanSendPermission> canSend,  Set<CanAdminPermission> canAdmin,  CanReceivePermission canReceive)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantPermissions() when $default != null:
return $default(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantPermissions implements ParticipantPermissions {
  const _ParticipantPermissions({required this.hasPresence, required  Set<CanSendPermission> canSend, required  Set<CanAdminPermission> canAdmin, required this.canReceive}): _canSend = canSend,_canAdmin = canAdmin;
  factory _ParticipantPermissions.fromJson(Map<String, dynamic> json) => _$ParticipantPermissionsFromJson(json);

/// Whether the participant has presence (i.e. whether they show up in others' participants()).
@override final  bool hasPresence;
/// The kinds of media the participant is allowed to send.
 final  Set<CanSendPermission> _canSend;
/// The kinds of media the participant is allowed to send.
@override Set<CanSendPermission> get canSend {
  if (_canSend is EqualUnmodifiableSetView) return _canSend;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_canSend);
}

/// The kinds of admin tasks the participant is allowed to do.
 final  Set<CanAdminPermission> _canAdmin;
/// The kinds of admin tasks the participant is allowed to do.
@override Set<CanAdminPermission> get canAdmin {
  if (_canAdmin is EqualUnmodifiableSetView) return _canAdmin;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_canAdmin);
}

/// Which media a participant is allowed to receive.
@override final  CanReceivePermission canReceive;

/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantPermissionsCopyWith<_ParticipantPermissions> get copyWith => __$ParticipantPermissionsCopyWithImpl<_ParticipantPermissions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantPermissionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantPermissions&&(identical(other.hasPresence, hasPresence) || other.hasPresence == hasPresence)&&const DeepCollectionEquality().equals(other.canSend, _canSend)&&const DeepCollectionEquality().equals(other.canAdmin, _canAdmin)&&(identical(other.canReceive, canReceive) || other.canReceive == canReceive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hasPresence,const DeepCollectionEquality().hash(_canSend),const DeepCollectionEquality().hash(_canAdmin),canReceive);
}

@override
String toString() {
    return 'ParticipantPermissions(hasPresence: $hasPresence, canSend: $canSend, canAdmin: $canAdmin, canReceive: $canReceive)';
}


}

/// @nodoc
abstract mixin class _$ParticipantPermissionsCopyWith<$Res> implements $ParticipantPermissionsCopyWith<$Res> {
  factory _$ParticipantPermissionsCopyWith(_ParticipantPermissions value, $Res Function(_ParticipantPermissions) _then) = __$ParticipantPermissionsCopyWithImpl;
@override @useResult
$Res call({
 bool hasPresence, Set<CanSendPermission> canSend, Set<CanAdminPermission> canAdmin, CanReceivePermission canReceive
});


@override $CanReceivePermissionCopyWith<$Res> get canReceive;

}
/// @nodoc
class __$ParticipantPermissionsCopyWithImpl<$Res>
    implements _$ParticipantPermissionsCopyWith<$Res> {
  __$ParticipantPermissionsCopyWithImpl(this._self, this._then);

  final _ParticipantPermissions _self;
  final $Res Function(_ParticipantPermissions) _then;

/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasPresence = null,Object? canSend = null,Object? canAdmin = null,Object? canReceive = null,}) {
  return _then(_ParticipantPermissions(
hasPresence: null == hasPresence ? _self.hasPresence : hasPresence // ignore: cast_nullable_to_non_nullable
as bool,canSend: null == canSend ? _self._canSend : canSend // ignore: cast_nullable_to_non_nullable
as Set<CanSendPermission>,canAdmin: null == canAdmin ? _self._canAdmin : canAdmin // ignore: cast_nullable_to_non_nullable
as Set<CanAdminPermission>,canReceive: null == canReceive ? _self.canReceive : canReceive // ignore: cast_nullable_to_non_nullable
as CanReceivePermission,
  ));
}

/// Create a copy of ParticipantPermissions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceivePermissionCopyWith<$Res> get canReceive {
  
  return $CanReceivePermissionCopyWith<$Res>(_self.canReceive, (value) {
    return _then(_self.copyWith(canReceive: value));
  });
}
}


/// @nodoc
mixin _$CanReceivePermission {

/// Which media the participant should be permitted to receive from any remote participant.
///
/// For a given remote participant, the setting for each piece of media may be overridden by a
/// corresponding setting in `byUserId` or `byParticipantId`.
 CanReceiveMediaPermissionFull get base;/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
 Map<String, CanReceiveMediaPermissionPartial>? get byUserId;/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
 Map<String, CanReceiveMediaPermissionPartial>? get byParticipantId;
/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanReceivePermissionCopyWith<CanReceivePermission> get copyWith => _$CanReceivePermissionCopyWithImpl<CanReceivePermission>(this as CanReceivePermission, _$identity);

  /// Serializes this CanReceivePermission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CanReceivePermission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanReceivePermission&&(identical(other.base, _this.base) || other.base == _this.base)&&const DeepCollectionEquality().equals(other.byUserId, _this.byUserId)&&const DeepCollectionEquality().equals(other.byParticipantId, _this.byParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CanReceivePermission;
  return Object.hash(runtimeType,_this.base,const DeepCollectionEquality().hash(_this.byUserId),const DeepCollectionEquality().hash(_this.byParticipantId));
}

@override
String toString() {
  final _this = this as CanReceivePermission;
  return 'CanReceivePermission(base: ${_this.base}, byUserId: ${_this.byUserId}, byParticipantId: ${_this.byParticipantId})';
}


}

/// @nodoc
abstract mixin class $CanReceivePermissionCopyWith<$Res>  {
  factory $CanReceivePermissionCopyWith(CanReceivePermission value, $Res Function(CanReceivePermission) _then) = _$CanReceivePermissionCopyWithImpl;
@useResult
$Res call({
 CanReceiveMediaPermissionFull base, Map<String, CanReceiveMediaPermissionPartial>? byUserId, Map<String, CanReceiveMediaPermissionPartial>? byParticipantId
});


$CanReceiveMediaPermissionFullCopyWith<$Res> get base;

}
/// @nodoc
class _$CanReceivePermissionCopyWithImpl<$Res>
    implements $CanReceivePermissionCopyWith<$Res> {
  _$CanReceivePermissionCopyWithImpl(this._self, this._then);

  final CanReceivePermission _self;
  final $Res Function(CanReceivePermission) _then;

/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? byUserId = freezed,Object? byParticipantId = freezed,}) {
  return _then(CanReceivePermission(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as CanReceiveMediaPermissionFull,byUserId: freezed == byUserId ? _self.byUserId : byUserId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,byParticipantId: freezed == byParticipantId ? _self.byParticipantId : byParticipantId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,
  ));
}
/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionFullCopyWith<$Res> get base {
  
  return $CanReceiveMediaPermissionFullCopyWith<$Res>(_self.base, (value) {
    return _then(_self.copyWith(base: value));
  });
}
}


/// Adds pattern-matching-related methods to [CanReceivePermission].
extension CanReceivePermissionPatterns on CanReceivePermission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CanReceivePermission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanReceivePermission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CanReceivePermission value)  $default,){
final _that = this;
switch (_that) {
case _CanReceivePermission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CanReceivePermission value)?  $default,){
final _that = this;
switch (_that) {
case _CanReceivePermission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CanReceiveMediaPermissionFull base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanReceivePermission() when $default != null:
return $default(_that.base,_that.byUserId,_that.byParticipantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CanReceiveMediaPermissionFull base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)  $default,) {final _that = this;
switch (_that) {
case _CanReceivePermission():
return $default(_that.base,_that.byUserId,_that.byParticipantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CanReceiveMediaPermissionFull base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)?  $default,) {final _that = this;
switch (_that) {
case _CanReceivePermission() when $default != null:
return $default(_that.base,_that.byUserId,_that.byParticipantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CanReceivePermission implements CanReceivePermission {
  const _CanReceivePermission({required this.base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId}): _byUserId = byUserId,_byParticipantId = byParticipantId;
  factory _CanReceivePermission.fromJson(Map<String, dynamic> json) => _$CanReceivePermissionFromJson(json);

/// Which media the participant should be permitted to receive from any remote participant.
///
/// For a given remote participant, the setting for each piece of media may be overridden by a
/// corresponding setting in `byUserId` or `byParticipantId`.
@override final  CanReceiveMediaPermissionFull base;
/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
 final  Map<String, CanReceiveMediaPermissionPartial>? _byUserId;
/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
@override Map<String, CanReceiveMediaPermissionPartial>? get byUserId {
  final value = _byUserId;
  if (value == null) return null;
  if (_byUserId is EqualUnmodifiableMapView) return _byUserId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
 final  Map<String, CanReceiveMediaPermissionPartial>? _byParticipantId;
/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
@override Map<String, CanReceiveMediaPermissionPartial>? get byParticipantId {
  final value = _byParticipantId;
  if (value == null) return null;
  if (_byParticipantId is EqualUnmodifiableMapView) return _byParticipantId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanReceivePermissionCopyWith<_CanReceivePermission> get copyWith => __$CanReceivePermissionCopyWithImpl<_CanReceivePermission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanReceivePermissionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanReceivePermission&&(identical(other.base, base) || other.base == base)&&const DeepCollectionEquality().equals(other.byUserId, _byUserId)&&const DeepCollectionEquality().equals(other.byParticipantId, _byParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,base,const DeepCollectionEquality().hash(_byUserId),const DeepCollectionEquality().hash(_byParticipantId));
}

@override
String toString() {
    return 'CanReceivePermission(base: $base, byUserId: $byUserId, byParticipantId: $byParticipantId)';
}


}

/// @nodoc
abstract mixin class _$CanReceivePermissionCopyWith<$Res> implements $CanReceivePermissionCopyWith<$Res> {
  factory _$CanReceivePermissionCopyWith(_CanReceivePermission value, $Res Function(_CanReceivePermission) _then) = __$CanReceivePermissionCopyWithImpl;
@override @useResult
$Res call({
 CanReceiveMediaPermissionFull base, Map<String, CanReceiveMediaPermissionPartial>? byUserId, Map<String, CanReceiveMediaPermissionPartial>? byParticipantId
});


@override $CanReceiveMediaPermissionFullCopyWith<$Res> get base;

}
/// @nodoc
class __$CanReceivePermissionCopyWithImpl<$Res>
    implements _$CanReceivePermissionCopyWith<$Res> {
  __$CanReceivePermissionCopyWithImpl(this._self, this._then);

  final _CanReceivePermission _self;
  final $Res Function(_CanReceivePermission) _then;

/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? byUserId = freezed,Object? byParticipantId = freezed,}) {
  return _then(_CanReceivePermission(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as CanReceiveMediaPermissionFull,byUserId: freezed == byUserId ? _self._byUserId : byUserId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,byParticipantId: freezed == byParticipantId ? _self._byParticipantId : byParticipantId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,
  ));
}

/// Create a copy of CanReceivePermission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionFullCopyWith<$Res> get base {
  
  return $CanReceiveMediaPermissionFullCopyWith<$Res>(_self.base, (value) {
    return _then(_self.copyWith(base: value));
  });
}
}


/// @nodoc
mixin _$CanReceiveMediaPermissionFull {

 bool get camera; bool get microphone; bool get screenVideo; bool get screenAudio; Map<String, bool> get customVideo; Map<String, bool> get customAudio;
/// Create a copy of CanReceiveMediaPermissionFull
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionFullCopyWith<CanReceiveMediaPermissionFull> get copyWith => _$CanReceiveMediaPermissionFullCopyWithImpl<CanReceiveMediaPermissionFull>(this as CanReceiveMediaPermissionFull, _$identity);

  /// Serializes this CanReceiveMediaPermissionFull to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CanReceiveMediaPermissionFull;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanReceiveMediaPermissionFull&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.screenVideo, _this.screenVideo) || other.screenVideo == _this.screenVideo)&&(identical(other.screenAudio, _this.screenAudio) || other.screenAudio == _this.screenAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CanReceiveMediaPermissionFull;
  return Object.hash(runtimeType,_this.camera,_this.microphone,_this.screenVideo,_this.screenAudio,const DeepCollectionEquality().hash(_this.customVideo),const DeepCollectionEquality().hash(_this.customAudio));
}

@override
String toString() {
  final _this = this as CanReceiveMediaPermissionFull;
  return 'CanReceiveMediaPermissionFull(camera: ${_this.camera}, microphone: ${_this.microphone}, screenVideo: ${_this.screenVideo}, screenAudio: ${_this.screenAudio}, customVideo: ${_this.customVideo}, customAudio: ${_this.customAudio})';
}


}

/// @nodoc
abstract mixin class $CanReceiveMediaPermissionFullCopyWith<$Res>  {
  factory $CanReceiveMediaPermissionFullCopyWith(CanReceiveMediaPermissionFull value, $Res Function(CanReceiveMediaPermissionFull) _then) = _$CanReceiveMediaPermissionFullCopyWithImpl;
@useResult
$Res call({
 bool camera, bool microphone, bool screenVideo, bool screenAudio, Map<String, bool> customVideo, Map<String, bool> customAudio
});




}
/// @nodoc
class _$CanReceiveMediaPermissionFullCopyWithImpl<$Res>
    implements $CanReceiveMediaPermissionFullCopyWith<$Res> {
  _$CanReceiveMediaPermissionFullCopyWithImpl(this._self, this._then);

  final CanReceiveMediaPermissionFull _self;
  final $Res Function(CanReceiveMediaPermissionFull) _then;

/// Create a copy of CanReceiveMediaPermissionFull
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = null,Object? microphone = null,Object? screenVideo = null,Object? screenAudio = null,Object? customVideo = null,Object? customAudio = null,}) {
  return _then(CanReceiveMediaPermissionFull(
camera: null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool,microphone: null == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool,screenVideo: null == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as bool,screenAudio: null == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as bool,customVideo: null == customVideo ? _self.customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,customAudio: null == customAudio ? _self.customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

}


/// Adds pattern-matching-related methods to [CanReceiveMediaPermissionFull].
extension CanReceiveMediaPermissionFullPatterns on CanReceiveMediaPermissionFull {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CanReceiveMediaPermissionFull value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CanReceiveMediaPermissionFull value)  $default,){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CanReceiveMediaPermissionFull value)?  $default,){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool camera,  bool microphone,  bool screenVideo,  bool screenAudio,  Map<String, bool> customVideo,  Map<String, bool> customAudio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool camera,  bool microphone,  bool screenVideo,  bool screenAudio,  Map<String, bool> customVideo,  Map<String, bool> customAudio)  $default,) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull():
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool camera,  bool microphone,  bool screenVideo,  bool screenAudio,  Map<String, bool> customVideo,  Map<String, bool> customAudio)?  $default,) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionFull() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CanReceiveMediaPermissionFull implements CanReceiveMediaPermissionFull {
  const _CanReceiveMediaPermissionFull({required this.camera, required this.microphone, required this.screenVideo, required this.screenAudio, required  Map<String, bool> customVideo, required  Map<String, bool> customAudio}): _customVideo = customVideo,_customAudio = customAudio;
  factory _CanReceiveMediaPermissionFull.fromJson(Map<String, dynamic> json) => _$CanReceiveMediaPermissionFullFromJson(json);

@override final  bool camera;
@override final  bool microphone;
@override final  bool screenVideo;
@override final  bool screenAudio;
 final  Map<String, bool> _customVideo;
@override Map<String, bool> get customVideo {
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customVideo);
}

 final  Map<String, bool> _customAudio;
@override Map<String, bool> get customAudio {
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customAudio);
}


/// Create a copy of CanReceiveMediaPermissionFull
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanReceiveMediaPermissionFullCopyWith<_CanReceiveMediaPermissionFull> get copyWith => __$CanReceiveMediaPermissionFullCopyWithImpl<_CanReceiveMediaPermissionFull>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanReceiveMediaPermissionFullToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanReceiveMediaPermissionFull&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.screenVideo, screenVideo) || other.screenVideo == screenVideo)&&(identical(other.screenAudio, screenAudio) || other.screenAudio == screenAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,microphone,screenVideo,screenAudio,const DeepCollectionEquality().hash(_customVideo),const DeepCollectionEquality().hash(_customAudio));
}

@override
String toString() {
    return 'CanReceiveMediaPermissionFull(camera: $camera, microphone: $microphone, screenVideo: $screenVideo, screenAudio: $screenAudio, customVideo: $customVideo, customAudio: $customAudio)';
}


}

/// @nodoc
abstract mixin class _$CanReceiveMediaPermissionFullCopyWith<$Res> implements $CanReceiveMediaPermissionFullCopyWith<$Res> {
  factory _$CanReceiveMediaPermissionFullCopyWith(_CanReceiveMediaPermissionFull value, $Res Function(_CanReceiveMediaPermissionFull) _then) = __$CanReceiveMediaPermissionFullCopyWithImpl;
@override @useResult
$Res call({
 bool camera, bool microphone, bool screenVideo, bool screenAudio, Map<String, bool> customVideo, Map<String, bool> customAudio
});




}
/// @nodoc
class __$CanReceiveMediaPermissionFullCopyWithImpl<$Res>
    implements _$CanReceiveMediaPermissionFullCopyWith<$Res> {
  __$CanReceiveMediaPermissionFullCopyWithImpl(this._self, this._then);

  final _CanReceiveMediaPermissionFull _self;
  final $Res Function(_CanReceiveMediaPermissionFull) _then;

/// Create a copy of CanReceiveMediaPermissionFull
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = null,Object? microphone = null,Object? screenVideo = null,Object? screenAudio = null,Object? customVideo = null,Object? customAudio = null,}) {
  return _then(_CanReceiveMediaPermissionFull(
camera: null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool,microphone: null == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool,screenVideo: null == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as bool,screenAudio: null == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as bool,customVideo: null == customVideo ? _self._customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,customAudio: null == customAudio ? _self._customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}


}


/// @nodoc
mixin _$CanReceiveMediaPermissionPartial {

 bool? get camera; bool? get microphone; bool? get screenVideo; bool? get screenAudio; Map<String, bool>? get customVideo; Map<String, bool>? get customAudio;
/// Create a copy of CanReceiveMediaPermissionPartial
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionPartialCopyWith<CanReceiveMediaPermissionPartial> get copyWith => _$CanReceiveMediaPermissionPartialCopyWithImpl<CanReceiveMediaPermissionPartial>(this as CanReceiveMediaPermissionPartial, _$identity);

  /// Serializes this CanReceiveMediaPermissionPartial to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CanReceiveMediaPermissionPartial;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanReceiveMediaPermissionPartial&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.screenVideo, _this.screenVideo) || other.screenVideo == _this.screenVideo)&&(identical(other.screenAudio, _this.screenAudio) || other.screenAudio == _this.screenAudio)&&const DeepCollectionEquality().equals(other.customVideo, _this.customVideo)&&const DeepCollectionEquality().equals(other.customAudio, _this.customAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CanReceiveMediaPermissionPartial;
  return Object.hash(runtimeType,_this.camera,_this.microphone,_this.screenVideo,_this.screenAudio,const DeepCollectionEquality().hash(_this.customVideo),const DeepCollectionEquality().hash(_this.customAudio));
}

@override
String toString() {
  final _this = this as CanReceiveMediaPermissionPartial;
  return 'CanReceiveMediaPermissionPartial(camera: ${_this.camera}, microphone: ${_this.microphone}, screenVideo: ${_this.screenVideo}, screenAudio: ${_this.screenAudio}, customVideo: ${_this.customVideo}, customAudio: ${_this.customAudio})';
}


}

/// @nodoc
abstract mixin class $CanReceiveMediaPermissionPartialCopyWith<$Res>  {
  factory $CanReceiveMediaPermissionPartialCopyWith(CanReceiveMediaPermissionPartial value, $Res Function(CanReceiveMediaPermissionPartial) _then) = _$CanReceiveMediaPermissionPartialCopyWithImpl;
@useResult
$Res call({
 bool? camera, bool? microphone, bool? screenVideo, bool? screenAudio, Map<String, bool>? customVideo, Map<String, bool>? customAudio
});




}
/// @nodoc
class _$CanReceiveMediaPermissionPartialCopyWithImpl<$Res>
    implements $CanReceiveMediaPermissionPartialCopyWith<$Res> {
  _$CanReceiveMediaPermissionPartialCopyWithImpl(this._self, this._then);

  final CanReceiveMediaPermissionPartial _self;
  final $Res Function(CanReceiveMediaPermissionPartial) _then;

/// Create a copy of CanReceiveMediaPermissionPartial
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? camera = freezed,Object? microphone = freezed,Object? screenVideo = freezed,Object? screenAudio = freezed,Object? customVideo = freezed,Object? customAudio = freezed,}) {
  return _then(CanReceiveMediaPermissionPartial(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool?,screenVideo: freezed == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as bool?,screenAudio: freezed == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as bool?,customVideo: freezed == customVideo ? _self.customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,customAudio: freezed == customAudio ? _self.customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CanReceiveMediaPermissionPartial].
extension CanReceiveMediaPermissionPartialPatterns on CanReceiveMediaPermissionPartial {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CanReceiveMediaPermissionPartial value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CanReceiveMediaPermissionPartial value)  $default,){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CanReceiveMediaPermissionPartial value)?  $default,){
final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? camera,  bool? microphone,  bool? screenVideo,  bool? screenAudio,  Map<String, bool>? customVideo,  Map<String, bool>? customAudio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? camera,  bool? microphone,  bool? screenVideo,  bool? screenAudio,  Map<String, bool>? customVideo,  Map<String, bool>? customAudio)  $default,) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial():
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? camera,  bool? microphone,  bool? screenVideo,  bool? screenAudio,  Map<String, bool>? customVideo,  Map<String, bool>? customAudio)?  $default,) {final _that = this;
switch (_that) {
case _CanReceiveMediaPermissionPartial() when $default != null:
return $default(_that.camera,_that.microphone,_that.screenVideo,_that.screenAudio,_that.customVideo,_that.customAudio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CanReceiveMediaPermissionPartial implements CanReceiveMediaPermissionPartial {
  const _CanReceiveMediaPermissionPartial({this.camera, this.microphone, this.screenVideo, this.screenAudio,  Map<String, bool>? customVideo,  Map<String, bool>? customAudio}): _customVideo = customVideo,_customAudio = customAudio;
  factory _CanReceiveMediaPermissionPartial.fromJson(Map<String, dynamic> json) => _$CanReceiveMediaPermissionPartialFromJson(json);

@override final  bool? camera;
@override final  bool? microphone;
@override final  bool? screenVideo;
@override final  bool? screenAudio;
 final  Map<String, bool>? _customVideo;
@override Map<String, bool>? get customVideo {
  final value = _customVideo;
  if (value == null) return null;
  if (_customVideo is EqualUnmodifiableMapView) return _customVideo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, bool>? _customAudio;
@override Map<String, bool>? get customAudio {
  final value = _customAudio;
  if (value == null) return null;
  if (_customAudio is EqualUnmodifiableMapView) return _customAudio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of CanReceiveMediaPermissionPartial
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanReceiveMediaPermissionPartialCopyWith<_CanReceiveMediaPermissionPartial> get copyWith => __$CanReceiveMediaPermissionPartialCopyWithImpl<_CanReceiveMediaPermissionPartial>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanReceiveMediaPermissionPartialToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanReceiveMediaPermissionPartial&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.screenVideo, screenVideo) || other.screenVideo == screenVideo)&&(identical(other.screenAudio, screenAudio) || other.screenAudio == screenAudio)&&const DeepCollectionEquality().equals(other.customVideo, _customVideo)&&const DeepCollectionEquality().equals(other.customAudio, _customAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,camera,microphone,screenVideo,screenAudio,const DeepCollectionEquality().hash(_customVideo),const DeepCollectionEquality().hash(_customAudio));
}

@override
String toString() {
    return 'CanReceiveMediaPermissionPartial(camera: $camera, microphone: $microphone, screenVideo: $screenVideo, screenAudio: $screenAudio, customVideo: $customVideo, customAudio: $customAudio)';
}


}

/// @nodoc
abstract mixin class _$CanReceiveMediaPermissionPartialCopyWith<$Res> implements $CanReceiveMediaPermissionPartialCopyWith<$Res> {
  factory _$CanReceiveMediaPermissionPartialCopyWith(_CanReceiveMediaPermissionPartial value, $Res Function(_CanReceiveMediaPermissionPartial) _then) = __$CanReceiveMediaPermissionPartialCopyWithImpl;
@override @useResult
$Res call({
 bool? camera, bool? microphone, bool? screenVideo, bool? screenAudio, Map<String, bool>? customVideo, Map<String, bool>? customAudio
});




}
/// @nodoc
class __$CanReceiveMediaPermissionPartialCopyWithImpl<$Res>
    implements _$CanReceiveMediaPermissionPartialCopyWith<$Res> {
  __$CanReceiveMediaPermissionPartialCopyWithImpl(this._self, this._then);

  final _CanReceiveMediaPermissionPartial _self;
  final $Res Function(_CanReceiveMediaPermissionPartial) _then;

/// Create a copy of CanReceiveMediaPermissionPartial
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? camera = freezed,Object? microphone = freezed,Object? screenVideo = freezed,Object? screenAudio = freezed,Object? customVideo = freezed,Object? customAudio = freezed,}) {
  return _then(_CanReceiveMediaPermissionPartial(
camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool?,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool?,screenVideo: freezed == screenVideo ? _self.screenVideo : screenVideo // ignore: cast_nullable_to_non_nullable
as bool?,screenAudio: freezed == screenAudio ? _self.screenAudio : screenAudio // ignore: cast_nullable_to_non_nullable
as bool?,customVideo: freezed == customVideo ? _self._customVideo : customVideo // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,customAudio: freezed == customAudio ? _self._customAudio : customAudio // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,
  ));
}


}

/// @nodoc
mixin _$RemoteParticipantSettingsUpdatesById {

 Map<ParticipantId, RemoteParticipantUpdate> get updates;



@override
bool operator ==(Object other) {
  final _this = this as RemoteParticipantSettingsUpdatesById;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteParticipantSettingsUpdatesById&&const DeepCollectionEquality().equals(other.updates, _this.updates));
}


@override
int get hashCode {
  final _this = this as RemoteParticipantSettingsUpdatesById;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.updates));
}

@override
String toString() {
  final _this = this as RemoteParticipantSettingsUpdatesById;
  return 'RemoteParticipantSettingsUpdatesById(updates: ${_this.updates})';
}


}




/// Adds pattern-matching-related methods to [RemoteParticipantSettingsUpdatesById].
extension RemoteParticipantSettingsUpdatesByIdPatterns on RemoteParticipantSettingsUpdatesById {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RemoteParticipantSettingsUpdatesById value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RemoteParticipantSettingsUpdatesById value)  set,}){
final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RemoteParticipantSettingsUpdatesById value)?  set,}){
final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<ParticipantId, RemoteParticipantUpdate> updates)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById() when set != null:
return set(_that.updates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<ParticipantId, RemoteParticipantUpdate> updates)  set,}) {final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById():
return set(_that.updates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<ParticipantId, RemoteParticipantUpdate> updates)?  set,}) {final _that = this;
switch (_that) {
case _RemoteParticipantSettingsUpdatesById() when set != null:
return set(_that.updates);case _:
  return null;

}
}

}

/// @nodoc


class _RemoteParticipantSettingsUpdatesById extends RemoteParticipantSettingsUpdatesById {
  const _RemoteParticipantSettingsUpdatesById({required  Map<ParticipantId, RemoteParticipantUpdate> updates}): _updates = updates,super._();
  

 final  Map<ParticipantId, RemoteParticipantUpdate> _updates;
@override Map<ParticipantId, RemoteParticipantUpdate> get updates {
  if (_updates is EqualUnmodifiableMapView) return _updates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_updates);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteParticipantSettingsUpdatesById&&const DeepCollectionEquality().equals(other.updates, _updates));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_updates));
}

@override
String toString() {
    return 'RemoteParticipantSettingsUpdatesById.set(updates: $updates)';
}


}




/// @nodoc
mixin _$RemoteParticipantUpdate {

/// A desired update to a remote participant's permissions.
 Update<ParticipantPermissionsUpdate>? get permissions;/// A desired update to a remote participant's input enabled states.
 RemoteInputsEnabledUpdate? get inputsEnabled;
/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoteParticipantUpdateCopyWith<RemoteParticipantUpdate> get copyWith => _$RemoteParticipantUpdateCopyWithImpl<RemoteParticipantUpdate>(this as RemoteParticipantUpdate, _$identity);

  /// Serializes this RemoteParticipantUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RemoteParticipantUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteParticipantUpdate&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions)&&(identical(other.inputsEnabled, _this.inputsEnabled) || other.inputsEnabled == _this.inputsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RemoteParticipantUpdate;
  return Object.hash(runtimeType,_this.permissions,_this.inputsEnabled);
}

@override
String toString() {
  final _this = this as RemoteParticipantUpdate;
  return 'RemoteParticipantUpdate(permissions: ${_this.permissions}, inputsEnabled: ${_this.inputsEnabled})';
}


}

/// @nodoc
abstract mixin class $RemoteParticipantUpdateCopyWith<$Res>  {
  factory $RemoteParticipantUpdateCopyWith(RemoteParticipantUpdate value, $Res Function(RemoteParticipantUpdate) _then) = _$RemoteParticipantUpdateCopyWithImpl;
@useResult
$Res call({
 Update<ParticipantPermissionsUpdate>? permissions, RemoteInputsEnabledUpdate? inputsEnabled
});


$RemoteInputsEnabledUpdateCopyWith<$Res>? get inputsEnabled;

}
/// @nodoc
class _$RemoteParticipantUpdateCopyWithImpl<$Res>
    implements $RemoteParticipantUpdateCopyWith<$Res> {
  _$RemoteParticipantUpdateCopyWithImpl(this._self, this._then);

  final RemoteParticipantUpdate _self;
  final $Res Function(RemoteParticipantUpdate) _then;

/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? permissions = freezed,Object? inputsEnabled = freezed,}) {
  return _then(RemoteParticipantUpdate.set(
permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Update<ParticipantPermissionsUpdate>?,inputsEnabled: freezed == inputsEnabled ? _self.inputsEnabled : inputsEnabled // ignore: cast_nullable_to_non_nullable
as RemoteInputsEnabledUpdate?,
  ));
}
/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemoteInputsEnabledUpdateCopyWith<$Res>? get inputsEnabled {
    if (_self.inputsEnabled == null) {
    return null;
  }

  return $RemoteInputsEnabledUpdateCopyWith<$Res>(_self.inputsEnabled!, (value) {
    return _then(_self.copyWith(inputsEnabled: value));
  });
}
}


/// Adds pattern-matching-related methods to [RemoteParticipantUpdate].
extension RemoteParticipantUpdatePatterns on RemoteParticipantUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RemoteParticipantUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoteParticipantUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RemoteParticipantUpdate value)  set,}){
final _that = this;
switch (_that) {
case _RemoteParticipantUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RemoteParticipantUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _RemoteParticipantUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<ParticipantPermissionsUpdate>? permissions,  RemoteInputsEnabledUpdate? inputsEnabled)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoteParticipantUpdate() when set != null:
return set(_that.permissions,_that.inputsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<ParticipantPermissionsUpdate>? permissions,  RemoteInputsEnabledUpdate? inputsEnabled)  set,}) {final _that = this;
switch (_that) {
case _RemoteParticipantUpdate():
return set(_that.permissions,_that.inputsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<ParticipantPermissionsUpdate>? permissions,  RemoteInputsEnabledUpdate? inputsEnabled)?  set,}) {final _that = this;
switch (_that) {
case _RemoteParticipantUpdate() when set != null:
return set(_that.permissions,_that.inputsEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _RemoteParticipantUpdate implements RemoteParticipantUpdate {
  const _RemoteParticipantUpdate({this.permissions, this.inputsEnabled});
  

/// A desired update to a remote participant's permissions.
@override final  Update<ParticipantPermissionsUpdate>? permissions;
/// A desired update to a remote participant's input enabled states.
@override final  RemoteInputsEnabledUpdate? inputsEnabled;

/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteParticipantUpdateCopyWith<_RemoteParticipantUpdate> get copyWith => __$RemoteParticipantUpdateCopyWithImpl<_RemoteParticipantUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemoteParticipantUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteParticipantUpdate&&(identical(other.permissions, permissions) || other.permissions == permissions)&&(identical(other.inputsEnabled, inputsEnabled) || other.inputsEnabled == inputsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,permissions,inputsEnabled);
}

@override
String toString() {
    return 'RemoteParticipantUpdate.set(permissions: $permissions, inputsEnabled: $inputsEnabled)';
}


}

/// @nodoc
abstract mixin class _$RemoteParticipantUpdateCopyWith<$Res> implements $RemoteParticipantUpdateCopyWith<$Res> {
  factory _$RemoteParticipantUpdateCopyWith(_RemoteParticipantUpdate value, $Res Function(_RemoteParticipantUpdate) _then) = __$RemoteParticipantUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<ParticipantPermissionsUpdate>? permissions, RemoteInputsEnabledUpdate? inputsEnabled
});


@override $RemoteInputsEnabledUpdateCopyWith<$Res>? get inputsEnabled;

}
/// @nodoc
class __$RemoteParticipantUpdateCopyWithImpl<$Res>
    implements _$RemoteParticipantUpdateCopyWith<$Res> {
  __$RemoteParticipantUpdateCopyWithImpl(this._self, this._then);

  final _RemoteParticipantUpdate _self;
  final $Res Function(_RemoteParticipantUpdate) _then;

/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? permissions = freezed,Object? inputsEnabled = freezed,}) {
  return _then(_RemoteParticipantUpdate(
permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Update<ParticipantPermissionsUpdate>?,inputsEnabled: freezed == inputsEnabled ? _self.inputsEnabled : inputsEnabled // ignore: cast_nullable_to_non_nullable
as RemoteInputsEnabledUpdate?,
  ));
}

/// Create a copy of RemoteParticipantUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemoteInputsEnabledUpdateCopyWith<$Res>? get inputsEnabled {
    if (_self.inputsEnabled == null) {
    return null;
  }

  return $RemoteInputsEnabledUpdateCopyWith<$Res>(_self.inputsEnabled!, (value) {
    return _then(_self.copyWith(inputsEnabled: value));
  });
}
}

/// @nodoc
mixin _$ParticipantPermissionsUpdate {

/// Whether the participant has presence (i.e. whether they show up in others' participants()).
 Update<bool>? get hasPresence;/// The kinds of media the participant is allowed to send.
 Update<Set<CanSendPermission>>? get canSend;/// The kinds of admin tasks the participant is allowed to do.
 Update<Set<CanAdminPermission>>? get canAdmin;/// Which media a participant is allowed to receive.
 Update<CanReceivePermissionUpdate>? get canReceive;
/// Create a copy of ParticipantPermissionsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantPermissionsUpdateCopyWith<ParticipantPermissionsUpdate> get copyWith => _$ParticipantPermissionsUpdateCopyWithImpl<ParticipantPermissionsUpdate>(this as ParticipantPermissionsUpdate, _$identity);

  /// Serializes this ParticipantPermissionsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantPermissionsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantPermissionsUpdate&&(identical(other.hasPresence, _this.hasPresence) || other.hasPresence == _this.hasPresence)&&(identical(other.canSend, _this.canSend) || other.canSend == _this.canSend)&&(identical(other.canAdmin, _this.canAdmin) || other.canAdmin == _this.canAdmin)&&(identical(other.canReceive, _this.canReceive) || other.canReceive == _this.canReceive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantPermissionsUpdate;
  return Object.hash(runtimeType,_this.hasPresence,_this.canSend,_this.canAdmin,_this.canReceive);
}

@override
String toString() {
  final _this = this as ParticipantPermissionsUpdate;
  return 'ParticipantPermissionsUpdate(hasPresence: ${_this.hasPresence}, canSend: ${_this.canSend}, canAdmin: ${_this.canAdmin}, canReceive: ${_this.canReceive})';
}


}

/// @nodoc
abstract mixin class $ParticipantPermissionsUpdateCopyWith<$Res>  {
  factory $ParticipantPermissionsUpdateCopyWith(ParticipantPermissionsUpdate value, $Res Function(ParticipantPermissionsUpdate) _then) = _$ParticipantPermissionsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<bool>? hasPresence, Update<Set<CanSendPermission>>? canSend, Update<Set<CanAdminPermission>>? canAdmin, Update<CanReceivePermissionUpdate>? canReceive
});




}
/// @nodoc
class _$ParticipantPermissionsUpdateCopyWithImpl<$Res>
    implements $ParticipantPermissionsUpdateCopyWith<$Res> {
  _$ParticipantPermissionsUpdateCopyWithImpl(this._self, this._then);

  final ParticipantPermissionsUpdate _self;
  final $Res Function(ParticipantPermissionsUpdate) _then;

/// Create a copy of ParticipantPermissionsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasPresence = freezed,Object? canSend = freezed,Object? canAdmin = freezed,Object? canReceive = freezed,}) {
  return _then(ParticipantPermissionsUpdate.set(
hasPresence: freezed == hasPresence ? _self.hasPresence : hasPresence // ignore: cast_nullable_to_non_nullable
as Update<bool>?,canSend: freezed == canSend ? _self.canSend : canSend // ignore: cast_nullable_to_non_nullable
as Update<Set<CanSendPermission>>?,canAdmin: freezed == canAdmin ? _self.canAdmin : canAdmin // ignore: cast_nullable_to_non_nullable
as Update<Set<CanAdminPermission>>?,canReceive: freezed == canReceive ? _self.canReceive : canReceive // ignore: cast_nullable_to_non_nullable
as Update<CanReceivePermissionUpdate>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ParticipantPermissionsUpdate].
extension ParticipantPermissionsUpdatePatterns on ParticipantPermissionsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ParticipantPermissionsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ParticipantPermissionsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ParticipantPermissionsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<bool>? hasPresence,  Update<Set<CanSendPermission>>? canSend,  Update<Set<CanAdminPermission>>? canAdmin,  Update<CanReceivePermissionUpdate>? canReceive)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate() when set != null:
return set(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<bool>? hasPresence,  Update<Set<CanSendPermission>>? canSend,  Update<Set<CanAdminPermission>>? canAdmin,  Update<CanReceivePermissionUpdate>? canReceive)  set,}) {final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate():
return set(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<bool>? hasPresence,  Update<Set<CanSendPermission>>? canSend,  Update<Set<CanAdminPermission>>? canAdmin,  Update<CanReceivePermissionUpdate>? canReceive)?  set,}) {final _that = this;
switch (_that) {
case _ParticipantPermissionsUpdate() when set != null:
return set(_that.hasPresence,_that.canSend,_that.canAdmin,_that.canReceive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _ParticipantPermissionsUpdate implements ParticipantPermissionsUpdate {
  const _ParticipantPermissionsUpdate({this.hasPresence, this.canSend, this.canAdmin, this.canReceive});
  

/// Whether the participant has presence (i.e. whether they show up in others' participants()).
@override final  Update<bool>? hasPresence;
/// The kinds of media the participant is allowed to send.
@override final  Update<Set<CanSendPermission>>? canSend;
/// The kinds of admin tasks the participant is allowed to do.
@override final  Update<Set<CanAdminPermission>>? canAdmin;
/// Which media a participant is allowed to receive.
@override final  Update<CanReceivePermissionUpdate>? canReceive;

/// Create a copy of ParticipantPermissionsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantPermissionsUpdateCopyWith<_ParticipantPermissionsUpdate> get copyWith => __$ParticipantPermissionsUpdateCopyWithImpl<_ParticipantPermissionsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantPermissionsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantPermissionsUpdate&&(identical(other.hasPresence, hasPresence) || other.hasPresence == hasPresence)&&(identical(other.canSend, canSend) || other.canSend == canSend)&&(identical(other.canAdmin, canAdmin) || other.canAdmin == canAdmin)&&(identical(other.canReceive, canReceive) || other.canReceive == canReceive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hasPresence,canSend,canAdmin,canReceive);
}

@override
String toString() {
    return 'ParticipantPermissionsUpdate.set(hasPresence: $hasPresence, canSend: $canSend, canAdmin: $canAdmin, canReceive: $canReceive)';
}


}

/// @nodoc
abstract mixin class _$ParticipantPermissionsUpdateCopyWith<$Res> implements $ParticipantPermissionsUpdateCopyWith<$Res> {
  factory _$ParticipantPermissionsUpdateCopyWith(_ParticipantPermissionsUpdate value, $Res Function(_ParticipantPermissionsUpdate) _then) = __$ParticipantPermissionsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<bool>? hasPresence, Update<Set<CanSendPermission>>? canSend, Update<Set<CanAdminPermission>>? canAdmin, Update<CanReceivePermissionUpdate>? canReceive
});




}
/// @nodoc
class __$ParticipantPermissionsUpdateCopyWithImpl<$Res>
    implements _$ParticipantPermissionsUpdateCopyWith<$Res> {
  __$ParticipantPermissionsUpdateCopyWithImpl(this._self, this._then);

  final _ParticipantPermissionsUpdate _self;
  final $Res Function(_ParticipantPermissionsUpdate) _then;

/// Create a copy of ParticipantPermissionsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasPresence = freezed,Object? canSend = freezed,Object? canAdmin = freezed,Object? canReceive = freezed,}) {
  return _then(_ParticipantPermissionsUpdate(
hasPresence: freezed == hasPresence ? _self.hasPresence : hasPresence // ignore: cast_nullable_to_non_nullable
as Update<bool>?,canSend: freezed == canSend ? _self.canSend : canSend // ignore: cast_nullable_to_non_nullable
as Update<Set<CanSendPermission>>?,canAdmin: freezed == canAdmin ? _self.canAdmin : canAdmin // ignore: cast_nullable_to_non_nullable
as Update<Set<CanAdminPermission>>?,canReceive: freezed == canReceive ? _self.canReceive : canReceive // ignore: cast_nullable_to_non_nullable
as Update<CanReceivePermissionUpdate>?,
  ));
}


}

/// @nodoc
mixin _$RemoteInputsEnabledUpdate {

/// Whether to mute or unmute a remote participant's microphone.
 bool? get microphone;/// Whether to mute or unmute a remote participant's camera.
 bool? get camera;/// Whether to stop a remote participant's screen share (only `false` is supported).
 bool? get screenShare;
/// Create a copy of RemoteInputsEnabledUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoteInputsEnabledUpdateCopyWith<RemoteInputsEnabledUpdate> get copyWith => _$RemoteInputsEnabledUpdateCopyWithImpl<RemoteInputsEnabledUpdate>(this as RemoteInputsEnabledUpdate, _$identity);

  /// Serializes this RemoteInputsEnabledUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RemoteInputsEnabledUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteInputsEnabledUpdate&&(identical(other.microphone, _this.microphone) || other.microphone == _this.microphone)&&(identical(other.camera, _this.camera) || other.camera == _this.camera)&&(identical(other.screenShare, _this.screenShare) || other.screenShare == _this.screenShare));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RemoteInputsEnabledUpdate;
  return Object.hash(runtimeType,_this.microphone,_this.camera,_this.screenShare);
}

@override
String toString() {
  final _this = this as RemoteInputsEnabledUpdate;
  return 'RemoteInputsEnabledUpdate(microphone: ${_this.microphone}, camera: ${_this.camera}, screenShare: ${_this.screenShare})';
}


}

/// @nodoc
abstract mixin class $RemoteInputsEnabledUpdateCopyWith<$Res>  {
  factory $RemoteInputsEnabledUpdateCopyWith(RemoteInputsEnabledUpdate value, $Res Function(RemoteInputsEnabledUpdate) _then) = _$RemoteInputsEnabledUpdateCopyWithImpl;
@useResult
$Res call({
 bool? microphone, bool? camera, bool? screenShare
});




}
/// @nodoc
class _$RemoteInputsEnabledUpdateCopyWithImpl<$Res>
    implements $RemoteInputsEnabledUpdateCopyWith<$Res> {
  _$RemoteInputsEnabledUpdateCopyWithImpl(this._self, this._then);

  final RemoteInputsEnabledUpdate _self;
  final $Res Function(RemoteInputsEnabledUpdate) _then;

/// Create a copy of RemoteInputsEnabledUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? microphone = freezed,Object? camera = freezed,Object? screenShare = freezed,}) {
  return _then(RemoteInputsEnabledUpdate.set(
microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool?,screenShare: freezed == screenShare ? _self.screenShare : screenShare // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [RemoteInputsEnabledUpdate].
extension RemoteInputsEnabledUpdatePatterns on RemoteInputsEnabledUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RemoteInputsEnabledUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RemoteInputsEnabledUpdate value)  set,}){
final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RemoteInputsEnabledUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? microphone,  bool? camera,  bool? screenShare)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate() when set != null:
return set(_that.microphone,_that.camera,_that.screenShare);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? microphone,  bool? camera,  bool? screenShare)  set,}) {final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate():
return set(_that.microphone,_that.camera,_that.screenShare);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? microphone,  bool? camera,  bool? screenShare)?  set,}) {final _that = this;
switch (_that) {
case _RemoteInputsEnabledUpdate() when set != null:
return set(_that.microphone,_that.camera,_that.screenShare);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _RemoteInputsEnabledUpdate with WithToJson implements RemoteInputsEnabledUpdate {
  const _RemoteInputsEnabledUpdate({this.microphone, this.camera, this.screenShare});
  

/// Whether to mute or unmute a remote participant's microphone.
@override final  bool? microphone;
/// Whether to mute or unmute a remote participant's camera.
@override final  bool? camera;
/// Whether to stop a remote participant's screen share (only `false` is supported).
@override final  bool? screenShare;

/// Create a copy of RemoteInputsEnabledUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteInputsEnabledUpdateCopyWith<_RemoteInputsEnabledUpdate> get copyWith => __$RemoteInputsEnabledUpdateCopyWithImpl<_RemoteInputsEnabledUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemoteInputsEnabledUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteInputsEnabledUpdate&&(identical(other.microphone, microphone) || other.microphone == microphone)&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.screenShare, screenShare) || other.screenShare == screenShare));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,microphone,camera,screenShare);
}

@override
String toString() {
    return 'RemoteInputsEnabledUpdate.set(microphone: $microphone, camera: $camera, screenShare: $screenShare)';
}


}

/// @nodoc
abstract mixin class _$RemoteInputsEnabledUpdateCopyWith<$Res> implements $RemoteInputsEnabledUpdateCopyWith<$Res> {
  factory _$RemoteInputsEnabledUpdateCopyWith(_RemoteInputsEnabledUpdate value, $Res Function(_RemoteInputsEnabledUpdate) _then) = __$RemoteInputsEnabledUpdateCopyWithImpl;
@override @useResult
$Res call({
 bool? microphone, bool? camera, bool? screenShare
});




}
/// @nodoc
class __$RemoteInputsEnabledUpdateCopyWithImpl<$Res>
    implements _$RemoteInputsEnabledUpdateCopyWith<$Res> {
  __$RemoteInputsEnabledUpdateCopyWithImpl(this._self, this._then);

  final _RemoteInputsEnabledUpdate _self;
  final $Res Function(_RemoteInputsEnabledUpdate) _then;

/// Create a copy of RemoteInputsEnabledUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? microphone = freezed,Object? camera = freezed,Object? screenShare = freezed,}) {
  return _then(_RemoteInputsEnabledUpdate(
microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as bool?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool?,screenShare: freezed == screenShare ? _self.screenShare : screenShare // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc
mixin _$CanReceivePermissionUpdate {

/// Which media the participant should be permitted to receive from any remote participant.
///
/// For a given remote participant, the setting for each piece of media may be overridden by a
/// corresponding setting in `byUserId` or `byParticipantId`.
 CanReceiveMediaPermissionFull? get base;/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
 Map<String, CanReceiveMediaPermissionPartial>? get byUserId;/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
 Map<String, CanReceiveMediaPermissionPartial>? get byParticipantId;
/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanReceivePermissionUpdateCopyWith<CanReceivePermissionUpdate> get copyWith => _$CanReceivePermissionUpdateCopyWithImpl<CanReceivePermissionUpdate>(this as CanReceivePermissionUpdate, _$identity);

  /// Serializes this CanReceivePermissionUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CanReceivePermissionUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanReceivePermissionUpdate&&(identical(other.base, _this.base) || other.base == _this.base)&&const DeepCollectionEquality().equals(other.byUserId, _this.byUserId)&&const DeepCollectionEquality().equals(other.byParticipantId, _this.byParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CanReceivePermissionUpdate;
  return Object.hash(runtimeType,_this.base,const DeepCollectionEquality().hash(_this.byUserId),const DeepCollectionEquality().hash(_this.byParticipantId));
}

@override
String toString() {
  final _this = this as CanReceivePermissionUpdate;
  return 'CanReceivePermissionUpdate(base: ${_this.base}, byUserId: ${_this.byUserId}, byParticipantId: ${_this.byParticipantId})';
}


}

/// @nodoc
abstract mixin class $CanReceivePermissionUpdateCopyWith<$Res>  {
  factory $CanReceivePermissionUpdateCopyWith(CanReceivePermissionUpdate value, $Res Function(CanReceivePermissionUpdate) _then) = _$CanReceivePermissionUpdateCopyWithImpl;
@useResult
$Res call({
 CanReceiveMediaPermissionFull? base, Map<String, CanReceiveMediaPermissionPartial>? byUserId, Map<String, CanReceiveMediaPermissionPartial>? byParticipantId
});


$CanReceiveMediaPermissionFullCopyWith<$Res>? get base;

}
/// @nodoc
class _$CanReceivePermissionUpdateCopyWithImpl<$Res>
    implements $CanReceivePermissionUpdateCopyWith<$Res> {
  _$CanReceivePermissionUpdateCopyWithImpl(this._self, this._then);

  final CanReceivePermissionUpdate _self;
  final $Res Function(CanReceivePermissionUpdate) _then;

/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = freezed,Object? byUserId = freezed,Object? byParticipantId = freezed,}) {
  return _then(CanReceivePermissionUpdate.set(
base: freezed == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as CanReceiveMediaPermissionFull?,byUserId: freezed == byUserId ? _self.byUserId : byUserId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,byParticipantId: freezed == byParticipantId ? _self.byParticipantId : byParticipantId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,
  ));
}
/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionFullCopyWith<$Res>? get base {
    if (_self.base == null) {
    return null;
  }

  return $CanReceiveMediaPermissionFullCopyWith<$Res>(_self.base!, (value) {
    return _then(_self.copyWith(base: value));
  });
}
}


/// Adds pattern-matching-related methods to [CanReceivePermissionUpdate].
extension CanReceivePermissionUpdatePatterns on CanReceivePermissionUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CanReceivePermissionUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CanReceivePermissionUpdate value)  set,}){
final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CanReceivePermissionUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CanReceiveMediaPermissionFull? base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate() when set != null:
return set(_that.base,_that.byUserId,_that.byParticipantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CanReceiveMediaPermissionFull? base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)  set,}) {final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate():
return set(_that.base,_that.byUserId,_that.byParticipantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CanReceiveMediaPermissionFull? base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId)?  set,}) {final _that = this;
switch (_that) {
case _CanReceivePermissionUpdate() when set != null:
return set(_that.base,_that.byUserId,_that.byParticipantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _CanReceivePermissionUpdate implements CanReceivePermissionUpdate {
  const _CanReceivePermissionUpdate({this.base,  Map<String, CanReceiveMediaPermissionPartial>? byUserId,  Map<String, CanReceiveMediaPermissionPartial>? byParticipantId}): _byUserId = byUserId,_byParticipantId = byParticipantId;
  

/// Which media the participant should be permitted to receive from any remote participant.
///
/// For a given remote participant, the setting for each piece of media may be overridden by a
/// corresponding setting in `byUserId` or `byParticipantId`.
@override final  CanReceiveMediaPermissionFull? base;
/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
 final  Map<String, CanReceiveMediaPermissionPartial>? _byUserId;
/// A mapping between remote `userId`s and the media the local participant should be permitted to
/// receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base`.
@override Map<String, CanReceiveMediaPermissionPartial>? get byUserId {
  final value = _byUserId;
  if (value == null) return null;
  if (_byUserId is EqualUnmodifiableMapView) return _byUserId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
 final  Map<String, CanReceiveMediaPermissionPartial>? _byParticipantId;
/// A mapping between remote participant IDs and the media the local participant should be
/// permitted to receive from that participant.
///
/// For a given remote participant, the setting for each piece of media provided here overrides
/// the corresponding setting in `base` and `byUserId`.
@override Map<String, CanReceiveMediaPermissionPartial>? get byParticipantId {
  final value = _byParticipantId;
  if (value == null) return null;
  if (_byParticipantId is EqualUnmodifiableMapView) return _byParticipantId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanReceivePermissionUpdateCopyWith<_CanReceivePermissionUpdate> get copyWith => __$CanReceivePermissionUpdateCopyWithImpl<_CanReceivePermissionUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanReceivePermissionUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanReceivePermissionUpdate&&(identical(other.base, base) || other.base == base)&&const DeepCollectionEquality().equals(other.byUserId, _byUserId)&&const DeepCollectionEquality().equals(other.byParticipantId, _byParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,base,const DeepCollectionEquality().hash(_byUserId),const DeepCollectionEquality().hash(_byParticipantId));
}

@override
String toString() {
    return 'CanReceivePermissionUpdate.set(base: $base, byUserId: $byUserId, byParticipantId: $byParticipantId)';
}


}

/// @nodoc
abstract mixin class _$CanReceivePermissionUpdateCopyWith<$Res> implements $CanReceivePermissionUpdateCopyWith<$Res> {
  factory _$CanReceivePermissionUpdateCopyWith(_CanReceivePermissionUpdate value, $Res Function(_CanReceivePermissionUpdate) _then) = __$CanReceivePermissionUpdateCopyWithImpl;
@override @useResult
$Res call({
 CanReceiveMediaPermissionFull? base, Map<String, CanReceiveMediaPermissionPartial>? byUserId, Map<String, CanReceiveMediaPermissionPartial>? byParticipantId
});


@override $CanReceiveMediaPermissionFullCopyWith<$Res>? get base;

}
/// @nodoc
class __$CanReceivePermissionUpdateCopyWithImpl<$Res>
    implements _$CanReceivePermissionUpdateCopyWith<$Res> {
  __$CanReceivePermissionUpdateCopyWithImpl(this._self, this._then);

  final _CanReceivePermissionUpdate _self;
  final $Res Function(_CanReceivePermissionUpdate) _then;

/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = freezed,Object? byUserId = freezed,Object? byParticipantId = freezed,}) {
  return _then(_CanReceivePermissionUpdate(
base: freezed == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as CanReceiveMediaPermissionFull?,byUserId: freezed == byUserId ? _self._byUserId : byUserId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,byParticipantId: freezed == byParticipantId ? _self._byParticipantId : byParticipantId // ignore: cast_nullable_to_non_nullable
as Map<String, CanReceiveMediaPermissionPartial>?,
  ));
}

/// Create a copy of CanReceivePermissionUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CanReceiveMediaPermissionFullCopyWith<$Res>? get base {
    if (_self.base == null) {
    return null;
  }

  return $CanReceiveMediaPermissionFullCopyWith<$Res>(_self.base!, (value) {
    return _then(_self.copyWith(base: value));
  });
}
}

// dart format on
