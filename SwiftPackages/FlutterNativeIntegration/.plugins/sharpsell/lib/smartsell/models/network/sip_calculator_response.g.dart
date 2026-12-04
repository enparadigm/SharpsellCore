// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sip_calculator_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SipCalculatorResponse _$SipCalculatorResponseFromJson(
        Map<String, dynamic> json) =>
    SipCalculatorResponse(
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : ContentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SipCalculatorResponseToJson(
        SipCalculatorResponse instance) =>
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
      sipPeriod: json['sip_period'] as String,
      monthlySipAmount: json['monthly_sip_amount'] as String,
      totalInvestment: json['total_investment'] as String,
      schemeMarketValue: json['scheme_market_value'] as String,
      schemeReturns: json['scheme_returns'] as String,
    );

Map<String, dynamic> _$CalculationHighlightToJson(
        CalculationHighlight instance) =>
    <String, dynamic>{
      'sip_period': instance.sipPeriod,
      'monthly_sip_amount': instance.monthlySipAmount,
      'total_investment': instance.totalInvestment,
      'scheme_market_value': instance.schemeMarketValue,
      'scheme_returns': instance.schemeReturns,
    };

DetailedData _$DetailedDataFromJson(Map<String, dynamic> json) => DetailedData(
      date: json['date'] as String,
      nav: json['nav'] as String,
      units: json['units'] as String,
      cashFlow: json['cash_flow'] as String,
      sipValue: json['sip_value'] as String,
    );

Map<String, dynamic> _$DetailedDataToJson(DetailedData instance) =>
    <String, dynamic>{
      'date': instance.date,
      'nav': instance.nav,
      'units': instance.units,
      'cash_flow': instance.cashFlow,
      'sip_value': instance.sipValue,
    };
