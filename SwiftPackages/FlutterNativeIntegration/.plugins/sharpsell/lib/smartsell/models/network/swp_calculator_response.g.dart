// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'swp_calculator_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SwpCalculatorResponse _$SwpCalculatorResponseFromJson(
        Map<String, dynamic> json) =>
    SwpCalculatorResponse(
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : ContentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SwpCalculatorResponseToJson(
        SwpCalculatorResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

ContentData _$ContentDataFromJson(Map<String, dynamic> json) => ContentData(
      fundId: json['fund_id'] as int,
      fundName: json['fund_name'] as String,
      calculationHighlight: CalculationHighlight.fromJson(
          json['calculation_highlight'] as Map<String, dynamic>),
      detailedData: (json['detailed_data'] as List<dynamic>)
          .map((e) => DetailedData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContentDataToJson(ContentData instance) =>
    <String, dynamic>{
      'fund_id': instance.fundId,
      'fund_name': instance.fundName,
      'calculation_highlight': instance.calculationHighlight,
      'detailed_data': instance.detailedData,
    };

CalculationHighlight _$CalculationHighlightFromJson(
        Map<String, dynamic> json) =>
    CalculationHighlight(
      swpPeriod: json['swp_period'] as String,
      initialInvestment: json['initial_investment'] as String,
      withdrawalAmount: json['withdrawal_amount'] as String,
      swpFrequency: json['swp_frequency'] as String,
      totalWithdrawal: json['total_withdrawal'] as String,
      schemeMarketValue: json['scheme_market_value'] as String,
      schemeReturns: json['scheme_returns'] as String,
    );

Map<String, dynamic> _$CalculationHighlightToJson(
        CalculationHighlight instance) =>
    <String, dynamic>{
      'swp_period': instance.swpPeriod,
      'initial_investment': instance.initialInvestment,
      'withdrawal_amount': instance.withdrawalAmount,
      'swp_frequency': instance.swpFrequency,
      'total_withdrawal': instance.totalWithdrawal,
      'scheme_market_value': instance.schemeMarketValue,
      'scheme_returns': instance.schemeReturns,
    };

DetailedData _$DetailedDataFromJson(Map<String, dynamic> json) => DetailedData(
      date: json['date'] as String,
      nav: json['nav'] as String,
      units: json['units'] as String,
      cashFlow: json['cash_flow'] as String,
      swpValue: json['swp_value'] as String,
    );

Map<String, dynamic> _$DetailedDataToJson(DetailedData instance) =>
    <String, dynamic>{
      'date': instance.date,
      'nav': instance.nav,
      'units': instance.units,
      'cash_flow': instance.cashFlow,
      'swp_value': instance.swpValue,
    };
