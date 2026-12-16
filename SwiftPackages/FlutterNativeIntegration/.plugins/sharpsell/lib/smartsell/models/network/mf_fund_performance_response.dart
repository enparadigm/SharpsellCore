import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'mf_fund_performance_response.g.dart';

@JsonSerializable()
class MFFundPerformanceResponse extends CommonValidationErrorResponse{
  MFFundPerformanceResponse({
    this.data,
  });

  @JsonKey(name: "data")
  FundPerformanceData? data;

  factory MFFundPerformanceResponse.fromJson(Map<String, dynamic> json) =>
      _$MFFundPerformanceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MFFundPerformanceResponseToJson(this);
}

@JsonSerializable()
class FundPerformanceData {
  FundPerformanceData({
    required this.lumpsumReturns,
    required this.sipReturns,
    required this.riskParameters,
    this.riskometer,
    required this.exitLoad,
    required this.expenseRatio,
  });

  @JsonKey(name: "lumpsum_returns")
  LumpsumReturns? lumpsumReturns;
  @JsonKey(name: "sip_returns")
  SIPReturns? sipReturns;
  @JsonKey(name: "risk_parameters")
  RiskParameter? riskParameters;
  @JsonKey(name: "riskometer")
  Riskometer? riskometer;
  @JsonKey(name: "exit_load")
  ExitLoad? exitLoad;
  @JsonKey(name: "expense_ratio")
  ExpenseRatio? expenseRatio;

  factory FundPerformanceData.fromJson(Map<String, dynamic> json) =>
      _$FundPerformanceDataFromJson(json);

  Map<String, dynamic> toJson() => _$FundPerformanceDataToJson(this);
}

@JsonSerializable()
class LumpsumReturns {
  LumpsumReturns(
      {required this.fundName,
      this.return3Months,
      this.return6Months,
      this.return1Year,
      this.return3Year,
      this.return5Year});

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "return3_months")
  String? return3Months;
  @JsonKey(name: "return6_months")
  String? return6Months;
  @JsonKey(name: "return1_year")
  String? return1Year;
  @JsonKey(name: "return3_year")
  String? return3Year;
  @JsonKey(name: "return5_year")
  String? return5Year;

  factory LumpsumReturns.fromJson(Map<String, dynamic> json) =>
      _$LumpsumReturnsFromJson(json);

  Map<String, dynamic> toJson() => _$LumpsumReturnsToJson(this);
}

@JsonSerializable()
class SIPReturns {
  SIPReturns(
      {required this.fundName,
      required this.return3Months,
      this.return6Months,
      this.return1Year,
      this.return3Year,
      this.return5Year});

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "return3_months")
  String? return3Months;
  @JsonKey(name: "return6_months")
  String? return6Months;
  @JsonKey(name: "return1_year")
  String? return1Year;
  @JsonKey(name: "return3_year")
  String? return3Year;
  @JsonKey(name: "return5_year")
  String? return5Year;

  factory SIPReturns.fromJson(Map<String, dynamic> json) =>
      _$SIPReturnsFromJson(json);

  Map<String, dynamic> toJson() => _$SIPReturnsToJson(this);
}

@JsonSerializable()
class RiskParameter {
  RiskParameter({
    required this.fundName,
    required this.beta,
    required this.sharpe,
    required this.alpha,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "beta")
  String beta;
  @JsonKey(name: "sharpe")
  String sharpe;
  @JsonKey(name: "alpha")
  String alpha;

  factory RiskParameter.fromJson(Map<String, dynamic> json) =>
      _$RiskParameterFromJson(json);

  Map<String, dynamic> toJson() => _$RiskParameterToJson(this);
}

@JsonSerializable()
class Riskometer {
  Riskometer({
    this.riskometer,
    required this.productLabel,
  });

  @JsonKey(name: "riskometer")
  String? riskometer;
  @JsonKey(name: "product_label")
  String productLabel;

  factory Riskometer.fromJson(Map<String, dynamic> json) =>
      _$RiskometerFromJson(json);

  Map<String, dynamic> toJson() => _$RiskometerToJson(this);
}

@JsonSerializable()
class ExitLoad {
  ExitLoad({
    required this.fundName,
    required this.exitLoad,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "exit_load")
  String exitLoad;

  factory ExitLoad.fromJson(Map<String, dynamic> json) =>
      _$ExitLoadFromJson(json);

  Map<String, dynamic> toJson() => _$ExitLoadToJson(this);
}

@JsonSerializable()
class ExpenseRatio {
  ExpenseRatio({
    required this.fundName,
    required this.expenseRatio,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "expense_ratio")
  String expenseRatio;

  factory ExpenseRatio.fromJson(Map<String, dynamic> json) =>
      _$ExpenseRatioFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseRatioToJson(this);
}
