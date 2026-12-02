import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/pdfComponents/pdf_widgets.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_pc_config_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/swp_calculator_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';

class SwpCalculatorViewModel {
  Fund fund;
  final Analytics analytics;
  final int analyticsIsDefaultPage;
  late DateTime selectedStartDate;
  late DateTime selectedEndDate;
  late DateTime selectedAsOnDate;
  late int inputSwpFrequency;
  bool isInitialInvestValid = true;
  bool isSwpAmountValid = true;
  PCConfig? performanceCompareConfigs;
  TextEditingController initialInvestmentController = TextEditingController();
  TextEditingController swpAmountController = TextEditingController();

  SwpCalculatorViewModel({
    required this.fund,
    required this.analytics,
    required this.analyticsIsDefaultPage,
  });

  Map<int, String> radioButtonsMap = {0: "Monthly", 1: "Quarterly"};

  Future<void> getPCConfigFromServer() async {
    // Call Minimum value API
    await SharpsellApiService()
        .restClient
        .getMFBundlePCConfigs()
        .then((MFPCConfigResponse? pcConfigResponse) async {
      // todo: aman - Can you check if we can use the same api call which is added product detail view model
      if (pcConfigResponse != null && pcConfigResponse.data != null) {
        performanceCompareConfigs = pcConfigResponse.data!.pcConfig;
      }
    });
  }

