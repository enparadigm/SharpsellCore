import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'consent_response.g.dart';

@JsonSerializable()
class ConsentResponse  extends CommonValidationErrorResponse {
  @JsonKey(name: "data")
  ConsentData? data;

  ConsentResponse({
    this.data,
  });

  factory ConsentResponse.fromJson(Map<String, dynamic> json) => _$ConsentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentResponseToJson(this);
}

@JsonSerializable()
class ConsentData {
  @JsonKey(name: "consent_required")
  bool consentRequired;

  ConsentData({
    required this.consentRequired,
  });
  factory ConsentData.fromJson(Map<String, dynamic> json) => _$ConsentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentDataToJson(this);
}
