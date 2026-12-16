// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_compare_fund_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MFCompareFundResponse _$MFCompareFundResponseFromJson(
        Map<String, dynamic> json) =>
    MFCompareFundResponse(
      data: json['data'] == null
          ? null
          : CompareFundData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$MFCompareFundResponseToJson(
        MFCompareFundResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

CompareFundData _$CompareFundDataFromJson(Map<String, dynamic> json) =>
    CompareFundData(
      performance: (json['performance'] as List<dynamic>?)
          ?.map((e) => Performance.fromJson(e as Map<String, dynamic>))
          .toList(),
      riskParameters: (json['risk_parameters'] as List<dynamic>?)
          ?.map((e) => RiskParameter.fromJson(e as Map<String, dynamic>))
          .toList(),
      exitLoad: (json['exit_load'] as List<dynamic>?)
          ?.map((e) => ExitLoad.fromJson(e as Map<String, dynamic>))
          .toList(),
      expenseRatio: (json['expense_ratio'] as List<dynamic>?)
          ?.map((e) => ExpenseRatio.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CompareFundDataToJson(CompareFundData instance) =>
    <String, dynamic>{
      'performance': instance.performance,
      'risk_parameters': instance.riskParameters,
      'exit_load': instance.exitLoad,
      'expense_ratio': instance.expenseRatio,
    };

Performance _$PerformanceFromJson(Map<String, dynamic> json) => Performance(
      fundName: json['fund_name'] as String,
      return3Months: json['return3_months'] as String,
      return6Months: json['return6_months'] as String,
      return1Year: json['return1_year'] as String,
      return3Year: json['return3_year'] as String,
      return5Year: json['return5_year'] as String,
      isPrimaryFund: json['is_primary_fund'] as bool,
    );

Map<String, dynamic> _$PerformanceToJson(Performance instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'return3_months': instance.return3Months,
      'return6_months': instance.return6Months,
      'return1_year': instance.return1Year,
      'return3_year': instance.return3Year,
      'return5_year': instance.return5Year,
      'is_primary_fund': instance.isPrimaryFund,
    };

RiskParameter _$RiskParameterFromJson(Map<String, dynamic> json) =>
    RiskParameter(
      fundName: json['fund_name'] as String,
      beta: json['beta'] as String,
      sharpe: json['sharpe'] as String,
      alpha: json['alpha'] as String,
      isPrimaryFund: json['is_primary_fund'] as bool,
    );

Map<String, dynamic> _$RiskParameterToJson(RiskParameter instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'beta': instance.beta,
      'sharpe': instance.sharpe,
      'alpha': instance.alpha,
      'is_primary_fund': instance.isPrimaryFund,
    };

ExitLoad _$ExitLoadFromJson(Map<String, dynamic> json) => ExitLoad(
      fundName: json['fund_name'] as String,
      exitLoad: json['exit_load'] as String,
      isPrimaryFund: json['is_primary_fund'] as bool,
    );

Map<String, dynamic> _$ExitLoadToJson(ExitLoad instance) => <String, dynamic>{
      'fund_name': instance.fundName,
      'exit_load': instance.exitLoad,
      'is_primary_fund': instance.isPrimaryFund,
    };

ExpenseRatio _$ExpenseRatioFromJson(Map<String, dynamic> json) => ExpenseRatio(
      fundName: json['fund_name'] as String,
      expenseRatio: json['expense_ratio'] as String,
      isPrimaryFund: json['is_primary_fund'] as bool,
    );

Map<String, dynamic> _$ExpenseRatioToJson(ExpenseRatio instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'expense_ratio': instance.expenseRatio,
      'is_primary_fund': instance.isPrimaryFund,
    };
