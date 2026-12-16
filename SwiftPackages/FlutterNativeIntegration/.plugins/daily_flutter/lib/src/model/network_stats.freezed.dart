// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NetworkStats {

/// In-depth network statistics.
 DetailedNetworkStats get stats;/// A lossy, human-readable quality value representing call quality.
 int get quality;/// A lossy, human-readable quality value representing call quality.
 Threshold get threshold;/// The previous threshold value (if any).
 Threshold? get previousThreshold;
/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkStatsCopyWith<NetworkStats> get copyWith => _$NetworkStatsCopyWithImpl<NetworkStats>(this as NetworkStats, _$identity);

  /// Serializes this NetworkStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NetworkStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkStats&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.previousThreshold, _this.previousThreshold) || other.previousThreshold == _this.previousThreshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NetworkStats;
  return Object.hash(runtimeType,_this.stats,_this.quality,_this.threshold,_this.previousThreshold);
}

@override
String toString() {
  final _this = this as NetworkStats;
  return 'NetworkStats(stats: ${_this.stats}, quality: ${_this.quality}, threshold: ${_this.threshold}, previousThreshold: ${_this.previousThreshold})';
}


}

/// @nodoc
abstract mixin class $NetworkStatsCopyWith<$Res>  {
  factory $NetworkStatsCopyWith(NetworkStats value, $Res Function(NetworkStats) _then) = _$NetworkStatsCopyWithImpl;
@useResult
$Res call({
 DetailedNetworkStats stats, int quality, Threshold threshold, Threshold? previousThreshold
});


$DetailedNetworkStatsCopyWith<$Res> get stats;

}
/// @nodoc
class _$NetworkStatsCopyWithImpl<$Res>
    implements $NetworkStatsCopyWith<$Res> {
  _$NetworkStatsCopyWithImpl(this._self, this._then);

  final NetworkStats _self;
  final $Res Function(NetworkStats) _then;

/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stats = null,Object? quality = null,Object? threshold = null,Object? previousThreshold = freezed,}) {
  return _then(NetworkStats(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as DetailedNetworkStats,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as Threshold,previousThreshold: freezed == previousThreshold ? _self.previousThreshold : previousThreshold // ignore: cast_nullable_to_non_nullable
as Threshold?,
  ));
}
/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailedNetworkStatsCopyWith<$Res> get stats {
  
  return $DetailedNetworkStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [NetworkStats].
extension NetworkStatsPatterns on NetworkStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NetworkStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NetworkStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NetworkStats value)  $default,){
final _that = this;
switch (_that) {
case _NetworkStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NetworkStats value)?  $default,){
final _that = this;
switch (_that) {
case _NetworkStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DetailedNetworkStats stats,  int quality,  Threshold threshold,  Threshold? previousThreshold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NetworkStats() when $default != null:
return $default(_that.stats,_that.quality,_that.threshold,_that.previousThreshold);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DetailedNetworkStats stats,  int quality,  Threshold threshold,  Threshold? previousThreshold)  $default,) {final _that = this;
switch (_that) {
case _NetworkStats():
return $default(_that.stats,_that.quality,_that.threshold,_that.previousThreshold);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DetailedNetworkStats stats,  int quality,  Threshold threshold,  Threshold? previousThreshold)?  $default,) {final _that = this;
switch (_that) {
case _NetworkStats() when $default != null:
return $default(_that.stats,_that.quality,_that.threshold,_that.previousThreshold);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NetworkStats implements NetworkStats {
  const _NetworkStats({required this.stats, required this.quality, required this.threshold, this.previousThreshold});
  factory _NetworkStats.fromJson(Map<String, dynamic> json) => _$NetworkStatsFromJson(json);

/// In-depth network statistics.
@override final  DetailedNetworkStats stats;
/// A lossy, human-readable quality value representing call quality.
@override final  int quality;
/// A lossy, human-readable quality value representing call quality.
@override final  Threshold threshold;
/// The previous threshold value (if any).
@override final  Threshold? previousThreshold;

/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NetworkStatsCopyWith<_NetworkStats> get copyWith => __$NetworkStatsCopyWithImpl<_NetworkStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NetworkStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NetworkStats&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.previousThreshold, previousThreshold) || other.previousThreshold == previousThreshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stats,quality,threshold,previousThreshold);
}

