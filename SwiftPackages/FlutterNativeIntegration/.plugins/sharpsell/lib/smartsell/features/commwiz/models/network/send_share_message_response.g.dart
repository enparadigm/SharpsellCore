// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_share_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendShareMessageResponse _$SendShareMessageResponseFromJson(Map<String, dynamic> json) =>
    SendShareMessageResponse(
      data: json['data'] == null
          ? null
          : SendShareMessageData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$SendShareMessageResponseToJson(SendShareMessageResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

SendShareMessageData _$SendShareMessageDataFromJson(Map<String, dynamic> json) =>
    SendShareMessageData(
      conversationId: json['conversation_id'] as String?,
      isFreeFormWindowOpen: json['is_free_form_window_open'] as bool? ?? false,
    );

Map<String, dynamic> _$SendShareMessageDataToJson(SendShareMessageData instance) =>
    <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      'is_free_form_window_open': instance.isFreeFormWindowOpen,
    };
