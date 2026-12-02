// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pc_config_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MFPCConfigResponse _$MFPCConfigResponseFromJson(Map<String, dynamic> json) =>
    MFPCConfigResponse(
      data: json['data'] == null
          ? null
          : PCConfigData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$MFPCConfigResponseToJson(MFPCConfigResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

PCConfigData _$PCConfigDataFromJson(Map<String, dynamic> json) => PCConfigData(
      pcConfig: PCConfig.fromJson(json['pc_config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PCConfigDataToJson(PCConfigData instance) =>
    <String, dynamic>{
      'pc_config': instance.pcConfig,
    };

PCConfig _$PCConfigFromJson(Map<String, dynamic> json) => PCConfig(
      comparisonMinProducts: json['comparison_min_products'] as int,
      performanceDisclaimer: json['performance_disclaimer'] as String,
      comparisonDisclaimer: json['comparison_disclaimer'] as String,
      performanceShareEnabledFlag:
          json['performance_share_enabled_flag'] as bool,
      comparisonShareEnabledFlag: json['comparison_share_enabled_flag'] as bool,
      performanceShareText: json['performance_share_text'] as String,
      comparisonShareText: json['comparison_share_text'] as String,
      sipCalcDisclaimer: json['sip_calc_disclaimer'] as String,
      swpCalcDisclaimer: json['swp_calc_disclaimer'] as String,
      sipCalcShareEnabledFlag: json['sip_calc_share_enabled_flag'] as bool,
      swpCalcShareEnabledFlag: json['swp_calc_share_enabled_flag'] as bool,
      swpCalcShareText: json['swp_calc_share_text'] as String,
      sipCalcShareText: json['sip_calc_share_text'] as String,
    );

Map<String, dynamic> _$PCConfigToJson(PCConfig instance) => <String, dynamic>{
      'comparison_min_products': instance.comparisonMinProducts,
      'performance_disclaimer': instance.performanceDisclaimer,
      'comparison_disclaimer': instance.comparisonDisclaimer,
      'performance_share_enabled_flag': instance.performanceShareEnabledFlag,
      'comparison_share_enabled_flag': instance.comparisonShareEnabledFlag,
      'performance_share_text': instance.performanceShareText,
      'comparison_share_text': instance.comparisonShareText,
      'sip_calc_disclaimer': instance.sipCalcDisclaimer,
      'swp_calc_disclaimer': instance.swpCalcDisclaimer,
      'sip_calc_share_enabled_flag': instance.sipCalcShareEnabledFlag,
      'swp_calc_share_enabled_flag': instance.swpCalcShareEnabledFlag,
      'swp_calc_share_text': instance.swpCalcShareText,
      'sip_calc_share_text': instance.sipCalcShareText,
    };
