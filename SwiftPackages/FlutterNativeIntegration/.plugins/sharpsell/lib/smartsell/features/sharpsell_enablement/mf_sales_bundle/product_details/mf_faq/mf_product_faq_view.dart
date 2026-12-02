import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/components/center_in_large_screens.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_tasks/search_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_faq/mf_product_faq_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/faq/faq_expansion_tile.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

class MfProductFaqView extends StatefulWidget {
  const MfProductFaqView({Key? key}) : super(key: key);

  @override
  State<MfProductFaqView> createState() => _MfProductFaqViewState();
}

class _MfProductFaqViewState extends State<MfProductFaqView> {
  late MfProductFaqViewModel viewModel;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    viewModel = context.read<MfProductFaqViewModel>();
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
              ? SmartsellSpacingConstants.spacing12
              : 0,
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: context.getBreakPoint == BreakPoint.mobile
                  ? EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12)
                  : EdgeInsets.only(
                      left: SmartsellSpacingConstants.spacing16,
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : SmartsellSpacingConstants.spacing16,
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
                          errorImage: 'assets/images/mf_no_content.svg',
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
      child: ValueListenableBuilder<List<FAQ>>(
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
              // SizedBox(
              //   height: SmartsellSpacingConstants.spacing8,
              // ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ListView.separated(
                      itemCount: faqs.length,
                      padding:
                          EdgeInsets.symmetric(
                            horizontal: context.getBreakPoint == BreakPoint.mobile
                                ? SmartsellSpacingConstants.spacing12
                                : SmartsellSpacingConstants.spacing16,
                            vertical: SmartsellSpacingConstants.spacing8,
                          ).copyWith(
                            right: context.getBreakPoint != BreakPoint.mobile
                                ? constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                                      ? constraints.maxWidth -
                                            SmartsellSpacingConstants.maxWidthConstant
                                      : SmartsellSpacingConstants.spacing16
                                : SmartsellSpacingConstants.spacing12,
                          ),
                      separatorBuilder: (context, index) {
                        return SizedBox(height: SmartsellSpacingConstants.spacing8);
                      },
                      itemBuilder: (context, index) {
                        final FAQ faq = faqs[index];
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
  final FAQ faq;
  final String query;
  final int index;
  final MfProductFaqViewModel viewModel;

  const _Tile(this.faq, this.index, this.query, this.viewModel, {Key? key}) : super(key: key);

  @override
  __TileState createState() => __TileState();
}

class __TileState extends State<_Tile> with AutomaticKeepAliveClientMixin {
  bool isExpanded = false;

  /// True while a video [FullScreenPopup] is on the stack. Share overlays do
  /// not unmount it, so the player keeps playing unless we pop this first.
  bool _isVideoPopupOpen = false;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _getContainer(
      child: FaqExpansionTile(
        onExpansionChanged: (bool expanding) {
          if (isExpanded) {
            MFSalesBundleAnalytics(context.analytics).sendSbPageActionClick(
              category: widget.viewModel.productCategory ?? "",
              subCategory: widget.viewModel.productSubCategory ?? "",
              productName: widget.viewModel.productName ?? "",
              pageType: SbPageType.faq,
              pageName: widget.viewModel.pageName ?? "",
              actionType: jsonEncode({
                "action": "faq_open",
                "collateral_name": "",
                "content_type": "",
              }),
              compareParameters: "",
              compareFunds: "",
              compareDuration: "",
              createParameter: "",
              createDuration: "",
            );
          }
          setState(() {
            isExpanded = expanding;
          });
        },
        header: _getHeader(),
        children: _getChildren(),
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
        horizontal: SmartsellSpacingConstants.spacing12,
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

  List<Widget> _getChildren({bool showShare = true}) {
    return [
      Divider(height: 1, thickness: 1, color: context.theme.lightGrey),
      SizedBox(height: SmartsellSpacingConstants.spacing8),
      _getAnswer(widget.faq.answer),
      if (widget.faq.answerVideoUrl.isNotEmpty)
        SizedBox(height: SmartsellSpacingConstants.spacing8),
      if (widget.faq.answerVideoUrl.isNotEmpty && showShare)
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing12,
          ).copyWith(bottom: SmartsellSpacingConstants.spacing12),
          child: Row(
            children: [
              if (context.getBreakPoint == BreakPoint.mobile)
                Expanded(child: _getVideoButton(widget.faq))
              else
                _getVideoButton(widget.faq),
            ],
          ),
        ),
      if (showShare && widget.faq.faqShareFlag)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
          child: Divider(height: 1, thickness: 1, color: context.theme.darkGrey2),
        ),
      if (showShare && widget.faq.faqShareFlag)
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: SmartsellSpacingConstants.spacing8,
            horizontal: SmartsellSpacingConstants.spacing12,
          ),
          child: SizedBox(
            width: _isCommwizShareEnabled && context.getBreakPoint == BreakPoint.mobile
                ? double.infinity
                : null,
            height: context.getBreakPoint == BreakPoint.mobile && !context.isMobileOrTabletBrowser
                ? _isCommwizShareEnabled
                      ? null
                      : 88
                : null,
            child: _isCommwizShareEnabled
                ? SharpsellButton(
                    hierarchy: ButtonHierarchy.filled,
                    leftIcon: const Icon(Icons.share_outlined),
                    label: SharpsellStringConstants.privateShareText,
                    onPressed: () => _shareFaq(context: context),
                  )
                : ShareButtons(
                    showCopyUrlButton:
                        context.isDesktopBrowser && widget.faq.answerVideoUrl.isNotEmpty,
                    showOnlyCopyButton:
                        context.isDesktopBrowser && Sharpsell().getTrackContentEnabled(),
                    shouldExpandInWidth: context.getBreakPoint == BreakPoint.mobile,
                    isHorizontalStack: context.getBreakPoint != BreakPoint.mobile,
                    onTapShare: (isWhatsappShare) {
                      if (context.isDesktopBrowser && !isWhatsappShare) {
                        shareVideo(
                          context,
                          widget.faq.answerVideoUrl,
                          isWhatsappShare,
                          widget.faq.question,
                          '',
                          thumbnailUrl: widget.faq.answerVideoUrlThumbnail,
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
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
      child: HtmlText(
        answer,
        style: context.theme.textTheme.paragraph1Dark.copyWith(color: context.theme.black),
      ),
    );
  }

  Widget _getVideoButton(FAQ faq) {
    if (faq.answerVideoUrl.isEmpty) return const SizedBox();
    return SharpsellButton(
      label: 'Click here to play video',
      hierarchy: ButtonHierarchy.grey,
      leftIcon: Icon(Icons.video_library_outlined),
      onPressed: () {
        _isVideoPopupOpen = true;
        showDialog(
          context: context,
          useRootNavigator: false,
          builder: (BuildContext context) => FullScreenPopup(
            videoUrl: faq.answerVideoUrl,
            heading: faq.question,
            shouldAllowVideoRotation: true,
            isVideoPopup: true,
            onVideoEnd: () {},
            isShareable: faq.faqVideoShareFlag,
            onShareClick: (isWhatsappShare) => shareVideo(
              context,
              faq.answerVideoUrl,
              isWhatsappShare,
              faq.question,
              faq.faqVideoShareText,
              thumbnailUrl: faq.answerVideoUrlThumbnail,
            ),
            accentButton: faq.faqVideoShareFlag
                ? SharpsellButtonSettings(
                    text: _isCommwizShareEnabled
                        ? SharpsellStringConstants.privateShareText
                        : context.isDesktopBrowser
                        ? SharpsellStringConstants.copyUrlButtonText
                        : SharpsellStringConstants.getShareButtonText(),
                    prefix: _isCommwizShareEnabled
                        ? Icons.share_outlined
                        : context.isDesktopBrowser
                        ? Icons.copy_outlined
                        : Icons.share_outlined,
                    onTap: () {
                      shareVideo(
                        context,
                        faq.answerVideoUrl,
                        false,
                        faq.question,
                        faq.faqVideoShareText,
                        thumbnailUrl: faq.answerVideoUrlThumbnail,
                      );
                    },
                  )
                : null,
            // CommWiz uses a single share entry point; hide WhatsApp.
            primaryButton:
                faq.faqVideoShareFlag && !_isCommwizShareEnabled && !context.isDesktopBrowser
                ? SharpsellButtonSettings(
                    text: SharpsellStringConstants.whatsappButtonText,
                    prefix: AppIcons.whatsApp,
                    onTap: () {
                      shareVideo(
                        context,
                        faq.answerVideoUrl,
                        true,
                        faq.question,
                        faq.faqVideoShareText,
                        thumbnailUrl: faq.answerVideoUrlThumbnail,
                      );
                    },
                  )
                : null,
          ),
        ).whenComplete(() {
          _isVideoPopupOpen = false;
        });
      },
    );
  }

  Future<void> _closeVideoPopupIfOpen() async {
    if (!_isVideoPopupOpen || !mounted) return;
    _isVideoPopupOpen = false;
    Log.i('Sharpsell - Closing MF FAQ video popup before CommWiz share');
    Navigator.of(context).pop();
    // Dispose the player before the share overlay is inserted.
    await Future<void>.delayed(Duration.zero);
  }

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required String shareContentName,
    required String shareContentType,
  }) {
    return <String, dynamic>{
      Analytics.propertyCategorySelect: widget.viewModel.productCategory ?? '',
      Analytics.propertySubCategorySelect: widget.viewModel.productSubCategory ?? '',
      Analytics.propertyProductName: widget.viewModel.productName ?? '',
      Analytics.propertyPageType: SbPageType.faq.index,
      Analytics.propertyPageName: widget.viewModel.pageName ?? '',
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

  Future<void> shareVideo(
    BuildContext context,
    String file,
    bool isWhatsappShare,
    String heading,
    String shareText, {
    String? thumbnailUrl,
  }) async {
    if (_isCommwizShareEnabled) {
      await _closeVideoPopupIfOpen();
      if (!mounted) return;
      await CommwizShare.show(
        this.context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.mf_sales_bundle.name),
          contentType: CommwizShareContentType.video,
          contentTypeUrl: file,
          thumbnailUrl: thumbnailUrl ?? '',
          // 24h window sends copy, a blank line, then URL — not video media.
          shareText: StringHelper.appendShareUrl(
            StringHelper.getFormattedTextForSharing(shareText),
            file,
          ),
          shareVideoAsLink: true,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: _getPluginAnalyticsPropertiesForCommwiz(
          shareContentName: heading,
          shareContentType: 'video',
        ),
      );
      return;
    }

    Utility().shareOrDownload(
      context: context,
      urlOrClipboardContent: file,
      isContainsFile: false,
      isClipboardContent: true,
      isWhatsAppShare: isWhatsappShare,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of({
        "category": widget.viewModel.productCategory ?? "",
        "subCategory": widget.viewModel.productSubCategory ?? "",
        "productName": widget.viewModel.productCategory ?? "",
        "pageName": widget.viewModel.pageName,
        "pageType": SbPageType.faq,
        "shareType": context.isDesktopBrowser
            ? SbShareType.via_apps
            : (isWhatsappShare ? SbShareType.unsaved_contact : SbShareType.via_apps),
        "shareContentName": heading,
        "shareContentType": "video",
      }),
      isBase64File: context.isPWA,
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isProspectDataEnabled: SharpsellPreference()
          .getProspectCollectionConfig()
          .collectProspectDataMfSalesBundle,
      shareText: shareText,
      subject: UniversalPlatform.isIOS ? shareText : '',
    );
  }

  /// Same as native FAQ share: copy plus the play-video URL when present.
  String _commwizFaqShareText() {
    return StringHelper.appendShareUrl(
      StringHelper.getFormattedTextForSharing(widget.faq.faqShareText ?? ''),
      widget.faq.answerVideoUrl,
    );
  }

  Future<void> _shareFaq({bool isWhatsapp = false, required BuildContext context}) async {
    if (_isCommwizShareEnabled) {
      // Native FAQ share always sends a widget screenshot. A video
      // answer still includes the URL in copy; do not send video media
      // or the 24h path drops the screenshot.
      final Widget child = MediaQuery(
        data: MediaQuery.of(context),
        child: CenterInLargeScreen(
          child: _getContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [_getHeader(), ..._getChildren(showShare: false)],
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
          pluginName: Utility().getPluginName(WidgetName.mf_sales_bundle.name),
          contentType: CommwizShareContentType.image,
          previewBytes: previewBytes,
          shareText: _commwizFaqShareText(),
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMfSalesBundle,
        pluginProperties: _getPluginAnalyticsPropertiesForCommwiz(
          shareContentName: widget.faq.questionId.toString(),
          shareContentType: 'image',
        ),
      );
      return;
    }

    //TODO PWA-experiment
    final Widget child = MediaQuery(
      data: MediaQuery.of(context),
      child: CenterInLargeScreen(
        child: _getContainer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [_getHeader(), ..._getChildren(showShare: false)],
          ),
        ),
      ),
    );

    String fileName = "${widget.viewModel.productName}-${widget.viewModel.pageName}.png";
    fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

    Utility().shareOrDownload(
      context: context,
      isFaqWidget: true,
      child: child,
      isScreenshotDownload: true,
      isWhatsAppShare: isWhatsapp,
      fileName: fileName,
      isBase64File: context.isPWA,
      eventName: Analytics.eventSbShare,
      analyticsEventData: HashMap.of({
        "category": widget.viewModel.productCategory ?? "",
        "subCategory": widget.viewModel.productSubCategory ?? "",
        "productName": widget.viewModel.productCategory ?? "",
        "pageName": widget.viewModel.pageName,
        "pageType": SbPageType.faq,
        "shareType": context.isDesktopBrowser
            ? SbShareType.via_apps
            : (isWhatsapp ? SbShareType.unsaved_contact : SbShareType.via_apps),
        "shareContentName": widget.faq.questionId.toString(),
        "shareContentType": "image",
      }),
      featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading,
      featureHeading: WidgetName.mf_sales_bundle.name,
      isProspectDataEnabled: SharpsellPreference()
          .getProspectCollectionConfig()
          .collectProspectDataMfSalesBundle,
      shareText: widget.faq.faqShareText,
      secondaryShareText: widget.faq.answerVideoUrl,
      subject: UniversalPlatform.isIOS ? widget.faq.faqShareText : '',
    );
  }

  @override
  bool get wantKeepAlive => true;
}
