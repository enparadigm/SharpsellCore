import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/collateral_card.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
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
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';

class VideoView extends StatefulWidget {
  final CollateralVideo data;
  final bool isForDialog;
  final ProductSalesPitchViewModel salesPitchViewModel;
  final Widget? button;
  final Widget? buttonTwo;
  final String? relatedCollateralText;

  const VideoView(
    this.data, {
    Key? key,
    required this.salesPitchViewModel,
    this.isForDialog = false,
    this.button,
    this.buttonTwo,
    this.relatedCollateralText,
  }) : super(key: key);

  @override
  State<VideoView> createState() => _VideoViewState();
}

class _VideoViewState extends State<VideoView> {
  String baseUrlHost = "";

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    widget.salesPitchViewModel
        .sendSalesBundleViewProductPageEvent(contentType: Analytics.analyticVideoContentID);
  }

  @override
  Widget build(BuildContext context) {
    baseUrlHost = Sharpsell().getBaseHostUrl();
    if (!widget.isForDialog) {
      context.read<ProductDetailViewModel>().shareClick = (isWhatsappShare) {
        _shareVideo(context, widget.salesPitchViewModel, isWhatsAppShare: isWhatsappShare);
      };
    }
    return widget.isForDialog
        ? context.getBreakPoint == BreakPoint.mobile
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            useRootNavigator: false,
                            builder: (_) => OrientationBuilder(
                              builder: (context, _) {
                                return FullScreenPopup(
                                  heading: widget.data.name,
                                  isVideoPopup: true,
                                  videoUrl: widget.data.url,
                                  shouldAllowVideoRotation: true,
                                  onVideoEnd: () => RouterCommands.pop(context),
                                );
                              },
                            ),
                          );
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                              child: AspectRatio(
                                aspectRatio: 333 / 187,
                                child: CachedImage(
                                  imageUrl: widget.data.videoThumbnailUrl,
                                  fit: BoxFit.cover,
                                  cacheManager: FileStore.cache,
                                ),
                              ),
                            ),
                            Container(
                              height: 52,
                              width: 52,
                              decoration: BoxDecoration(
                                color: context.theme.white,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(SmartsellSpacingConstants().m),
                                child: Icon(
                                  Icons.preview_outlined,
                                  color: context.theme.brandSecondaryLight,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: SmartsellSpacingConstants().l2),
                    HtmlText(
                      widget.data.name,
                      style: context.theme.textTheme.secondaryStyle.copyWith(
                        fontSize: 28,
                        color: context.theme.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: SmartsellSpacingConstants().s),
                    HtmlText(
                      widget.data.description,
                      style: context.theme.textTheme.paragraph1Light,
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: SmartsellSpacingConstants().m),
                    if (widget.data.isSharable)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: _isCommwizShareEnabled
                            ? SharpsellButton(
                              label: SharpsellStringConstants.privateShareText,
                              hierarchy: ButtonHierarchy.filled,
                              leftIcon: Icon(Icons.share_outlined),
                              onPressed: () => _shareVideo(
                                  context,
                                  widget.salesPitchViewModel,
                                ),
                            )
                            : ShareButtons(
                                showCopyUrlButton: context.isDesktopBrowser,
                                showOnlyCopyButton: context.isDesktopBrowser,
                                onTapShare: (isWhatsappShare) {
                                  if (!context.isDesktopBrowser &&
                                      !isWhatsappShare &&
                                      !SharpsellPreference().isPrivateShareEnabled()) {
                                    widget.salesPitchViewModel.sendSalesBundleShareViaAppsEvents(
                                      contentType: Analytics.analyticVideoContentID,
                                    );
                                  }
                                  _shareVideo(context, widget.salesPitchViewModel,
                                      isWhatsAppShare: isWhatsappShare);
                                },
                              ),
                      ),
                  ],
                ),
              )
            : FullScreenPopup(
                heading: widget.data.name,
                isVideoPopup: true,
                videoUrl: widget.data.url,
                videoDescription: widget.data.description,
                onVideoEnd: () => RouterCommands.pop(context),
                accentButton: widget.data.isSharable
                    ? SharpsellButtonSettings(
                        text:
                            _isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                                ? SharpsellStringConstants.privateShareText
                                : (context.isDesktopBrowser
                                    ? SharpsellStringConstants.copyUrlButtonText
                                    : SharpsellStringConstants.getShareButtonText()),
                        prefix:
                            _isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                                ? Icons.share_outlined
                                : (context.isDesktopBrowser
                                    ? Icons.content_copy_outlined
                                    : Icons.share_outlined),
                        onTap: () {
                          if (!_isCommwizShareEnabled && !context.isDesktopBrowser) {
                            widget.salesPitchViewModel.sendSalesBundleShareViaAppsEvents(
                              contentType: Analytics.analyticVideoContentID,
                            );
                          }
                          _shareVideo(context, widget.salesPitchViewModel);
                        },
                      )
                    : null,
                // CommWiz uses a single share entry point; hide WhatsApp.
                primaryButton: widget.data.isSharable &&
                        !_isCommwizShareEnabled &&
                        !context.isBrowser &&
                        !SharpsellPreference().isPrivateShareEnabled()
                    ? SharpsellButtonSettings(
                        text: SharpsellStringConstants.whatsappButtonText,
                        prefix: AppIcons.whatsApp,
                        onTap: () {
                          _shareVideo(context, widget.salesPitchViewModel, isWhatsAppShare: true);
                        },
                      )
                    : null,
              )
        : Stack(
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
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.getBreakPoint == BreakPoint.mobile
                                  ? SmartsellSpacingConstants.spacing16
                                  : 0,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                // final bool isS3Video = !widget.data.url.endsWith(".mp4") && !widget.data.url.endsWith(".m3u8");
                                // Show error when in following scenario
                                // 1. If the given Youtube URL is not a valid URL
                                // 2. If the given CDN URL does not contain the host URL

                                if ((!widget.data.url.contains("youtube") &&
                                        !widget.data.url.contains(baseUrlHost)) ||
                                    (widget.data.url.contains(baseUrlHost) &&
                                        ((!widget.data.url.endsWith(".mp4")) &&
                                            !widget.data.url.endsWith(".m3u8")))) {
                                  Toast.show(
                                    context: context,
                                    text:
                                        "The video url is not correct. Kindly contact your content admin.",
                                    duration: const Duration(seconds: 3),
                                  );
                                  return;
                                }
                                if (context.getBreakPoint == BreakPoint.mobile) {
                                  showDialog(
                                    context: context,
                                    useRootNavigator: false,
                                    builder: (_) => OrientationBuilder(
                                      builder: (context, _) {
                                        return FullScreenPopup(
                                          heading: widget.data.name,
                                          isVideoPopup: true,
                                          videoUrl: widget.data.url,
                                          shouldAllowVideoRotation: true,
                                          onVideoEnd: () => RouterCommands.pop(context),
                                        );
                                      },
                                    ),
                                  );
                                } else {
                                  showDialog(
                                    context: context,
                                    useRootNavigator: false,
                                    barrierColor: context.theme.fullBlack,
                                    builder: (BuildContext context) {
                                      return OrientationBuilder(
                                        builder: (context, _) {
                                          return FullScreenPopup(
                                            heading: widget.data.name,
                                            isVideoPopup: true,
                                            videoUrl: widget.data.url,
                                            videoDescription: widget.data.description,
                                            onVideoEnd: () => RouterCommands.pop(context),
                                            accentButton: widget.data.isSharable
                                                ? SharpsellButtonSettings(
                                                    text: _isCommwizShareEnabled ||
                                                            SharpsellPreference()
                                                                .isPrivateShareEnabled()
                                                        ? SharpsellStringConstants.privateShareText
                                                        : (context.isDesktopBrowser
                                                            ? SharpsellStringConstants
                                                                .copyUrlButtonText
                                                            : SharpsellStringConstants
                                                                .getShareButtonText()),
                                                    prefix: _isCommwizShareEnabled ||
                                                            SharpsellPreference()
                                                                .isPrivateShareEnabled()
                                                        ? Icons.share_outlined
                                                        : (context.isDesktopBrowser
                                                            ? Icons.content_copy_outlined
                                                            : Icons.share_outlined),
                                                    onTap: () {
                                                      if (!_isCommwizShareEnabled &&
                                                          !context.isDesktopBrowser &&
                                                          !SharpsellPreference()
                                                              .isPrivateShareEnabled()) {
                                                        widget.salesPitchViewModel
                                                            .sendSalesBundleShareViaAppsEvents(
                                                          contentType:
                                                              Analytics.analyticVideoContentID,
                                                        );
                                                      }
                                                      _shareVideo(
                                                          context, widget.salesPitchViewModel);
                                                    },
                                                  )
                                                : null,
                                            // CommWiz uses a single share entry point; hide WhatsApp.
                                            primaryButton: widget.data.isSharable &&
                                                    !_isCommwizShareEnabled &&
                                                    !context.isBrowser &&
                                                    !SharpsellPreference().isPrivateShareEnabled()
                                                ? SharpsellButtonSettings(
                                                    text:
                                                        SharpsellStringConstants.whatsappButtonText,
                                                    prefix: AppIcons.whatsApp,
                                                    onTap: () {
                                                      _shareVideo(
                                                          context, widget.salesPitchViewModel,
                                                          isWhatsAppShare: true);
                                                    },
                                                  )
                                                : null,
                                          );
                                        },
                                      );
                                    },
                                  );
                                }
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                                    child: AspectRatio(
                                      aspectRatio: 16 / 9,
                                      child: CachedImage(
                                        imageUrl: widget.data.videoThumbnailUrl,
                                        fit: BoxFit.cover,
                                        cacheManager: FileStore.cache,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 52,
                                    width: 52,
                                    decoration: BoxDecoration(
                                      color: context.theme.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(SmartsellSpacingConstants().m),
                                      child: Icon(
                                        Icons.preview_outlined,
                                        color: context.theme.brandSecondaryLight,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing16),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.getBreakPoint == BreakPoint.mobile
                                  ? SmartsellSpacingConstants.spacing16
                                  : 0,
                            ),
                            child: HtmlText(
                              widget.data.name,
                              style: context.theme.textTheme.heading2Dark,
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing4),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.getBreakPoint == BreakPoint.mobile
                                  ? SmartsellSpacingConstants.spacing16
                                  : 0,
                            ),
                            child: HtmlText(
                              widget.data.description,
                              style: context.theme.textTheme.paragraph3Dark,
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing16),
                          if (widget.button != null)
                            CollateralCard(
                              firstButton: widget.button,
                              secondButton: widget.buttonTwo,
                              context: context,
                              relatedCollateral: widget.relatedCollateralText,
                            ),
                          if (widget.button != null)
                            SizedBox(height: SmartsellSpacingConstants.spacing8),
                        ],
                      ),
                    ],
                  );
                },
              ),
              if (widget.data.isSharable && context.getBreakPoint == BreakPoint.mobile)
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
                              _shareVideo(context, widget.salesPitchViewModel);
                            },
                          )
                        : ExpandableShareFab(
                            onExpand: () => widget.salesPitchViewModel.sendSalesBundleShareFabEvent(
                              contentType: Analytics.analyticVideoContentID,
                            ),
                            children: [
                              ...expandableFab(context),
                            ],
                          ),
                  ),
                )
              else
                const SizedBox(),
            ],
          );
  }

  List<ExpandableShareFabChildInfo> expandableFab(BuildContext context) {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () async {
          _shareVideo(context, widget.salesPitchViewModel, isWhatsAppShare: true);
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
      ExpandableShareFabChildInfo(
        onClick: () {
          _shareVideo(context, widget.salesPitchViewModel);
          widget.salesPitchViewModel
              .sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticVideoContentID);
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

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) {
    return <String, dynamic>{
      Analytics.propertyPageName: salesPitchViewModel.pageName,
      Analytics.propertyPageType: Analytics.analyticBulletListWithCollateral,
      Analytics.propertyContentType: Analytics.analyticVideoContentID,
      Analytics.propertyProductName: salesPitchViewModel.productName,
      Analytics.propertyPageIsDefault: salesPitchViewModel.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: salesPitchViewModel.productCategory,
      Analytics.propertyPluginHeader: Utility().getPluginHeader(WidgetName.product_bundle.name),
      Analytics.propertyPluginName: Utility().getPluginName(WidgetName.product_bundle.name),
    };
  }

  Future<void> _shareVideo(
    BuildContext context,
    ProductSalesPitchViewModel salesPitchViewModel, {
    bool isWhatsAppShare = false,
  }) async {
    if (_isCommwizShareEnabled) {
      if (!mounted) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.product_bundle.name,
          ),
          contentType: CommwizShareContentType.video,
          contentTypeUrl: widget.data.url,
          thumbnailUrl: widget.data.videoThumbnailUrl,
          // Same as MC videos: 24h window sends copy + URL, not video media.
          shareText: StringHelper.appendShareUrl(
            StringHelper.getFormattedTextForSharing(
              widget.data.shareVideoText ?? '',
            ),
            widget.data.url,
            separator: ' : ',
          ),
          shareVideoAsLink: true,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(
          salesPitchViewModel: salesPitchViewModel,
        ),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String? shareText = StringHelper.getFormattedTextForSharing(widget.data.shareVideoText ?? "");

      if (shareText.isNotEmpty) {
        shareText += " : ";
      }
      shareText += widget.data.url;

      if (!mounted) return;
      String fileName = widget.data.name;
      if (!fileName.endsWith(".mp4")) {
        fileName = '$fileName.mp4';
      }
      PrivateShareUtility().showShareBottomSheet(
        context: context,
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.product_bundle.name),
          pluginName: Utility().getPluginName(WidgetName.product_bundle.name),
          shareType: "private",
          contentType: Analytics.contentTypeVideo,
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
        file: null,
        fileName: fileName,
        text: shareText ?? "",
        url: widget.data.url,
      );
    } else {
      // marked for analytics
      if (!context.isMobileOrTabletBrowser) {
        salesPitchViewModel.sendSalesBundleShareContentEvent(
          contentType: Analytics.analyticVideoContentID,
          shareSource: isWhatsAppShare
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID,
        );
      }
      if (!isWhatsAppShare && !context.isDesktopBrowser) {
        salesPitchViewModel.sendSalesBundleShareViaAppsEvents(
            contentType: Analytics.analyticVideoContentID);
      }
      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties(salesPitchViewModel: salesPitchViewModel));

      Utility().shareOrDownload(
        context: context,
        isClipboardContent: true,
        isWhatsAppShare: isWhatsAppShare,
        fileName: '',
        urlOrClipboardContent: widget.data.url,
        analyticsEventData: eventData,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        featureHeading: WidgetName.product_bundle.name,
        isContainsFile: false,
        eventName: Analytics.eventBundleShare,
        isProspectDataEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle,
        shareText: widget.data.shareVideoText,
      );
    }
  }
}
