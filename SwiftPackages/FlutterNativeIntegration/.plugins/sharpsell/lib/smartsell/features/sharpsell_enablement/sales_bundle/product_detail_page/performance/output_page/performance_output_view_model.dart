import 'dart:collection';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum PerformanceOutputState { processing, showUi }

class PerformanceOutputViewModel {
  final List<ProductBenefitInputData> selectedBenefits;
  final ProductSection productSection;
  final Product product;
  final ProductBulletMultiple? aboutCompanyInfo;
  final Analytics analytics;
  final int analyticsIsDefaultPage;
  final HashMap<int, List<StartEndIndex>> rowsPerPageMap = HashMap();
  final state = ValueNotifier(PerformanceOutputState.processing);
  final ValueNotifier<int> pageNumber = ValueNotifier(1);
  static Map<String, ScreenshotController> screenshotControllers = {};
  final double pdfPagePadding = 8;
  double pdfPageHeight = 0;
  double pdfPageWidth = 0;

  double widgetHeight = 0;
  double widgetWidth = 0;

  int totalPdfPages = 0;

  late final TextStyle nameStyle;
  late final EdgeInsets namePadding;

  late final TextStyle descStyle;
  late final EdgeInsets descPadding;

  late final TextStyle disclaimerStyle;
  late final EdgeInsets disclaimerPadding;

  late final TextStyle tblHeaderStyle;
  late final EdgeInsets tblHeaderPadding;

  late final TextStyle tblRowStyle;
  late final EdgeInsets tblRowPadding;

  PerformanceOutputViewModel({
    required this.selectedBenefits,
    required this.productSection,
    required this.product,
    required this.aboutCompanyInfo,
    required this.analytics,
    required this.analyticsIsDefaultPage,
    required BuildContext context,
  }) {
    // styles and padding are defined inside view model
    // because these are required to calculate the approximate height of the widgets

    nameStyle = context.theme.textTheme.heading2Dark;
    namePadding = EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l1);

    descStyle = context.theme.textTheme.paragraph1Dark;
    descPadding = EdgeInsets.only(
        left: SmartsellSpacingConstants().l1,
        right: SmartsellSpacingConstants().l1,
        top: SmartsellSpacingConstants().s,);