  Future<void> callCalculateApi(BuildContext context) async {
    if (!await SharpsellApiService().isInternetConnected()) {
      ToastNew.showNoInternetToast(context: context);
      return;
    }
    if (selectedStartDate.isAfter(selectedEndDate)) {
      Toast.show(context: context, text: 'Start date cannot be after end date');
      return;
    }
    if (isSwpAmountValid && isInitialInvestValid) {
      CircularLoader.show(context: context);
      MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
        category: fund.fundCategory ?? "",
        subCategory: fund.subCategory ?? "",
        productName: fund.fundName,
        pageType: SbPageType.swp_calculator,
        pageName: "SWP Calculator",
        actionType: jsonEncode(
          {"action": "calculate", "collateral_name": "", "content_type": ""},
        ),
        compareParameters: "",
        compareFunds: "",
        compareDuration: "",
        createParameter: "",
        createDuration: "",
      );
      await getPCConfigFromServer();
      await SharpsellApiService()
          .restClient
          .getSwpCalculation(
            fund.fundId,
            startDate: DateFormat('MM-yyyy').format(selectedStartDate),
            endDate: DateFormat('MM-yyyy').format(selectedEndDate),
            asOnDate: DateFormat('dd-MM-yyyy').format(selectedAsOnDate),
            initialInvestment: initialInvestmentController.text,
            swpAmount: swpAmountController.text,
            swpFrequency: radioButtonsMap[inputSwpFrequency]!.toLowerCase(),
          )
          .then((swpCalculatorResponse) async {
        CircularLoader.hide();
        if (swpCalculatorResponse.data != null) {
          try {
            final Uint8List data = await generateDocument(context, swpCalculatorResponse);
            final downloadData = Uint8List.fromList(data.buffer.asUint8List());
            if (!context.mounted) return;
            showDialog(
              context: context,
              useRootNavigator: false,
              builder: (_) => OrientationBuilder(
                builder: (context, _) {
                  return FullScreenPopup(
                    pdfName: "${fund.fundName}_SWP Calculation",
                    pdfBytes: data,
                    pdfShareText: performanceCompareConfigs?.swpCalcShareText ?? "",
                    isPdfConfidential:
                        !(performanceCompareConfigs?.swpCalcShareEnabledFlag ?? false),
                    isPdfPopup: true,
                    heading: "SWP Calculation",
                    isShareable: performanceCompareConfigs?.swpCalcShareEnabledFlag ?? false,
                    primaryButton: !CommwizShareConfigHelper.isShareEnabled &&
                            !context.isDesktopBrowser &&
                            (performanceCompareConfigs?.swpCalcShareEnabledFlag ?? false)
                        ? SharpsellButtonSettings(
                            text: SharpsellStringConstants.whatsappButtonText,
                            prefix: AppIcons.whatsApp,
                            onTap: () {
                              shareOrDownload(
                                context: context,
                                data: downloadData,
                                isWhatsAppShare: true,
                              );
                            },
                          )
                        : null,
                    accentButton: (performanceCompareConfigs?.swpCalcShareEnabledFlag ?? false)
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
                              );
                            },
                          )
                        : null,
                    onShareClick: (isWhatsappShare) {
                      shareOrDownload(
                        context: context,
                        data: downloadData,
                        isWhatsAppShare: isWhatsappShare,
                      );
                    },
                  );
                },
              ),
            );
          } catch (e) {
            print(e);
            ToastNew.show(
              context: context,
              title: "PDF generation failed due to very large content",
              type: ToastType.error,
            );
          }
        } else {
          Toast.show(context: context, text: swpCalculatorResponse.message);
        }
      }).catchError((error) {
        CircularLoader.hide();
      });
    } else {
      Toast.show(context: context, text: "Please check the errors");
    }
  }

  void setDefaultValues() {
    selectedStartDate = DateTime.parse(fund.inceptionDate ?? "");
    selectedEndDate =
        fund.lastNavDate!.isEmpty ? DateTime.now() : DateTime.parse(fund.lastNavDate!);
    final DateTime selectedAsOnDateBasedOnEndDate = Utility().findLastDateOfMonth(selectedEndDate);
    selectedAsOnDate =
        selectedAsOnDateBasedOnEndDate.isAfter(DateTime.now().subtract(const Duration(days: 1)))
            ? DateTime.now().subtract(const Duration(days: 1))
            : selectedAsOnDateBasedOnEndDate;
    swpAmountController.text = '1000';
    initialInvestmentController.text = "25000";
    inputSwpFrequency = 0;
  }

  Future<Uint8List> generateDocument(
    BuildContext buildContext,
    SwpCalculatorResponse? pdfDataResponse,
  ) async {
    final doc = pw.Document();

    final opensans = await PdfGoogleFonts.notoSansRegular();
    final opensansBold = await PdfGoogleFonts.notoSansBold();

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
            title: "SWP Calculation for",
            subTitle: fund.fundName,
            theme: buildContext.theme,
          );
        },
        footer: (pw.Context context) {
          return getPdfFooter(
            context: context,
            disclaimer: performanceCompareConfigs?.swpCalcDisclaimer ?? "",
            theme: buildContext.theme,
          );
        },
        build: (pw.Context context) {
          return <pw.Widget>[
            getSimpleTable(
              context: context,
              title: "Calculation Highlights",
              isGreyHeader: false,
              tableValue: {
                "SWP Period": pdfDataResponse?.data?.calculationHighlight.swpPeriod ?? "",
                "Initial Investment":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.initialInvestment ?? ""}",
                "Withdrawal Amount [SWP Amount]":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.withdrawalAmount ?? ""}",
                "SWP Frequency": pdfDataResponse?.data?.calculationHighlight.swpFrequency ?? "",
                "Total Withdrawal":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.totalWithdrawal ?? ""}",
                "Remaining Corpus Value":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.schemeMarketValue ?? ""}",
                "Returns (XIRR)":
                    "${pdfDataResponse?.data?.calculationHighlight.schemeReturns ?? ""}%",
              },
              theme: buildContext.theme,
            ),
            pw.Container(height: 24),
            pw.Container(
                width: double.infinity,
                child: getText(
                  text: 'Detailed Table',
                  fontColor: PdfColor.fromInt(buildContext.theme.fontColorLight.value),
                  context: context,
                  fontWeight: pw.FontWeight.bold,
                ),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromInt(buildContext.theme.brandSecondaryLight.value),
                ),
                padding: const pw.EdgeInsets.all(4)),
            getSipTable(
              context: context,
              duration: ["Date", "Nav", "Units", "Cash Flow (₹)", "Corpus Value (₹)"],
              propertiesForOutput: ["Date", "Nav", "Units", "Cash Flow", "SWP Value"],
              pdfDataResponse:
                  pdfDataResponse?.data?.detailedData.map((e) => e.toJson()).toList() ?? [],
              theme: buildContext.theme,
            ),
          ];
        },
      ),
    );

    return doc.save();
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyCategorySelect: fund.fundCategory ?? '',
      Analytics.propertySubCategorySelect: fund.subCategory ?? '',
      Analytics.propertyProductName: fund.fundName,
      Analytics.propertyPageType: SbPageType.swp_calculator.index,
      Analytics.propertyPageName: 'SWP Calculator',
      Analytics.propertyShareContentName:
          '${fund.fundName}_SWP Calculation.pdf',
      Analytics.propertyShareContentType: 'pdf',
    };
  }

  void shareOrDownload({
    required BuildContext context,
    required Uint8List data,
    required bool isWhatsAppShare,
  }) {
    if (CommwizShareConfigHelper.isShareEnabled) {
      final pluginProperties = _getPluginAnalyticsProperties();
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
          shareText: performanceCompareConfigs?.swpCalcShareText ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: pluginProperties,
      );
      return;
    }

    Utility().shareOrDownload(
      context: context,
      isPdfContent: true,
      pdfData: data,
      fileName: "${fund.fundName}_SWP Calculation.pdf",
      isProspectDataEnabled:
          SharpsellPreference().getProspectCollectionConfig().collectProspectDataMfSalesBundle,
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isWhatsAppShare: isWhatsAppShare,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of(
        {
          "category": fund.fundCategory ?? "",
          "subCategory": fund.subCategory ?? "",
          "productName": fund.fundName ?? "",
          "pageName": "SWP Calculator",
          "pageType": SbPageType.swp_calculator,
          "shareType": isWhatsAppShare ? SbShareType.unsaved_contact : SbShareType.via_apps,
          "shareContentName": "${fund.fundName}_SWP Calculation.pdf",
          "shareContentType": "pdf",
        },
      ),
      shareText: performanceCompareConfigs?.swpCalcShareText,
    );
  }
}
