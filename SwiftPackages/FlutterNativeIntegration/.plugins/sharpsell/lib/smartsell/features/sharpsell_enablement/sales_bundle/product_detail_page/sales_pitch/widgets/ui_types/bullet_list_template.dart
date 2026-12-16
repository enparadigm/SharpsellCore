import 'dart:collection';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mime/mime.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/components/collateral_card.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/bullet_list.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

enum _BulletListType { showAnyOne, showAnyTwo, showAnyThree, showAll }

class BulletListTemplate extends StatefulWidget {
  final BuildContext parentBuildContext;
  final ScrollController _scrollController = ScrollController();

  // final ScreenshotController _screenshotController = ScreenshotController();
  final CollateralBulletList bulletListData;
  final _BulletListType screenType;
  final ProductSalesPitchViewModel viewModel;
  final Widget? firstButton;
  final Widget? thirdButton;
  final Widget? secondButton;

  BulletListTemplate({
    Key? key,
    required this.parentBuildContext,
    required this.bulletListData,
    required this.screenType,
    required this.viewModel,
    this.firstButton,
    this.thirdButton,
    this.secondButton,
  }) : super(key: key);

  @override
  State<BulletListTemplate> createState() => _BulletListTemplateState();

  BulletListTemplate.showAnyOne({
    Key? key,
    required BuildContext context,
    required CollateralBulletList bulletListData,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          parentBuildContext: context,
          bulletListData: bulletListData,
          screenType: _BulletListType.showAnyOne,
          viewModel: salesPitchViewModel,
        );

  BulletListTemplate.showAnyTwo({
    Key? key,
    required BuildContext context,
    required CollateralBulletList bulletListData,
    required Widget secondButton,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          parentBuildContext: context,
          bulletListData: bulletListData,
          screenType: _BulletListType.showAnyTwo,
          secondButton: secondButton,
          viewModel: salesPitchViewModel,
        );

  BulletListTemplate.showAnyThree({
    Key? key,
    required BuildContext context,
    required CollateralBulletList bulletListData,
    required Widget firstButton,
    required Widget secondButton,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          parentBuildContext: context,
          bulletListData: bulletListData,
          screenType: _BulletListType.showAnyThree,
          firstButton: firstButton,
          secondButton: secondButton,
          viewModel: salesPitchViewModel,
        );

  BulletListTemplate.showAll({
    Key? key,
    required BuildContext context,
    required CollateralBulletList bulletListData,
    required Widget topLeftButton,
    required Widget thirdButton,
    required Widget secondButton,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          parentBuildContext: context,
          bulletListData: bulletListData,
          screenType: _BulletListType.showAll,
          firstButton: topLeftButton,
          thirdButton: thirdButton,
          secondButton: secondButton,
          viewModel: salesPitchViewModel,
        );
}

class _BulletListTemplateState extends State<BulletListTemplate> {
  final ScreenshotController _screenshotController = ScreenshotController();

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  Widget build(BuildContext context) {
    context.read<ProductDetailViewModel>().shareClick = (isWhatsappShare) {
      _shareBulletList(
        context: context,
        salesPitchViewModel: widget.viewModel,
        isWhatsapp: isWhatsappShare,
        shareText: widget.bulletListData.shareBulletlistText,
      );
      if (!isWhatsappShare &&
          !_isCommwizShareEnabled &&
          !SharpsellPreference().isPrivateShareEnabled()) {
        widget.viewModel.sendSalesBundleShareViaAppsEvents(
            contentType: Analytics.analyticBulletedListContentID);
      }
    };
    return _getMobileScreenTemplate(
      parentBuildContext: widget.parentBuildContext,
      bulletListData: widget.bulletListData,
      screenType: widget.screenType,
      viewModel: widget.viewModel,
      firstButton: widget.firstButton,
      thirdButton: widget.thirdButton,
      secondButton: widget.secondButton,
    );
  }

  Widget _getMobileScreenTemplate({
    required BuildContext parentBuildContext,
    required CollateralBulletList bulletListData,
    required _BulletListType screenType,
    required ProductSalesPitchViewModel viewModel,
    Widget? firstButton,
    Widget? thirdButton,
    Widget? secondButton,
  }) {
    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            return ListView(
              padding: context.getBreakPoint == BreakPoint.mobile
                  ? EdgeInsets.only(bottom: 88, top: SmartsellSpacingConstants.spacing16)
                  : EdgeInsets.only(
                      left: SmartsellSpacingConstants.spacing16,
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : 0,
                    ),
              children: [
                BulletList(
                  data: bulletListData,
                  screenshotController: _screenshotController,
                  salesPitchViewModel: widget.viewModel,
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing16),
                _getCollateralButtons(
                  screenType: screenType,
                  firstButton: firstButton,
                  thirdButton: thirdButton,
                  secondButton: secondButton,
                  context: parentBuildContext,
                  relatedCollateral: bulletListData.relatedCollateralText,
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing8),
              ],
            );
          },
        ),
        if (bulletListData.isSharable && context.getBreakPoint == BreakPoint.mobile)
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
                      onClick: () {
                        _shareBulletList(
                          context: context,
                          salesPitchViewModel: viewModel,
                          shareText: bulletListData.shareBulletlistText,
                        );
                      },
                    )
                  : ExpandableShareFab(
                      onExpand: () => viewModel.sendSalesBundleShareFabEvent(
                          contentType: Analytics.analyticBulletedListContentID),
                      children: [
                        ...expandableFab(context, viewModel, bulletListData.shareBulletlistText),
                      ],
                    ),
            ),
          ),
      ],
    );
  }

  List<ExpandableShareFabChildInfo> expandableFab(
    BuildContext context,
    ProductSalesPitchViewModel viewModel,
    String shareText,
  ) {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () async {
          _shareBulletList(
              context: context,
              salesPitchViewModel: viewModel,
              isWhatsapp: true,
              shareText: shareText);
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
      ExpandableShareFabChildInfo(
        onClick: () {
          _shareBulletList(context: context, salesPitchViewModel: viewModel, shareText: shareText);
          viewModel.sendSalesBundleShareViaAppsEvents(
              contentType: Analytics.analyticBulletedListContentID);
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

  Widget _getCollateralButtons({
    required _BulletListType screenType,
    Widget? firstButton,
    Widget? thirdButton,
    Widget? secondButton,
    BuildContext? context,
    String? relatedCollateral,
  }) {
    switch (screenType) {
      case _BulletListType.showAnyOne:
        return const SizedBox();
      case _BulletListType.showAnyTwo:
        return CollateralCard(
            firstButton: secondButton, context: context, relatedCollateral: relatedCollateral);
      case _BulletListType.showAnyThree:
        return CollateralCard(
          firstButton: firstButton,
          secondButton: secondButton,
          context: context,
          relatedCollateral: relatedCollateral,
        );
      case _BulletListType.showAll:
        return CollateralCard(
          firstButton: firstButton,
          secondButton: secondButton,
          thirdButton: thirdButton,
          context: context,
          relatedCollateral: relatedCollateral,
        );
    }
  }

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) {
    return <String, dynamic>{
      Analytics.propertyPageName: salesPitchViewModel.pageName,
      Analytics.propertyPageType: Analytics.analyticBulletListWithCollateral,
      Analytics.propertyContentType: Analytics.analyticBulletedListContentID,
      Analytics.propertyProductName: salesPitchViewModel.productName,
      Analytics.propertyPageIsDefault: salesPitchViewModel.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: salesPitchViewModel.productCategory,
      Analytics.propertyPluginHeader: Utility().getPluginHeader(WidgetName.product_bundle.name),
      Analytics.propertyPluginName: Utility().getPluginName(WidgetName.product_bundle.name),
    };
  }

  Future<void> _shareBulletList({
    required BuildContext context,
    required ProductSalesPitchViewModel salesPitchViewModel,
    bool isWhatsapp = false,
    required String shareText,
  }) async {
    if (_isCommwizShareEnabled) {
      final Uint8List? previewBytes = await _screenshotController.capture(
        pixelRatio: 2,
      );
      if (!mounted) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.product_bundle.name,
          ),
          contentType: CommwizShareContentType.image,
          previewBytes: previewBytes,
          shareText: shareText,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(
          salesPitchViewModel: salesPitchViewModel,
        ),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String fileName = "${salesPitchViewModel.productName}-${salesPitchViewModel.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      XFile? file;
      if (UniversalPlatform.isWeb) {
        Uint8List? data = await ScreenshotCapture.captureWeb(
          controller: _screenshotController,
          pixelRatio: 4,
        );

        if (!mounted || data == null) return;

        file = XFile.fromData(
          data,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      } else {
        final String folder = await FileStore.getGeneratedPdfPath(fileName: '');
        String? path = await ScreenshotCapture.capture(
          controller: _screenshotController,
          dirPath: folder,
          fileName: fileName,
        );
        if (!mounted || path == null) return;

        file = XFile(
          path,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      }
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.product_bundle.name),
          pluginName: Utility().getPluginName(WidgetName.product_bundle.name),
          shareType: "private",
          contentType: Analytics.contentTypePoster,
          contentName: fileName,
          categoryName: "",
          subCategoryName: "",
          directoryName: "",
          productName: salesPitchViewModel.productName,
          pageName: salesPitchViewModel.pageName,
          pageType: Analytics.analyticBulletListWithCollateral.toString(),
          pageIsDefault: salesPitchViewModel.analyticsIsDefaultPage.toString(),
          // Passing null for boolean
          contentLanguage: "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: shareText,
      );
    } else {
      // marked for analytics
      if (!context.isMobileOrTabletBrowser) {
        salesPitchViewModel.sendSalesBundleShareContentEvent(
          contentType: Analytics.analyticBulletedListContentID,
          shareSource: isWhatsapp
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID,
        );
      }
      String fileName = "${salesPitchViewModel.productName}-${salesPitchViewModel.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      if (!isWhatsapp && !context.isDesktopBrowser) {
        salesPitchViewModel.sendSalesBundleShareViaAppsEvents(
            contentType: Analytics.analyticBulletedListContentID);
      }

      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties(salesPitchViewModel: salesPitchViewModel));

      Utility().shareOrDownload(
        isProspectDataEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle,
        isScreenshotDownload: true,
        screenshotController: _screenshotController,
        context: context,
        isWhatsAppShare: isWhatsapp,
        fileName: fileName,
        analyticsEventData: eventData,
        isBase64File: context.isPWA,
        eventName: Analytics.eventBundleShare,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        shareText: shareText,
        subject: UniversalPlatform.isIOS ? shareText : '',
        featureHeading: WidgetName.product_bundle.name,
      );
    }
  }
}
