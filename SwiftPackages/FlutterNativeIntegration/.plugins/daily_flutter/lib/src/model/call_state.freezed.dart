// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
CallStateData _$CallStateDataFromJson(
  Map<String, dynamic> json
) {
        switch (json['state']) {
                  case 'initialized':
          return _CallStateDataInitialized.fromJson(
            json
          );
                case 'joining':
          return _CallStateDataJoining.fromJson(
            json
          );
                case 'joined':
          return _CallStateDataJoined.fromJson(
            json
          );
                case 'leaving':
          return _CallStateDataLeaving.fromJson(
            json
          );
                case 'left':
          return _CallStateDataLeft.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'state',
  'CallStateData',
  'Invalid union type "${json['state']}"!'
);
        }
      
}

/// @nodoc
mixin _$CallStateData {



  /// Serializes this CallStateData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CallStateData);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CallStateData()';
}


}

/// @nodoc
class $CallStateDataCopyWith<$Res>  {
$CallStateDataCopyWith(CallStateData _, $Res Function(CallStateData) __);
}


/// Adds pattern-matching-related methods to [CallStateData].
extension CallStateDataPatterns on CallStateData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CallStateDataInitialized value)?  initialized,TResult Function( _CallStateDataJoining value)?  joining,TResult Function( _CallStateDataJoined value)?  joined,TResult Function( _CallStateDataLeaving value)?  leaving,TResult Function( _CallStateDataLeft value)?  left,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallStateDataInitialized() when initialized != null:
return initialized(_that);case _CallStateDataJoining() when joining != null:
return joining(_that);case _CallStateDataJoined() when joined != null:
return joined(_that);case _CallStateDataLeaving() when leaving != null:
return leaving(_that);case _CallStateDataLeft() when left != null:
return left(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CallStateDataInitialized value)  initialized,required TResult Function( _CallStateDataJoining value)  joining,required TResult Function( _CallStateDataJoined value)  joined,required TResult Function( _CallStateDataLeaving value)  leaving,required TResult Function( _CallStateDataLeft value)  left,}){
final _that = this;
switch (_that) {
case _CallStateDataInitialized():
return initialized(_that);case _CallStateDataJoining():
return joining(_that);case _CallStateDataJoined():
return joined(_that);case _CallStateDataLeaving():
return leaving(_that);case _CallStateDataLeft():
return left(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CallStateDataInitialized value)?  initialized,TResult? Function( _CallStateDataJoining value)?  joining,TResult? Function( _CallStateDataJoined value)?  joined,TResult? Function( _CallStateDataLeaving value)?  leaving,TResult? Function( _CallStateDataLeft value)?  left,}){
final _that = this;
switch (_that) {
case _CallStateDataInitialized() when initialized != null:
return initialized(_that);case _CallStateDataJoining() when joining != null:
return joining(_that);case _CallStateDataJoined() when joined != null:
return joined(_that);case _CallStateDataLeaving() when leaving != null:
return leaving(_that);case _CallStateDataLeft() when left != null:
return left(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialized,TResult Function()?  joining,TResult Function(@JsonKey(name: 'callConfiguration')  CallConfig callConfig)?  joined,TResult Function()?  leaving,TResult Function()?  left,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallStateDataInitialized() when initialized != null:
return initialized();case _CallStateDataJoining() when joining != null:
return joining();case _CallStateDataJoined() when joined != null:
return joined(_that.callConfig);case _CallStateDataLeaving() when leaving != null:
return leaving();case _CallStateDataLeft() when left != null:
return left();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialized,required TResult Function()  joining,required TResult Function(@JsonKey(name: 'callConfiguration')  CallConfig callConfig)  joined,required TResult Function()  leaving,required TResult Function()  left,}) {final _that = this;
switch (_that) {
case _CallStateDataInitialized():
return initialized();case _CallStateDataJoining():
return joining();case _CallStateDataJoined():
return joined(_that.callConfig);case _CallStateDataLeaving():
return leaving();case _CallStateDataLeft():
return left();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialized,TResult? Function()?  joining,TResult? Function(@JsonKey(name: 'callConfiguration')  CallConfig callConfig)?  joined,TResult? Function()?  leaving,TResult? Function()?  left,}) {final _that = this;
switch (_that) {
case _CallStateDataInitialized() when initialized != null:
return initialized();case _CallStateDataJoining() when joining != null:
return joining();case _CallStateDataJoined() when joined != null:
return joined(_that.callConfig);case _CallStateDataLeaving() when leaving != null:
return leaving();case _CallStateDataLeft() when left != null:
return left();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallStateDataInitialized extends CallStateData {
  const _CallStateDataInitialized({ String? $type}): $type = $type ?? 'initialized',super._();
  factory _CallStateDataInitialized.fromJson(Map<String, dynamic> json) => _$CallStateDataInitializedFromJson(json);



@JsonKey(name: 'state')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$CallStateDataInitializedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStateDataInitialized);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CallStateData.initialized()';
}


}




/// @nodoc
@JsonSerializable()

class _CallStateDataJoining extends CallStateData {
  const _CallStateDataJoining({ String? $type}): $type = $type ?? 'joining',super._();
  factory _CallStateDataJoining.fromJson(Map<String, dynamic> json) => _$CallStateDataJoiningFromJson(json);



@JsonKey(name: 'state')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$CallStateDataJoiningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStateDataJoining);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CallStateData.joining()';
}


}




