// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClientSettingsUpdate {

 Update<InputSettingsUpdate>? get inputs; Update<PublishingSettingsUpdate>? get publishing;/// Settings for the connection to the SFU. Only used when joining.
 ConnectionSettings? get connection;
/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientSettingsUpdateCopyWith<ClientSettingsUpdate> get copyWith => _$ClientSettingsUpdateCopyWithImpl<ClientSettingsUpdate>(this as ClientSettingsUpdate, _$identity);

  /// Serializes this ClientSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClientSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientSettingsUpdate&&(identical(other.inputs, _this.inputs) || other.inputs == _this.inputs)&&(identical(other.publishing, _this.publishing) || other.publishing == _this.publishing)&&(identical(other.connection, _this.connection) || other.connection == _this.connection));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClientSettingsUpdate;
  return Object.hash(runtimeType,_this.inputs,_this.publishing,_this.connection);
}

@override
String toString() {
  final _this = this as ClientSettingsUpdate;
  return 'ClientSettingsUpdate(inputs: ${_this.inputs}, publishing: ${_this.publishing}, connection: ${_this.connection})';
}


}

/// @nodoc
abstract mixin class $ClientSettingsUpdateCopyWith<$Res>  {
  factory $ClientSettingsUpdateCopyWith(ClientSettingsUpdate value, $Res Function(ClientSettingsUpdate) _then) = _$ClientSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 Update<InputSettingsUpdate>? inputs, Update<PublishingSettingsUpdate>? publishing, ConnectionSettings? connection
});


$ConnectionSettingsCopyWith<$Res>? get connection;

}
/// @nodoc
class _$ClientSettingsUpdateCopyWithImpl<$Res>
    implements $ClientSettingsUpdateCopyWith<$Res> {
  _$ClientSettingsUpdateCopyWithImpl(this._self, this._then);

  final ClientSettingsUpdate _self;
  final $Res Function(ClientSettingsUpdate) _then;

/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inputs = freezed,Object? publishing = freezed,Object? connection = freezed,}) {
  return _then(ClientSettingsUpdate.set(
inputs: freezed == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as Update<InputSettingsUpdate>?,publishing: freezed == publishing ? _self.publishing : publishing // ignore: cast_nullable_to_non_nullable
as Update<PublishingSettingsUpdate>?,connection: freezed == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as ConnectionSettings?,
  ));
}
/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionSettingsCopyWith<$Res>? get connection {
    if (_self.connection == null) {
    return null;
  }

  return $ConnectionSettingsCopyWith<$Res>(_self.connection!, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClientSettingsUpdate].
extension ClientSettingsUpdatePatterns on ClientSettingsUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ClientSettingsUpdate value)?  set,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ClientSettingsUpdate value)  set,}){
final _that = this;
switch (_that) {
case _ClientSettingsUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ClientSettingsUpdate value)?  set,}){
final _that = this;
switch (_that) {
case _ClientSettingsUpdate() when set != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Update<InputSettingsUpdate>? inputs,  Update<PublishingSettingsUpdate>? publishing,  ConnectionSettings? connection)?  set,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientSettingsUpdate() when set != null:
return set(_that.inputs,_that.publishing,_that.connection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Update<InputSettingsUpdate>? inputs,  Update<PublishingSettingsUpdate>? publishing,  ConnectionSettings? connection)  set,}) {final _that = this;
switch (_that) {
case _ClientSettingsUpdate():
return set(_that.inputs,_that.publishing,_that.connection);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Update<InputSettingsUpdate>? inputs,  Update<PublishingSettingsUpdate>? publishing,  ConnectionSettings? connection)?  set,}) {final _that = this;
switch (_that) {
case _ClientSettingsUpdate() when set != null:
return set(_that.inputs,_that.publishing,_that.connection);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _ClientSettingsUpdate implements ClientSettingsUpdate {
  const _ClientSettingsUpdate({this.inputs, this.publishing, this.connection});
  

@override final  Update<InputSettingsUpdate>? inputs;
@override final  Update<PublishingSettingsUpdate>? publishing;
/// Settings for the connection to the SFU. Only used when joining.
@override final  ConnectionSettings? connection;

/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientSettingsUpdateCopyWith<_ClientSettingsUpdate> get copyWith => __$ClientSettingsUpdateCopyWithImpl<_ClientSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientSettingsUpdate&&(identical(other.inputs, inputs) || other.inputs == inputs)&&(identical(other.publishing, publishing) || other.publishing == publishing)&&(identical(other.connection, connection) || other.connection == connection));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inputs,publishing,connection);
}

@override
String toString() {
    return 'ClientSettingsUpdate.set(inputs: $inputs, publishing: $publishing, connection: $connection)';
}


}

/// @nodoc
abstract mixin class _$ClientSettingsUpdateCopyWith<$Res> implements $ClientSettingsUpdateCopyWith<$Res> {
  factory _$ClientSettingsUpdateCopyWith(_ClientSettingsUpdate value, $Res Function(_ClientSettingsUpdate) _then) = __$ClientSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 Update<InputSettingsUpdate>? inputs, Update<PublishingSettingsUpdate>? publishing, ConnectionSettings? connection
});


