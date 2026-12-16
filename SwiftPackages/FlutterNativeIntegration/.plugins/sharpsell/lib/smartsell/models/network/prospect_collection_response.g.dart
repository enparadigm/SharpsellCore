// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prospect_collection_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProspectCollectionData _$ProspectCollectionDataFromJson(
        Map<String, dynamic> json) =>
    ProspectCollectionData(
      collectProspectDataDvc: json['collect_prospect_data_dvc'] as bool,
      collectProspectDataSalesBundle:
          json['collect_prospect_data_sales_bundle'] as bool,
      collectProspectDataMfSalesBundle:
          json['collect_prospect_data_mf_sales_bundle'] as bool,
      collectProspectDataPresentation:
          json['collect_prospect_data_presentation'] as bool,
      collectProspectDataMarketingCollateral:
          json['collect_prospect_data_marketing_collateral'] as bool? ?? false,
      collectProspectDataBiAutomation:
          json['collect_prospect_data_bi_automation'] as bool? ?? false,
    );

Map<String, dynamic> _$ProspectCollectionDataToJson(
        ProspectCollectionData instance) =>
    <String, dynamic>{
      'collect_prospect_data_dvc': instance.collectProspectDataDvc,
      'collect_prospect_data_sales_bundle':
          instance.collectProspectDataSalesBundle,
      'collect_prospect_data_mf_sales_bundle':
          instance.collectProspectDataMfSalesBundle,
      'collect_prospect_data_presentation':
          instance.collectProspectDataPresentation,
      'collect_prospect_data_marketing_collateral':
          instance.collectProspectDataMarketingCollateral,
      'collect_prospect_data_bi_automation':
          instance.collectProspectDataBiAutomation,
    };
