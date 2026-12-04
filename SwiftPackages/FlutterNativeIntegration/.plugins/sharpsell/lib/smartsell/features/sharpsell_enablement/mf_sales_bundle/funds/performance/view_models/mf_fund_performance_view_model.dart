import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:htmltopdfwidgets/htmltopdfwidgets.dart' as html;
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
import 'package:sharpsell/smartsell/models/network/mf_fund_performance_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';

extension MFFundPerformanceViewModel on MfProductDetailViewModel {
  // region Function Declaration
  Future<void> validateAndPerformanceFunds({
    required BuildContext context,
  }) async {
    // Check Parameter List have minimum one value
    final selectedPerformanceParameter = performanceFundParameters.where((fund) {
      return fund.isSelected;
    }).toList();

    if (selectedPerformanceParameter.isEmpty) {
      ToastNew.show(
        context: context,
        title: 'Please select minimum 1 parameter to create performance',
        type: ToastType.warning,
      );
      return;
    }
    final String performanceParameters = selectedPerformanceParameter
        .map((model) => model.item)
        .toList()
        .map((str) => str.toSnakeCase())
        .toList()
        .join(',');
    // Check Performance Duration have minimum one value
    final selectedPerformanceDuration = performanceDurations.where((fund) {
      return fund.isSelected;
    }).toList();
    if (selectedPerformanceDuration.isEmpty) {
      ToastNew.show(
        context: context,
        title: 'Please select minimum 1 performance duration to create performance',
        type: ToastType.warning,
      );
      return;
    }
    final String fundsPerformanceDurations = selectedPerformanceDuration
        .map((model) => model.item)
        .toList()
        .map((str) => "return$str".toSnakeCase())
        .toList()
        .join(',');
    // Call API and navigate to PDF screen

    MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
      category: fund?.fundCategory ?? "",
      subCategory: fund?.subCategory ?? "",
      productName: fundName,
      pageType: SbPageType.performance,
      pageName: sections[selectedSection.value!].name,
      actionType: jsonEncode(
        {"action": "create", "collateral_name": "", "content_type": ""},
      ),
      compareParameters: "",
      compareFunds: "",
      compareDuration: "",
      createParameter: performanceParameters,
      createDuration: fundsPerformanceDurations,
    );

