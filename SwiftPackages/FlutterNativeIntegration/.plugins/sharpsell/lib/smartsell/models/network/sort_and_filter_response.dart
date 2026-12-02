import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';
part 'sort_and_filter_response.g.dart';

@JsonSerializable()
class SortAndFilterResponse extends CommonValidationErrorResponse{
  final SortAndFilterResponseData data;

  SortAndFilterResponse({required this.data});

  factory SortAndFilterResponse.fromJson(Map<String, dynamic> json) =>
      _$SortAndFilterResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SortAndFilterResponseToJson(this);
}

@JsonSerializable()
class SortAndFilterResponseData {
  final List<SortAndFilter> sort;
  final List<SortAndFilter> filter;

  SortAndFilterResponseData({required this.sort, required this.filter});

  factory SortAndFilterResponseData.fromJson(Map<String, dynamic> json) =>
      _$SortAndFilterResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$SortAndFilterResponseDataToJson(this);
}

@JsonSerializable()
class SortAndFilter {
  @JsonKey(name: "display_name")
  final String displayName;
  @JsonKey(name: "identifier_key")
  final String identifierKey;
  @JsonKey(name: "is_default")
  final bool isDefault;
  @JsonKey(name: "filter_type")
  final String? filterType;
  final String? operator;
  @JsonKey(name: "default_value")
  final String? defaultValue;
  @JsonKey(name: "is_dynamic")
  final bool isDynamic;
  final SortAndFilterValidations? validation;
  final List<SortAndFilterValues>? values;
  @JsonKey(name: "supported_operators")
  final List<SortAndFilterValues>? supportedOperators;

  SortAndFilter({
    required this.displayName,
    required this.identifierKey,
    required this.isDefault,
    this.filterType,
    this.operator,
    this.defaultValue,
    this.isDynamic = false,
    this.validation,
    this.values,
    this.supportedOperators,
  });

  factory SortAndFilter.fromJson(Map<String, dynamic> json) =>
      _$SortAndFilterFromJson(json);

  Map<String, dynamic> toJson() => _$SortAndFilterToJson(this);
}

@JsonSerializable()
class SortAndFilterValues {
  @JsonKey(name: "display_name")
  final String displayName;
  @JsonKey(name: "identifier_key")
  final String identifierKey;

  SortAndFilterValues({
    required this.displayName,
    required this.identifierKey,
  });

  factory SortAndFilterValues.fromJson(Map<String, dynamic> json) =>
      _$SortAndFilterValuesFromJson(json);

  Map<String, dynamic> toJson() => _$SortAndFilterValuesToJson(this);
}

@JsonSerializable()
class SortAndFilterValidations {
  final String min;
  final String max;

  SortAndFilterValidations({
    required this.min,
    required this.max,
  });

  factory SortAndFilterValidations.fromJson(Map<String, dynamic> json) =>
      _$SortAndFilterValidationsFromJson(json);

  Map<String, dynamic> toJson() => _$SortAndFilterValidationsToJson(this);
}