@override
String toString() {
    return 'NetworkStats(stats: $stats, quality: $quality, threshold: $threshold, previousThreshold: $previousThreshold)';
}


}

/// @nodoc
abstract mixin class _$NetworkStatsCopyWith<$Res> implements $NetworkStatsCopyWith<$Res> {
  factory _$NetworkStatsCopyWith(_NetworkStats value, $Res Function(_NetworkStats) _then) = __$NetworkStatsCopyWithImpl;
@override @useResult
$Res call({
 DetailedNetworkStats stats, int quality, Threshold threshold, Threshold? previousThreshold
});


@override $DetailedNetworkStatsCopyWith<$Res> get stats;

}
/// @nodoc
class __$NetworkStatsCopyWithImpl<$Res>
    implements _$NetworkStatsCopyWith<$Res> {
  __$NetworkStatsCopyWithImpl(this._self, this._then);

  final _NetworkStats _self;
  final $Res Function(_NetworkStats) _then;

/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stats = null,Object? quality = null,Object? threshold = null,Object? previousThreshold = freezed,}) {
  return _then(_NetworkStats(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as DetailedNetworkStats,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as Threshold,previousThreshold: freezed == previousThreshold ? _self.previousThreshold : previousThreshold // ignore: cast_nullable_to_non_nullable
as Threshold?,
  ));
}

/// Create a copy of NetworkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailedNetworkStatsCopyWith<$Res> get stats {
  
  return $DetailedNetworkStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$DetailedNetworkStats {

 LatestStats get latest;/// The worst video receive packet loss calculated.
@JsonKey(name: 'worstVideoRecvPacketLoss') double? get worstVideoReceivePacketLoss;/// The worst video send packet loss calculated.
 double? get worstVideoSendPacketLoss;
/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailedNetworkStatsCopyWith<DetailedNetworkStats> get copyWith => _$DetailedNetworkStatsCopyWithImpl<DetailedNetworkStats>(this as DetailedNetworkStats, _$identity);

  /// Serializes this DetailedNetworkStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetailedNetworkStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailedNetworkStats&&(identical(other.latest, _this.latest) || other.latest == _this.latest)&&(identical(other.worstVideoReceivePacketLoss, _this.worstVideoReceivePacketLoss) || other.worstVideoReceivePacketLoss == _this.worstVideoReceivePacketLoss)&&(identical(other.worstVideoSendPacketLoss, _this.worstVideoSendPacketLoss) || other.worstVideoSendPacketLoss == _this.worstVideoSendPacketLoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetailedNetworkStats;
  return Object.hash(runtimeType,_this.latest,_this.worstVideoReceivePacketLoss,_this.worstVideoSendPacketLoss);
}

@override
String toString() {
  final _this = this as DetailedNetworkStats;
  return 'DetailedNetworkStats(latest: ${_this.latest}, worstVideoReceivePacketLoss: ${_this.worstVideoReceivePacketLoss}, worstVideoSendPacketLoss: ${_this.worstVideoSendPacketLoss})';
}


}

