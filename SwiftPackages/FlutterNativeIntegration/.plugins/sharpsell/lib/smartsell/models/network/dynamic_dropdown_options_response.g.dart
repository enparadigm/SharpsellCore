// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dynamic_dropdown_options_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DynamicDropdownOptionsResponse _$DynamicDropdownOptionsResponseFromJson(
        Map<String, dynamic> json) =>
    DynamicDropdownOptionsResponse(
      data: json['data'] == null
          ? null
          : DynamicDropdownOptionsData.fromJson(
              json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$DynamicDropdownOptionsResponseToJson(
        DynamicDropdownOptionsResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData?.toJson(),
      'data': instance.data?.toJson(),
    };

DynamicDropdownOptionsData _$DynamicDropdownOptionsDataFromJson(
        Map<String, dynamic> json) =>
    DynamicDropdownOptionsData(
      values: (json['values'] as List<dynamic>?)
          ?.map((e) => DynamicDropdownOptionItem.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => DynamicDropdownOptionItem.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['total_count'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      offset: (json['offset'] as num?)?.toInt(),
      hasMore: json['has_more'] as bool?,
    );

Map<String, dynamic> _$DynamicDropdownOptionsDataToJson(
        DynamicDropdownOptionsData instance) =>
    <String, dynamic>{
      'values': instance.values?.map((e) => e.toJson()).toList(),
      'items': instance.items?.map((e) => e.toJson()).toList(),
      'total_count': instance.totalCount,
      'limit': instance.limit,
      'offset': instance.offset,
      'has_more': instance.hasMore,
    };

DynamicDropdownOptionItem _$DynamicDropdownOptionItemFromJson(
        Map<String, dynamic> json) =>
    DynamicDropdownOptionItem(
      label: json['label'] as String? ?? '',
      id: json['id'] as String?,
    );

Map<String, dynamic> _$DynamicDropdownOptionItemToJson(
        DynamicDropdownOptionItem instance) =>
    <String, dynamic>{
      'label': instance.label,
      'id': instance.id,
    };
