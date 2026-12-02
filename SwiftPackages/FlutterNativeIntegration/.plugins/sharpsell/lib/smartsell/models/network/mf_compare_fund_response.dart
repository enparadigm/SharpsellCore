import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'mf_compare_fund_response.g.dart';

@JsonSerializable()
class MFCompareFundResponse extends CommonValidationErrorResponse {
  MFCompareFundResponse({
    this.data,
  });

  @JsonKey(name: "data")
  CompareFundData? data;

  factory MFCompareFundResponse.fromJson(Map<String, dynamic> json) =>
      _$MFCompareFundResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MFCompareFundResponseToJson(this);
}

@JsonSerializable()
class CompareFundData {
  CompareFundData({
    required this.performance,
    required this.riskParameters,
    required this.exitLoad,
    required this.expenseRatio,
  });

  @JsonKey(name: "performance")
  List<Performance>? performance;
  @JsonKey(name: "risk_parameters")
  List<RiskParameter>? riskParameters;
  @JsonKey(name: "exit_load")
  List<ExitLoad>? exitLoad;
  @JsonKey(name: "expense_ratio")
  List<ExpenseRatio>? expenseRatio;

  factory CompareFundData.fromJson(Map<String, dynamic> json) =>
      _$CompareFundDataFromJson(json);

  Map<String, dynamic> toJson() => _$CompareFundDataToJson(this);
}

@JsonSerializable()
class Performance {
  Performance({
    required this.fundName,
    required this.return3Months,
    required this.return6Months,
    required this.return1Year,
    required this.return3Year,
    required this.return5Year,
    required this.isPrimaryFund,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "return3_months")
  String return3Months;
  @JsonKey(name: "return6_months")
  String return6Months;
  @JsonKey(name: "return1_year")
  String return1Year;
  @JsonKey(name: "return3_year")
  String return3Year;
  @JsonKey(name: "return5_year")
  String return5Year;
  @JsonKey(name: "is_primary_fund")
  bool isPrimaryFund;

  factory Performance.fromJson(Map<String, dynamic> json) =>
      _$PerformanceFromJson(json);

  Map<String, dynamic> toJson() => _$PerformanceToJson(this);
}

@JsonSerializable()
class RiskParameter {
  RiskParameter({
    required this.fundName,
    required this.beta,
    required this.sharpe,
    required this.alpha,
    required this.isPrimaryFund,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "beta")
  String beta;
  @JsonKey(name: "sharpe")
  String sharpe;
  @JsonKey(name: "alpha")
  String alpha;
  @JsonKey(name: "is_primary_fund")
  bool isPrimaryFund;

  factory RiskParameter.fromJson(Map<String, dynamic> json) =>
      _$RiskParameterFromJson(json);

  Map<String, dynamic> toJson() => _$RiskParameterToJson(this);
}

@JsonSerializable()
class ExitLoad {
  ExitLoad({
    required this.fundName,
    required this.exitLoad,
    required this.isPrimaryFund,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "exit_load")
  String exitLoad;
  @JsonKey(name: "is_primary_fund")
  bool isPrimaryFund;

  factory ExitLoad.fromJson(Map<String, dynamic> json) =>
      _$ExitLoadFromJson(json);

  Map<String, dynamic> toJson() => _$ExitLoadToJson(this);
}

@JsonSerializable()
class ExpenseRatio {
  ExpenseRatio({
    required this.fundName,
    required this.expenseRatio,
    required this.isPrimaryFund,
  });

  @JsonKey(name: "fund_name")
  String fundName;
  @JsonKey(name: "expense_ratio")
  String expenseRatio;
  @JsonKey(name: "is_primary_fund")
  bool isPrimaryFund;

  factory ExpenseRatio.fromJson(Map<String, dynamic> json) =>
      _$ExpenseRatioFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseRatioToJson(this);
}