/// @nodoc
@JsonSerializable()

class _CallStateDataJoined extends CallStateData {
  const _CallStateDataJoined({@JsonKey(name: 'callConfiguration') required this.callConfig,  String? $type}): $type = $type ?? 'joined',super._();
  factory _CallStateDataJoined.fromJson(Map<String, dynamic> json) => _$CallStateDataJoinedFromJson(json);

@JsonKey(name: 'callConfiguration') final  CallConfig callConfig;

@JsonKey(name: 'state')
final String $type;


/// Create a copy of CallStateData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallStateDataJoinedCopyWith<_CallStateDataJoined> get copyWith => __$CallStateDataJoinedCopyWithImpl<_CallStateDataJoined>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallStateDataJoinedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStateDataJoined&&(identical(other.callConfig, callConfig) || other.callConfig == callConfig));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callConfig);
}

@override
String toString() {
    return 'CallStateData.joined(callConfig: $callConfig)';
}


}

/// @nodoc
abstract mixin class _$CallStateDataJoinedCopyWith<$Res> implements $CallStateDataCopyWith<$Res> {
  factory _$CallStateDataJoinedCopyWith(_CallStateDataJoined value, $Res Function(_CallStateDataJoined) _then) = __$CallStateDataJoinedCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'callConfiguration') CallConfig callConfig
});


$CallConfigCopyWith<$Res> get callConfig;

}
/// @nodoc
class __$CallStateDataJoinedCopyWithImpl<$Res>
    implements _$CallStateDataJoinedCopyWith<$Res> {
  __$CallStateDataJoinedCopyWithImpl(this._self, this._then);

  final _CallStateDataJoined _self;
  final $Res Function(_CallStateDataJoined) _then;

/// Create a copy of CallStateData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callConfig = null,}) {
  return _then(_CallStateDataJoined(
callConfig: null == callConfig ? _self.callConfig : callConfig // ignore: cast_nullable_to_non_nullable
as CallConfig,
  ));
}

/// Create a copy of CallStateData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallConfigCopyWith<$Res> get callConfig {
  
  return $CallConfigCopyWith<$Res>(_self.callConfig, (value) {
    return _then(_self.copyWith(callConfig: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class _CallStateDataLeaving extends CallStateData {
  const _CallStateDataLeaving({ String? $type}): $type = $type ?? 'leaving',super._();
  factory _CallStateDataLeaving.fromJson(Map<String, dynamic> json) => _$CallStateDataLeavingFromJson(json);



@JsonKey(name: 'state')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$CallStateDataLeavingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStateDataLeaving);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CallStateData.leaving()';
}


}




/// @nodoc
@JsonSerializable()

class _CallStateDataLeft extends CallStateData {
  const _CallStateDataLeft({ String? $type}): $type = $type ?? 'left',super._();
  factory _CallStateDataLeft.fromJson(Map<String, dynamic> json) => _$CallStateDataLeftFromJson(json);



@JsonKey(name: 'state')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$CallStateDataLeftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStateDataLeft);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CallStateData.left()';
}


}





