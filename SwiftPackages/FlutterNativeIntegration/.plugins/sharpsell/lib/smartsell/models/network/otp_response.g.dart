// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OtpResponse _$OtpResponseFromJson(Map<String, dynamic> json) => OtpResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] as String?,
      enableGoogleSignin: json['enable_google_signin'] as bool?,
      googleSigninRedirectUrl:
          json['google_signin_redirect_url'] as String?,
    );

Map<String, dynamic> _$OtpResponseToJson(OtpResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
      'enable_google_signin': instance.enableGoogleSignin,
      'google_signin_redirect_url': instance.googleSigninRedirectUrl,
    };
