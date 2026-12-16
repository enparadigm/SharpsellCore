// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_fund_performance_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MFFundPerformanceResponse _$MFFundPerformanceResponseFromJson(
        Map<String, dynamic> json) =>
    MFFundPerformanceResponse(
      data: json['data'] == null
          ? null
          : FundPerformanceData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$MFFundPerformanceResponseToJson(
        MFFundPerformanceResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

FundPerformanceData _$FundPerformanceDataFromJson(Map<String, dynamic> json) =>
    FundPerformanceData(
      lumpsumReturns: json['lumpsum_returns'] == null
          ? null
          : LumpsumReturns.fromJson(
              json['lumpsum_returns'] as Map<String, dynamic>),
      sipReturns: json['sip_returns'] == null
          ? null
          : SIPReturns.fromJson(json['sip_returns'] as Map<String, dynamic>),
      riskParameters: json['risk_parameters'] == null
          ? null
          : RiskParameter.fromJson(
              json['risk_parameters'] as Map<String, dynamic>),
      riskometer: json['riskometer'] == null
          ? null
          : Riskometer.fromJson(json['riskometer'] as Map<String, dynamic>),
      exitLoad: json['exit_load'] == null
          ? null
          : ExitLoad.fromJson(json['exit_load'] as Map<String, dynamic>),
      expenseRatio: json['expense_ratio'] == null
          ? null
          : ExpenseRatio.fromJson(
              json['expense_ratio'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FundPerformanceDataToJson(
        FundPerformanceData instance) =>
    <String, dynamic>{
      'lumpsum_returns': instance.lumpsumReturns,
      'sip_returns': instance.sipReturns,
      'risk_parameters': instance.riskParameters,
      'riskometer': instance.riskometer,
      'exit_load': instance.exitLoad,
      'expense_ratio': instance.expenseRatio,
    };

LumpsumReturns _$LumpsumReturnsFromJson(Map<String, dynamic> json) =>
    LumpsumReturns(
      fundName: json['fund_name'] as String,
      return3Months: json['return3_months'] as String?,
      return6Months: json['return6_months'] as String?,
      return1Year: json['return1_year'] as String?,
      return3Year: json['return3_year'] as String?,
      return5Year: json['return5_year'] as String?,
    );

Map<String, dynamic> _$LumpsumReturnsToJson(LumpsumReturns instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'return3_months': instance.return3Months,
      'return6_months': instance.return6Months,
      'return1_year': instance.return1Year,
      'return3_year': instance.return3Year,
      'return5_year': instance.return5Year,
    };

SIPReturns _$SIPReturnsFromJson(Map<String, dynamic> json) => SIPReturns(
      fundName: json['fund_name'] as String,
      return3Months: json['return3_months'] as String?,
      return6Months: json['return6_months'] as String?,
      return1Year: json['return1_year'] as String?,
      return3Year: json['return3_year'] as String?,
      return5Year: json['return5_year'] as String?,
    );

Map<String, dynamic> _$SIPReturnsToJson(SIPReturns instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'return3_months': instance.return3Months,
      'return6_months': instance.return6Months,
      'return1_year': instance.return1Year,
      'return3_year': instance.return3Year,
      'return5_year': instance.return5Year,
    };

RiskParameter _$RiskParameterFromJson(Map<String, dynamic> json) =>
    RiskParameter(
      fundName: json['fund_name'] as String,
      beta: json['beta'] as String,
      sharpe: json['sharpe'] as String,
      alpha: json['alpha'] as String,
    );

Map<String, dynamic> _$RiskParameterToJson(RiskParameter instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'beta': instance.beta,
      'sharpe': instance.sharpe,
      'alpha': instance.alpha,
    };

Riskometer _$RiskometerFromJson(Map<String, dynamic> json) => Riskometer(
      riskometer: json['riskometer'] as String?,
      productLabel: json['product_label'] as String,
    );

Map<String, dynamic> _$RiskometerToJson(Riskometer instance) =>
    <String, dynamic>{
      'riskometer': instance.riskometer,
      'product_label': instance.productLabel,
    };

ExitLoad _$ExitLoadFromJson(Map<String, dynamic> json) => ExitLoad(
      fundName: json['fund_name'] as String,
      exitLoad: json['exit_load'] as String,
    );

Map<String, dynamic> _$ExitLoadToJson(ExitLoad instance) => <String, dynamic>{
      'fund_name': instance.fundName,
      'exit_load': instance.exitLoad,
    };

ExpenseRatio _$ExpenseRatioFromJson(Map<String, dynamic> json) => ExpenseRatio(
      fundName: json['fund_name'] as String,
      expenseRatio: json['expense_ratio'] as String,
    );

Map<String, dynamic> _$ExpenseRatioToJson(ExpenseRatio instance) =>
    <String, dynamic>{
      'fund_name': instance.fundName,
      'expense_ratio': instance.expenseRatio,
    };
