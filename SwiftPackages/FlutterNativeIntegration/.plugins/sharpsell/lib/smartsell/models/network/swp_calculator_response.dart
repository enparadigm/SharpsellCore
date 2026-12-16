import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

part 'swp_calculator_response.g.dart';

@JsonSerializable()
class SwpCalculatorResponse {
  final String message;
  final ContentData? data;

  SwpCalculatorResponse({
    required this.message,
    this.data,
  });

  factory SwpCalculatorResponse.fromJson(Map<String, dynamic> json) =>
      _$SwpCalculatorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SwpCalculatorResponseToJson(this);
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
  @JsonKey(name: 'swp_period')
  final String swpPeriod;

  @JsonKey(name: 'initial_investment')
  final String initialInvestment;

  @JsonKey(name: 'withdrawal_amount')
  final String withdrawalAmount;

  @JsonKey(name: 'swp_frequency')
  final String swpFrequency;

  @JsonKey(name: 'total_withdrawal')
  final String totalWithdrawal;

  @JsonKey(name: 'scheme_market_value')
  final String schemeMarketValue;

  @JsonKey(name: 'scheme_returns')
  final String schemeReturns;

  CalculationHighlight({
    required this.swpPeriod,
    required this.initialInvestment,
    required this.withdrawalAmount,
    required this.swpFrequency,
    required this.totalWithdrawal,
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

  @JsonKey(name: 'swp_value')
  final String swpValue;

  DetailedData({
    required this.date,
    required this.nav,
    required this.units,
    required this.cashFlow,
    required this.swpValue,
  });

  factory DetailedData.fromJson(Map<String, dynamic> json) =>
      _$DetailedDataFromJson(json);

  Map<String, dynamic> toJson() => _$DetailedDataToJson(this);
}