    await _getCompareFundsPDFDataFromServer(
      context: context,
      performanceParameter: performanceParameters,
      performanceDurations: fundsPerformanceDurations,
    );
  }

  Future<Uint8List> generateDocument(
    BuildContext buildContext,
    MFFundPerformanceResponse pdfDataResponse,
  ) async {
    final doc = pw.Document();

    final opensans = await PdfGoogleFonts.notoSansRegular();
    final opensansBold = await PdfGoogleFonts.notoSansBold();

    final pw.ImageProvider? image = (pdfDataResponse.data!.riskometer?.riskometer ?? "").isNotEmpty
        ? await imageFromAssetBundle(
            "packages/sharpsell/assets/images/${pdfDataResponse.data!.riskometer!.riskometer!.replaceAll(" ", "_")}.png",
          )
        : null;
    final List<pw.Widget>? widgets =
        (pdfDataResponse.data!.riskometer?.productLabel ?? "").isNotEmpty
            ? await html.HTMLToPdf().convert(pdfDataResponse.data!.riskometer?.productLabel ?? "")
            : null;
    final String inputDate = fund?.lastNavDate ?? "";
    String formattedDate = "";
    if (inputDate.isNotEmpty) {
      DateFormat inputFormat = DateFormat("yyyy-MM-dd HH:mm:ss");
      DateTime dateTime = inputFormat.parse(inputDate);

      DateFormat outputFormat = DateFormat("dd-MM-yyyy");
      formattedDate = outputFormat.format(dateTime);
    }

    final selectedPerformanceParameter = performanceFundParameters.where((fund) {
      return fund.isSelected;
    }).toList();

    final selectedPerformanceParameterStringList =
        selectedPerformanceParameter.map((e) => e.item.toSnakeCase()).toList();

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
            title: "Fund Performance as on $formattedDate",
            subTitle: fundName,
            theme: buildContext.theme,
          );
        },
        footer: (pw.Context context) {
          return getPdfFooter(
            context: context,
            disclaimer: performanceCompareConfigs?.performanceDisclaimer ?? "",
            theme: buildContext.theme,
          );
        },
        build: (pw.Context context) {
          final selectedPerformanceDuration = performanceDurations.where((fund) {
            return fund.isSelected;
          }).toList();

          return <pw.Widget>[
            if (pdfDataResponse.data!.lumpsumReturns != null &&
                selectedPerformanceParameterStringList.contains("lumpsum_returns"))
              getPerformanceTable(
                context: context,
                duration: selectedPerformanceDuration,
                pdfDataResponse: pdfDataResponse.data!.lumpsumReturns!.toJson(),
                title: 'Return in %',
                theme: buildContext.theme,
              ),
            if (pdfDataResponse.data!.sipReturns != null &&
                selectedPerformanceParameterStringList.contains("sip_returns"))
              pw.Container(height: 24),
            if (pdfDataResponse.data!.sipReturns != null &&
                selectedPerformanceParameterStringList.contains("sip_returns"))
              getPerformanceTable(
                context: context,
                duration: selectedPerformanceDuration,
                pdfDataResponse: pdfDataResponse.data!.sipReturns!.toJson(),
                title: 'SIP Return in %',
                theme: buildContext.theme,
              ),
            if (pdfDataResponse.data!.exitLoad != null &&
                selectedPerformanceParameterStringList.contains("exit_load"))
              pw.Container(height: 24),
            if (pdfDataResponse.data!.exitLoad != null &&
                selectedPerformanceParameterStringList.contains("exit_load"))
              getSingleLineTable(
                context: context,
                title: "Exit Load",
                value: pdfDataResponse.data!.exitLoad!.exitLoad,
                theme: buildContext.theme,
              ),
            if (pdfDataResponse.data!.expenseRatio != null &&
                selectedPerformanceParameterStringList.contains("expense_ratio"))
              pw.Container(height: 24),
            if (pdfDataResponse.data!.expenseRatio != null &&
                selectedPerformanceParameterStringList.contains("expense_ratio"))
              getSingleLineTable(
                context: context,
                title: "Expense Ratio",
                value: pdfDataResponse.data!.expenseRatio!.expenseRatio,
                theme: buildContext.theme,
              ),
            if (pdfDataResponse.data!.riskParameters != null &&
                selectedPerformanceParameterStringList.contains("risk_parameters"))
              pw.Container(height: 24),
            if (pdfDataResponse.data!.riskParameters != null &&
                selectedPerformanceParameterStringList.contains("risk_parameters"))
              getSimpleTable(
                context: context,
                title: "Risk Parameters",
                tableValue: {
                  "Beta": pdfDataResponse.data!.riskParameters!.beta,
                  "Sharpe": pdfDataResponse.data!.riskParameters!.sharpe,
                  "Alpha": pdfDataResponse.data!.riskParameters!.alpha,
                },
                theme: buildContext.theme,
              ),
            if (image != null || widgets != null) pw.Container(height: 24),
            if (image != null || widgets != null)
              getSimpleTable(
                context: context,
                title: "Riskometer",
                widgets: <dynamic>[
                  if (image != null) pw.Image(image),
                  if (widgets != null) pw.Column(children: widgets)
                ],
                tableValue: {},
                theme: buildContext.theme,
              ),
          ];
        },
      ),
    );

    return doc.save();
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    final int sectionIndex = selectedSection.value ?? 0;
    return <String, dynamic>{
      Analytics.propertyCategorySelect: fund?.fundCategory ?? '',
      Analytics.propertySubCategorySelect: fund?.subCategory ?? '',
      Analytics.propertyProductName: fund?.fundName ?? '',
      Analytics.propertyPageType: SbPageType.performance.index,
      Analytics.propertyPageName: sections.length > sectionIndex
          ? sections[sectionIndex].name
          : '',
      Analytics.propertyShareContentName: '${fundName}_Performance.pdf',
      Analytics.propertyShareContentType: 'pdf',
    };
  }

  void shareOrDownload(
      {required bool isWhatsAppShare, required BuildContext context, required Uint8List data}) {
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
          shareText: performanceCompareConfigs?.performanceShareText ?? '',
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
      fileName: "${fundName}_Performance.pdf",
      isProspectDataEnabled:
          SharpsellPreference().getProspectCollectionConfig().collectProspectDataMfSalesBundle,
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isWhatsAppShare: isWhatsAppShare,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of(
        {
          "category": fund?.fundCategory ?? "",
          "subCategory": fund?.subCategory ?? "",
          "productName": fund?.fundName ?? "",
          "pageName": sections[selectedSection.value!].name,
          "pageType": SbPageType.performance,
          "shareType": isWhatsAppShare ? SbShareType.unsaved_contact : SbShareType.via_apps,
          "shareContentName": "${fundName}_Performance.pdf",
          "shareContentType": "pdf",
        },
      ),
      shareText: performanceCompareConfigs?.performanceShareText,
    );
  }

  // endregion Function Declaration

  // region API Calls
  Future<void> _getCompareFundsPDFDataFromServer({
    required BuildContext context,
    required String performanceParameter,
    required String performanceDurations,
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
        .getFundPerformanceData(
          id: int.parse(fundId),
          parameters: performanceParameter,
          performanceDuration: performanceDurations,
        )
        .then((MFFundPerformanceResponse? pdfDataResponse) async {
      CircularLoader.hide();
      if (pdfDataResponse != null && pdfDataResponse.isSuccess) {
        try {
          final Uint8List data = await generateDocument(context, pdfDataResponse);
          final downloadData = Uint8List.fromList(data.buffer.asUint8List());
          if (!context.mounted) return;
          showDialog(
            context: context,
            useRootNavigator: false,
            builder: (_) => OrientationBuilder(
              builder: (context, _) {
                return FullScreenPopup(
                  pdfName: "${fundName}_Performance",
                  pdfBytes: data,
                  pdfShareText: performanceCompareConfigs?.performanceShareText ?? "",
                  isPdfConfidential:
                      !(performanceCompareConfigs?.performanceShareEnabledFlag ?? false),
                  isPdfPopup: true,
                  heading: "Performance",
                  isShareable: performanceCompareConfigs?.performanceShareEnabledFlag ?? false,
                  primaryButton: !CommwizShareConfigHelper.isShareEnabled &&
                          !context.isBrowser &&
                          (performanceCompareConfigs?.performanceShareEnabledFlag ?? false)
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
                  accentButton: (performanceCompareConfigs?.performanceShareEnabledFlag ?? false)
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
          ToastNew.show(
            context: context,
            title: "PDF generation failed due to very large content",
            type: ToastType.error,
          );
          print(e);
        }
      } else {
        const defaultErrorMessage = SharpsellStringConstants.defaultAPIErrorMessage;
        final String message = (pdfDataResponse != null && !pdfDataResponse.isSuccess)
            ? pdfDataResponse.message ?? defaultErrorMessage
            : defaultErrorMessage;
        ToastNew.show(
          context: context,
          title: message,
          type: ToastType.warning,
        );
      }
    }).catchError((error, stacktrace) {
      CircularLoader.hide();
      ToastNew.show(
        context: context,
        title: SharpsellStringConstants.defaultAPIErrorMessage,
        type: ToastType.warning,
      );
      Log.e(
        "Sharpsell  - Failed to get the compare fund PDF data. Error - $error",
      );
      print('Sharpsell - Stacktrace - $stacktrace');
      return null;
    });
  }
// endregion API Calls
}