/// @nodoc
mixin _$MeetingSession {

 String? get id;
/// Create a copy of MeetingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingSessionCopyWith<MeetingSession> get copyWith => _$MeetingSessionCopyWithImpl<MeetingSession>(this as MeetingSession, _$identity);

  /// Serializes this MeetingSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeetingSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingSession&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeetingSession;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as MeetingSession;
  return 'MeetingSession(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $MeetingSessionCopyWith<$Res>  {
  factory $MeetingSessionCopyWith(MeetingSession value, $Res Function(MeetingSession) _then) = _$MeetingSessionCopyWithImpl;
@useResult
$Res call({
 String? id
});




}
/// @nodoc
class _$MeetingSessionCopyWithImpl<$Res>
    implements $MeetingSessionCopyWith<$Res> {
  _$MeetingSessionCopyWithImpl(this._self, this._then);

  final MeetingSession _self;
  final $Res Function(MeetingSession) _then;

/// Create a copy of MeetingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,}) {
  return _then(MeetingSession(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingSession].
extension MeetingSessionPatterns on MeetingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingSession value)  $default,){
final _that = this;
switch (_that) {
case _MeetingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingSession value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingSession() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id)  $default,) {final _that = this;
switch (_that) {
case _MeetingSession():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id)?  $default,) {final _that = this;
switch (_that) {
case _MeetingSession() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeetingSession implements MeetingSession {
   _MeetingSession({this.id});
  factory _MeetingSession.fromJson(Map<String, dynamic> json) => _$MeetingSessionFromJson(json);

@override final  String? id;

/// Create a copy of MeetingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingSessionCopyWith<_MeetingSession> get copyWith => __$MeetingSessionCopyWithImpl<_MeetingSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeetingSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingSession&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MeetingSession(id: $id)';
}


}

/// @nodoc
abstract mixin class _$MeetingSessionCopyWith<$Res> implements $MeetingSessionCopyWith<$Res> {
  factory _$MeetingSessionCopyWith(_MeetingSession value, $Res Function(_MeetingSession) _then) = __$MeetingSessionCopyWithImpl;
@override @useResult
$Res call({
 String? id
});




}
/// @nodoc
class __$MeetingSessionCopyWithImpl<$Res>
    implements _$MeetingSessionCopyWith<$Res> {
  __$MeetingSessionCopyWithImpl(this._self, this._then);

  final _MeetingSession _self;
  final $Res Function(_MeetingSession) _then;

/// Create a copy of MeetingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,}) {
  return _then(_MeetingSession(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CallJoinData {

/// The current room's current meeting session.
 MeetingSession get meetingSession;
/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallJoinDataCopyWith<CallJoinData> get copyWith => _$CallJoinDataCopyWithImpl<CallJoinData>(this as CallJoinData, _$identity);

  /// Serializes this CallJoinData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallJoinData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallJoinData&&(identical(other.meetingSession, _this.meetingSession) || other.meetingSession == _this.meetingSession));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallJoinData;
  return Object.hash(runtimeType,_this.meetingSession);
}

@override
String toString() {
  final _this = this as CallJoinData;
  return 'CallJoinData(meetingSession: ${_this.meetingSession})';
}


}

/// @nodoc
abstract mixin class $CallJoinDataCopyWith<$Res>  {
  factory $CallJoinDataCopyWith(CallJoinData value, $Res Function(CallJoinData) _then) = _$CallJoinDataCopyWithImpl;
@useResult
$Res call({
 MeetingSession meetingSession
});


$MeetingSessionCopyWith<$Res> get meetingSession;

}
/// @nodoc
class _$CallJoinDataCopyWithImpl<$Res>
    implements $CallJoinDataCopyWith<$Res> {
  _$CallJoinDataCopyWithImpl(this._self, this._then);

  final CallJoinData _self;
  final $Res Function(CallJoinData) _then;

/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meetingSession = null,}) {
  return _then(CallJoinData(
meetingSession: null == meetingSession ? _self.meetingSession : meetingSession // ignore: cast_nullable_to_non_nullable
as MeetingSession,
  ));
}
/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingSessionCopyWith<$Res> get meetingSession {
  
  return $MeetingSessionCopyWith<$Res>(_self.meetingSession, (value) {
    return _then(_self.copyWith(meetingSession: value));
  });
}
}


/// Adds pattern-matching-related methods to [CallJoinData].
extension CallJoinDataPatterns on CallJoinData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallJoinData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallJoinData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallJoinData value)  $default,){
final _that = this;
switch (_that) {
case _CallJoinData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallJoinData value)?  $default,){
final _that = this;
switch (_that) {
case _CallJoinData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MeetingSession meetingSession)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallJoinData() when $default != null:
return $default(_that.meetingSession);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MeetingSession meetingSession)  $default,) {final _that = this;
switch (_that) {
case _CallJoinData():
return $default(_that.meetingSession);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MeetingSession meetingSession)?  $default,) {final _that = this;
switch (_that) {
case _CallJoinData() when $default != null:
return $default(_that.meetingSession);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallJoinData implements CallJoinData {
   _CallJoinData({required this.meetingSession});
  factory _CallJoinData.fromJson(Map<String, dynamic> json) => _$CallJoinDataFromJson(json);

/// The current room's current meeting session.
@override final  MeetingSession meetingSession;

/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallJoinDataCopyWith<_CallJoinData> get copyWith => __$CallJoinDataCopyWithImpl<_CallJoinData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallJoinDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallJoinData&&(identical(other.meetingSession, meetingSession) || other.meetingSession == meetingSession));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,meetingSession);
}

@override
String toString() {
    return 'CallJoinData(meetingSession: $meetingSession)';
}


}

/// @nodoc
abstract mixin class _$CallJoinDataCopyWith<$Res> implements $CallJoinDataCopyWith<$Res> {
  factory _$CallJoinDataCopyWith(_CallJoinData value, $Res Function(_CallJoinData) _then) = __$CallJoinDataCopyWithImpl;
@override @useResult
$Res call({
 MeetingSession meetingSession
});


@override $MeetingSessionCopyWith<$Res> get meetingSession;

}
/// @nodoc
class __$CallJoinDataCopyWithImpl<$Res>
    implements _$CallJoinDataCopyWith<$Res> {
  __$CallJoinDataCopyWithImpl(this._self, this._then);

  final _CallJoinData _self;
  final $Res Function(_CallJoinData) _then;

/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meetingSession = null,}) {
  return _then(_CallJoinData(
meetingSession: null == meetingSession ? _self.meetingSession : meetingSession // ignore: cast_nullable_to_non_nullable
as MeetingSession,
  ));
}

/// Create a copy of CallJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingSessionCopyWith<$Res> get meetingSession {
  
  return $MeetingSessionCopyWith<$Res>(_self.meetingSession, (value) {
    return _then(_self.copyWith(meetingSession: value));
  });
}
}

// dart format on
