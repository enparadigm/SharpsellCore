import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'mf_pc_config_response.g.dart';

@JsonSerializable()
class MFPCConfigResponse extends CommonValidationErrorResponse{
  MFPCConfigResponse({
    this.data,
  });

  @JsonKey(name: "data")
  PCConfigData? data;

  factory MFPCConfigResponse.fromJson(Map<String, dynamic> json) => _$MFPCConfigResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MFPCConfigResponseToJson(this);
}

@JsonSerializable()
class PCConfigData {
  PCConfigData({
    required this.pcConfig,
  });

  @JsonKey(name: "pc_config")
  PCConfig pcConfig;

  factory PCConfigData.fromJson(Map<String, dynamic> json) => _$PCConfigDataFromJson(json);

  Map<String, dynamic> toJson() => _$PCConfigDataToJson(this);
}

@JsonSerializable()
class PCConfig {
  PCConfig({
    required this.comparisonMinProducts,
    required this.performanceDisclaimer,
    required this.comparisonDisclaimer,
    required this.performanceShareEnabledFlag,
    required this.comparisonShareEnabledFlag,
    required this.performanceShareText,
    required this.comparisonShareText,
    required this.sipCalcDisclaimer,
    required this.swpCalcDisclaimer,
    required this.sipCalcShareEnabledFlag,
    required this.swpCalcShareEnabledFlag,
    required this.swpCalcShareText,
    required this.sipCalcShareText,
  });

  @JsonKey(name: "comparison_min_products")
  int comparisonMinProducts;
  @JsonKey(name: "performance_disclaimer")
  String performanceDisclaimer;
  @JsonKey(name: "comparison_disclaimer")
  String comparisonDisclaimer;
  @JsonKey(name: "performance_share_enabled_flag")
  bool performanceShareEnabledFlag;
  @JsonKey(name: "comparison_share_enabled_flag")
  bool comparisonShareEnabledFlag;
  @JsonKey(name: "performance_share_text")
  String performanceShareText;
  @JsonKey(name: "comparison_share_text")
  String comparisonShareText;
  @JsonKey(name: "sip_calc_disclaimer")
  String sipCalcDisclaimer;
  @JsonKey(name: "swp_calc_disclaimer")
  String swpCalcDisclaimer;
  @JsonKey(name: "sip_calc_share_enabled_flag")
  bool sipCalcShareEnabledFlag;
  @JsonKey(name: "swp_calc_share_enabled_flag")
  bool swpCalcShareEnabledFlag;
  @JsonKey(name: "swp_calc_share_text")
  String swpCalcShareText;
  @JsonKey(name: "sip_calc_share_text")
  String sipCalcShareText;


  factory PCConfig.fromJson(Map<String, dynamic> json) => _$PCConfigFromJson(json);

  Map<String, dynamic> toJson() => _$PCConfigToJson(this);
}
