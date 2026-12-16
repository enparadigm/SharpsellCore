import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'fund_response.g.dart';

@JsonSerializable()
class FundListResponse extends CommonValidationErrorResponse{
  final ContentData? data;

  FundListResponse({
    this.data,
  });

  factory FundListResponse.fromJson(Map<String, dynamic> json) =>
      _$FundListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FundListResponseToJson(this);
}


@JsonSerializable()
class CategoryResponse extends CommonValidationErrorResponse{
  final Map<String, dynamic>? data;

  CategoryResponse({
    this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}

@JsonSerializable()
class FundResponse extends CommonValidationErrorResponse{
  final FundDetail? data;

  FundResponse({
    this.data,
  });

  factory FundResponse.fromJson(Map<String, dynamic> json) =>
      _$FundResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FundResponseToJson(this);
}

@JsonSerializable()
class FundDetail {
  @JsonKey(name: 'fund_details')
  final Fund fundDetails;

  FundDetail({
    required this.fundDetails,
  });

  factory FundDetail.fromJson(Map<String, dynamic> json) =>
      _$FundDetailFromJson(json);

  Map<String, dynamic> toJson() => _$FundDetailToJson(this);
}

@JsonSerializable()
class ContentData {
  final List<Fund> funds;

  ContentData({
    required this.funds,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) =>
      _$ContentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContentDataToJson(this);
}

@JsonSerializable()
class Fund {
  @JsonKey(name: 'fund_id')
  final int fundId;

  @JsonKey(name: 'fund_name')
  final String fundName;

  @JsonKey(name: 'fund_category')
  final String fundCategory;

  @JsonKey(name: 'sub_category')
  final String subCategory;

  @JsonKey(name: 'is_competitor_product')
  final bool isCompetitorProduct;

  @JsonKey(name: 'exit_load')
  final String? exitLoad;

  @JsonKey(name: 'fund_benchmark_1')
  final String? fundBenchmark1;

  @JsonKey(name: 'fund_benchmark_2')
  final String? fundBenchmark2;

  @JsonKey(name: 'fund_manager')
  final String? fundManager;

  @JsonKey(name: 'inception_date')
  final String? inceptionDate;

  @JsonKey(name: 'lockin_period')
  final String? lockinPeriod;

  @JsonKey(name: 'product_label')
  final String? productLabel;

  @JsonKey(name: 'riskometer')
  final String? riskometer;

  @JsonKey(name: 'last_nav_date')
  final String? lastNavDate;

  @JsonKey(name: 'as_on_date')
  final String? asOnDate;

  @JsonKey(name: 'earliest_nav_date')
  final String? earliestNavDate;

  @JsonKey(name: 'highlights')
  final List<Highlight>? highlights;

  @JsonKey(name: 'faq_page')
  final List<FAQPage>? faqPage;

  @JsonKey(name: 'calc_validation')
  final CalcValidation? calcValidation;

  Fund({
    required this.fundId,
    required this.fundName,
    required this.fundCategory,
    required this.subCategory,
    this.lastNavDate,
    this.asOnDate,
    this.earliestNavDate,
    this.isCompetitorProduct = false,
    this.exitLoad,
    this.fundBenchmark1,
    this.fundBenchmark2,
    this.fundManager,
    this.inceptionDate,
    this.lockinPeriod,
    this.productLabel,
    this.riskometer,
    this.highlights,
    this.faqPage,
    this.calcValidation,
  });

  factory Fund.fromJson(Map<String, dynamic> json) =>
      _$FundFromJson(json);

  Map<String, dynamic> toJson() => _$FundToJson(this);
}

@JsonSerializable()
class Highlight {
  @JsonKey(name: 'highlight_page_name')
  final String highlightPageName;

  @JsonKey(name: 'highlights_heading')
  final String highlightsHeading;

  @JsonKey(name: 'highlights_banner')
  final String highlightsBanner;

  @JsonKey(name: 'highlights_points')
  final String highlightsPoints;

  @JsonKey(name: 'highlights_disclaimer')
  final String highlightsDisclaimer;

  @JsonKey(name: 'highlight_message_share_enabled_flag')
  final bool highlightMessageShareEnabledFlag;

  @JsonKey(name: 'highlight_message_share_text')
  final String highlightMessageShareText;

  @JsonKey(name: 'highlights_collateral_section_header')
  final String highlightsCollateralSectionHeader;

  @JsonKey(name: 'highlights_collateral_1_label')
  final String highlightsCollateral1Label;

  @JsonKey(name: 'highlights_collateral_1_file')
  final String highlightsCollateral1File;

  @JsonKey(name: 'highlights_1_collateral_type')
  final String highlights1CollateralType;

  @JsonKey(name: 'highlight_collateral_1_share_enabled_flag')
  final bool highlightCollateral1ShareEnabledFlag;

  @JsonKey(name: 'highlight_collateral_1_share_text')
  final String highlightCollateral1ShareText;

  @JsonKey(name: 'highlights_collateral_2_label')
  final String highlightsCollateral2Label;

  @JsonKey(name: 'highlights_collateral_2_file')
  final String highlightsCollateral2File;

  @JsonKey(name: 'highlights_2_collateral_type')
  final String highlights2CollateralType;

  @JsonKey(name: 'highlight_collateral_2_share_enabled_flag')
  final bool highlightCollateral2ShareEnabledFlag;

  @JsonKey(name: 'highlight_collateral_2_share_text')
  final String highlightCollateral2ShareText;

  @JsonKey(name: 'highlights_collateral_3_label')
  final String highlightsCollateral3Label;

  @JsonKey(name: 'highlights_collateral_3_file')
  final String highlightsCollateral3File;

  @JsonKey(name: 'highlights_3_collateral_type')
  final String highlights3CollateralType;

  @JsonKey(name: 'highlight_collateral_3_share_enabled_flag')
  final bool highlightCollateral3ShareEnabledFlag;

  @JsonKey(name: 'highlight_collateral_3_share_text')
  final String highlightCollateral3ShareText;

  @JsonKey(name: 'deeplink_section_header')
  final String deeplinkSectionHeader;

  @JsonKey(name: 'highlights_deeplink_1_label')
  final String highlightsDeeplink1Label;

  @JsonKey(name: 'highlights_deeplink_1')
  final String highlightsDeeplink1;

  @JsonKey(name: 'highlights_deeplink_2_label')
  final String highlightsDeeplink2Label;

  @JsonKey(name: 'highlights_deeplink_2')
  final String highlightsDeeplink2;

  @JsonKey(name: 'highlights_deeplink_3')
  final String highlightsDeeplink3;

  @JsonKey(name: 'highlights_deeplink_3_label')
  final String highlightsDeeplink3Label;


  Highlight({
    required this.highlightPageName,
    required this.highlightsHeading,
    required this.highlightsBanner,
    required this.highlightsPoints,
    required this.highlightsDisclaimer,
    required this.highlightMessageShareEnabledFlag,
    required this.highlightMessageShareText,
    required this.highlightsCollateralSectionHeader,
    required this.highlightsCollateral1Label,
    required this.highlightsCollateral1File,
    required this.highlights1CollateralType,
    required this.highlightCollateral1ShareEnabledFlag,
    required this.highlightCollateral1ShareText,
    required this.highlightsCollateral2Label,
    required this.highlightsCollateral2File,
    required this.highlights2CollateralType,
    required this.highlightCollateral2ShareEnabledFlag,
    required this.highlightCollateral2ShareText,
    required this.highlightsCollateral3Label,
    required this.highlightsCollateral3File,
    required this.highlights3CollateralType,
    required this.highlightCollateral3ShareEnabledFlag,
    required this.highlightCollateral3ShareText,
    required this.deeplinkSectionHeader,
    required this.highlightsDeeplink1Label,
    required this.highlightsDeeplink1,
    required this.highlightsDeeplink2Label,
    required this.highlightsDeeplink2,
    required this.highlightsDeeplink3,
    required this.highlightsDeeplink3Label,
  });

  factory Highlight.fromJson(Map<String, dynamic> json) =>
      _$HighlightFromJson(json);

  Map<String, dynamic> toJson() => _$HighlightToJson(this);
}

@JsonSerializable()
class FAQPage {
  @JsonKey(name: 'faq_page_name')
  final String faqPageName;

  @JsonKey(name: 'faqs')
  final List<FAQ> faqs;

  FAQPage({
    required this.faqPageName,
    required this.faqs,
  });

  factory FAQPage.fromJson(Map<String, dynamic> json) =>
      _$FAQPageFromJson(json);

  Map<String, dynamic> toJson() => _$FAQPageToJson(this);
}

@JsonSerializable()
class FAQ {
  @JsonKey(name: 'question_id')
  final int questionId;

  @JsonKey(name: 'question')
  final String question;

  @JsonKey(name: 'answer')
  final String answer;

  @JsonKey(name: 'answer_video_url')
  final String answerVideoUrl;

  @JsonKey(name: 'answer_video_url_thumbnail')
  final String? answerVideoUrlThumbnail;

  @JsonKey(name: 'answer_disclaimer')
  final String answerDisclaimer;

  @JsonKey(name: 'faq_share_flag')
  final bool faqShareFlag;

  @JsonKey(name: 'faq_share_text')
  final String faqShareText;

  @JsonKey(name: 'faq_video_share_flag')
  final bool faqVideoShareFlag;

  @JsonKey(name: 'faq_video_share_text')
  final String faqVideoShareText;

  FAQ({
    required this.questionId,
    required this.question,
    required this.answer,
    required this.answerVideoUrl,
    required this.answerDisclaimer,
    required this.faqShareFlag,
    required this.faqShareText,
    required this.faqVideoShareFlag,
    required this.faqVideoShareText,
    this.answerVideoUrlThumbnail,
  });

  factory FAQ.fromJson(Map<String, dynamic> json) =>
      _$FAQFromJson(json);

  Map<String, dynamic> toJson() => _$FAQToJson(this);
}

@JsonSerializable()
class CalcValidation {
  @JsonKey(name: 'lumpsum_minimum')
  final int lumpsumMinimum;

  @JsonKey(name: 'lumpsum_maximum')
  final int lumpsumMaximum;

  @JsonKey(name: 'lumpsum_min_multiple')
  final int lumpsumMinMultiple;

  @JsonKey(name: 'sip_minimum')
  final int sipMinimum;

  @JsonKey(name: 'sip_maximum')
  final int sipMaximum;

  @JsonKey(name: 'sip_min_multiple')
  final int sipMinMultiple;

  CalcValidation({
    required this.lumpsumMinimum,
    required this.lumpsumMaximum,
    required this.lumpsumMinMultiple,
    required this.sipMinimum,
    required this.sipMaximum,
    required this.sipMinMultiple,
  });

  factory CalcValidation.fromJson(Map<String, dynamic> json) =>
      _$CalcValidationFromJson(json);

  Map<String, dynamic> toJson() => _$CalcValidationToJson(this);
}