@override $ConnectionSettingsCopyWith<$Res>? get connection;

}
/// @nodoc
class __$ClientSettingsUpdateCopyWithImpl<$Res>
    implements _$ClientSettingsUpdateCopyWith<$Res> {
  __$ClientSettingsUpdateCopyWithImpl(this._self, this._then);

  final _ClientSettingsUpdate _self;
  final $Res Function(_ClientSettingsUpdate) _then;

/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inputs = freezed,Object? publishing = freezed,Object? connection = freezed,}) {
  return _then(_ClientSettingsUpdate(
inputs: freezed == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as Update<InputSettingsUpdate>?,publishing: freezed == publishing ? _self.publishing : publishing // ignore: cast_nullable_to_non_nullable
as Update<PublishingSettingsUpdate>?,connection: freezed == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as ConnectionSettings?,
  ));
}

/// Create a copy of ClientSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionSettingsCopyWith<$Res>? get connection {
    if (_self.connection == null) {
    return null;
  }

  return $ConnectionSettingsCopyWith<$Res>(_self.connection!, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

/// @nodoc
mixin _$ConnectionSettings {

/// Your expected download bandwidth, in bits/s, between 30000 and 4294967295. The SFU starts
/// its estimate of what it can send you from this value (1000000 by default), which also sets
/// the first target bitrate other participants get.
 int? get initialReceiveBitrate;
/// Create a copy of ConnectionSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionSettingsCopyWith<ConnectionSettings> get copyWith => _$ConnectionSettingsCopyWithImpl<ConnectionSettings>(this as ConnectionSettings, _$identity);

  /// Serializes this ConnectionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionSettings&&(identical(other.initialReceiveBitrate, _this.initialReceiveBitrate) || other.initialReceiveBitrate == _this.initialReceiveBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectionSettings;
  return Object.hash(runtimeType,_this.initialReceiveBitrate);
}

@override
String toString() {
  final _this = this as ConnectionSettings;
  return 'ConnectionSettings(initialReceiveBitrate: ${_this.initialReceiveBitrate})';
}


}

/// @nodoc
abstract mixin class $ConnectionSettingsCopyWith<$Res>  {
  factory $ConnectionSettingsCopyWith(ConnectionSettings value, $Res Function(ConnectionSettings) _then) = _$ConnectionSettingsCopyWithImpl;
@useResult
$Res call({
 int? initialReceiveBitrate
});




}
/// @nodoc
class _$ConnectionSettingsCopyWithImpl<$Res>
    implements $ConnectionSettingsCopyWith<$Res> {
  _$ConnectionSettingsCopyWithImpl(this._self, this._then);

  final ConnectionSettings _self;
  final $Res Function(ConnectionSettings) _then;

/// Create a copy of ConnectionSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialReceiveBitrate = freezed,}) {
  return _then(ConnectionSettings(
initialReceiveBitrate: freezed == initialReceiveBitrate ? _self.initialReceiveBitrate : initialReceiveBitrate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectionSettings].
extension ConnectionSettingsPatterns on ConnectionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectionSettings value)  $default,){
final _that = this;
switch (_that) {
case _ConnectionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? initialReceiveBitrate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectionSettings() when $default != null:
return $default(_that.initialReceiveBitrate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? initialReceiveBitrate)  $default,) {final _that = this;
switch (_that) {
case _ConnectionSettings():
return $default(_that.initialReceiveBitrate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? initialReceiveBitrate)?  $default,) {final _that = this;
switch (_that) {
case _ConnectionSettings() when $default != null:
return $default(_that.initialReceiveBitrate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _ConnectionSettings implements ConnectionSettings {
  const _ConnectionSettings({this.initialReceiveBitrate});
  

/// Your expected download bandwidth, in bits/s, between 30000 and 4294967295. The SFU starts
/// its estimate of what it can send you from this value (1000000 by default), which also sets
/// the first target bitrate other participants get.
@override final  int? initialReceiveBitrate;

/// Create a copy of ConnectionSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectionSettingsCopyWith<_ConnectionSettings> get copyWith => __$ConnectionSettingsCopyWithImpl<_ConnectionSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectionSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectionSettings&&(identical(other.initialReceiveBitrate, initialReceiveBitrate) || other.initialReceiveBitrate == initialReceiveBitrate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,initialReceiveBitrate);
}

@override
String toString() {
    return 'ConnectionSettings(initialReceiveBitrate: $initialReceiveBitrate)';
}


}

/// @nodoc
abstract mixin class _$ConnectionSettingsCopyWith<$Res> implements $ConnectionSettingsCopyWith<$Res> {
  factory _$ConnectionSettingsCopyWith(_ConnectionSettings value, $Res Function(_ConnectionSettings) _then) = __$ConnectionSettingsCopyWithImpl;
@override @useResult
$Res call({
 int? initialReceiveBitrate
});




}
/// @nodoc
class __$ConnectionSettingsCopyWithImpl<$Res>
    implements _$ConnectionSettingsCopyWith<$Res> {
  __$ConnectionSettingsCopyWithImpl(this._self, this._then);

  final _ConnectionSettings _self;
  final $Res Function(_ConnectionSettings) _then;

/// Create a copy of ConnectionSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialReceiveBitrate = freezed,}) {
  return _then(_ConnectionSettings(
initialReceiveBitrate: freezed == initialReceiveBitrate ? _self.initialReceiveBitrate : initialReceiveBitrate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
