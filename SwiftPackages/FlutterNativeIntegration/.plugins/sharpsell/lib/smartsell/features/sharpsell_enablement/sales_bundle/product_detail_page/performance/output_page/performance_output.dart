import 'dart:collection';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mime/mime.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/pdf_generator.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/about_company.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/product_benefit.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/product_performance_models.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/sharpsell_icon_button.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class PerformanceOutput extends StatefulWidget {
  const PerformanceOutput({Key? key}) : super(key: key);

  @override
  State<PerformanceOutput> createState() => _PerformanceOutputState();
}

class _PerformanceOutputState extends State<PerformanceOutput> {
  late PerformanceOutputViewModel viewModel;
  final PageController pageController = PageController();

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<PerformanceOutputViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        backgroundColor: context.theme.black.withOpacity(0.9),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: context.theme.black.withOpacity(0.9),
          systemOverlayStyle: const SystemUiOverlayStyle(statusBarBrightness: Brightness.light),
          title: Text(
            viewModel.toolbarText,
            style: context.theme.textTheme.heading2Light,
          ),
          centerTitle: false,
          actions: [
            IconButton(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants().s,
                right: SmartsellSpacingConstants().l1,
                top: SmartsellSpacingConstants().s,
                bottom: SmartsellSpacingConstants().s,
              ),
              onPressed: () {
                RouterCommands.pop(context);
              },
              icon: Icon(
                Icons.close,
                color: context.theme.white,
                size: 34,
              ),
            ),
          ],
        ),
        body: outputView(),
      );
    } else {
      return FullScreenPopup(
        heading: viewModel.toolbarText,
        isWidgetPopup: true,
        childWidget: outputView(),
        primaryButton: !context.isBrowser && viewModel.isSharing
            ? SharpsellButtonSettings(
                text: _isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                    ? SharpsellStringConstants.privateShareText
                    : SharpsellStringConstants.getShareButtonText(),
                onTap: () {
                  _createPdf(
                    productName: viewModel.product.name,
                    productSectionName: viewModel.toolbarText,
                    height: viewModel.widgetHeight,
                    width: viewModel.widgetWidth,
                    shareToWhatsapp: false,
                  );
                },
                prefix: Icons.share_outlined,
              )
            : null,
        // CommWiz uses a single share entry point; hide WhatsApp.
        accentButton: viewModel.isSharing &&
                (context.isBrowser ||
                    (!_isCommwizShareEnabled && !SharpsellPreference().isPrivateShareEnabled()))
            ? SharpsellButtonSettings(
                text: context.isBrowser
                    ? (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                        ? SharpsellStringConstants.privateShareText
                        : Sharpsell().getTrackContentEnabled()
                            ? SharpsellStringConstants.copyUrlButtonText
                            : context.isMobileOrTabletBrowser
                                ? SharpsellStringConstants.getShareButtonText()
                                : SharpsellStringConstants.downloadButtonText)
                    : SharpsellStringConstants.whatsappButtonText,
                onTap: () {
                  _createPdf(
                    productName: viewModel.product.name,
                    productSectionName: viewModel.toolbarText,
                    height: viewModel.widgetHeight,
                    width: viewModel.widgetWidth,
                    shareToWhatsapp: context.isBrowser ? false : true,
                  );
                },
                prefix: context.isBrowser
                    ? (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                        ? Icons.share_outlined
                        : Sharpsell().getTrackContentEnabled()
                            ? Icons.content_copy_outlined
                            : context.isMobileOrTabletBrowser
                                ? Icons.share_outlined
                                : Icons.download_outlined)
                    : AppIcons.whatsApp,
              )
            : null,
      );
    }
  }

  Widget outputView() {
    return ValueListenableBuilder<PerformanceOutputState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        switch (state) {
          case PerformanceOutputState.processing:
            return Stack(
              children: [
                Offstage(
                  child: ProductBenefit.calculateHeight(
                    product: viewModel.product,
                    benefitInputData: viewModel.selectedBenefits.first,
                  ),
                ),
                const Align(
                  child: CircularLoader(),
                ),
              ],
            );
          case PerformanceOutputState.showUi:
            final widget = LayoutBuilder(
              builder: (_, constraints) {
                viewModel.updatePdfPageDimensions(
                  h: constraints.maxHeight,
                  w: constraints.maxWidth,
                );
                viewModel.updatePixels(
                  h: constraints.constrainHeight(),
                  w: constraints.constrainWidth(),
                );
                return PageView(
                  onPageChanged: (value) {
                    viewModel.pageNumber.value = value + 1;
                  },
                  controller: pageController,
                  scrollDirection: Axis.vertical,
                  children: _getPages(),
                );
              },
            );

            return Stack(
              children: [
                widget,
                if (viewModel.isSharing && context.getBreakPoint == BreakPoint.mobile)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SmartsellSpacingConstants().l1,
                        vertical: SmartsellSpacingConstants().l1,
                      ),
                      child: _isCommwizShareEnabled ||
                              context.isBrowser ||
                              SharpsellPreference().isPrivateShareEnabled()
                          ? ShareFab(
                              onClick: () async {
                                await _createPdf(
                                  productName: viewModel.product.name,
                                  productSectionName: viewModel.toolbarText,
                                  height: viewModel.widgetHeight,
                                  width: viewModel.widgetWidth,
                                  shareToWhatsapp: false,
                                );
                              },
                            )
                          : ExpandableShareFab(
                              onExpand: viewModel.sendSalesBundleSalesFabEvent,
                              children: [
                                ...expandableFab(),
                              ],
                            ),
                    ),
                  )
                else
                  const SizedBox(),
                if (context.getBreakPoint != BreakPoint.mobile)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ValueListenableBuilder<int>(
                      valueListenable: viewModel.pageNumber,
                      builder: (_, page, __) {
                        int totalPages = viewModel.selectedBenefits.length;
                        totalPages += viewModel.aboutCompanyInfo != null ? 1 : 0;
                        return Container(
                          decoration: BoxDecoration(
                            color: context.theme.black.withOpacity(0.3),
                            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: SmartsellSpacingConstants.spacing16,
                            vertical: SmartsellSpacingConstants.spacing8,
                          ),
                          // margin: EdgeInsets.only(top: SmartsellSpacingConstants().s, right: SmartsellSpacingConstants().s),
                          child: Text(
                            '$page of $totalPages',
                            style: context.theme.textTheme.paragraph1Light,
                          ),
                        );
                      },
                    ),
                  ),
                if (context.getBreakPoint != BreakPoint.mobile)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: SmartsellSpacingConstants().l2,
                        bottom: SmartsellSpacingConstants().l2,
                      ),
                      child: Column(
                        children: [
                          const Expanded(
                            child: SizedBox(),
                          ),
                          SharpsellIconButton(
                            icon: Icons.keyboard_arrow_up,
                            isIconWhite: true,
                            isBackgroundCircled: true,
                            onButtonPressed: () {
                              pageController.previousPage(
                                curve: Curves.ease,
                                duration: const Duration(milliseconds: 500),
                              );
                            },
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing8),
                          SharpsellIconButton(
                            icon: Icons.keyboard_arrow_down,
                            isIconWhite: true,
                            isBackgroundCircled: true,
                            onButtonPressed: () {
                              pageController.nextPage(
                                curve: Curves.ease,
                                duration: const Duration(milliseconds: 500),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
        }
      },
    );
  }

  List<ExpandableShareFabChildInfo> expandableFab() {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () async {
          await _createPdf(
            productName: viewModel.product.name,
            productSectionName: viewModel.toolbarText,
            height: viewModel.widgetHeight,
            width: viewModel.widgetWidth,
            shareToWhatsapp: true,
          );
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
      ExpandableShareFabChildInfo(
        onClick: () async {
          await _createPdf(
            productName: viewModel.product.name,
            productSectionName: viewModel.toolbarText,
            height: viewModel.widgetHeight,
            width: viewModel.widgetWidth,
            shareToWhatsapp: false,
          );
        },
        imageUrl: context.theme.appIcons.iconShare.icon,
        text: SharpsellStringConstants.getShareButtonText(),
        imageFilter: context.theme.black,
      ),
    ];

    if (SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle) {
      return widgets;
    } else {
      return widgets.reversed.toList();
    }
  }

  List<Widget> _getPages() {
    final List<Widget> res = [];
    int currentPage = 0;
    for (int i = 0; i < viewModel.selectedBenefits.length; i++) {
      final List<StartEndIndex> divisions = viewModel.getDivisions(viewModel.selectedBenefits[i]);
      for (int j = 0; j < divisions.length; j++) {
        currentPage++;
        res.add(
          ProductBenefit(
            product: viewModel.product,
            benefitInputData: viewModel.selectedBenefits[i],
            totalPages: viewModel.totalPdfPages,
            currentPage: currentPage,
            startTableIndex: divisions[j].start,
            endTableIndex: divisions[j].end,
            totalTableRows: viewModel.selectedBenefits[i].benefitsWithParams.length,
            screenshotController: PerformanceOutputViewModel.screenshotControllers[
                '${viewModel.selectedBenefits[i].categoryWithParams.category.id} - ${divisions[j].start}']!,
          ),
        );
      }
    }
    if (viewModel.aboutCompanyInfo != null) {
      currentPage++;
      res.add(
        AboutCompany(
          companyInfo: viewModel.aboutCompanyInfo!,
          product: viewModel.product,
          currentPage: currentPage,
          totalPages: viewModel.totalPdfPages,
          screenshotController: PerformanceOutputViewModel
              .screenshotControllers[viewModel.aboutCompanyInfo!.id.toString()]!,
        ),
      );
    }
    return res;
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyPageName: viewModel.productSection.name,
      Analytics.propertyPageType: Analytics.analyticPerformanceReport,
      Analytics.propertyProductName: viewModel.product.name,
      Analytics.propertyPageIsDefault: viewModel.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: viewModel.product.categoryId,
      Analytics.propertyPluginHeader: Utility().getPluginHeader(WidgetName.product_bundle.name),
      Analytics.propertyPluginName: Utility().getPluginName(WidgetName.product_bundle.name),
    };
  }

  Future<void> _createPdf({
    required String productName,
    required String productSectionName,
    required bool shareToWhatsapp,
    double height = 0.0,
    double width = 0.0,
  }) async {
    if (_isCommwizShareEnabled) {
      Uint8List? previewBytes;
      final String fileName = RemoveSlashInFileNameCommand().run(
        fileName: '$productName - $productSectionName.pdf',
      );
      if (UniversalPlatform.isWeb) {
        previewBytes = await PdfGeneratorWeb().generatePageViewPdf(
          pageController: pageController,
          screenshotControllers: PerformanceOutputViewModel.screenshotControllers.values.toList(),
          context: context,
          fileName: fileName,
          pdfHeight: height,
          pdfWidth: width,
        );
      } else {
        final String filePath = await FileStore.getGeneratedPdfPath(fileName: fileName);
        final File pdf = await PdfGenerator.generatePageViewPdf(
          pageController: pageController,
          screenshotControllers: PerformanceOutputViewModel.screenshotControllers.values.toList(),
          pdfPath: filePath,
          screenShotDelay: const Duration(seconds: 1),
        );
        previewBytes = await pdf.readAsBytes();
      }
      if (!mounted || previewBytes == null) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.product_bundle.name,
          ),
          contentType: CommwizShareContentType.document,
          previewBytes: previewBytes,
          shareText: viewModel.sharingTxt,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      final String fileName = RemoveSlashInFileNameCommand().run(
        fileName: '$productName - $productSectionName.pdf',
      );
      XFile? file;
      if (UniversalPlatform.isWeb) {
        Uint8List? data = await PdfGeneratorWeb().generatePageViewPdf(
          pageController: pageController,
          screenshotControllers: PerformanceOutputViewModel.screenshotControllers.values.toList(),
          context: context,
          fileName: fileName ?? '',
          pdfHeight: height,
          pdfWidth: width,
        );
        file = XFile.fromData(
          data!,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      } else {
        String filePathORBase64File = await FileStore.getGeneratedPdfPath(fileName: fileName ?? '');
        final File pdf = await PdfGenerator.generatePageViewPdf(
          pageController: pageController,
          screenshotControllers: PerformanceOutputViewModel.screenshotControllers.values.toList(),
          pdfPath: filePathORBase64File,
          screenShotDelay: const Duration(seconds: 1),
        );
        file = XFile(
          pdf.path,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      }
      if (!context.mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.product_bundle.name),
          pluginName: Utility().getPluginName(WidgetName.product_bundle.name),
          shareType: "private",
          contentType: Analytics.contentTypePdf,
          contentName: fileName,
          categoryName: "",
          subCategoryName: "",
          directoryName: "",
          productName: viewModel.product.name,
          pageName: viewModel.productSection.name,
          pageType: Analytics.analyticPerformanceReport.toString(),
          pageIsDefault: viewModel.analyticsIsDefaultPage.toString(),
          // Passing null for boolean
          contentLanguage: "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: viewModel.sharingTxt ?? "",
      );
    } else {
      // marked for analytics
      if (!context.isMobileOrTabletBrowser)
        viewModel.sendSalesBundleShareEvent(
          shareSource: shareToWhatsapp
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID,
        );

      final String fileName = RemoveSlashInFileNameCommand().run(
        fileName: '$productName - $productSectionName.pdf',
      );

      if (!shareToWhatsapp && !context.isDesktopBrowser) {
        viewModel.sendSalesBundleShareViaAppsEvent();
      }

      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties());

      Utility().shareOrDownload(
        context: context,
        isWhatsAppShare: shareToWhatsapp,
        isPdfGeneration: true,
        pageController: pageController,
        screenshotControllers: PerformanceOutputViewModel.screenshotControllers.values.toList(),
        fileName: fileName,
        analyticsEventData: eventData,
        eventName: Analytics.eventBundleShare,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        isProspectDataEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle,
        shareText: viewModel.sharingTxt,
        pdfHeight: height,
        pdfWidth: width,
        subject: UniversalPlatform.isIOS ? viewModel.sharingTxt : '',
        featureHeading: WidgetName.product_bundle.name,
      );
    }
  }
}
