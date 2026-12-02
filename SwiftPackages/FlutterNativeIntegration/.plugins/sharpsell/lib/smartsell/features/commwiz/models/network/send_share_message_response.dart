import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'send_share_message_response.g.dart';

/// Response for `POST ${RestClient.pyService}commwiz/messages`.
@JsonSerializable()
class SendShareMessageResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final SendShareMessageData? data;

  SendShareMessageResponse({this.data});

  factory SendShareMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$SendShareMessageResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SendShareMessageResponseToJson(this);
}

@JsonSerializable()
class SendShareMessageData {
  @JsonKey(name: 'conversation_id')
  final String? conversationId;

  @JsonKey(name: 'is_free_form_window_open', defaultValue: false)
  final bool isFreeFormWindowOpen;

  SendShareMessageData({
    this.conversationId,
    this.isFreeFormWindowOpen = false,
  });

  factory SendShareMessageData.fromJson(Map<String, dynamic> json) =>
      _$SendShareMessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$SendShareMessageDataToJson(this);
}