    disclaimerStyle = context.theme.textTheme.paragraph1Dark.size(8);
    disclaimerPadding = EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l1);

    tblHeaderStyle = context.theme.textTheme.paragraph2Dark;
    tblHeaderPadding = EdgeInsets.fromLTRB(SmartsellSpacingConstants().s, SmartsellSpacingConstants().s,
        SmartsellSpacingConstants().s, SmartsellSpacingConstants().doubleXS,);

    tblRowStyle = context.theme.textTheme.paragraph3Dark;
    tblRowPadding =
        EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().s, vertical: SmartsellSpacingConstants().s);
  }

  void updatePdfPageDimensions({required double h, required double w}) {
    pdfPageHeight = h - 2 * pdfPagePadding;
    pdfPageWidth = w - 2 * pdfPagePadding;
  }

  void updatePixels({required double h, required double w}) {
    widgetHeight = h;
    widgetWidth = w;
  }

  Future<void> calculatePageDivisions({
    required BuildContext context,
    required double maxHeight,
    required double maxWidth,
  }) async {
    state.value = PerformanceOutputState.processing;

    await Future.delayed(const Duration(microseconds: 1));
    // use only 90% of the available height
    // make threshold 10% of the available height
    // if we cross the threshold, move to next page
    final double threshold = 0.2 * maxHeight;

    Future.forEach(selectedBenefits, (ProductBenefitInputData data) {
      final List<StartEndIndex> res = [];

      final nameHeight = _getNameHeight(data: data, maxWidth: maxWidth);
      final descHeight = _getDescHeight(data: data, maxWidth: maxWidth);
      final disclaimerHeight = _getDisclaimerHeight(
        data: data,
        maxWidth: maxWidth,
      );
      final tblHeaderHeight = _getTblHeaderHeight(
        data: getHeaderData(data: data),
        maxWidth: maxWidth,
      );

      final numberOfRows = data.benefitsWithParams.length;
      int startRow = 0;
      int currentRow = startRow;
      double availableHeight = maxHeight - tblHeaderHeight;

      while (currentRow < numberOfRows) {
        if (currentRow == 0) {
          availableHeight = availableHeight - nameHeight;
          availableHeight = availableHeight - descHeight;
        }
        final rowHeight = _getTblRowHeight(
          context: context,
          data: getRowData(data: data, index: currentRow),
          maxWidth: maxWidth,
        );
        availableHeight = availableHeight - rowHeight;
        if (availableHeight <= threshold) {
          // this row cannot be added
          // [start...currentRow] is a division
          // add to result and reset available height
          res.add(StartEndIndex(start: startRow, end: currentRow));
          availableHeight = maxHeight - tblHeaderHeight;
          startRow = currentRow;
        } else {
          // row can be added
          // move to next row
          currentRow++;
          if (currentRow == numberOfRows) {
            // last row reached
            // [startRow...currentRow] is a division
            // but before we can add it to result
            // try to add disclaimer
            availableHeight = availableHeight - disclaimerHeight;
            if (availableHeight <= threshold) {
              // disclaimer couldn't be added
              // since we cannot put the disclaimer in an empty page
              // remove 2 elements or 1/3 of the elements from the current division (which ever is less)
              // and add it to the next division
              final int elements = math.min(
                2,
                ((currentRow - startRow) / 3).ceil(),
              );
              res.add(
                StartEndIndex(
                  start: startRow,
                  end: currentRow - elements,
                ),
              );
              availableHeight = maxHeight - tblHeaderHeight;
              startRow = currentRow - elements;
              currentRow = startRow;
            } else {
              // disclaimer added
              // [startRow...currentRow] is a division
              // and can be added to result
              // result of height not required as this is last row anyways
              res.add(StartEndIndex(start: startRow, end: currentRow));
            }
          }
        }
      }

      totalPdfPages = totalPdfPages + res.length;
      rowsPerPageMap[data.categoryWithParams.category.id] = res;
      addScreenshotControllers();
    }).then((value) {
      if (aboutCompanyInfo != null) {
        totalPdfPages = totalPdfPages + 1;
      }
      state.value = PerformanceOutputState.showUi;
    });
  }

  void addScreenshotControllers() {
    screenshotControllers.clear();
    for (int i = 0; i < selectedBenefits.length; i++) {
      final List<StartEndIndex> divisions = getDivisions(selectedBenefits[i]);
      for (int j = 0; j < divisions.length; j++) {
        final ScreenshotController controller = ScreenshotController();
        screenshotControllers.addAll({
          "${selectedBenefits[i].categoryWithParams.category.id} - ${divisions[j].start}": controller,
        });
      }
    }
    if (aboutCompanyInfo != null) {
      final ScreenshotController controller = ScreenshotController();
      screenshotControllers.addAll({
        aboutCompanyInfo!.id.toString(): controller,
      });
    }
  }

  List<StartEndIndex> getDivisions(ProductBenefitInputData data) {
    // this method should be called only after "calculatePageDivisions"
    // so the map will always have data for a category id take from "selectedBenefits"
    return rowsPerPageMap[data.categoryWithParams.category.id] ?? [];
  }

  List<String> getHeaderData({required ProductBenefitInputData data}) {
    final List<String> res = [];
    res.add(data.categoryWithParams.category.benefitsRowHeader);
    res.addAll(data.categoryWithParams.params.map((e) => e.value));
    return res;
  }

  List<String> getRowData({
    required ProductBenefitInputData data,
    required int index,
  }) {
    final List<String> res = [];
    res.add(data.benefitsWithParams[index].benefit.name);
    res.addAll(data.benefitsWithParams[index].params.map((e) => e.value));
    return res;
  }

  double _getTblHeaderHeight({
    required List<String> data,
    required double maxWidth,
  }) {
    // account for border width
    // space taken by border = (number of cols + 1) * borderWidth
    // border width is 1
    final borderWidth = data.length + 1;
    final colWidth = (maxWidth - borderWidth) / data.length;
    double height = 0;
    for (final text in data) {
      final newHeight = _getTblHeaderCellHeight(text: text, maxWidth: colWidth);
      height = math.max(height, newHeight);
    }
    return height;
  }

  double _getTblRowHeight({
    required BuildContext context,
    required List<String> data,
    required double maxWidth,
  }) {
    // account for border width
    // space taken by border = (number of cols + 1) * borderWidth
    // border width is 1
    final borderWidth = data.length + 1;
    final colWidth = (maxWidth - borderWidth) / data.length;
    double height = 0;
    for (final text in data) {
      final newHeight = _getTblRowCellHeight(text: text, maxWidth: colWidth);
      height = math.max(height, newHeight);
    }
    return height;
  }

  double _getTblHeaderCellHeight({
    required String text,
    required double maxWidth,
  }) {
    return _textHeight(
      text: text,
      style: tblHeaderStyle,
      maxWidth: maxWidth,
      padding: tblHeaderPadding,
    );
  }

  double _getTblRowCellHeight({
    required String text,
    required double maxWidth,
  }) {
    return _textHeight(
      text: text,
      style: tblRowStyle,
      maxWidth: maxWidth,
      padding: tblRowPadding,
    );
  }

  double _getNameHeight({
    required ProductBenefitInputData data,
    required double maxWidth,
  }) {
    return _textHeight(
      text: getName(data),
      style: nameStyle,
      maxWidth: maxWidth,
      padding: namePadding,
    );
  }

  double _getDescHeight({
    required ProductBenefitInputData data,
    required double maxWidth,
  }) {
    return _textHeight(
      text: getDescription(data),
      style: descStyle,
      maxWidth: maxWidth,
      padding: descPadding,
    );
  }

  double _getDisclaimerHeight({
    required ProductBenefitInputData data,
    required double maxWidth,
  }) {
    return _textHeight(
      text: getDisclaimer(data),
      style: disclaimerStyle,
      maxWidth: maxWidth,
      padding: disclaimerPadding,
    );
  }

  double _textHeight({
    required String? text,
    required TextStyle style,
    required double maxWidth,
    required EdgeInsets padding,
  }) {
    if (text == null) return 0;
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    final newAvailableWidth = maxWidth - padding.left - padding.right;
    final countLines = (textPainter.size.width / newAvailableWidth).ceil();
    return (countLines * textPainter.size.height) + padding.top + padding.bottom;
  }

  String get toolbarText => productSection.name;

  String get sharingTxt => selectedBenefits[0].categoryWithParams.shareTxt.toString();

  bool get isSharing => selectedBenefits[0].categoryWithParams.isSharable;

  bool isStartOfTable({required int startTableIndex}) {
    return startTableIndex == 0;
  }

  bool isEndOfTable({
    required int endTableIndex,
    required int totalTableRows,
  }) {
    return endTableIndex == totalTableRows;
  }

  String getName(ProductBenefitInputData data) {
    return data.categoryWithParams.category.name;
  }

  String? getDescription(ProductBenefitInputData data) {
    return data.categoryWithParams.category.description;
  }

  String? getDisclaimer(ProductBenefitInputData data) {
    return data.categoryWithParams.category.disclaimer;
  }

  void sendSalesBundleShareEvent({
    required String shareSource,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = productSection.name;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticPerformanceReport;
    eventProperty[Analytics.propertyProductName] = product.name;
    eventProperty[Analytics.propertyProductCategory] = product.categoryId;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyShareContentSource] = shareSource;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleShare, eventProperty);
  }

  void sendSalesBundleSalesFabEvent() {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = productSection.name;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticPerformanceReport;
    eventProperty[Analytics.propertyProductName] = product.name;
    eventProperty[Analytics.propertyProductCategory] = product.categoryId;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleShareFab, eventProperty);
  }

  void sendSalesBundleShareViaAppsEvent() {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = productSection.name;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticPerformanceReport;
    eventProperty[Analytics.propertyProductName] = product.name;
    eventProperty[Analytics.propertyProductCategory] = product.categoryId;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleIntentShareViaApps, eventProperty);
  }

  bool get prospectCollectionConfigForSalesBundle =>
      SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle;
}
