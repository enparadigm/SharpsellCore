import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';
part 'filter_values_response.g.dart';

@JsonSerializable()
class FilterValueResponse extends CommonValidationErrorResponse{
  final FilterValueResponseData data;

  FilterValueResponse({required this.data});

  factory FilterValueResponse.fromJson(Map<String, dynamic> json) =>
      _$FilterValueResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FilterValueResponseToJson(this);
}

@JsonSerializable()
class FilterValueResponseData {
  final List<SortAndFilterValues>? values;
  final int count;

  FilterValueResponseData({required this.values, required this.count});

  factory FilterValueResponseData.fromJson(Map<String, dynamic> json) =>
      _$FilterValueResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$FilterValueResponseDataToJson(this);
}
