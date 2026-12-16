// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 's3_presigned_url.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

S3PreSignedUrl _$S3PreSignedUrlFromJson(Map<String, dynamic> json) {
  return _S3PreSignedUrl.fromJson(json);
}

/// @nodoc
mixin _$S3PreSignedUrl {
  @JsonKey(name: "code")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "presigned_url")
  String get presignedUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "url")
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $S3PreSignedUrlCopyWith<S3PreSignedUrl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $S3PreSignedUrlCopyWith<$Res> {
  factory $S3PreSignedUrlCopyWith(
          S3PreSignedUrl value, $Res Function(S3PreSignedUrl) then) =
      _$S3PreSignedUrlCopyWithImpl<$Res, S3PreSignedUrl>;
  @useResult
  $Res call(
      {@JsonKey(name: "code") int id,
      @JsonKey(name: "presigned_url") String presignedUrl,
      @JsonKey(name: "url") String url});
}

/// @nodoc
class _$S3PreSignedUrlCopyWithImpl<$Res, $Val extends S3PreSignedUrl>
    implements $S3PreSignedUrlCopyWith<$Res> {
  _$S3PreSignedUrlCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? presignedUrl = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$S3PreSignedUrlImplCopyWith<$Res>
    implements $S3PreSignedUrlCopyWith<$Res> {
  factory _$$S3PreSignedUrlImplCopyWith(_$S3PreSignedUrlImpl value,
          $Res Function(_$S3PreSignedUrlImpl) then) =
      __$$S3PreSignedUrlImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "code") int id,
      @JsonKey(name: "presigned_url") String presignedUrl,
      @JsonKey(name: "url") String url});
}

/// @nodoc
class __$$S3PreSignedUrlImplCopyWithImpl<$Res>
    extends _$S3PreSignedUrlCopyWithImpl<$Res, _$S3PreSignedUrlImpl>
    implements _$$S3PreSignedUrlImplCopyWith<$Res> {
  __$$S3PreSignedUrlImplCopyWithImpl(
      _$S3PreSignedUrlImpl _value, $Res Function(_$S3PreSignedUrlImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? presignedUrl = null,
    Object? url = null,
  }) {
    return _then(_$S3PreSignedUrlImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$S3PreSignedUrlImpl implements _S3PreSignedUrl {
  _$S3PreSignedUrlImpl(
      {@JsonKey(name: "code") required this.id,
      @JsonKey(name: "presigned_url") required this.presignedUrl,
      @JsonKey(name: "url") required this.url});

  factory _$S3PreSignedUrlImpl.fromJson(Map<String, dynamic> json) =>
      _$$S3PreSignedUrlImplFromJson(json);

  @override
  @JsonKey(name: "code")
  final int id;
  @override
  @JsonKey(name: "presigned_url")
  final String presignedUrl;
  @override
  @JsonKey(name: "url")
  final String url;

  @override
  String toString() {
    return 'S3PreSignedUrl(id: $id, presignedUrl: $presignedUrl, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$S3PreSignedUrlImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.presignedUrl, presignedUrl) ||
                other.presignedUrl == presignedUrl) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, presignedUrl, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$S3PreSignedUrlImplCopyWith<_$S3PreSignedUrlImpl> get copyWith =>
      __$$S3PreSignedUrlImplCopyWithImpl<_$S3PreSignedUrlImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$S3PreSignedUrlImplToJson(
      this,
    );
  }
}

abstract class _S3PreSignedUrl implements S3PreSignedUrl {
  factory _S3PreSignedUrl(
      {@JsonKey(name: "code") required final int id,
      @JsonKey(name: "presigned_url") required final String presignedUrl,
      @JsonKey(name: "url") required final String url}) = _$S3PreSignedUrlImpl;

  factory _S3PreSignedUrl.fromJson(Map<String, dynamic> json) =
      _$S3PreSignedUrlImpl.fromJson;

  @override
  @JsonKey(name: "code")
  int get id;
  @override
  @JsonKey(name: "presigned_url")
  String get presignedUrl;
  @override
  @JsonKey(name: "url")
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$S3PreSignedUrlImplCopyWith<_$S3PreSignedUrlImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
