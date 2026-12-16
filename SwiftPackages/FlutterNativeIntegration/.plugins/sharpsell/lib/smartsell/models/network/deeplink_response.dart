// Package imports:
import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'deeplink_response.g.dart';

@JsonSerializable()
class DeeplinkResponse extends CommonValidationErrorResponse {
  @JsonKey(name: "data")
  ProductData? data; // Nullable property

  DeeplinkResponse({
    this.data,
  });

  factory DeeplinkResponse.fromJson(Map<String, dynamic> json) =>
      _$DeeplinkResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeeplinkResponseToJson(this);
}

@JsonSerializable()
class ProductData {
  @JsonKey(name: "redirect_url")
  String? redirectUrl;
  @JsonKey(name: "client_data")
  Map<String, dynamic>? clientData; // Nullable Map
  @JsonKey(name: "product_features_list")
  List<ProductFeatures>? productFeaturesList; // Nullable List

  ProductData({
    this.redirectUrl,
    this.clientData,
    this.productFeaturesList,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDataToJson(this);
}

@JsonSerializable()
class ProductFeatures {
  @JsonKey(name: "subProductName")
  String subProductName;
  @JsonKey(name: "Category")
  String category;
  @JsonKey(name: "Name")
  String name;
  @JsonKey(name: "Details 1")
  String details1;
  @JsonKey(name: "Details 2")
  String details2;
  @JsonKey(name: "Details 3")
  String details3;
  @JsonKey(name: "Icon")
  String icon;
  @JsonKey(name: "features")
  List<FeatureDetails> features;

  ProductFeatures({
    required this.subProductName,
    required this.category,
    required this.name,
    required this.details1,
    required this.details2,
    required this.details3,
    required this.icon,
    required this.features,
  });

  factory ProductFeatures.fromJson(Map<String, dynamic> json) =>
      _$ProductFeaturesFromJson(json);

  Map<String, dynamic> toJson() => _$ProductFeaturesToJson(this);
}

@JsonSerializable()
class FeatureDetails {
  @JsonKey(name: "Tool")
  String tool;
  @JsonKey(name: "Icon")
  String icon;
  @JsonKey(name: "Deeplink")
  String deeplink;

  FeatureDetails({
    required this.tool,
    required this.icon,
    required this.deeplink,
  });

  factory FeatureDetails.fromJson(Map<String, dynamic> json) =>
      _$FeatureDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$FeatureDetailsToJson(this);
}