/// @nodoc
abstract mixin class $DetailedNetworkStatsCopyWith<$Res>  {
  factory $DetailedNetworkStatsCopyWith(DetailedNetworkStats value, $Res Function(DetailedNetworkStats) _then) = _$DetailedNetworkStatsCopyWithImpl;
@useResult
$Res call({
 LatestStats latest,@JsonKey(name: 'worstVideoRecvPacketLoss') double? worstVideoReceivePacketLoss, double? worstVideoSendPacketLoss
});


$LatestStatsCopyWith<$Res> get latest;

}
/// @nodoc
class _$DetailedNetworkStatsCopyWithImpl<$Res>
    implements $DetailedNetworkStatsCopyWith<$Res> {
  _$DetailedNetworkStatsCopyWithImpl(this._self, this._then);

  final DetailedNetworkStats _self;
  final $Res Function(DetailedNetworkStats) _then;

/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latest = null,Object? worstVideoReceivePacketLoss = freezed,Object? worstVideoSendPacketLoss = freezed,}) {
  return _then(DetailedNetworkStats(
latest: null == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as LatestStats,worstVideoReceivePacketLoss: freezed == worstVideoReceivePacketLoss ? _self.worstVideoReceivePacketLoss : worstVideoReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,worstVideoSendPacketLoss: freezed == worstVideoSendPacketLoss ? _self.worstVideoSendPacketLoss : worstVideoSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatestStatsCopyWith<$Res> get latest {
  
  return $LatestStatsCopyWith<$Res>(_self.latest, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}


/// Adds pattern-matching-related methods to [DetailedNetworkStats].
extension DetailedNetworkStatsPatterns on DetailedNetworkStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailedNetworkStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailedNetworkStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailedNetworkStats value)  $default,){
final _that = this;
switch (_that) {
case _DetailedNetworkStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailedNetworkStats value)?  $default,){
final _that = this;
switch (_that) {
case _DetailedNetworkStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LatestStats latest, @JsonKey(name: 'worstVideoRecvPacketLoss')  double? worstVideoReceivePacketLoss,  double? worstVideoSendPacketLoss)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailedNetworkStats() when $default != null:
return $default(_that.latest,_that.worstVideoReceivePacketLoss,_that.worstVideoSendPacketLoss);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LatestStats latest, @JsonKey(name: 'worstVideoRecvPacketLoss')  double? worstVideoReceivePacketLoss,  double? worstVideoSendPacketLoss)  $default,) {final _that = this;
switch (_that) {
case _DetailedNetworkStats():
return $default(_that.latest,_that.worstVideoReceivePacketLoss,_that.worstVideoSendPacketLoss);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LatestStats latest, @JsonKey(name: 'worstVideoRecvPacketLoss')  double? worstVideoReceivePacketLoss,  double? worstVideoSendPacketLoss)?  $default,) {final _that = this;
switch (_that) {
case _DetailedNetworkStats() when $default != null:
return $default(_that.latest,_that.worstVideoReceivePacketLoss,_that.worstVideoSendPacketLoss);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailedNetworkStats implements DetailedNetworkStats {
  const _DetailedNetworkStats({required this.latest, @JsonKey(name: 'worstVideoRecvPacketLoss') this.worstVideoReceivePacketLoss, this.worstVideoSendPacketLoss});
  factory _DetailedNetworkStats.fromJson(Map<String, dynamic> json) => _$DetailedNetworkStatsFromJson(json);

@override final  LatestStats latest;
/// The worst video receive packet loss calculated.
@override@JsonKey(name: 'worstVideoRecvPacketLoss') final  double? worstVideoReceivePacketLoss;
/// The worst video send packet loss calculated.
@override final  double? worstVideoSendPacketLoss;

/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailedNetworkStatsCopyWith<_DetailedNetworkStats> get copyWith => __$DetailedNetworkStatsCopyWithImpl<_DetailedNetworkStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailedNetworkStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailedNetworkStats&&(identical(other.latest, latest) || other.latest == latest)&&(identical(other.worstVideoReceivePacketLoss, worstVideoReceivePacketLoss) || other.worstVideoReceivePacketLoss == worstVideoReceivePacketLoss)&&(identical(other.worstVideoSendPacketLoss, worstVideoSendPacketLoss) || other.worstVideoSendPacketLoss == worstVideoSendPacketLoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latest,worstVideoReceivePacketLoss,worstVideoSendPacketLoss);
}

@override
String toString() {
    return 'DetailedNetworkStats(latest: $latest, worstVideoReceivePacketLoss: $worstVideoReceivePacketLoss, worstVideoSendPacketLoss: $worstVideoSendPacketLoss)';
}


}

/// @nodoc
abstract mixin class _$DetailedNetworkStatsCopyWith<$Res> implements $DetailedNetworkStatsCopyWith<$Res> {
  factory _$DetailedNetworkStatsCopyWith(_DetailedNetworkStats value, $Res Function(_DetailedNetworkStats) _then) = __$DetailedNetworkStatsCopyWithImpl;
@override @useResult
$Res call({
 LatestStats latest,@JsonKey(name: 'worstVideoRecvPacketLoss') double? worstVideoReceivePacketLoss, double? worstVideoSendPacketLoss
});


@override $LatestStatsCopyWith<$Res> get latest;

}
/// @nodoc
class __$DetailedNetworkStatsCopyWithImpl<$Res>
    implements _$DetailedNetworkStatsCopyWith<$Res> {
  __$DetailedNetworkStatsCopyWithImpl(this._self, this._then);

  final _DetailedNetworkStats _self;
  final $Res Function(_DetailedNetworkStats) _then;

/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latest = null,Object? worstVideoReceivePacketLoss = freezed,Object? worstVideoSendPacketLoss = freezed,}) {
  return _then(_DetailedNetworkStats(
latest: null == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as LatestStats,worstVideoReceivePacketLoss: freezed == worstVideoReceivePacketLoss ? _self.worstVideoReceivePacketLoss : worstVideoReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,worstVideoSendPacketLoss: freezed == worstVideoSendPacketLoss ? _self.worstVideoSendPacketLoss : worstVideoSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of DetailedNetworkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatestStatsCopyWith<$Res> get latest {
  
  return $LatestStatsCopyWith<$Res>(_self.latest, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}


/// @nodoc
mixin _$LatestStats {

/// The total (audio + video) amount of bits per second, received over the network.
 double? get receiveBitsPerSecond;/// The total (audio + video) amount of bits per second, sent over the network.
 double? get sendBitsPerSecond;/// A timestamp of when this calculation was created.
 double? get timestamp;/// The total number of bits per second, received for video streams.
@JsonKey(name: 'videoRecvBitsPerSecond') double? get videoReceiveBitsPerSecond;/// The total number of bits per second, sent for video streams.
 double? get videoSendBitsPerSecond;/// The total amount of video packet loss on the receive side of the network.
@JsonKey(name: 'videoRecvPacketLoss') double? get videoReceivePacketLoss;/// The total amount of video packet loss on the send side of the network.
 double? get videoSendPacketLoss;/// The total amount (video + audio) of packet loss on the receive side of the network.
@JsonKey(name: 'totalRecvPacketLoss') double? get totalReceivePacketLoss;/// The total amount (video + audio) of packet loss on the send side of the network.
 double? get totalSendPacketLoss;
/// Create a copy of LatestStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatestStatsCopyWith<LatestStats> get copyWith => _$LatestStatsCopyWithImpl<LatestStats>(this as LatestStats, _$identity);

  /// Serializes this LatestStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LatestStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatestStats&&(identical(other.receiveBitsPerSecond, _this.receiveBitsPerSecond) || other.receiveBitsPerSecond == _this.receiveBitsPerSecond)&&(identical(other.sendBitsPerSecond, _this.sendBitsPerSecond) || other.sendBitsPerSecond == _this.sendBitsPerSecond)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.videoReceiveBitsPerSecond, _this.videoReceiveBitsPerSecond) || other.videoReceiveBitsPerSecond == _this.videoReceiveBitsPerSecond)&&(identical(other.videoSendBitsPerSecond, _this.videoSendBitsPerSecond) || other.videoSendBitsPerSecond == _this.videoSendBitsPerSecond)&&(identical(other.videoReceivePacketLoss, _this.videoReceivePacketLoss) || other.videoReceivePacketLoss == _this.videoReceivePacketLoss)&&(identical(other.videoSendPacketLoss, _this.videoSendPacketLoss) || other.videoSendPacketLoss == _this.videoSendPacketLoss)&&(identical(other.totalReceivePacketLoss, _this.totalReceivePacketLoss) || other.totalReceivePacketLoss == _this.totalReceivePacketLoss)&&(identical(other.totalSendPacketLoss, _this.totalSendPacketLoss) || other.totalSendPacketLoss == _this.totalSendPacketLoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatestStats;
  return Object.hash(runtimeType,_this.receiveBitsPerSecond,_this.sendBitsPerSecond,_this.timestamp,_this.videoReceiveBitsPerSecond,_this.videoSendBitsPerSecond,_this.videoReceivePacketLoss,_this.videoSendPacketLoss,_this.totalReceivePacketLoss,_this.totalSendPacketLoss);
}

@override
String toString() {
  final _this = this as LatestStats;
  return 'LatestStats(receiveBitsPerSecond: ${_this.receiveBitsPerSecond}, sendBitsPerSecond: ${_this.sendBitsPerSecond}, timestamp: ${_this.timestamp}, videoReceiveBitsPerSecond: ${_this.videoReceiveBitsPerSecond}, videoSendBitsPerSecond: ${_this.videoSendBitsPerSecond}, videoReceivePacketLoss: ${_this.videoReceivePacketLoss}, videoSendPacketLoss: ${_this.videoSendPacketLoss}, totalReceivePacketLoss: ${_this.totalReceivePacketLoss}, totalSendPacketLoss: ${_this.totalSendPacketLoss})';
}


}

/// @nodoc
abstract mixin class $LatestStatsCopyWith<$Res>  {
  factory $LatestStatsCopyWith(LatestStats value, $Res Function(LatestStats) _then) = _$LatestStatsCopyWithImpl;
@useResult
$Res call({
 double? receiveBitsPerSecond, double? sendBitsPerSecond, double? timestamp,@JsonKey(name: 'videoRecvBitsPerSecond') double? videoReceiveBitsPerSecond, double? videoSendBitsPerSecond,@JsonKey(name: 'videoRecvPacketLoss') double? videoReceivePacketLoss, double? videoSendPacketLoss,@JsonKey(name: 'totalRecvPacketLoss') double? totalReceivePacketLoss, double? totalSendPacketLoss
});




}
/// @nodoc
class _$LatestStatsCopyWithImpl<$Res>
    implements $LatestStatsCopyWith<$Res> {
  _$LatestStatsCopyWithImpl(this._self, this._then);

  final LatestStats _self;
  final $Res Function(LatestStats) _then;

/// Create a copy of LatestStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? receiveBitsPerSecond = freezed,Object? sendBitsPerSecond = freezed,Object? timestamp = freezed,Object? videoReceiveBitsPerSecond = freezed,Object? videoSendBitsPerSecond = freezed,Object? videoReceivePacketLoss = freezed,Object? videoSendPacketLoss = freezed,Object? totalReceivePacketLoss = freezed,Object? totalSendPacketLoss = freezed,}) {
  return _then(LatestStats(
receiveBitsPerSecond: freezed == receiveBitsPerSecond ? _self.receiveBitsPerSecond : receiveBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,sendBitsPerSecond: freezed == sendBitsPerSecond ? _self.sendBitsPerSecond : sendBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as double?,videoReceiveBitsPerSecond: freezed == videoReceiveBitsPerSecond ? _self.videoReceiveBitsPerSecond : videoReceiveBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,videoSendBitsPerSecond: freezed == videoSendBitsPerSecond ? _self.videoSendBitsPerSecond : videoSendBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,videoReceivePacketLoss: freezed == videoReceivePacketLoss ? _self.videoReceivePacketLoss : videoReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,videoSendPacketLoss: freezed == videoSendPacketLoss ? _self.videoSendPacketLoss : videoSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,totalReceivePacketLoss: freezed == totalReceivePacketLoss ? _self.totalReceivePacketLoss : totalReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,totalSendPacketLoss: freezed == totalSendPacketLoss ? _self.totalSendPacketLoss : totalSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [LatestStats].
extension LatestStatsPatterns on LatestStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatestStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatestStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatestStats value)  $default,){
final _that = this;
switch (_that) {
case _LatestStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatestStats value)?  $default,){
final _that = this;
switch (_that) {
case _LatestStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? receiveBitsPerSecond,  double? sendBitsPerSecond,  double? timestamp, @JsonKey(name: 'videoRecvBitsPerSecond')  double? videoReceiveBitsPerSecond,  double? videoSendBitsPerSecond, @JsonKey(name: 'videoRecvPacketLoss')  double? videoReceivePacketLoss,  double? videoSendPacketLoss, @JsonKey(name: 'totalRecvPacketLoss')  double? totalReceivePacketLoss,  double? totalSendPacketLoss)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatestStats() when $default != null:
return $default(_that.receiveBitsPerSecond,_that.sendBitsPerSecond,_that.timestamp,_that.videoReceiveBitsPerSecond,_that.videoSendBitsPerSecond,_that.videoReceivePacketLoss,_that.videoSendPacketLoss,_that.totalReceivePacketLoss,_that.totalSendPacketLoss);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? receiveBitsPerSecond,  double? sendBitsPerSecond,  double? timestamp, @JsonKey(name: 'videoRecvBitsPerSecond')  double? videoReceiveBitsPerSecond,  double? videoSendBitsPerSecond, @JsonKey(name: 'videoRecvPacketLoss')  double? videoReceivePacketLoss,  double? videoSendPacketLoss, @JsonKey(name: 'totalRecvPacketLoss')  double? totalReceivePacketLoss,  double? totalSendPacketLoss)  $default,) {final _that = this;
switch (_that) {
case _LatestStats():
return $default(_that.receiveBitsPerSecond,_that.sendBitsPerSecond,_that.timestamp,_that.videoReceiveBitsPerSecond,_that.videoSendBitsPerSecond,_that.videoReceivePacketLoss,_that.videoSendPacketLoss,_that.totalReceivePacketLoss,_that.totalSendPacketLoss);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? receiveBitsPerSecond,  double? sendBitsPerSecond,  double? timestamp, @JsonKey(name: 'videoRecvBitsPerSecond')  double? videoReceiveBitsPerSecond,  double? videoSendBitsPerSecond, @JsonKey(name: 'videoRecvPacketLoss')  double? videoReceivePacketLoss,  double? videoSendPacketLoss, @JsonKey(name: 'totalRecvPacketLoss')  double? totalReceivePacketLoss,  double? totalSendPacketLoss)?  $default,) {final _that = this;
switch (_that) {
case _LatestStats() when $default != null:
return $default(_that.receiveBitsPerSecond,_that.sendBitsPerSecond,_that.timestamp,_that.videoReceiveBitsPerSecond,_that.videoSendBitsPerSecond,_that.videoReceivePacketLoss,_that.videoSendPacketLoss,_that.totalReceivePacketLoss,_that.totalSendPacketLoss);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatestStats implements LatestStats {
  const _LatestStats({this.receiveBitsPerSecond, this.sendBitsPerSecond, this.timestamp, @JsonKey(name: 'videoRecvBitsPerSecond') this.videoReceiveBitsPerSecond, this.videoSendBitsPerSecond, @JsonKey(name: 'videoRecvPacketLoss') this.videoReceivePacketLoss, this.videoSendPacketLoss, @JsonKey(name: 'totalRecvPacketLoss') this.totalReceivePacketLoss, this.totalSendPacketLoss});
  factory _LatestStats.fromJson(Map<String, dynamic> json) => _$LatestStatsFromJson(json);

/// The total (audio + video) amount of bits per second, received over the network.
@override final  double? receiveBitsPerSecond;
/// The total (audio + video) amount of bits per second, sent over the network.
@override final  double? sendBitsPerSecond;
/// A timestamp of when this calculation was created.
@override final  double? timestamp;
/// The total number of bits per second, received for video streams.
@override@JsonKey(name: 'videoRecvBitsPerSecond') final  double? videoReceiveBitsPerSecond;
/// The total number of bits per second, sent for video streams.
@override final  double? videoSendBitsPerSecond;
/// The total amount of video packet loss on the receive side of the network.
@override@JsonKey(name: 'videoRecvPacketLoss') final  double? videoReceivePacketLoss;
/// The total amount of video packet loss on the send side of the network.
@override final  double? videoSendPacketLoss;
/// The total amount (video + audio) of packet loss on the receive side of the network.
@override@JsonKey(name: 'totalRecvPacketLoss') final  double? totalReceivePacketLoss;
/// The total amount (video + audio) of packet loss on the send side of the network.
@override final  double? totalSendPacketLoss;

/// Create a copy of LatestStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatestStatsCopyWith<_LatestStats> get copyWith => __$LatestStatsCopyWithImpl<_LatestStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatestStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatestStats&&(identical(other.receiveBitsPerSecond, receiveBitsPerSecond) || other.receiveBitsPerSecond == receiveBitsPerSecond)&&(identical(other.sendBitsPerSecond, sendBitsPerSecond) || other.sendBitsPerSecond == sendBitsPerSecond)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.videoReceiveBitsPerSecond, videoReceiveBitsPerSecond) || other.videoReceiveBitsPerSecond == videoReceiveBitsPerSecond)&&(identical(other.videoSendBitsPerSecond, videoSendBitsPerSecond) || other.videoSendBitsPerSecond == videoSendBitsPerSecond)&&(identical(other.videoReceivePacketLoss, videoReceivePacketLoss) || other.videoReceivePacketLoss == videoReceivePacketLoss)&&(identical(other.videoSendPacketLoss, videoSendPacketLoss) || other.videoSendPacketLoss == videoSendPacketLoss)&&(identical(other.totalReceivePacketLoss, totalReceivePacketLoss) || other.totalReceivePacketLoss == totalReceivePacketLoss)&&(identical(other.totalSendPacketLoss, totalSendPacketLoss) || other.totalSendPacketLoss == totalSendPacketLoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,receiveBitsPerSecond,sendBitsPerSecond,timestamp,videoReceiveBitsPerSecond,videoSendBitsPerSecond,videoReceivePacketLoss,videoSendPacketLoss,totalReceivePacketLoss,totalSendPacketLoss);
}

@override
String toString() {
    return 'LatestStats(receiveBitsPerSecond: $receiveBitsPerSecond, sendBitsPerSecond: $sendBitsPerSecond, timestamp: $timestamp, videoReceiveBitsPerSecond: $videoReceiveBitsPerSecond, videoSendBitsPerSecond: $videoSendBitsPerSecond, videoReceivePacketLoss: $videoReceivePacketLoss, videoSendPacketLoss: $videoSendPacketLoss, totalReceivePacketLoss: $totalReceivePacketLoss, totalSendPacketLoss: $totalSendPacketLoss)';
}


}

/// @nodoc
abstract mixin class _$LatestStatsCopyWith<$Res> implements $LatestStatsCopyWith<$Res> {
  factory _$LatestStatsCopyWith(_LatestStats value, $Res Function(_LatestStats) _then) = __$LatestStatsCopyWithImpl;
@override @useResult
$Res call({
 double? receiveBitsPerSecond, double? sendBitsPerSecond, double? timestamp,@JsonKey(name: 'videoRecvBitsPerSecond') double? videoReceiveBitsPerSecond, double? videoSendBitsPerSecond,@JsonKey(name: 'videoRecvPacketLoss') double? videoReceivePacketLoss, double? videoSendPacketLoss,@JsonKey(name: 'totalRecvPacketLoss') double? totalReceivePacketLoss, double? totalSendPacketLoss
});




}
/// @nodoc
class __$LatestStatsCopyWithImpl<$Res>
    implements _$LatestStatsCopyWith<$Res> {
  __$LatestStatsCopyWithImpl(this._self, this._then);

  final _LatestStats _self;
  final $Res Function(_LatestStats) _then;

/// Create a copy of LatestStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? receiveBitsPerSecond = freezed,Object? sendBitsPerSecond = freezed,Object? timestamp = freezed,Object? videoReceiveBitsPerSecond = freezed,Object? videoSendBitsPerSecond = freezed,Object? videoReceivePacketLoss = freezed,Object? videoSendPacketLoss = freezed,Object? totalReceivePacketLoss = freezed,Object? totalSendPacketLoss = freezed,}) {
  return _then(_LatestStats(
receiveBitsPerSecond: freezed == receiveBitsPerSecond ? _self.receiveBitsPerSecond : receiveBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,sendBitsPerSecond: freezed == sendBitsPerSecond ? _self.sendBitsPerSecond : sendBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as double?,videoReceiveBitsPerSecond: freezed == videoReceiveBitsPerSecond ? _self.videoReceiveBitsPerSecond : videoReceiveBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,videoSendBitsPerSecond: freezed == videoSendBitsPerSecond ? _self.videoSendBitsPerSecond : videoSendBitsPerSecond // ignore: cast_nullable_to_non_nullable
as double?,videoReceivePacketLoss: freezed == videoReceivePacketLoss ? _self.videoReceivePacketLoss : videoReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,videoSendPacketLoss: freezed == videoSendPacketLoss ? _self.videoSendPacketLoss : videoSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,totalReceivePacketLoss: freezed == totalReceivePacketLoss ? _self.totalReceivePacketLoss : totalReceivePacketLoss // ignore: cast_nullable_to_non_nullable
as double?,totalSendPacketLoss: freezed == totalSendPacketLoss ? _self.totalSendPacketLoss : totalSendPacketLoss // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
