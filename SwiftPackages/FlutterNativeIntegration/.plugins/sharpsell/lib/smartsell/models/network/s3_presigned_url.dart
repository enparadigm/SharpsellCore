import 'package:freezed_annotation/freezed_annotation.dart';

part 's3_presigned_url.freezed.dart';
part 's3_presigned_url.g.dart';

@freezed
class S3PreSignedUrl with _$S3PreSignedUrl {
  factory S3PreSignedUrl({
    @JsonKey(name: "code") required int id,
    @JsonKey(name: "presigned_url") required String presignedUrl,
    @JsonKey(name: "url") required String url,
  }) = _S3PreSignedUrl;

  factory S3PreSignedUrl.fromJson(Map<String, dynamic> json) => _$S3PreSignedUrlFromJson(json);
}
