import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/compare/view_models/mf_compare_fund_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_pc_config_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum MfProductDetailState { init, empty, showSections }

enum MfProductCategoryState { init, empty, showData }

enum MfProductSectionType { highlights, faq, compareFunds, performance, sipCalculator, swpCalculator }

class ProductItem {
  String name;
  MfProductSectionType type;
  dynamic data;

  ProductItem({required this.name, required this.type, this.data});
}

class MfProductDetailViewModel {
  Fund? fund;
  ProductCategory? category;
  PCConfig? performanceCompareConfigs;
  final Analytics analytics;
  final String fundId;
  final String fundName;
  String sectionIndex;
  Function(bool isWhatsappShare)? shareClick;
  Function()? compareFundClick;
  Function()? createPerformanceClick;
  Function()? calculateSipClick;
  Function()? calculateSwpClick;

  final ValueNotifier<MfProductDetailState> state = ValueNotifier(MfProductDetailState.init);
  late final ValueNotifier<int?> selectedSection = ValueNotifier(null);
  final ValueNotifier<MfProductCategoryState> productCategoryState = ValueNotifier(MfProductCategoryState.init);

  List<ProductItem> sections = [];

// endregion Common Property Declaration

  // region Compare Funds Property Declaration
  TextEditingController compareFundSearchController = TextEditingController();
  bool isCompareFundsSearching = false;
  bool isAllCompareFundsSelected = true;
  ValueNotifier<bool> isCompareFundListUpdated = ValueNotifier(false);
  ValueNotifier<MfCompareFundState> compareFundListState = ValueNotifier(MfCompareFundState.empty);
  List<MFSelectedParameter> compareFunds = [];
  List<MFSelectedParameter> compareFundsSearchResult = [];
  List<MFSelectedParameter> compareFundParameters = [
    MFSelectedParameter(isSelected: true, item: 'Performance', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Risk Parameters', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Exit Load', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Expense Ratio', id: 0),
  ];
  List<MFSelectedParameter> compareFundPerformanceDuration = [
    MFSelectedParameter(isSelected: false, item: '3 months', id: 0),
    MFSelectedParameter(isSelected: false, item: '6 months', id: 0),
    MFSelectedParameter(isSelected: true, item: '1 year', id: 0),
    MFSelectedParameter(isSelected: true, item: '3 year', id: 0),
    MFSelectedParameter(isSelected: true, item: '5 year', id: 0),
  ];

  // endregion Compare Funds Property Declaration

  // region Performance Property Declaration
  List<MFSelectedParameter> performanceFundParameters = [
    MFSelectedParameter(isSelected: true, item: 'Lumpsum returns', id: 0),
    MFSelectedParameter(isSelected: true, item: 'SIP Returns', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Exit Load', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Expense Ratio', id: 0),
    MFSelectedParameter(isSelected: true, item: 'Risk Parameters', id: 0),
  ];
  List<MFSelectedParameter> performanceDurations = [
    MFSelectedParameter(isSelected: false, item: '3 months', id: 0),
    MFSelectedParameter(isSelected: false, item: '6 months', id: 0),
    MFSelectedParameter(isSelected: true, item: '1 year', id: 0),
    MFSelectedParameter(isSelected: true, item: '3 year', id: 0),
    MFSelectedParameter(isSelected: true, item: '5 year', id: 0),
  ];

  // endregion Performance Property Declaration

  MfProductDetailViewModel({
    required this.sectionIndex,
    required this.fundId,
    required this.fundName,
    required this.analytics,
  });

  // ignore: use_setters_to_change_properties
  void selectSection(int index) {
    sectionIndex = index.toString();
    selectedSection.value = index;
  }

  void sendSbPageClickEvent({
    required BuildContext context,
    required MfProductSectionType mfProductSectionType,
    required String pageName,
  }) {
    MFSalesBundleAnalytics(context.analytics).sendSbPageClick(
      category: fund?.fundCategory ?? "",
      subCategory: fund?.subCategory ?? "",
      productName: fund?.fundName ?? "",
      pageType: convertSectionTypeToPageType(mfProductSectionType),
      pageName: pageName,
    );
  }

  int? getSelectedSection(String sectionIndex) {
    return int.parse(sectionIndex);
  }

  int analyticsIsDefaultPage() => selectedSection.value != null && selectedSection.value == 0
      ? Analytics.analyticsDefaultPageID
      : Analytics.analyticsNotDefaultPageID;

  //region API Calls
  Future<void> loadData(BuildContext context) async {
    productCategoryState.value = MfProductCategoryState.init;
    state.value = MfProductDetailState.init;
    if (!await SharpsellApiService().isInternetConnected()) {
      ToastNew.showNoInternetToast(context: context);
      return;
    }

    final FundResponse fundResponse = await SharpsellApiService().restClient.getFundDetails(int.parse(fundId));
    if (fundResponse.isSuccess) {
      fund = fundResponse.data!.fundDetails;
      if (fund!.isCompetitorProduct) {
        // fund.fundCategory
        sections.add(ProductItem(name: "Performance", type: MfProductSectionType.performance));
        sections.add(ProductItem(name: "Compare Funds", type: MfProductSectionType.compareFunds));
        sections.add(ProductItem(name: "SIP Calculator", type: MfProductSectionType.sipCalculator));
        sections.add(ProductItem(name: "SWP Calculator", type: MfProductSectionType.swpCalculator));
      } else {
        if (fund!.highlights != null && fund!.highlights!.isNotEmpty) {
          for (final element in fundResponse.data!.fundDetails.highlights!) {
            sections.add(
              ProductItem(name: element.highlightPageName, type: MfProductSectionType.highlights, data: element),
            );
          }
        }
        sections.add(
          ProductItem(name: "Performance", type: MfProductSectionType.performance),
        );
        sections.add(
          ProductItem(name: "Compare Funds", type: MfProductSectionType.compareFunds),
        );
        sections.add(
          ProductItem(name: "SIP Calculator", type: MfProductSectionType.sipCalculator),
        );
        sections.add(
          ProductItem(name: "SWP Calculator", type: MfProductSectionType.swpCalculator),
        );
        if (fund!.faqPage != null && fund!.faqPage!.isNotEmpty) {
          for (final element in fundResponse.data!.fundDetails.faqPage!) {
            sections.add(
              ProductItem(name: element.faqPageName, type: MfProductSectionType.faq, data: element),
            );
          }
        }
      }
      productCategoryState.value = MfProductCategoryState.showData;
      if (sections.isEmpty) {
        productCategoryState.value = MfProductCategoryState.empty;
        state.value = MfProductDetailState.empty;
      } else {
        selectedSection.value = int.parse(sectionIndex);
        state.value = MfProductDetailState.showSections;
      }
    } else {
      productCategoryState.value = MfProductCategoryState.empty;
      state.value = MfProductDetailState.empty;
      Toast.show(context: context, text: fundResponse.message);
    }
    await getPCConfigFromServer();
  }

  Future<void> getPCConfigFromServer() async {
    // Call Minimum value API
    await SharpsellApiService()
        .restClient
        .getMFBundlePCConfigs()
        .then((MFPCConfigResponse? pcConfigResponse) async {
      if (pcConfigResponse != null &&
          pcConfigResponse.isSuccess &&
          pcConfigResponse.data != null) {
        performanceCompareConfigs = pcConfigResponse.data!.pcConfig;
      }
    });
  }

  SbPageType convertSectionTypeToPageType(
      MfProductSectionType mfProductSectionType) {
    if (mfProductSectionType == MfProductSectionType.highlights) {
      return SbPageType.highlight_with_collateral;
    } else if (mfProductSectionType == MfProductSectionType.faq) {
      return SbPageType.faq;
    } else if (mfProductSectionType == MfProductSectionType.performance) {
      return SbPageType.performance;
    } else if (mfProductSectionType == MfProductSectionType.compareFunds) {
      return SbPageType.comparison;
    } else if (mfProductSectionType == MfProductSectionType.sipCalculator) {
      return SbPageType.sip_calculator;
    } else if (mfProductSectionType == MfProductSectionType.swpCalculator) {
      return SbPageType.swp_calculator;
    }
    return SbPageType.none;
  }

//endregion API Calls
}

class MFSelectedParameter {
  bool isSelected;
  final String item;
  int id;

  MFSelectedParameter({
    required this.isSelected,
    required this.item,
    required this.id,
  });
}
