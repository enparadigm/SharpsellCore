import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'prospect_collection_response.g.dart';

@JsonSerializable()
class ProspectCollectionData {
  @JsonKey(name: "collect_prospect_data_dvc")
  final bool collectProspectDataDvc;
  @JsonKey(name: "collect_prospect_data_sales_bundle")
  final bool collectProspectDataSalesBundle;
  @JsonKey(name: "collect_prospect_data_mf_sales_bundle")
  final bool collectProspectDataMfSalesBundle;
  @JsonKey(name: "collect_prospect_data_presentation")
  final bool collectProspectDataPresentation;
  @JsonKey(
      name: "collect_prospect_data_marketing_collateral", defaultValue: false,)
  final bool collectProspectDataMarketingCollateral;
  @JsonKey(
      name: "collect_prospect_data_bi_automation", defaultValue: false,)
  final bool collectProspectDataBiAutomation;

  ProspectCollectionData({
    required this.collectProspectDataDvc,
    required this.collectProspectDataSalesBundle,
    required this.collectProspectDataMfSalesBundle,
    required this.collectProspectDataPresentation,
    required this.collectProspectDataMarketingCollateral,
    required this.collectProspectDataBiAutomation,
  });

  factory ProspectCollectionData.fromJson(Map<String, dynamic> json) =>
      _$ProspectCollectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProspectCollectionDataToJson(this);

  @override
  String toString() => json.encode(toJson());
}
