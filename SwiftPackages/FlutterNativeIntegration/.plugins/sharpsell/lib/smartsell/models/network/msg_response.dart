
import 'package:json_annotation/json_annotation.dart';

part 'msg_response.g.dart';

@JsonSerializable()
class MsgResponse {
  final int? code;
  final String? message;
  final String? title;

  MsgResponse({
    this.code,
    this.message,
    this.title,
  });

  factory MsgResponse.fromJson(Map<String, dynamic> json) =>
      _$MsgResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MsgResponseToJson(this);
}
