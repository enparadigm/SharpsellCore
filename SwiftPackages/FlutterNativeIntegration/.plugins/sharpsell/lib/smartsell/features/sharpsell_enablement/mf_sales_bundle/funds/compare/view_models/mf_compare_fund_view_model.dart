import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/pdfComponents/pdf_widgets.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_compare_fund_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';

enum MfCompareFundState { loading, empty, showData }

extension CompareFundViewModel on MfProductDetailViewModel {
  // region Function Declaration
  void updateFundSelection(
      {required int selectedIndex, required bool updatedValue, required String selectedFund}) {
    if (isCompareFundsSearching) {
      int selectedFundIndexInCompareFund = -1;
      // Get the selected fund index in the compare fund list
      for (int index = 0; index < compareFunds.length; index++) {
        if (compareFunds[index].item.toLowerCase() == selectedFund.toLowerCase()) {
          selectedFundIndexInCompareFund = index;
          break;
        }
      }
      // Update the selected value in the compare fund list
      if (selectedFundIndexInCompareFund != -1) {
        // Update the selection in search List, to update the result in the UI
        compareFundsSearchResult[selectedIndex].isSelected = updatedValue;
        // Update the selection changes in the final compare Fund List
        compareFunds[selectedFundIndexInCompareFund].isSelected = updatedValue;
      } else {
        Log.e('Sharpsell - unable to get the selected fund index in search. Hence update Failed');
      }
    } else {
      // Update the selected Fund value
      compareFunds[selectedIndex].isSelected = updatedValue;
    }
    // check if compare funds list have a isSelected value as false and update the select All checkbox based
    for (final fund in compareFunds) {
      if (!fund.isSelected) {
        isAllCompareFundsSelected = false;
        break;
      } else {
        isAllCompareFundsSelected = true;
      }
    }

    isCompareFundListUpdated.value = !isCompareFundListUpdated.value;
  }

  void searchFundsForCompare() {
    if (compareFundSearchController.text.isEmpty) {
      isCompareFundsSearching = false;
    } else {
      compareFundsSearchResult = [];
      // Search the query in the compare fund list and assign the result to search result List
      compareFundsSearchResult = compareFunds.where((fund) {
        return fund.item.toLowerCase().contains(compareFundSearchController.text.toLowerCase());
      }).toList();
      isCompareFundsSearching = true;
    }
    isCompareFundListUpdated.value = !isCompareFundListUpdated.value;
  }

  void updateAllFundsSelection({required bool isAllSelected}) {
    isAllCompareFundsSelected = isAllSelected;
    for (final fund in compareFunds) {
      fund.isSelected = isAllSelected;
    }
    isCompareFundListUpdated.value = !isCompareFundListUpdated.value;
  }

  Future<void> validateAndCompareFunds({required BuildContext context}) async {
    // Check Parameter List have minimum one value
    final selectedCompareFundParameter = compareFundParameters.where((fund) {
      return fund.isSelected;
    }).toList();
    if (selectedCompareFundParameter.isEmpty) {
      ToastNew.show(
        context: context,
        title: 'Please select minimum 1 parameter to compare',
        type: ToastType.warning,
      );
      return;
    }

    final String fundParameters = selectedCompareFundParameter
        .map((model) => model.item)
        .toList()
        .map((str) => str.toSnakeCase())
        .toList()
        .join(',');

    // Check Fund List have minimum given count of values
    final selectedCompareFunds = compareFunds.where((fund) {
      return fund.isSelected;
    }).toList();
    if (selectedCompareFunds.length < (performanceCompareConfigs?.comparisonMinProducts ?? 1)) {
      ToastNew.show(
        context: context,
        title:
            'Please select minimum ${performanceCompareConfigs?.comparisonMinProducts ?? 1} funds to compare',
        type: ToastType.warning,
      );
      return;
    }
    final String compareFundsIds = selectedCompareFunds.map((model) => model.id).toList().join(',');
    // Check Performance Duration have minimum one value
    final selectedCompareFundsPerformanceDuration = compareFundPerformanceDuration.where((fund) {
      return fund.isSelected;
    }).toList();
    if (selectedCompareFundsPerformanceDuration.isEmpty) {
      ToastNew.show(
        context: context,
        title: 'Please select minimum 1 performance duration to compare',
        type: ToastType.warning,
      );
      return;
    }
    final String compareFundsPerformanceDurations = selectedCompareFundsPerformanceDuration
        .map((model) => model.item)
        .toList()
        .map((str) => "return$str".toSnakeCase())
        .toList()
        .join(',');

    MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
      category: fund?.fundCategory ?? "",
      subCategory: fund?.subCategory ?? "",
      productName: fundName,
      pageType: SbPageType.comparison,
      pageName: sections[selectedSection.value!].name,
      actionType: jsonEncode(
        {"action": "compare", "collateral_name": "", "content_type": ""},
      ),
      compareParameters: fundParameters,
      compareFunds: selectedCompareFunds.map((model) => model.item).toList().join(','),
      compareDuration: compareFundsPerformanceDurations,
      createParameter: "",
      createDuration: "",
    );

