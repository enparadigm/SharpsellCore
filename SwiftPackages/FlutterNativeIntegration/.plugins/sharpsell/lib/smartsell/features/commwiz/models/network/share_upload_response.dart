import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'share_upload_response.g.dart';

/// Response for `POST ${RestClient.pyService}commwiz/share/uploads`.
@JsonSerializable()
class ShareUploadResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final ShareUploadData? data;

  ShareUploadResponse({this.data});

  factory ShareUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$ShareUploadResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShareUploadResponseToJson(this);
}

@JsonSerializable()
class ShareUploadData {
  @JsonKey(name: 'file_id')
  final String? fileId;

  @JsonKey(name: 'presigned_url')
  final String? presignedUrl;

  @JsonKey(name: 'cdn_url')
  final String? cdnUrl;

  @JsonKey(name: 'content_type')
  final String? contentType;

  @JsonKey(name: 'expires_in')
  final int? expiresIn;

  ShareUploadData({
    this.fileId,
    this.presignedUrl,
    this.cdnUrl,
    this.contentType,
    this.expiresIn,
  });

  factory ShareUploadData.fromJson(Map<String, dynamic> json) => _$ShareUploadDataFromJson(json);

  Map<String, dynamic> toJson() => _$ShareUploadDataToJson(this);
}
