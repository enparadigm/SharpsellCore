// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_values_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FilterValueResponse _$FilterValueResponseFromJson(Map<String, dynamic> json) =>
    FilterValueResponse(
      data: FilterValueResponseData.fromJson(
          json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$FilterValueResponseToJson(
        FilterValueResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

FilterValueResponseData _$FilterValueResponseDataFromJson(
        Map<String, dynamic> json) =>
    FilterValueResponseData(
      values: (json['values'] as List<dynamic>?)
          ?.map((e) => SortAndFilterValues.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$FilterValueResponseDataToJson(
        FilterValueResponseData instance) =>
    <String, dynamic>{
      'values': instance.values,
      'count': instance.count,
    };
