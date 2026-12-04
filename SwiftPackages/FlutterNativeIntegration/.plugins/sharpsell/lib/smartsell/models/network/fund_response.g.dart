// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fund_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FundListResponse _$FundListResponseFromJson(Map<String, dynamic> json) =>
    FundListResponse(
      data: json['data'] == null
          ? null
          : ContentData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$FundListResponseToJson(FundListResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

CategoryResponse _$CategoryResponseFromJson(Map<String, dynamic> json) =>
    CategoryResponse(
      data: json['data'] as Map<String, dynamic>?,
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$CategoryResponseToJson(CategoryResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

FundResponse _$FundResponseFromJson(Map<String, dynamic> json) => FundResponse(
      data: json['data'] == null
          ? null
          : FundDetail.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = json['error_code'] as int?
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$FundResponseToJson(FundResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      'message': instance.message,
      'detail': instance.detail,
      'error_code': instance.errorCode,
      'error_data': instance.errorData,
      'data': instance.data,
    };

FundDetail _$FundDetailFromJson(Map<String, dynamic> json) => FundDetail(
      fundDetails: Fund.fromJson(json['fund_details'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FundDetailToJson(FundDetail instance) =>
    <String, dynamic>{
      'fund_details': instance.fundDetails,
    };

ContentData _$ContentDataFromJson(Map<String, dynamic> json) => ContentData(
      funds: (json['funds'] as List<dynamic>)
          .map((e) => Fund.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContentDataToJson(ContentData instance) =>
    <String, dynamic>{
      'funds': instance.funds,
    };

Fund _$FundFromJson(Map<String, dynamic> json) => Fund(
      fundId: json['fund_id'] as int,
      fundName: json['fund_name'] as String,
      fundCategory: json['fund_category'] as String,
      subCategory: json['sub_category'] as String,
      lastNavDate: json['last_nav_date'] as String?,
      asOnDate: json['as_on_date'] as String?,
      earliestNavDate: json['earliest_nav_date'] as String?,
      isCompetitorProduct: json['is_competitor_product'] as bool? ?? false,
      exitLoad: json['exit_load'] as String?,
      fundBenchmark1: json['fund_benchmark_1'] as String?,
      fundBenchmark2: json['fund_benchmark_2'] as String?,
      fundManager: json['fund_manager'] as String?,
      inceptionDate: json['inception_date'] as String?,
      lockinPeriod: json['lockin_period'] as String?,
      productLabel: json['product_label'] as String?,
      riskometer: json['riskometer'] as String?,
      highlights: (json['highlights'] as List<dynamic>?)
          ?.map((e) => Highlight.fromJson(e as Map<String, dynamic>))
          .toList(),
      faqPage: (json['faq_page'] as List<dynamic>?)
          ?.map((e) => FAQPage.fromJson(e as Map<String, dynamic>))
          .toList(),
      calcValidation: json['calc_validation'] == null
          ? null
          : CalcValidation.fromJson(
              json['calc_validation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FundToJson(Fund instance) => <String, dynamic>{
      'fund_id': instance.fundId,
      'fund_name': instance.fundName,
      'fund_category': instance.fundCategory,
      'sub_category': instance.subCategory,
      'is_competitor_product': instance.isCompetitorProduct,
      'exit_load': instance.exitLoad,
      'fund_benchmark_1': instance.fundBenchmark1,
      'fund_benchmark_2': instance.fundBenchmark2,
      'fund_manager': instance.fundManager,
      'inception_date': instance.inceptionDate,
      'lockin_period': instance.lockinPeriod,
      'product_label': instance.productLabel,
      'riskometer': instance.riskometer,
      'last_nav_date': instance.lastNavDate,
      'as_on_date': instance.asOnDate,
      'earliest_nav_date': instance.earliestNavDate,
      'highlights': instance.highlights,
      'faq_page': instance.faqPage,
      'calc_validation': instance.calcValidation,
    };

Highlight _$HighlightFromJson(Map<String, dynamic> json) => Highlight(
      highlightPageName: json['highlight_page_name'] as String,
      highlightsHeading: json['highlights_heading'] as String,
      highlightsBanner: json['highlights_banner'] as String,
      highlightsPoints: json['highlights_points'] as String,
      highlightsDisclaimer: json['highlights_disclaimer'] as String,
      highlightMessageShareEnabledFlag:
          json['highlight_message_share_enabled_flag'] as bool,
      highlightMessageShareText: json['highlight_message_share_text'] as String,
      highlightsCollateralSectionHeader:
          json['highlights_collateral_section_header'] as String,
      highlightsCollateral1Label:
          json['highlights_collateral_1_label'] as String,
      highlightsCollateral1File: json['highlights_collateral_1_file'] as String,
      highlights1CollateralType: json['highlights_1_collateral_type'] as String,
      highlightCollateral1ShareEnabledFlag:
          json['highlight_collateral_1_share_enabled_flag'] as bool,
      highlightCollateral1ShareText:
          json['highlight_collateral_1_share_text'] as String,
      highlightsCollateral2Label:
          json['highlights_collateral_2_label'] as String,
      highlightsCollateral2File: json['highlights_collateral_2_file'] as String,
      highlights2CollateralType: json['highlights_2_collateral_type'] as String,
      highlightCollateral2ShareEnabledFlag:
          json['highlight_collateral_2_share_enabled_flag'] as bool,
      highlightCollateral2ShareText:
          json['highlight_collateral_2_share_text'] as String,
      highlightsCollateral3Label:
          json['highlights_collateral_3_label'] as String,
      highlightsCollateral3File: json['highlights_collateral_3_file'] as String,
      highlights3CollateralType: json['highlights_3_collateral_type'] as String,
      highlightCollateral3ShareEnabledFlag:
          json['highlight_collateral_3_share_enabled_flag'] as bool,
      highlightCollateral3ShareText:
          json['highlight_collateral_3_share_text'] as String,
      deeplinkSectionHeader: json['deeplink_section_header'] as String,
      highlightsDeeplink1Label: json['highlights_deeplink_1_label'] as String,
      highlightsDeeplink1: json['highlights_deeplink_1'] as String,
      highlightsDeeplink2Label: json['highlights_deeplink_2_label'] as String,
      highlightsDeeplink2: json['highlights_deeplink_2'] as String,
      highlightsDeeplink3: json['highlights_deeplink_3'] as String,
      highlightsDeeplink3Label: json['highlights_deeplink_3_label'] as String,
    );

Map<String, dynamic> _$HighlightToJson(Highlight instance) => <String, dynamic>{
      'highlight_page_name': instance.highlightPageName,
      'highlights_heading': instance.highlightsHeading,
      'highlights_banner': instance.highlightsBanner,
      'highlights_points': instance.highlightsPoints,
      'highlights_disclaimer': instance.highlightsDisclaimer,
      'highlight_message_share_enabled_flag':
          instance.highlightMessageShareEnabledFlag,
      'highlight_message_share_text': instance.highlightMessageShareText,
      'highlights_collateral_section_header':
          instance.highlightsCollateralSectionHeader,
      'highlights_collateral_1_label': instance.highlightsCollateral1Label,
      'highlights_collateral_1_file': instance.highlightsCollateral1File,
      'highlights_1_collateral_type': instance.highlights1CollateralType,
      'highlight_collateral_1_share_enabled_flag':
          instance.highlightCollateral1ShareEnabledFlag,
      'highlight_collateral_1_share_text':
          instance.highlightCollateral1ShareText,
      'highlights_collateral_2_label': instance.highlightsCollateral2Label,
      'highlights_collateral_2_file': instance.highlightsCollateral2File,
      'highlights_2_collateral_type': instance.highlights2CollateralType,
      'highlight_collateral_2_share_enabled_flag':
          instance.highlightCollateral2ShareEnabledFlag,
      'highlight_collateral_2_share_text':
          instance.highlightCollateral2ShareText,
      'highlights_collateral_3_label': instance.highlightsCollateral3Label,
      'highlights_collateral_3_file': instance.highlightsCollateral3File,
      'highlights_3_collateral_type': instance.highlights3CollateralType,
      'highlight_collateral_3_share_enabled_flag':
          instance.highlightCollateral3ShareEnabledFlag,
      'highlight_collateral_3_share_text':
          instance.highlightCollateral3ShareText,
      'deeplink_section_header': instance.deeplinkSectionHeader,
      'highlights_deeplink_1_label': instance.highlightsDeeplink1Label,
      'highlights_deeplink_1': instance.highlightsDeeplink1,
      'highlights_deeplink_2_label': instance.highlightsDeeplink2Label,
      'highlights_deeplink_2': instance.highlightsDeeplink2,
      'highlights_deeplink_3': instance.highlightsDeeplink3,
      'highlights_deeplink_3_label': instance.highlightsDeeplink3Label,
    };

FAQPage _$FAQPageFromJson(Map<String, dynamic> json) => FAQPage(
      faqPageName: json['faq_page_name'] as String,
      faqs: (json['faqs'] as List<dynamic>)
          .map((e) => FAQ.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FAQPageToJson(FAQPage instance) => <String, dynamic>{
      'faq_page_name': instance.faqPageName,
      'faqs': instance.faqs,
    };

FAQ _$FAQFromJson(Map<String, dynamic> json) => FAQ(
      questionId: json['question_id'] as int,
      question: json['question'] as String,
      answer: json['answer'] as String,
      answerVideoUrl: json['answer_video_url'] as String,
      answerDisclaimer: json['answer_disclaimer'] as String,
      faqShareFlag: json['faq_share_flag'] as bool,
      faqShareText: json['faq_share_text'] as String,
      faqVideoShareFlag: json['faq_video_share_flag'] as bool,
      faqVideoShareText: json['faq_video_share_text'] as String,
      answerVideoUrlThumbnail: json['answer_video_url_thumbnail'] as String?,
    );

Map<String, dynamic> _$FAQToJson(FAQ instance) => <String, dynamic>{
      'question_id': instance.questionId,
      'question': instance.question,
      'answer': instance.answer,
      'answer_video_url': instance.answerVideoUrl,
      'answer_video_url_thumbnail': instance.answerVideoUrlThumbnail,
      'answer_disclaimer': instance.answerDisclaimer,
      'faq_share_flag': instance.faqShareFlag,
      'faq_share_text': instance.faqShareText,
      'faq_video_share_flag': instance.faqVideoShareFlag,
      'faq_video_share_text': instance.faqVideoShareText,
    };

CalcValidation _$CalcValidationFromJson(Map<String, dynamic> json) =>
    CalcValidation(
      lumpsumMinimum: json['lumpsum_minimum'] as int,
      lumpsumMaximum: json['lumpsum_maximum'] as int,
      lumpsumMinMultiple: json['lumpsum_min_multiple'] as int,
      sipMinimum: json['sip_minimum'] as int,
      sipMaximum: json['sip_maximum'] as int,
      sipMinMultiple: json['sip_min_multiple'] as int,
    );

Map<String, dynamic> _$CalcValidationToJson(CalcValidation instance) =>
    <String, dynamic>{
      'lumpsum_minimum': instance.lumpsumMinimum,
      'lumpsum_maximum': instance.lumpsumMaximum,
      'lumpsum_min_multiple': instance.lumpsumMinMultiple,
      'sip_minimum': instance.sipMinimum,
      'sip_maximum': instance.sipMaximum,
      'sip_min_multiple': instance.sipMinMultiple,
    };
