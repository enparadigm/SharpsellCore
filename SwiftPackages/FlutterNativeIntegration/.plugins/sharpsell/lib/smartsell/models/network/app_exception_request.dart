import 'package:json_annotation/json_annotation.dart';

part 'app_exception_request.g.dart';

/// Body for `POST /convergence/v2/push_error_details`.
@JsonSerializable()
class AppExceptionRequest {
  final String message;

  @JsonKey(name: 'error_traceback')
  final String errorTraceback;

  AppExceptionRequest({
    required this.message,
    required this.errorTraceback,
  });

  factory AppExceptionRequest.fromJson(Map<String, dynamic> json) =>
      _$AppExceptionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AppExceptionRequestToJson(this);
}
