import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

part 'sip_calculator_response.g.dart';

@JsonSerializable()
class SipCalculatorResponse {
  final String message;
  final ContentData? data;

  SipCalculatorResponse({
    required this.message,
    this.data,
  });

  factory SipCalculatorResponse.fromJson(Map<String, dynamic> json) =>
      _$SipCalculatorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SipCalculatorResponseToJson(this);
}

@JsonSerializable()
class ContentData {

  @JsonKey(name: 'fund_id')
  final int fundId;

  @JsonKey(name: 'fund_name')
  final String fundName;

  @JsonKey(name: 'calculation_highlight')
  final CalculationHighlight calculationHighlight;

  @JsonKey(name: 'detailed_data')
  final List<DetailedData> detailedData;

  ContentData({
    required this.fundId,
    required this.fundName,
    required this.calculationHighlight,
    required this.detailedData,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) =>
      _$ContentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContentDataToJson(this);
}

@JsonSerializable()
class CalculationHighlight {
  @JsonKey(name: 'sip_period')
  final String sipPeriod;

  @JsonKey(name: 'monthly_sip_amount')
  final String monthlySipAmount;

  @JsonKey(name: 'total_investment')
  final String totalInvestment;

  @JsonKey(name: 'scheme_market_value')
  final String schemeMarketValue;

  @JsonKey(name: 'scheme_returns')
  final String schemeReturns;

  CalculationHighlight({
    required this.sipPeriod,
    required this.monthlySipAmount,
    required this.totalInvestment,
    required this.schemeMarketValue,
    required this.schemeReturns,
  });

  factory CalculationHighlight.fromJson(Map<String, dynamic> json) =>
      _$CalculationHighlightFromJson(json);

  Map<String, dynamic> toJson() => _$CalculationHighlightToJson(this);
}

@JsonSerializable()
class DetailedData {
  @JsonKey(name: 'date')
  final String date;

  @JsonKey(name: 'nav')
  final String nav;

  @JsonKey(name: 'units')
  final String units;

  @JsonKey(name: 'cash_flow')
  final String cashFlow;

  @JsonKey(name: 'sip_value')
  final String sipValue;

  DetailedData({
    required this.date,
    required this.nav,
    required this.units,
    required this.cashFlow,
    required this.sipValue,
  });

  factory DetailedData.fromJson(Map<String, dynamic> json) =>
      _$DetailedDataFromJson(json);

  Map<String, dynamic> toJson() => _$DetailedDataToJson(this);
}
