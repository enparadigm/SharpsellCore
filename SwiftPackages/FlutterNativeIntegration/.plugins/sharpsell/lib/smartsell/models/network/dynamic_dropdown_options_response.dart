import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'dynamic_dropdown_options_response.g.dart';

/// Top-level API response for paginated dynamic dropdown options.
@JsonSerializable()
class DynamicDropdownOptionsResponse extends CommonValidationErrorResponse {
  DynamicDropdownOptionsResponse({
    this.data,
  });

  @JsonKey(name: 'data')
  final DynamicDropdownOptionsData? data;

  factory DynamicDropdownOptionsResponse.fromJson(Map<String, dynamic> json) =>
      _$DynamicDropdownOptionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DynamicDropdownOptionsResponseToJson(this);
}

/// Paginated dropdown options payload. Pagination fields mirror [LeadSummaryData].
@JsonSerializable()
class DynamicDropdownOptionsData {
  DynamicDropdownOptionsData({
    this.values,
    this.items,
    this.totalCount,
    this.limit,
    this.offset,
    this.hasMore,
  });

  /// Legacy dynamic dropdown key.
  @JsonKey(name: 'values')
  final List<DynamicDropdownOptionItem>? values;

  /// Form-options API key (`GET /v1/form-options`).
  @JsonKey(name: 'items')
  final List<DynamicDropdownOptionItem>? items;

  @JsonKey(name: 'total_count')
  final int? totalCount;

  @JsonKey(name: 'limit')
  final int? limit;

  @JsonKey(name: 'offset')
  final int? offset;

  @JsonKey(name: 'has_more')
  final bool? hasMore;

  List<DynamicDropdownOptionItem> get optionItems =>
      values ?? items ?? const <DynamicDropdownOptionItem>[];

  factory DynamicDropdownOptionsData.fromJson(Map<String, dynamic> json) =>
      _$DynamicDropdownOptionsDataFromJson(json);

  Map<String, dynamic> toJson() => _$DynamicDropdownOptionsDataToJson(this);
}

/// A single dropdown option in the API response (`label` + `id`).
@JsonSerializable()
class DynamicDropdownOptionItem {
  DynamicDropdownOptionItem({
    required this.label,
    this.id,
  });

  final String label;
  final String? id;

  factory DynamicDropdownOptionItem.fromJson(Map<String, dynamic> json) =>
      _$DynamicDropdownOptionItemFromJson(json);

  Map<String, dynamic> toJson() => _$DynamicDropdownOptionItemToJson(this);
}
