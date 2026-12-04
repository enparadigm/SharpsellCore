// Package imports:
import 'package:json_annotation/json_annotation.dart';

part 'common_validation_error_response.g.dart';

//Currently these are API response in the new BE python API's
/*
 status_code: 200, 500
body:
{
    "error_code": 4000,
    "success": false,
    "message": "Data not found",
    "detail": "Data not found",
    "error_data": null,
    "data": null
}

For validations:
status code 422
body:
{
    "error_code": 4001,
    "success": false,
    "message": "Invalid data",
    "detail": "Data not found",
    "error_data": {
        "errors": [
            {
                "key": "key_against_error",
                "error": "error message"
            }
        ]
    } | null,
    "data": null
}



For 500 status_code handle based on status code header
and show a generic error message in frontend. Do not read from backend response for now


current generic error body in backend:
body:
{
    "detail": "error message"
}

      * We should handle  errors  on the API call failures.
      * This Function helps you to return the formatted error title and message which can be shown in the toast
     *  */

/*
* This class is common dio error validation. All other models should extend to this class to use the values from dio.
* */
@JsonSerializable()
class CommonValidationErrorResponse {
  @JsonKey(name: "success", defaultValue: true)
  bool isSuccess;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "detail")
  String? detail;
  @JsonKey(name: "error_code")
  int? errorCode;
  @JsonKey(name: "error_data")
  ErrorData? errorData;

  CommonValidationErrorResponse({
    this.isSuccess = true,
    this.errorCode,
    this.message,
    this.detail,
    this.errorData,
  });

  factory CommonValidationErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$CommonValidationErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CommonValidationErrorResponseToJson(this);
}

@JsonSerializable()
class ErrorData {
  List<ValidationError> errors;

  ErrorData({required this.errors});

  factory ErrorData.fromJson(Map<String, dynamic> json) =>
      _$ErrorDataFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorDataToJson(this);
}

@JsonSerializable()
class ValidationError {
  String field;
  String error;

  ValidationError({
    required this.field,
    required this.error,
  });

  factory ValidationError.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorFromJson(json);

  Map<String, dynamic> toJson() => _$ValidationErrorToJson(this);
}
