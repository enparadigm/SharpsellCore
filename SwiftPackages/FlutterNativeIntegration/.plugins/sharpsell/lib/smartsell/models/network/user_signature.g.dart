// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_signature.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSignature _$UserSignatureFromJson(Map<String, dynamic> json) =>
    UserSignature(
      userId: json['userId'] as String,
      profilePicFileName: json['profilePicFileName'] as String?,
      signatureFieldMap: UserSignature._signatureMapFieldFromJson(
          json['signatureFieldMap'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserSignatureToJson(UserSignature instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'profilePicFileName': instance.profilePicFileName,
      'signatureFieldMap': instance.signatureFieldMap,
    };
