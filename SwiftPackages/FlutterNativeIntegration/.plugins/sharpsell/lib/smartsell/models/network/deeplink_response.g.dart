// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deeplink_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeeplinkResponse _$DeeplinkResponseFromJson(Map<String, dynamic> json) =>
    DeeplinkResponse(
      data: json['data'] == null
          ? null
          : ProductData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$DeeplinkResponseToJson(DeeplinkResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data?.toJson(),
    };

ProductData _$ProductDataFromJson(Map<String, dynamic> json) => ProductData(
      redirectUrl: json['redirect_url'] as String?,
      clientData: json['client_data'] as Map<String, dynamic>?,
      productFeaturesList: (json['product_features_list'] as List<dynamic>?)
          ?.map((e) => ProductFeatures.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductDataToJson(ProductData instance) =>
    <String, dynamic>{
      'redirect_url': instance.redirectUrl,
      'client_data': instance.clientData,
      'product_features_list':
          instance.productFeaturesList?.map((e) => e.toJson()).toList(),
    };

ProductFeatures _$ProductFeaturesFromJson(Map<String, dynamic> json) =>
    ProductFeatures(
      subProductName: json['subProductName'] as String,
      category: json['Category'] as String,
      name: json['Name'] as String,
      details1: json['Details 1'] as String,
      details2: json['Details 2'] as String,
      details3: json['Details 3'] as String,
      icon: json['Icon'] as String,
      features: (json['features'] as List<dynamic>)
          .map((e) => FeatureDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductFeaturesToJson(ProductFeatures instance) =>
    <String, dynamic>{
      'subProductName': instance.subProductName,
      'Category': instance.category,
      'Name': instance.name,
      'Details 1': instance.details1,
      'Details 2': instance.details2,
      'Details 3': instance.details3,
      'Icon': instance.icon,
      'features': instance.features.map((e) => e.toJson()).toList(),
    };

FeatureDetails _$FeatureDetailsFromJson(Map<String, dynamic> json) =>
    FeatureDetails(
      tool: json['Tool'] as String,
      icon: json['Icon'] as String,
      deeplink: json['Deeplink'] as String,
    );

Map<String, dynamic> _$FeatureDetailsToJson(FeatureDetails instance) =>
    <String, dynamic>{
      'Tool': instance.tool,
      'Icon': instance.icon,
      'Deeplink': instance.deeplink,
    };