    // Call API and navigate to PDF screen

    await _getCompareFundsPDFDataFromServer(
      context: context,
      fundParameter: fundParameters,
      compareFunds: compareFundsIds,
      fundDurations: compareFundsPerformanceDurations,
    );
  }

  Future<Uint8List> generateDocument(
    BuildContext buildContext,
    MFCompareFundResponse pdfDataResponse,
  ) async {
    final doc = pw.Document();

    final opensans = await PdfGoogleFonts.notoSansRegular();
    final opensansBold = await PdfGoogleFonts.notoSansBold();

    String inputDate = fund?.lastNavDate ?? "";
    String formattedDate = "";
    if (inputDate.isNotEmpty) {
      DateFormat inputFormat = DateFormat("yyyy-MM-dd HH:mm:ss");
      DateTime dateTime = inputFormat.parse(inputDate);

      DateFormat outputFormat = DateFormat("dd-MM-yyyy");
      formattedDate = outputFormat.format(dateTime);
    }
    final selectedCompareFundParameter = compareFundParameters.where((fund) {
      return fund.isSelected;
    }).toList();

    final selectedCompareParameterStringList =
        selectedCompareFundParameter.map((e) => e.item.toSnakeCase()).toList();

    doc.addPage(
      pw.MultiPage(
        maxPages: 50,
        theme: pw.ThemeData.withFont(
          base: opensans,
          bold: opensansBold,
          boldItalic: opensans,
          fontFallback: [opensans],
        ),
        pageFormat: PdfPageFormat.a4.copyWith(
          marginTop: 24,
          marginBottom: 24,
          marginLeft: 24,
          marginRight: 24,
        ),
        orientation: pw.PageOrientation.portrait,
        header: (pw.Context context) {
          return getPdfHeader(
            context: context,
            title: "Fund Comparison as on $formattedDate",
            subTitle: fundName,
            theme: buildContext.theme,
          );
        },
        footer: (pw.Context context) {
          return getPdfFooter(
            context: context,
            disclaimer: performanceCompareConfigs?.comparisonDisclaimer ?? "",
            theme: buildContext.theme,
          );
        },
        build: (pw.Context context) {
          final selectedCompareFundsPerformanceDuration =
              compareFundPerformanceDuration.where((fund) {
            return fund.isSelected;
          }).toList();

          return <pw.Widget>[
            if (pdfDataResponse.data!.performance != null &&
                selectedCompareParameterStringList.contains("performance"))
              getComparisonTable(
                isPrimaryHeader: true,
                context: context,
                duration: selectedCompareFundsPerformanceDuration.map((e) => e.item).toList(),
                durationPrefix: "return",
                pdfDataResponse:
                    pdfDataResponse!.data!.performance!.map((e) => e.toJson()).toList(),
                title: 'Return in %',
                theme: buildContext.theme,
              ),
            if (pdfDataResponse!.data!.riskParameters != null &&
                selectedCompareParameterStringList.contains("risk_parameters"))
              pw.Container(height: 24),
            if (pdfDataResponse!.data!.riskParameters != null &&
                selectedCompareParameterStringList.contains("risk_parameters"))
              getComparisonTable(
                context: context,
                isGreyHeader: true,
                duration: ["Beta", "Sharpe", "Alpha"],
                pdfDataResponse:
                    pdfDataResponse.data!.riskParameters!.map((e) => e.toJson()).toList(),
                title: 'Risk Parameters',
                theme: buildContext.theme,
              ),
            if (pdfDataResponse!.data!.exitLoad != null &&
                selectedCompareParameterStringList.contains("exit_load"))
              pw.Container(height: 24),
            if (pdfDataResponse!.data!.exitLoad != null &&
                selectedCompareParameterStringList.contains("exit_load"))
              getComparisonTable(
                context: context,
                isGreyHeader: true,
                duration: ['exit_load'],
                isShowSecondaryColumnHeaders: false,
                pdfDataResponse: pdfDataResponse.data!.exitLoad!.map((e) => e.toJson()).toList(),
                title: 'Exit Load',
                theme: buildContext.theme,
              ),
            if (pdfDataResponse!.data!.expenseRatio != null &&
                selectedCompareParameterStringList.contains("expense_ratio"))
              pw.Container(height: 24),
            if (pdfDataResponse!.data!.expenseRatio != null &&
                selectedCompareParameterStringList.contains("expense_ratio"))
              getComparisonTable(
                context: context,
                isGreyHeader: true,
                duration: ['expense_ratio'],
                isShowSecondaryColumnHeaders: false,
                pdfDataResponse:
                    pdfDataResponse.data!.expenseRatio!.map((e) => e.toJson()).toList(),
                title: 'Expense Ratio',
                theme: buildContext.theme,
              ),
          ];
        },
      ),
    );

    return doc.save();
  }

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required String shareContentName,
  }) {
    final int sectionIndex = selectedSection.value ?? 0;
    return <String, dynamic>{
      Analytics.propertyCategorySelect: fund?.fundCategory ?? '',
      Analytics.propertySubCategorySelect: fund?.subCategory ?? '',
      Analytics.propertyProductName: fund?.fundName ?? '',
      Analytics.propertyPageType: SbPageType.comparison.index,
      Analytics.propertyPageName: sections.length > sectionIndex
          ? sections[sectionIndex].name
          : '',
      Analytics.propertyShareContentName: shareContentName,
      Analytics.propertyShareContentType: 'pdf',
    };
  }

  void shareOrDownload({
    required BuildContext context,
    required Uint8List data,
    required bool isWhatsAppShare,
    required String fileName,
  }) {
    if (CommwizShareConfigHelper.isShareEnabled) {
      final pluginProperties = _getPluginAnalyticsProperties(
        shareContentName: fileName,
      );
      pluginProperties.addAll({
        Analytics.propertyShareType: Analytics.analyticsShareViaCommwiz,
      });
      CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.mf_sales_bundle.name,
          ),
          contentType: CommwizShareContentType.document,
          previewBytes: data,
          shareText: performanceCompareConfigs?.comparisonShareText ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: pluginProperties,
      );
      return;
    }

    Utility().shareOrDownload(
      context: context,
      isPdfContent: true,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of(
        {
          "category": fund?.fundCategory ?? "",
          "subCategory": fund?.subCategory ?? "",
          "productName": fund?.fundName ?? "",
          "pageName": sections[selectedSection.value!].name,
          "pageType": SbPageType.comparison,
          "shareType": isWhatsAppShare ? SbShareType.unsaved_contact : SbShareType.via_apps,
          "shareContentName": fileName,
          "shareContentType": "pdf",
        },
      ),
      pdfData: data,
      fileName: "${fundName}_Compare Funds.pdf",
      isProspectDataEnabled:
          SharpsellPreference().getProspectCollectionConfig().collectProspectDataMfSalesBundle,
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isWhatsAppShare: isWhatsAppShare,
      shareText: performanceCompareConfigs?.comparisonShareText,
    );
  }

  // endregion Function Declaration

  // region API Calls
  Future<void> getFundListFromServer({required BuildContext context}) async {
    if (!await SharpsellApiService().isInternetConnected()) {
      ToastNew.showNoInternetToast(context: context);
      return;
    }
    CircularLoader.show(context: context);
    if (fund != null) {
      compareFundListState.value = MfCompareFundState.loading;
      // Call Fund List API
      await SharpsellApiService()
          .restClient
          .getCompareFunds(category: fund!.fundCategory, subCategory: fund!.subCategory)
          .then((FundListResponse? fundListResponse) async {
        CircularLoader.hide();
        if (fundListResponse != null && fundListResponse.data != null) {
          compareFunds = [];
          for (final singleFund in fundListResponse.data!.funds) {
            if ((fund?.fundName ?? "") != singleFund.fundName) {
              compareFunds.add(
                MFSelectedParameter(
                    isSelected: true, item: singleFund.fundName, id: singleFund.fundId),
              );
            }
          }
          compareFundListState.value = MfCompareFundState.showData;
        } else {
          compareFundListState.value = MfCompareFundState.empty;
        }
      }).catchError((error, stacktrace) {
        CircularLoader.hide();
        compareFundListState.value = MfCompareFundState.empty;
        Log.e("Sharpsell  - Failed to get the fund list. Error - $error");
        print('Sharpsell - Stacktrace - $stacktrace');
        return null;
      });
    } else {
      CircularLoader.hide();
      compareFundListState.value = MfCompareFundState.empty;
    }
  }

  Future<void> _getCompareFundsPDFDataFromServer({
    required BuildContext context,
    required String fundParameter,
    required String compareFunds,
    required String fundDurations,
  }) async {
    if (!await SharpsellApiService().isInternetConnected()) {
      if (!context.mounted) return;
      ToastNew.show(context: context, title: "No Internet connection", type: ToastType.error);
      return;
    }
    if (!context.mounted) return;
    CircularLoader.show(context: context);
    await SharpsellApiService()
        .restClient
        .getCompareFundData(
          id: int.parse(fundId),
          selectedFundIds: compareFunds,
          parameters: fundParameter,
          performanceDuration: fundDurations,
        )
        .then((MFCompareFundResponse? pdfDataResponse) async {
      CircularLoader.hide();
      if (pdfDataResponse != null && pdfDataResponse.isSuccess) {
        final Uint8List data = await generateDocument(context, pdfDataResponse);
        final downloadData = Uint8List.fromList(data.buffer.asUint8List());
        if (!context.mounted) return;
        showDialog(
          context: context,
          useRootNavigator: false,
          builder: (_) => OrientationBuilder(
            builder: (context, _) {
              return FullScreenPopup(
                pdfName: "${fundName}_Compare Funds",
                pdfBytes: data,
                pdfShareText: performanceCompareConfigs?.comparisonShareText ?? "",
                isPdfConfidential:
                    !(performanceCompareConfigs?.comparisonShareEnabledFlag ?? false),
                isPdfPopup: true,
                heading: "Compare Funds",
                isShareable: performanceCompareConfigs?.comparisonShareEnabledFlag ?? false,
                primaryButton: !CommwizShareConfigHelper.isShareEnabled &&
                        !context.isDesktopBrowser &&
                        (performanceCompareConfigs?.comparisonShareEnabledFlag ?? false)
                    ? SharpsellButtonSettings(
                        text: SharpsellStringConstants.whatsappButtonText,
                        prefix: AppIcons.whatsApp,
                        onTap: () {
                          shareOrDownload(
                            context: context,
                            data: downloadData,
                            isWhatsAppShare: true,
                            fileName: "${fundName}_Compare Funds.pdf",
                          );
                        },
                      )
                    : null,
                accentButton: (performanceCompareConfigs?.comparisonShareEnabledFlag ?? false)
                    ? SharpsellButtonSettings(
                        text: CommwizShareConfigHelper.isShareEnabled
                            ? SharpsellStringConstants.privateShareText
                            : context.isDesktopBrowser
                                ? Sharpsell().getTrackContentEnabled()
                                    ? SharpsellStringConstants.copyUrlButtonText
                                    : SharpsellStringConstants.downloadButtonText
                                : SharpsellStringConstants.getShareButtonText(),
                        prefix: CommwizShareConfigHelper.isShareEnabled
                            ? Icons.share_outlined
                            : context.isDesktopBrowser
                                ? Sharpsell().getTrackContentEnabled()
                                    ? Icons.content_copy_outlined
                                    : Icons.download_outlined
                                : Icons.share_outlined,
                        onTap: () {
                          shareOrDownload(
                            context: context,
                            data: downloadData,
                            isWhatsAppShare: false,
                            fileName: "${fundName}_Compare Funds.pdf",
                          );
                        },
                      )
                    : null,
                onShareClick: (isWhatsappShare) {
                  shareOrDownload(
                    context: context,
                    data: downloadData,
                    isWhatsAppShare: isWhatsappShare,
                    fileName: "${fundName}_Compare Funds.pdf",
                  );
                },
              );
            },
          ),
        );
      } else {
        const defaultErrorMessage = SharpsellStringConstants.defaultAPIErrorMessage;
        final String message = (pdfDataResponse != null && !pdfDataResponse.isSuccess)
            ? pdfDataResponse.message ?? defaultErrorMessage
            : defaultErrorMessage;
        ToastNew.show(
          context: context,
          title: message,
          type: ToastType.error,
        );
      }
    }).catchError((error, stacktrace) {
      CircularLoader.hide();
      ToastNew.show(
        context: context,
        title: SharpsellStringConstants.defaultAPIErrorMessage,
        type: ToastType.error,
      );
      Log.e("Sharpsell  - Failed to get the compare fund PDF data. Error - $error");
      print('Sharpsell - Stacktrace - $stacktrace');

      return null;
    });
  }

// endregion API Calls
}
