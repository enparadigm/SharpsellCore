import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/mf_collateral_card.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class HighlightComponent extends StatefulWidget {
  final Highlight data;
  final MfProductDetailViewModel viewModel;

  const HighlightComponent({Key? key, required this.data, required this.viewModel})
    : super(key: key);

  @override
  State<HighlightComponent> createState() => _HighlightComponentState();
}

class _HighlightComponentState extends State<HighlightComponent> {
  final ScreenshotController _screenshotController = ScreenshotController();

  /// True while a video [FullScreenPopup] is on the stack. Share overlays do
  /// not unmount it, so the player keeps playing unless we pop this first.
  bool _isVideoPopupOpen = false;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  Widget build(BuildContext context) {
    context.read<MfProductDetailViewModel>().shareClick = (isWhatsappShare) {
      _onShareClick(isWhatsapp: isWhatsappShare);
      // if (!context.isBrowser && !isWhatsappShare) {
      //   widget.viewModel.sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticOnePagerContentID);
      // }
    };
    final List<String> highlightPoints = widget.data.highlightsPoints.split("&&") ?? [];
    highlightPoints.removeAt(
      0,
    ); //removing the first item because after split the first will be empty as we start the highlight point in excel with &&
    return SingleChildScrollView(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Screenshot(
                controller: _screenshotController,
                child: ColoredBox(
                  color: context.theme.white,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: context.getBreakPoint == BreakPoint.mobile
                          ? SmartsellSpacingConstants.spacing12
                          : SmartsellSpacingConstants.spacing16,
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : context.getBreakPoint == BreakPoint.mobile
                          ? SmartsellSpacingConstants.spacing12
                          : SmartsellSpacingConstants.spacing16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HtmlText(
                          widget.data.highlightsHeading,
                          style: context.theme.textTheme.heading2Dark,
                        ),
                        SizedBox(height: SmartsellSpacingConstants.spacing8),
                        if (widget.data.highlightsBanner.isNotEmpty)
                          Container(
                            decoration: BoxDecoration(
                              color: context.theme.darkGrey2,
                              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                            ),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                              child: CachedImage(
                                imageUrl: widget.data.highlightsBanner,
                                fit: BoxFit.fitWidth,
                                cacheManager: FileStore.contentCache,
                                errorWidget: Container(
                                  height: 224,
                                  width: 400,
                                  color: context.theme.darkGrey2,
                                  alignment: Alignment.center,
                                  child: SvgPicture.asset(
                                    'assets/images/ic_broken_image.svg',
                                    package: 'sharpsell',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        SizedBox(height: SmartsellSpacingConstants.spacing8),
                        if (highlightPoints.isNotEmpty)
                          Container(
                            padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
                            decoration: BoxDecoration(
                              color: context.theme.white,
                              borderRadius: const BorderRadius.all(Radius.circular(4)),
                              boxShadow: [
                                BoxShadow(
                                  color: context.theme.black.withOpacity(0.16),
                                  blurRadius: 6,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: highlightPoints.length,
                              separatorBuilder: (context, index) {
                                return SizedBox(height: SmartsellSpacingConstants.spacing8);
                              },
                              itemBuilder: (context, index) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: SmartsellSpacingConstants.spacing2,
                                      ),
                                      child: Icon(
                                        Icons.star,
                                        size: 12,
                                        color: context.theme.darkGrey,
                                      ),
                                    ),
                                    SizedBox(width: SmartsellSpacingConstants.spacing8),
                                    Expanded(
                                      child: HtmlText(
                                        highlightPoints[index],
                                        style: context.theme.textTheme.heading4Dark,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        if (widget.data.highlightsDisclaimer != "")
                          SizedBox(height: SmartsellSpacingConstants.spacing8),
                        HtmlText(
                          widget.data.highlightsDisclaimer,
                          style: context.theme.textTheme.paragraph1Dark.copyWith(
                            color: context.theme.grey,
                          ),
                          // ignore: deprecated_member_use
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: context.getBreakPoint == BreakPoint.mobile
                      ? SmartsellSpacingConstants.spacing12
                      : SmartsellSpacingConstants.spacing16,
                  right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                      ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                      : context.getBreakPoint == BreakPoint.mobile
                      ? SmartsellSpacingConstants.spacing12
                      : SmartsellSpacingConstants.spacing16,
                ),
                child: Column(
                  children: [
                    SizedBox(height: SmartsellSpacingConstants.spacing8),
                    if (context.getBreakPoint == BreakPoint.mobile &&
                        widget.data.highlightMessageShareEnabledFlag)
                      _isCommwizShareEnabled
                          ? SharpsellButton(
                            label: SharpsellStringConstants.privateShareText,
                            hierarchy: ButtonHierarchy.filled,
                            leftIcon: Icon(Icons.share_outlined),
                            onPressed: () => _onShareClick(),
                          )
                          : ShareButtons(
                              onTapShare: (isWhatsappShare) =>
                                  _onShareClick(isWhatsapp: isWhatsappShare),
                              shouldExpandInWidth: true,
                            ),
                    if (context.getBreakPoint == BreakPoint.mobile &&
                        widget.data.highlightMessageShareEnabledFlag)
                      SizedBox(height: SmartsellSpacingConstants.spacing8),
                    if ((widget.data.highlightsCollateralSectionHeader.trim().isNotEmpty ||
                            widget.data.deeplinkSectionHeader.isNotEmpty) &&
                        (widget.data.highlightMessageShareEnabledFlag ||
                            widget.data.highlightsHeading.trim().isNotEmpty ||
                            widget.data.highlightsBanner.isNotEmpty ||
                            widget.data.highlightsBanner.isNotEmpty ||
                            widget.data.highlightsPoints.isNotEmpty))
                      Divider(height: 1, color: context.theme.grey2),
                    SizedBox(height: SmartsellSpacingConstants.spacing8),
                    if (widget.data.highlightsCollateralSectionHeader.trim().isNotEmpty)
                      MfCollateralCard(
                        collateralHeading: widget.data.highlightsCollateralSectionHeader,
                        collateralButtons: checkToCreateCollateralCard(),
                      ),
                    SizedBox(height: SmartsellSpacingConstants.spacing8),
                    if (widget.data.deeplinkSectionHeader.isNotEmpty)
                      MfCollateralCard(
                        collateralHeading: widget.data.deeplinkSectionHeader,
                        collateralButtons: checkToCreateDeeplinkCard(),
                        cardBackgroundColor: context.theme.lightGrey,
                      ),
                    SizedBox(height: SmartsellSpacingConstants.spacing16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  IconData getCorrectPrefix(String collateralType) {
    if (collateralType.toLowerCase() == "image") {
      return Icons.image_outlined;
    } else if (collateralType.toLowerCase() == "video") {
      return Icons.play_circle_outline_outlined;
    } else {
      return Icons.picture_as_pdf_outlined;
    }
  }

  List<Widget> checkToCreateCollateralCard() {
    List<Widget> collateralButtons = [];
    if (widget.data.highlightsCollateral1Label.trim().isNotEmpty &&
        widget.data.highlightsCollateral1File.trim().isNotEmpty &&
        widget.data.highlights1CollateralType.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsCollateral1Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(getCorrectPrefix(widget.data.highlights1CollateralType)),
          onPressed: () {
            actionOnButtonClick(
              widget.data.highlights1CollateralType,
              widget.data.highlightsCollateral1File,
              widget.data.highlightsCollateral1Label,
              widget.data.highlightCollateral1ShareEnabledFlag,
              widget.data.highlightCollateral1ShareText,
            );
          },
        ),
      );
    }
    if (widget.data.highlightsCollateral2Label.trim().isNotEmpty &&
        widget.data.highlightsCollateral2File.trim().isNotEmpty &&
        widget.data.highlights2CollateralType.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsCollateral2Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(getCorrectPrefix(widget.data.highlights2CollateralType)),
          onPressed: () {
            actionOnButtonClick(
              widget.data.highlights2CollateralType,
              widget.data.highlightsCollateral2File,
              widget.data.highlightsCollateral2Label,
              widget.data.highlightCollateral2ShareEnabledFlag,
              widget.data.highlightCollateral2ShareText,
            );
          },
        ),
      );
    }
    if (widget.data.highlightsCollateral3Label.trim().isNotEmpty &&
        widget.data.highlightsCollateral3File.trim().isNotEmpty &&
        widget.data.highlights3CollateralType.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsCollateral3Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(getCorrectPrefix(widget.data.highlights3CollateralType)),
          onPressed: () {
            actionOnButtonClick(
              widget.data.highlights3CollateralType,
              widget.data.highlightsCollateral3File,
              widget.data.highlightsCollateral3Label,
              widget.data.highlightCollateral3ShareEnabledFlag,
              widget.data.highlightCollateral3ShareText,
            );
          },
        ),
      );
    }
    return collateralButtons;
  }

  List<Widget> checkToCreateDeeplinkCard() {
    List<Widget> collateralButtons = [];
    if (widget.data.highlightsDeeplink1Label.trim().isNotEmpty &&
        widget.data.highlightsDeeplink1.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsDeeplink1Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(Icons.link_outlined),
          onPressed: () {
            MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
              category: widget.viewModel.fund?.fundCategory ?? "",
              subCategory: widget.viewModel.fund?.subCategory ?? "",
              productName: widget.viewModel.fund?.fundName ?? "",
              pageType: SbPageType.highlight_with_collateral,
              pageName: widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
              actionType: jsonEncode({
                "action": "deeplink_click",
                "collateral_name": widget.data.highlightsDeeplink1Label,
                "content_type": "",
              }),
              compareParameters: "",
              compareFunds: "",
              compareDuration: "",
              createParameter: "",
              createDuration: "",
            );
            DeepLinking().deepLinkRedirection(widget.data.highlightsDeeplink1, context);
          },
        ),
      );
    }
    if (widget.data.highlightsDeeplink2Label.trim().isNotEmpty &&
        widget.data.highlightsDeeplink2.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsDeeplink2Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(Icons.link_outlined),
          onPressed: () {
            MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
              category: widget.viewModel.fund?.fundCategory ?? "",
              subCategory: widget.viewModel.fund?.subCategory ?? "",
              productName: widget.viewModel.fund?.fundName ?? "",
              pageType: SbPageType.highlight_with_collateral,
              pageName: widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
              actionType: jsonEncode({
                "action": "deeplink_click",
                "collateral_name": widget.data.highlightsDeeplink2Label,
                "content_type": "",
              }),
              compareParameters: "",
              compareFunds: "",
              compareDuration: "",
              createParameter: "",
              createDuration: "",
            );
            DeepLinking().deepLinkRedirection(widget.data.highlightsDeeplink2, context);
          },
        ),
      );
    }
    if (widget.data.highlightsDeeplink3Label.trim().isNotEmpty &&
        widget.data.highlightsDeeplink3.trim().isNotEmpty) {
      collateralButtons.add(
        SharpsellButton(
          label: widget.data.highlightsDeeplink3Label,
          hierarchy: ButtonHierarchy.grey,
          leftIcon: Icon(Icons.link_outlined),
          onPressed: () {
            MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
              category: widget.viewModel.fund?.fundCategory ?? "",
              subCategory: widget.viewModel.fund?.subCategory ?? "",
              productName: widget.viewModel.fund?.fundName ?? "",
              pageType: SbPageType.highlight_with_collateral,
              pageName: widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
              actionType: jsonEncode({
                "action": "deeplink_click",
                "collateral_name": widget.data.highlightsDeeplink3Label,
                "content_type": "",
              }),
              compareParameters: "",
              compareFunds: "",
              compareDuration: "",
              createParameter: "",
              createDuration: "",
            );
            DeepLinking().deepLinkRedirection(widget.data.highlightsDeeplink3, context);
          },
        ),
      );
    }
    return collateralButtons;
  }

  void actionOnButtonClick(
    String collateralType,
    String file,
    String heading,
    bool shareEnabledFlag,
    String shareText,
  ) async {
    final bool isVideo = collateralType.toLowerCase() == "video";
    final bool isImage = collateralType.toLowerCase() == "image";
    final bool isPdf = collateralType.toLowerCase() == "pdf";
    MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
      category: widget.viewModel.fund?.fundCategory ?? "",
      subCategory: widget.viewModel.fund?.subCategory ?? "",
      productName: widget.viewModel.fund?.fundName ?? "",
      pageType: SbPageType.highlight_with_collateral,
      pageName: widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
      actionType: jsonEncode({
        "action": "collateral_view",
        "collateral_name": heading,
        "content_type": collateralType,
      }),
      compareParameters: "",
      compareFunds: "",
      compareDuration: "",
      createParameter: "",
      createDuration: "",
    );
    Uint8List? pdfBytes;
    if (isPdf) {
      CircularLoader.show(context: context);
      pdfBytes = await Utility().getPdfBytes(pdfUrl: file, pdfName: heading);
      CircularLoader.hide();
    }
    if (isVideo) {
      _isVideoPopupOpen = true;
    }
    showDialog(
      context: context,
      useRootNavigator: false,
      builder: (context) => OrientationBuilder(
        builder: (context, _) {
          return FullScreenPopup(
            videoUrl: isVideo ? file : null,
            heading: heading,
            isVideoPopup: isVideo,
            isPdfPopup: isPdf,
            pdfName: isPdf ? heading : null,
            pdfBytes: isPdf ? pdfBytes : null,
            isPosterPopup: isImage,
            posterFile: isImage ? file : null,
            isUrl: true,
            shouldAllowVideoRotation: isVideo,
            isShareable: shareEnabledFlag,
            accentButton: shareEnabledFlag
                ? SharpsellButtonSettings(
                    text: _isCommwizShareEnabled
                        ? SharpsellStringConstants.privateShareText
                        : context.isDesktopBrowser
                        ? isVideo || Sharpsell().getTrackContentEnabled()
                              ? SharpsellStringConstants.copyUrlButtonText
                              : SharpsellStringConstants.downloadButtonText
                        : SharpsellStringConstants.getShareButtonText(),
                    prefix: _isCommwizShareEnabled
                        ? Icons.share_outlined
                        : context.isDesktopBrowser
                        ? isVideo || Sharpsell().getTrackContentEnabled()
                              ? Icons.copy_outlined
                              : Icons.download_outlined
                        : Icons.share_outlined,
                    onTap: () {
                      shareCollateral(
                        context,
                        isPdf,
                        isImage,
                        isVideo,
                        file,
                        false,
                        heading,
                        shareText,
                      );
                    },
                  )
                : null,
            // CommWiz uses a single share entry point; hide WhatsApp.
            primaryButton: shareEnabledFlag && !_isCommwizShareEnabled && !context.isDesktopBrowser
                ? SharpsellButtonSettings(
                    text: SharpsellStringConstants.whatsappButtonText,
                    prefix: AppIcons.whatsApp,
                    onTap: () {
                      shareCollateral(
                        context,
                        isPdf,
                        isImage,
                        isVideo,
                        file,
                        true,
                        heading,
                        shareText,
                      );
                    },
                  )
                : null,
            onShareClick: (isWhatsappShare) {
              shareCollateral(
                context,
                isPdf,
                isImage,
                isVideo,
                file,
                isWhatsappShare,
                heading,
                shareText,
              );
            },
          );
        },
      ),
    ).whenComplete(() {
      _isVideoPopupOpen = false;
    });
  }

  Future<void> _closeVideoPopupIfOpen() async {
    if (!_isVideoPopupOpen || !mounted) return;
    _isVideoPopupOpen = false;
    Log.i('Sharpsell - Closing MF highlight video popup before CommWiz share');
    Navigator.of(context).pop();
    // Dispose the player before the share overlay is inserted.
    await Future<void>.delayed(Duration.zero);
  }

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required String shareContentName,
    required String shareContentType,
  }) {
    final int sectionIndex = widget.viewModel.selectedSection.value ?? 0;
    return <String, dynamic>{
      Analytics.propertyCategorySelect: widget.viewModel.fund?.fundCategory ?? '',
      Analytics.propertySubCategorySelect: widget.viewModel.fund?.subCategory ?? '',
      Analytics.propertyProductName: widget.viewModel.fund?.fundName ?? '',
      Analytics.propertyPageType: SbPageType.highlight_with_collateral.index,
      Analytics.propertyPageName: widget.viewModel.sections.length > sectionIndex
          ? widget.viewModel.sections[sectionIndex].name
          : '',
      Analytics.propertyShareContentName: shareContentName,
      Analytics.propertyShareContentType: shareContentType,
    };
  }

  Map<String, dynamic> _getPluginAnalyticsPropertiesForCommwiz({
    required String shareContentName,
    required String shareContentType,
  }) {
    final pluginProperties = _getPluginAnalyticsProperties(
      shareContentName: shareContentName,
      shareContentType: shareContentType,
    );
    pluginProperties.addAll({Analytics.propertyShareType: Analytics.analyticsShareViaCommwiz});
    return pluginProperties;
  }

  Future<void> shareCollateral(
    BuildContext context,
    bool isPdf,
    bool isImage,
    bool isVideo,
    String file,
    bool isWhatsappShare,
    String heading,
    String shareText,
  ) async {
    if (_isCommwizShareEnabled) {
      if (isVideo) {
        await _closeVideoPopupIfOpen();
        if (!mounted) return;
      }
      await CommwizShare.show(
        this.context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.mf_sales_bundle.name),
          contentType: isVideo
              ? CommwizShareContentType.video
              : isPdf
              ? CommwizShareContentType.document
              : CommwizShareContentType.image,
          contentTypeUrl: file,
          // 24h window sends copy, a blank line, then URL — not video media.
          shareText: isVideo
              ? StringHelper.appendShareUrl(
                  StringHelper.getFormattedTextForSharing(shareText),
                  file,
                )
              : shareText,
          shareVideoAsLink: isVideo,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: _getPluginAnalyticsPropertiesForCommwiz(
          shareContentName: heading,
          shareContentType: isVideo
              ? 'video'
              : isPdf
              ? 'pdf'
              : 'image',
        ),
      );
      return;
    }

    Utility().shareOrDownload(
      context: context,
      isPdfContent: isPdf,
      urlOrClipboardContent: file,
      isClipboardContent: isVideo,
      isContainsFile: !isVideo,
      isWhatsAppShare: isWhatsappShare,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of({
        "category": widget.viewModel.fund?.fundCategory ?? "",
        "subCategory": widget.viewModel.fund?.subCategory ?? "",
        "productName": widget.viewModel.fund?.fundName ?? "",
        "pageName": widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
        "pageType": SbPageType.highlight_with_collateral,
        "shareType": isWhatsappShare ? SbShareType.unsaved_contact : SbShareType.via_apps,
        "shareContentName": heading,
        "shareContentType": isVideo
            ? "video"
            : isPdf
            ? "pdf"
            : "image",
      }),
      fileName: isPdf ? '$heading.pdf' : '$heading.jpg',
      isBase64File: context.isPWA,
      isPosterUrl: isImage,
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isProspectDataEnabled: SharpsellPreference()
          .getProspectCollectionConfig()
          .collectProspectDataMfSalesBundle,
      shareText: shareText,
      subject: UniversalPlatform.isIOS ? shareText : '',
    );
  }

  Future<void> _onShareClick({bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      final Uint8List? previewBytes = await _screenshotController.capture(pixelRatio: 2);
      if (!mounted) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.mf_sales_bundle.name),
          contentType: CommwizShareContentType.image,
          previewBytes: previewBytes,
          shareText: widget.data.highlightMessageShareText ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: _getPluginAnalyticsPropertiesForCommwiz(
          shareContentName: widget.data.highlightsHeading,
          shareContentType: 'image',
        ),
      );
      return;
    }

    Utility().shareOrDownload(
      isScreenshotDownload: true,
      screenshotController: _screenshotController,
      context: context,
      isWhatsAppShare: isWhatsapp,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of({
        "category": widget.viewModel.fund?.fundCategory ?? "",
        "subCategory": widget.viewModel.fund?.subCategory ?? "",
        "productName": widget.viewModel.fund?.fundName ?? "",
        "pageName": widget.viewModel.sections[widget.viewModel.selectedSection.value!].name,
        "pageType": SbPageType.highlight_with_collateral,
        "shareType": isWhatsapp ? SbShareType.unsaved_contact : SbShareType.via_apps,
        "shareContentName": widget.data.highlightsHeading,
        "shareContentType": "image",
      }),
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isProspectDataEnabled: SharpsellPreference()
          .getProspectCollectionConfig()
          .collectProspectDataMfSalesBundle,
      shareText: widget.data.highlightMessageShareText,
      fileName: '${widget.data.highlightsHeading}.jpg',
      // analyticsEventData: eventProperty,
    );
  }
}
