import 'package:json_annotation/json_annotation.dart';

part 'otp_response.g.dart';

@JsonSerializable()
class OtpResponse {
  final bool? success;
  final String? message;
  final String? data;

  @JsonKey(name: 'enable_google_signin')
  final bool? enableGoogleSignin;

  @JsonKey(name: 'google_signin_redirect_url')
  final String? googleSigninRedirectUrl;

  OtpResponse({
    this.success,
    this.message,
    this.data,
    this.enableGoogleSignin,
    this.googleSigninRedirectUrl,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OtpResponseToJson(this);
}
