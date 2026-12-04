import 'dart:collection';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mime/mime.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class ProductOthers extends StatefulWidget {
  final List<ProductBulletMultiple> others;
  final Analytics analytics;
  final String productName;
  final String productCategory;
  final String pageName;
  final int analyticsIsDefaultPage;

  const ProductOthers({
    Key? key,
    required this.others,
    required this.analytics,
    required this.productName,
    required this.pageName,
    required this.productCategory,
    required this.analyticsIsDefaultPage,
  }) : super(key: key);

  @override
  State<ProductOthers> createState() => _ProductOthersState();
}

class _ProductOthersState extends State<ProductOthers> {
  late ScreenshotController screenshotController;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    screenshotController = ScreenshotController();
  }

  @override
  Widget build(BuildContext context) {
    context.read<ProductDetailViewModel>().shareClick = (isWhatsappShare) {
      _shareOtherSection(isWhatsapp: isWhatsappShare);
    };
    return Padding(
      padding: context.getBreakPoint == BreakPoint.mobile
          ? EdgeInsets.only(top: SmartsellSpacingConstants.spacing8)
          : EdgeInsets.zero,
      child: _getProductOthers(context),
    );
  }

  Widget _getProductOthers(BuildContext context) {
    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            return ListView(
              padding: context.getBreakPoint == BreakPoint.mobile
                  ? const EdgeInsets.only(bottom: 88)
                  : EdgeInsets.only(
                      left: SmartsellSpacingConstants.spacing16,
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : 0,
                    ),
              children: [
                Screenshot(
                  controller: screenshotController,
                  child: Container(
                    color: context.theme.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ..._getPageTitle(context),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: context.getBreakPoint == BreakPoint.mobile
                              ? EdgeInsets.symmetric(
                                  horizontal: SmartsellSpacingConstants.spacing16,
                                )
                              : EdgeInsets.zero,
                          itemCount: widget.others.length,
                          separatorBuilder: (context, index) {
                            return Divider(
                              thickness: 1,
                              color: context.theme.lightGrey,
                            );
                          },
                          itemBuilder: (context, index) {
                            final ProductBulletMultiple obj = widget.others[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: SmartsellSpacingConstants.spacing4),
                                _getHeader(obj.header),
                                SizedBox(height: SmartsellSpacingConstants.spacing8),
                                _getSubHeading(obj.headerDescription),
                                SizedBox(height: SmartsellSpacingConstants.spacing4),
                                _getBulletPoints(obj.bulletPoints),
                                if (obj.disclaimer != null)
                                  SizedBox(height: SmartsellSpacingConstants.spacing8),
                                _getDisclaimer(obj.disclaimer),
                                SizedBox(height: SmartsellSpacingConstants.spacing8),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        if (widget.others[0].isSharable && context.getBreakPoint == BreakPoint.mobile)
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
                        _shareOtherSection();
                      },
                    )
                  : ExpandableShareFab(
                      children: [
                        ...expandableFab(),
                      ],
                    ),
            ),
          )
        else
          const SizedBox(),
      ],
    );
  }

  List<ExpandableShareFabChildInfo> expandableFab() {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () async {
          _shareOtherSection(isWhatsapp: true);
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
      ExpandableShareFabChildInfo(
        onClick: () {
          _shareOtherSection();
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

  List<Widget> _getPageTitle(BuildContext context) {
    final List<Widget> result = [];
    return result;
  }

  Widget _getHeader(String header) {
    return HtmlText(
      header,
      style: context.theme.textTheme.heading2Dark,
    );
  }

  Widget _getSubHeading(String? subHeading) {
    if (subHeading == null) return const SizedBox();
    return HtmlText(
      subHeading,
      style: context.theme.textTheme.paragraph1Dark.withOpacity(0.6),
    );
  }

  Widget _getDisclaimer(String? disclaimer) {
    if (disclaimer == null) return const SizedBox();
    return HtmlText(
      disclaimer,
      style: context.theme.textTheme.paragraph1Dark.withOpacity(0.6),
    );
  }

  Widget _getBulletPoints(List<String> points) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: points.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: SmartsellSpacingConstants.spacing8);
      },
      itemBuilder: (context, index) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 6,
              width: 6,
              margin: EdgeInsets.only(top: SmartsellSpacingConstants().xS),
              decoration: BoxDecoration(
                color: context.theme.black,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: SmartsellSpacingConstants.spacing8),
            Expanded(
              child: HtmlText(
                points[index],
                style: context.theme.textTheme.heading4Dark,
              ),
            ),
          ],
        );
      },
    );
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyPageName: widget.pageName,
      Analytics.propertyPageType: Analytics.analyticMultipleBullets,
      Analytics.propertyProductName: widget.productName,
      Analytics.propertyPageIsDefault: widget.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: widget.productCategory,
      Analytics.propertyPluginHeader:
          Utility().getPluginHeader(WidgetName.product_bundle.name),
      Analytics.propertyPluginName:
          Utility().getPluginName(WidgetName.product_bundle.name),
    };
  }

  Future<void> _shareOtherSection({bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      final Uint8List? previewBytes = await screenshotController.capture(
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
          shareText: widget.others[0].shareTxt ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String fileName = "${widget.productName}-${widget.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      XFile? file;
      if (UniversalPlatform.isWeb) {
        Uint8List? data = await ScreenshotCapture.captureWeb(
          controller: screenshotController,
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
          controller: screenshotController,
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
          productName: widget.productName,
          pageName: widget.pageName,
          pageType: Analytics.analyticMultipleBullets.toString(),
          pageIsDefault: widget.analyticsIsDefaultPage.toString(),
          // Passing null for boolean
          contentLanguage: "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: widget.others[0].shareTxt,
      );
    } else {
      // marked for analytics
      if (!context.isMobileOrTabletBrowser) {
        sendSalesBundleShareEvent(
          shareSource: isWhatsapp
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID,
        );
      }
      String fileName = "${widget.productName}-${widget.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      if (!isWhatsapp && !context.isDesktopBrowser) {
        sendSalesBundleShareViaAppsEvents();
      }

      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties());

      Utility().shareOrDownload(
        context: context,
        isScreenshotDownload: true,
        screenshotController: screenshotController,
        isWhatsAppShare: isWhatsapp,
        fileName: fileName,
        isBase64File: context.isPWA,
        analyticsEventData: eventData,
        eventName: Analytics.eventBundleShare,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        isProspectDataEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle,
        shareText: widget.others[0].shareTxt,
        subject: UniversalPlatform.isIOS ? widget.others[0].shareTxt : '',
        featureHeading: WidgetName.product_bundle.name,
      );
    }
  }

  void sendSalesBundleShareFabEvent() {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = widget.pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticMultipleBullets;
    eventProperty[Analytics.propertyProductName] = widget.productName;
    eventProperty[Analytics.propertyProductCategory] = widget.productCategory;
    eventProperty[Analytics.propertyPageIsDefault] = widget.analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.product_bundle.name);
    widget.analytics.sendEvent(Analytics.eventBundleShareFab, eventProperty);
  }

  void sendSalesBundleShareEvent({
    required String shareSource,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = widget.pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticMultipleBullets;
    eventProperty[Analytics.propertyProductName] = widget.productName;
    eventProperty[Analytics.propertyProductCategory] = widget.productCategory;
    eventProperty[Analytics.propertyPageIsDefault] = widget.analyticsIsDefaultPage;
    eventProperty[Analytics.propertyShareContentSource] = shareSource;
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.product_bundle.name);
    widget.analytics.sendEvent(Analytics.eventBundleShare, eventProperty);
  }

  void sendSalesBundleShareViaAppsEvents() {
    if (SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle) {
      final HashMap<String, dynamic> eventProperty = HashMap();
      eventProperty[Analytics.propertyProductName] = widget.productName;
      eventProperty[Analytics.propertyPageName] = widget.pageName;
      eventProperty[Analytics.propertyPageType] = Analytics.analyticBulletListWithCollateral;
      eventProperty[Analytics.propertyPluginHeader] =
          Utility().getPluginHeader(WidgetName.product_bundle.name);
      eventProperty[Analytics.propertyPluginName] =
          Utility().getPluginName(WidgetName.product_bundle.name);
      widget.analytics.sendEvent(
        Analytics.eventBundleIntentShareViaApps,
        eventProperty,
      );
    }
  }
}
