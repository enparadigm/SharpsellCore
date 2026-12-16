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
import 'package:sharpsell/smartsell/models/network/sip_calculator_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';

class SipCalculatorViewModel {
  Fund fund;
  final Analytics analytics;
  final int analyticsIsDefaultPage;
  late DateTime selectedStartDate;
  late DateTime selectedEndDate;
  late DateTime selectedAsOnDate;
  bool isInitialInvestValid = true;
  bool isSipAmountValid = true;
  bool isStepUpPercentValid = true;
  bool isTopUpValueValid = true;
  PCConfig? performanceCompareConfigs;
  TextEditingController initialInvestmentController = TextEditingController();
  TextEditingController sipAmountController = TextEditingController();
  TextEditingController stepUpPercentController = TextEditingController();
  TextEditingController topUpValueController = TextEditingController();

  SipCalculatorViewModel({
    required this.fund,
    required this.analytics,
    required this.analyticsIsDefaultPage,
  });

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
    if (isSipAmountValid && isInitialInvestValid && isStepUpPercentValid && isTopUpValueValid) {
      CircularLoader.show(context: context);
      MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
        category: fund.fundCategory ?? "",
        subCategory: fund.subCategory ?? "",
        productName: fund.fundName,
        pageType: SbPageType.sip_calculator,
        pageName: "SIP Calculator",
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
          .getSipCalculation(
            fund.fundId,
            startDate: DateFormat('MM-yyyy').format(selectedStartDate),
            endDate: DateFormat('MM-yyyy').format(selectedEndDate),
            asOnDate: DateFormat('dd-MM-yyyy').format(selectedAsOnDate),
            initialInvestment: initialInvestmentController.text,
            sipAmount: sipAmountController.text,
            stepUpPercent: stepUpPercentController.text,
            topUpValue: topUpValueController.text,
          )
          .then((sipCalculatorResponse) async {
        CircularLoader.hide();
        if (sipCalculatorResponse.data != null) {
          try {
            final Uint8List data = await generateDocument(context, sipCalculatorResponse);
            final downloadData = Uint8List.fromList(data!.buffer.asUint8List());
            if (!context.mounted) return;
            showDialog(
              context: context,
              useRootNavigator: false,
              builder: (_) => OrientationBuilder(
                builder: (context, _) {
                  return FullScreenPopup(
                    pdfName: "${fund.fundName}_SIP Calculation",
                    pdfBytes: data,
                    pdfShareText: performanceCompareConfigs?.sipCalcShareText ?? "",
                    isPdfConfidential:
                        !(performanceCompareConfigs?.sipCalcShareEnabledFlag ?? false),
                    isPdfPopup: true,
                    heading: "SIP Calculation",
                    isShareable: performanceCompareConfigs?.sipCalcShareEnabledFlag ?? false,
                    primaryButton: !CommwizShareConfigHelper.isShareEnabled &&
                            !context.isBrowser &&
                            (performanceCompareConfigs?.sipCalcShareEnabledFlag ?? false)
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
                    accentButton: (performanceCompareConfigs?.sipCalcShareEnabledFlag ?? false)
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
          Toast.show(context: context, text: sipCalculatorResponse.message);
        }
      }).catchError((error) {
        CircularLoader.hide();
      });
    } else {
      CircularLoader.hide();
      Toast.show(context: context, text: "Please check the errors");
    }
  }

  void setDefaultValues() {
    selectedStartDate = DateTime.parse(fund.inceptionDate ?? "");
    selectedEndDate =
        fund.lastNavDate!.isEmpty ? DateTime.now() : DateTime.parse(fund.lastNavDate!);
    final DateTime selectedAsOnDateBasedOnEndDate = Utility().findLastDateOfMonth(selectedEndDate);
    selectedAsOnDate = selectedAsOnDateBasedOnEndDate.isAfter(DateTime.now()) ||
            selectedAsOnDateBasedOnEndDate.isAtSameMomentAs(DateTime.now())
        ? DateTime.now().subtract(const Duration(days: 1))
        : selectedAsOnDateBasedOnEndDate;
    sipAmountController.text = fund.calcValidation!.sipMinimum.toString();
    initialInvestmentController.text = "0";
    stepUpPercentController.text = "0";
    topUpValueController.text = "0";
  }

// endregion API Calls
  Future<Uint8List> generateDocument(
    BuildContext buildContext,
    SipCalculatorResponse? pdfDataResponse,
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
            title: "SIP Calculation for",
            subTitle: fund.fundName,
            theme: buildContext.theme,
          );
        },
        footer: (pw.Context context) {
          return getPdfFooter(
            context: context,
            disclaimer: performanceCompareConfigs?.sipCalcDisclaimer ?? "",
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
                "SIP Period": pdfDataResponse?.data?.calculationHighlight.sipPeriod ?? "",
                "Monthly SIP Amount":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.monthlySipAmount ?? ""}",
                "Total Investment":
                    "₹ ${pdfDataResponse?.data?.calculationHighlight.totalInvestment ?? ""}",
                "Total Corpus Value":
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
              duration: ["Date", "Nav", "Units", "Cash Flow (₹)", "Market Value (₹)"],
              propertiesForOutput: ["Date", "Nav", "Units", "Cash Flow", "SIP Value"],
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
      Analytics.propertyPageType: SbPageType.sip_calculator.index,
      Analytics.propertyPageName: 'SIP Calculator',
      Analytics.propertyShareContentName:
          '${fund.fundName}_SIP Calculation.pdf',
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
          shareText: performanceCompareConfigs?.sipCalcShareText ?? '',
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
      fileName: "${fund.fundName}_SIP Calculation.pdf",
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
          "pageName": "SIP Calculator",
          "pageType": SbPageType.sip_calculator,
          "shareType": isWhatsAppShare ? SbShareType.unsaved_contact : SbShareType.via_apps,
          "shareContentName": "${fund.fundName}_SIP Calculation.pdf",
          "shareContentType": "pdf",
        },
      ),
      shareText: performanceCompareConfigs?.sipCalcShareText,
    );
  }
}
