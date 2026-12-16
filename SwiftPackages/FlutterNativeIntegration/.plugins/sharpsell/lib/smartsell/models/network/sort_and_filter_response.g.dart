// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sort_and_filter_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SortAndFilterResponse _$SortAndFilterResponseFromJson(
        Map<String, dynamic> json) =>
    SortAndFilterResponse(
      data: SortAndFilterResponseData.fromJson(
          json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$SortAndFilterResponseToJson(
        SortAndFilterResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

SortAndFilterResponseData _$SortAndFilterResponseDataFromJson(
        Map<String, dynamic> json) =>
    SortAndFilterResponseData(
      sort: (json['sort'] as List<dynamic>)
          .map((e) => SortAndFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      filter: (json['filter'] as List<dynamic>)
          .map((e) => SortAndFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SortAndFilterResponseDataToJson(
        SortAndFilterResponseData instance) =>
    <String, dynamic>{
      'sort': instance.sort,
      'filter': instance.filter,
    };

SortAndFilter _$SortAndFilterFromJson(Map<String, dynamic> json) =>
    SortAndFilter(
      displayName: json['display_name'] as String,
      identifierKey: json['identifier_key'] as String,
      isDefault: json['is_default'] as bool,
      filterType: json['filter_type'] as String?,
      operator: json['operator'] as String?,
      defaultValue: json['default_value'] as String?,
      isDynamic: json['is_dynamic'] as bool? ?? false,
      validation: json['validation'] == null
          ? null
          : SortAndFilterValidations.fromJson(
              json['validation'] as Map<String, dynamic>),
      values: (json['values'] as List<dynamic>?)
          ?.map((e) => SortAndFilterValues.fromJson(e as Map<String, dynamic>))
          .toList(),
      supportedOperators: (json['supported_operators'] as List<dynamic>?)
          ?.map((e) => SortAndFilterValues.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SortAndFilterToJson(SortAndFilter instance) =>
    <String, dynamic>{
      'display_name': instance.displayName,
      'identifier_key': instance.identifierKey,
      'is_default': instance.isDefault,
      'filter_type': instance.filterType,
      'operator': instance.operator,
      'default_value': instance.defaultValue,
      'is_dynamic': instance.isDynamic,
      'validation': instance.validation,
      'values': instance.values,
      'supported_operators': instance.supportedOperators,
    };

SortAndFilterValues _$SortAndFilterValuesFromJson(Map<String, dynamic> json) =>
    SortAndFilterValues(
      displayName: json['display_name'] as String,
      identifierKey: json['identifier_key'] as String,
    );

Map<String, dynamic> _$SortAndFilterValuesToJson(
        SortAndFilterValues instance) =>
    <String, dynamic>{
      'display_name': instance.displayName,
      'identifier_key': instance.identifierKey,
    };

SortAndFilterValidations _$SortAndFilterValidationsFromJson(
        Map<String, dynamic> json) =>
    SortAndFilterValidations(
      min: json['min'] as String,
      max: json['max'] as String,
    );

Map<String, dynamic> _$SortAndFilterValidationsToJson(
        SortAndFilterValidations instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
    };
