// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'msg_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MsgResponse _$MsgResponseFromJson(Map<String, dynamic> json) => MsgResponse(
      code: json['code'] as int?,
      message: json['message'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$MsgResponseToJson(MsgResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'title': instance.title,
    };
