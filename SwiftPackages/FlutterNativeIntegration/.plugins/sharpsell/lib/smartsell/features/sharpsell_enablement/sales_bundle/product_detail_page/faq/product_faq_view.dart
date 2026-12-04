import 'dart:collection';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mime/mime.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/center_in_large_screens.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_tasks/search_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/faq/faq_expansion_tile.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/faq/product_faq_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

class ProductFaqView extends StatefulWidget {
  const ProductFaqView({Key? key}) : super(key: key);

  @override
  State<ProductFaqView> createState() => _ProductFaqViewState();
}

class _ProductFaqViewState extends State<ProductFaqView> {
  late ProductFaqViewModel viewModel;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    viewModel = context.read<ProductFaqViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ProdFaqState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        if (state == ProdFaqState.empty) {
          return const SizedBox();
        } else {
          return _faqView();
        }
      },
    );
  }

  Widget _faqView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: context.getBreakPoint == BreakPoint.mobile
              ? SmartsellSpacingConstants.spacing16
              : 0,
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing16,
                right: context.getBreakPoint == BreakPoint.mobile
                    ? SmartsellSpacingConstants.spacing16
                    : constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                    ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                    : 0,
              ),
              child: AppSearchBar(
                  onTextChanged: viewModel.search,
                  controller: searchController,
                  hintText: 'Search for a query here',
                ),
            );
          },
        ),
        ValueListenableBuilder<ProdFaqState>(
          valueListenable: viewModel.state,
          builder: (_, state, __) {
            if (state == ProdFaqState.emptyOnSearch) {
              return Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: Container(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        alignment: Alignment.center,
                        child: const EmptyStateWidget(
                          errorImage: 'assets/images/no_content.svg',
                          errorHeading: 'No Results found!',
                          errorSubHeading:
                              'We’re sorry, we didn’t find any results for your search. Try a different keyword',
                        ),
                      ),
                    );
                  },
                ),
              );
            } else if (state == ProdFaqState.showList) {
              return _faqList();
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }

  Widget _faqList() {
    return Expanded(
      child: ValueListenableBuilder<List<ProductFAQ>>(
        valueListenable: viewModel.faqsToDisplay,
        builder: (_, faqs, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (viewModel.query.isNotEmpty)
                Padding(
                  padding: context.getBreakPoint == BreakPoint.mobile
                      ? EdgeInsets.only(
                          top: SmartsellSpacingConstants.spacing16,
                          left: SmartsellSpacingConstants.spacing16,
                        )
                      : EdgeInsets.only(left: SmartsellSpacingConstants.spacing16),
                  child: Text(
                    "${faqs.length} ${faqs.length > 1 ? "results" : "result"} found",
                    style: context.theme.textTheme.paragraph1Dark,
                  ),
                ),
              SizedBox(height: SmartsellSpacingConstants.spacing8),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ListView.separated(
                      itemCount: faqs.length,
                      padding:
                          EdgeInsets.symmetric(
                            horizontal: SmartsellSpacingConstants.spacing16,
                            vertical: SmartsellSpacingConstants.spacing12,
                          ).copyWith(
                            right: context.getBreakPoint != BreakPoint.mobile
                                ? constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                                      ? constraints.maxWidth -
                                            SmartsellSpacingConstants.maxWidthConstant
                                      : 0
                                : null,
                          ),
                      separatorBuilder: (context, index) {
                        return SizedBox(height: SmartsellSpacingConstants.spacing8);
                      },
                      itemBuilder: (context, index) {
                        final ProductFAQ faq = faqs[index];
                        return _Tile(faq, index, viewModel.query, viewModel);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Tile extends StatefulWidget {
  final ProductFAQ faq;
  final String query;
  final int index;
  final ProductFaqViewModel viewModel;

  const _Tile(this.faq, this.index, this.query, this.viewModel, {Key? key}) : super(key: key);

  @override
  __TileState createState() => __TileState();
}

class __TileState extends State<_Tile> with AutomaticKeepAliveClientMixin {
  bool isExpanded = false;
  BuildContext? buildContext;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    buildContext = context;
    return _getContainer(
      child: FaqExpansionTile(
        onExpansionChanged: (bool expanding) {
          setState(() {
            isExpanded = expanding;
          });
        },
        header: _getHeader(),
        children: _getChildren(context),
      ),
    );
  }

  Widget _getContainer({required Widget child}) {
    return Container(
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
      child: child,
    );
  }

  Widget _getHeader() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SmartsellSpacingConstants.spacing16,
        vertical: SmartsellSpacingConstants.spacing12,
      ),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                children: SearchHelper.highlightOccurrences(
                  context,
                  widget.faq.question,
                  widget.query,
                ),
                style: isExpanded
                    ? context.theme.textTheme.heading3Dark
                    : context.theme.textTheme.heading4Dark,
              ),
            ),
          ),
          SizedBox(width: SmartsellSpacingConstants.spacing12),
          Icon(
            isExpanded ? Icons.keyboard_arrow_up_outlined : Icons.keyboard_arrow_down_outlined,
            size: 24,
            color: context.theme.darkGrey,
          ),
        ],
      ),
    );
  }

  List<Widget> _getChildren(BuildContext context, {bool showShare = true}) {
    return [
      Divider(height: 1, thickness: 1, color: context.theme.lightGrey),
      SizedBox(height: SmartsellSpacingConstants.spacing16),
      if (widget.faq.vUrl.isEmpty) _getAnswer(widget.faq.answer),
      if (widget.faq.answer != null && widget.faq.vUrl.isNotEmpty)
        SizedBox(height: SmartsellSpacingConstants.spacing16),
      _getVideo(context, widget.faq),
      SizedBox(height: SmartsellSpacingConstants.spacing16),
      if (showShare && widget.faq.isSharable)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing16),
          child: Divider(height: 1, thickness: 1, color: context.theme.lightGrey),
        ),
      if (showShare && widget.faq.isSharable)
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: SmartsellSpacingConstants.spacing8,
            horizontal: SmartsellSpacingConstants.spacing16,
          ),
          child: SizedBox(
            width: _isCommwizShareEnabled && context.getBreakPoint == BreakPoint.mobile
                ? double.infinity
                : null,
            child: _isCommwizShareEnabled
                ? SharpsellButton(
                    hierarchy: ButtonHierarchy.filled,
                    leftIcon: const Icon(Icons.share_outlined),
                    label: SharpsellStringConstants.privateShareText,
                    onPressed: () => _shareFaq(context: context),
                  )
                : ShareButtons(
                    isHorizontalStack: context.getBreakPoint != BreakPoint.mobile,
                    showCopyUrlButton: context.isDesktopBrowser && widget.faq.vUrl.isNotEmpty,
                    showOnlyCopyButton:
                        context.isDesktopBrowser && Sharpsell().getTrackContentEnabled(),
                    onTapShare: (isWhatsappShare) {
                      if (context.isDesktopBrowser &&
                          !isWhatsappShare &&
                          !SharpsellPreference().isPrivateShareEnabled()) {
                        Utility().shareOrDownload(
                          context: context,
                          urlOrClipboardContent: widget.faq.vUrl,
                          isContainsFile: false,
                          isClipboardContent: true,
                          isWhatsAppShare: isWhatsappShare,
                          eventName: Analytics.eventBundleShare,
                          featureHeading: WidgetName.product_bundle.name,
                        );
                      } else {
                        _shareFaq(isWhatsapp: isWhatsappShare, context: context);
                      }
                    },
                  ),
          ),
        ),
    ];
  }

  Widget _getAnswer(String? answer) {
    if (answer == null) return const SizedBox();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
      child: HtmlText(
        answer,
        style: context.theme.textTheme.paragraph1Dark.copyWith(color: context.theme.black),
      ),
    );
  }

  Widget _getVideo(BuildContext context, ProductFAQ faq) {
    if (faq.vUrl.isEmpty) return const SizedBox();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 362),
            child: GestureDetector(
              onTap: () {
                if (context.getBreakPoint == BreakPoint.mobile) {
                  showDialog(
                    context: context,
                    useRootNavigator: false,
                    builder: (_) => OrientationBuilder(
                      builder: (context, _) {
                        return FullScreenPopup(
                          heading: faq.vName,
                          isVideoPopup: true,
                          videoUrl: faq.vUrl,
                          shouldAllowVideoRotation: true,
                        );
                      },
                    ),
                  );
                } else {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    useRootNavigator: false,
                    builder: (_) => FullScreenPopup(
                      videoUrl: faq.vUrl,
                      heading: faq.vName,
                      isVideoPopup: true,
                      onVideoEnd: () {},
                      // isScreenshotEnabled: mcVideoData?.isScreenshotEnabled ?? false,
                      accentButton: widget.faq.isSharable
                          ? SharpsellButtonSettings(
                              text: _isCommwizShareEnabled ||
                                      SharpsellPreference().isPrivateShareEnabled()
                                  ? SharpsellStringConstants.privateShareText
                                  : context.isDesktopBrowser
                                  ? SharpsellStringConstants.copyUrlButtonText
                                  : SharpsellStringConstants.getShareButtonText(),
                              prefix:
                                  _isCommwizShareEnabled ||
                                      SharpsellPreference().isPrivateShareEnabled() ||
                                      context.isMobileOrTabletBrowser
                                  ? Icons.share_outlined
                                  : Icons.content_copy_outlined,
                              onTap: () {
                                if (_isCommwizShareEnabled ||
                                    context.preferences.isPrivateShareEnabled()) {
                                  _shareFaq(context: context);
                                } else {
                                  Utility().shareOrDownload(
                                    context: context,
                                    urlOrClipboardContent: widget.faq.vUrl,
                                    isContainsFile: false,
                                    isClipboardContent: true,
                                    isWhatsAppShare: false,
                                    analyticsEventData: HashMap(),
                                    eventName: Analytics.eventBundleShare,
                                    featureHeading: WidgetName.product_bundle.name,
                                  );
                                }
                              },
                            )
                          : null,
                    ),
                  );
                }
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                    child: AspectRatio(
                      aspectRatio: 333 / 187,
                      child: CachedImage(
                        imageUrl: faq.vThumbnailUrl,
                        fit: BoxFit.cover,
                        cacheManager: FileStore.cache,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(color: context.theme.white, shape: BoxShape.circle),
                    child: Padding(
                      padding: EdgeInsets.all(SmartsellSpacingConstants().m),
                      child: Icon(Icons.preview_outlined, color: context.theme.brandSecondaryLight),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing16),
          HtmlText(faq.vName, style: context.theme.textTheme.paragraph2Dark),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          HtmlText(
            faq.answer ?? "",
            style: context.theme.textTheme.paragraph1Dark.copyWith(color: context.theme.black),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyPageName: widget.viewModel.pageName,
      Analytics.propertyPageType: Analytics.analyticFAQs,
      Analytics.propertyContentType: Analytics.analyticFAQs,
      Analytics.propertyQuestionId: widget.faq.id,
      Analytics.propertyProductName: widget.viewModel.productName,
      Analytics.propertyPageIsDefault: widget.viewModel.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: widget.viewModel.productCategory,
    };
  }

  /// Same as native FAQ share: copy plus YouTube / AWS URL when present.
  String _commwizFaqShareText() {
    return StringHelper.appendShareUrl(
      StringHelper.getFormattedTextForSharing(widget.faq.shareTxt ?? ''),
      widget.faq.vUrl,
    );
  }

  Future<void> _shareFaq({required BuildContext context, bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      // Native FAQ share always sends a widget screenshot. Video FAQs
      // still include the YouTube / AWS URL in share text; do not send
      // the video file itself or the 24h path drops the screenshot.
      final Widget child = MediaQuery(
        data: MediaQuery.of(context),
        child: CenterInLargeScreen(
          child: _getContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [_getHeader(), ..._getChildren(context, showShare: false)],
            ),
          ),
        ),
      );
      Uint8List? previewBytes;
      if (UniversalPlatform.isWeb) {
        previewBytes = await ScreenshotCapture.captureWidgetInWeb(child: child, pixelRatio: 4);
      } else {
        final String folder = await FileStore.getGeneratedPdfPath(fileName: '');
        final String fileName = '${widget.viewModel.productName}-${widget.viewModel.pageName}.png';
        final String? path = await ScreenshotCapture.captureWidget(
          dirPath: folder,
          fileName: RemoveSlashInFileNameCommand().run(fileName: fileName),
          child: child,
        );
        if (path != null) {
          previewBytes = await XFile(path).readAsBytes();
        }
      }
      if (!mounted) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.product_bundle.name),
          contentType: CommwizShareContentType.image,
          previewBytes: previewBytes,
          shareText: _commwizFaqShareText(),
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(),
      );
      return;
    }

    //TODO PWA-experiment

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String fileName = "${widget.viewModel.productName}-${widget.viewModel.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      XFile? file;
      Widget? child;

      child = MediaQuery(
        data: MediaQuery.of(context),
        child: CenterInLargeScreen(
          child: _getContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _getHeader(),
                ..._getChildren(context, showShare: false),
              ],
            ),
          ),
        ),
      );
      if (UniversalPlatform.isWeb) {
        Uint8List? data = await ScreenshotCapture.captureWidgetInWeb(child: child, pixelRatio: 4);
        file = XFile.fromData(
          data!,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      } else {
        final String folder = await FileStore.getGeneratedPdfPath(
          fileName: '',
        );
        String? path = await ScreenshotCapture.captureWidget(
          dirPath: folder,
          fileName: fileName ?? '',
          child: child,
        );
        file = XFile(
          path!,
          name: fileName,
          mimeType: lookupMimeType(fileName),
        );
      }
      final shareTextMessage = (widget.faq.shareTxt ?? '').isNotEmpty
          ? widget.faq.shareTxt.isNotEmpty
                ? '${StringHelper.getFormattedTextForSharing(widget.faq.shareTxt)} \n\n ${widget.faq.vUrl}'
                : StringHelper.getFormattedTextForSharing(widget.faq.shareTxt)
          : '';
      if (!context.mounted) return;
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
          productName: widget.viewModel.productName,
          pageName: widget.viewModel.pageName,
          pageType: Analytics.analyticFAQs.toString(),
          pageIsDefault: widget.viewModel.analyticsIsDefaultPage.toString(),
          // Passing null for boolean
          contentLanguage: "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: shareTextMessage,
      );
    } else {
      final Widget child = MediaQuery(
        data: MediaQuery.of(context),
        child: CenterInLargeScreen(
          child: _getContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [_getHeader(), ..._getChildren(context, showShare: false)],
            ),
          ),
        ),
      );
      // marked for analytics
      widget.viewModel.sendSalesBundleShareProductPageEvent(
        pageType: Analytics.analyticFAQs,
        shareQuestionId: widget.faq.id,
        shareSource: isWhatsapp
            ? Analytics.analyticsWhatsappUnsavedContactID
            : Analytics.eventBundleIntentShareViaApps,
      );
      String fileName = "${widget.viewModel.productName}-${widget.viewModel.pageName}.png";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      if (!isWhatsapp && !context.isDesktopBrowser) {
        widget.viewModel.sendSalesBundleShareViaAppsEvent(
          pageType: Analytics.analyticFAQs,
          shareQuestionId: widget.faq.id,
        );
      }

      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties());

      Utility().shareOrDownload(
        context: context,
        isFaqWidget: true,
        child: child,
        isScreenshotDownload: true,
        isWhatsAppShare: isWhatsapp,
        fileName: fileName,
        isBase64File: context.isPWA,
        analyticsEventData: eventData,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        featureHeading: WidgetName.product_bundle.name,
        isProspectDataEnabled: SharpsellPreference()
            .getProspectCollectionConfig()
            .collectProspectDataSalesBundle,
        shareText: widget.faq.shareTxt,
        secondaryShareText: widget.faq.vUrl,
        subject: UniversalPlatform.isIOS ? widget.faq.shareTxt : '',
      );
    }
  }

  @override
  bool get wantKeepAlive => true;
}
