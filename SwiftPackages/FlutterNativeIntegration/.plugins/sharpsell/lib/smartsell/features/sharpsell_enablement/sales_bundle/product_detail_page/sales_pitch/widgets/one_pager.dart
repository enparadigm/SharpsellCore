import 'dart:collection';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mime/mime.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:pdfx/pdfx.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/components/collateral_card.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/zoomable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class OnePager extends StatefulWidget {
  final CollateralOnePager data;
  final bool isForDialog;
  final ProductSalesPitchViewModel viewModel;
  final Widget? button;
  final String? relatedCollateralText;

  const OnePager(
    this.data, {
    required this.viewModel, Key? key,
    this.isForDialog = false,
    this.button,
    this.relatedCollateralText,
  }) : super(key: key);

  @override
  State<OnePager> createState() => _OnePagerState();
}

class _OnePagerState extends State<OnePager> {
  late ScreenshotController screenshotController;
  Widget onePagerContent = Container();

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    screenshotController = ScreenshotController();
    widget.viewModel
        .sendSalesBundleViewProductPageEvent(contentType: Analytics.analyticOnePagerContentID);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onePagerContent = _getOnePagerContent();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isForDialog) {
      context.read<ProductDetailViewModel>().shareClick = (isWhatsappShare) {
        _shareOnePagerSection(isWhatsAppShare: isWhatsappShare);
        if (!context.isDesktopBrowser && !isWhatsappShare) {
          widget.viewModel
              .sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticOnePagerContentID);
        }
      };
    }
    return _getOnePager();
  }

  Widget _getOnePager() {
    return widget.isForDialog
        ? context.getBreakPoint == BreakPoint.mobile
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: SmartsellSpacingConstants().m),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
                    child: HtmlText(
                      widget.data.header,
                      textAlign: TextAlign.left,
                      style: context.theme.textTheme.heading2Light,
                    ),
                  ),
                  SizedBox(height: SmartsellSpacingConstants().l1),
                  Flexible(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
                          child: onePagerContent,
                        ),
                        // _getShareFab()
                      ],
                    ),
                  ),
                  SizedBox(height: SmartsellSpacingConstants().tripleXL),
                  if (widget.data.isSharable)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
                      child: _isCommwizShareEnabled
                          ? SharpsellButton(
                            label: SharpsellStringConstants.privateShareText,
                            hierarchy: ButtonHierarchy.filled,
                            leftIcon: Icon(Icons.share_outlined),
                            onPressed: () => _shareOnePagerSection(),
                          )
                          : ShareButtons(
                              onTapShare: (isWhatsappShare) {
                                _shareOnePagerSection(isWhatsAppShare: isWhatsappShare);
                                if (!context.isDesktopBrowser &&
                                    !isWhatsappShare &&
                                    !SharpsellPreference().isPrivateShareEnabled()) {
                                  widget.viewModel.sendSalesBundleShareViaAppsEvents(
                                      contentType: Analytics.analyticOnePagerContentID);
                                }
                              },
                            ),
                    ),
                  SizedBox(height: SmartsellSpacingConstants().m),
                ],
              )
            : FullScreenPopup(
                heading: widget.data.header,
                isWidgetPopup: true,
                childWidget: onePagerContent,
                accentButton: widget.data.isSharable
                    ? SharpsellButtonSettings(
                        text:
                            _isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                                ? SharpsellStringConstants.privateShareText
                                : (context.isDesktopBrowser
                                    ? Sharpsell().getTrackContentEnabled()
                                        ? SharpsellStringConstants.copyUrlButtonText
                                        : SharpsellStringConstants.downloadButtonText
                                    : SharpsellStringConstants.getShareButtonText()),
                        prefix:
                            _isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()
                                ? Icons.share_outlined
                                : context.isDesktopBrowser
                                    ? Sharpsell().getTrackContentEnabled()
                                        ? Icons.content_copy_outlined
                                        : Icons.download_outlined
                                    : Icons.share_outlined,
                        onTap: () {
                          _shareOnePagerSection();
                          if (!_isCommwizShareEnabled &&
                              !context.isDesktopBrowser &&
                              !SharpsellPreference().isPrivateShareEnabled()) {
                            widget.viewModel.sendSalesBundleShareViaAppsEvents(
                                contentType: Analytics.analyticOnePagerContentID);
                          }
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
                          _shareOnePagerSection(isWhatsAppShare: true);
                        },
                      )
                    : null,
              )
        : Stack(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  return ListView(
                    padding: EdgeInsets.only(
                      bottom: context.getBreakPoint == BreakPoint.mobile ? 88 : 0,
                      //88 padding copied from figma
                      left: context.getBreakPoint != BreakPoint.mobile
                          ? SmartsellSpacingConstants.spacing16
                          : 0,
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : 0,
                    ),
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: context.getBreakPoint == BreakPoint.mobile
                                ? SmartsellSpacingConstants().m
                                : 0,
                          ),
                          Padding(
                            padding: context.getBreakPoint == BreakPoint.mobile
                                ? EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3)
                                : EdgeInsets.zero,
                            child: HtmlText(
                              widget.data.header,
                              textAlign: TextAlign.left,
                              style: context.theme.textTheme.heading2Dark,
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing16),
                          Flexible(
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.getBreakPoint == BreakPoint.mobile
                                        ? SmartsellSpacingConstants().l3
                                        : SmartsellSpacingConstants.spacing8,
                                  ),
                                  child: Center(child: onePagerContent),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: SmartsellSpacingConstants.spacing16,
                          ),
                          if (widget.button != null)
                            CollateralCard(
                              firstButton: widget.button,
                              context: context,
                              relatedCollateral: widget.relatedCollateralText,
                            ),
                          if (widget.button != null)
                            SizedBox(height: SmartsellSpacingConstants().m),
                        ],
                      ),
                    ],
                  );
                },
              ),
              if (widget.data.isSharable && context.getBreakPoint == BreakPoint.mobile)
                Align(
                  child: Align(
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
                                _shareOnePagerSection();
                              },
                            )
                          : ExpandableShareFab(
                              onExpand: () => widget.viewModel.sendSalesBundleShareFabEvent(
                                  contentType: Analytics.analyticOnePagerContentID),
                              children: [
                                ...expandableFab(),
                              ],
                            ),
                    ),
                  ),
                ),
            ],
          );
  }

  List<ExpandableShareFabChildInfo> expandableFab() {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () async {
          _shareOnePagerSection(isWhatsAppShare: true);
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
      ExpandableShareFabChildInfo(
        onClick: () {
          _shareOnePagerSection();
          widget.viewModel
              .sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticOnePagerContentID);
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

  Widget _getOnePagerContent() {
    PdfController pdfController;
    return Screenshot(
      controller: screenshotController,
      child: Container(
        height: widget.isForDialog ? MediaQuery.of(context).size.height / 1.2 : null,
        //on 11 dec'23 hanuman/ramya decided to keep this height multiplier
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: widget.data.isPdf
                  ? context.theme.transparent
                  : context.theme.black.withOpacity(0.10),
              spreadRadius: 0.5,
              blurRadius: 9,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.all(
              Radius.circular(context.getBreakPoint == BreakPoint.mobile ? 25.0 : 0)),
          child: widget.data.isPdf
              ? SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  //on 11 dec'23 hanuman/ramya decided to keep this height multiplier
                  child: Material(
                    elevation: 6,
                    child: FutureBuilder<Uint8List?>(
                      future: Utility().getPdfBytes(
                        pdfUrl: widget.data.url,
                        pdfName: RemoveSlashInFileNameCommand().run(
                            fileName: "${widget.viewModel.productName}-${widget.data.buttonName}"),
                      ),
                      builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
                        Log.i("Sharpsell - building pdf");
                        if (snapshot.data == null) {
                          Log.i("Sharpsell - data null");
                          return Container();
                        } else {
                          Log.i("Sharpsell - data not null");
                          pdfController =
                              PdfController(document: PdfDocument.openData(snapshot.data!));
                        }

                        if (snapshot.connectionState == ConnectionState.waiting) {
                          Log.i("Sharpsell - data loading");
                          return _loading();
                        } else {
                          if (snapshot.hasError || snapshot.data == null) {
                            Log.i("Sharpsell - error loading pdf");
                            return _error();
                          } else {
                            Log.i("Sharpsell - load pdf");
                            return PdfView(
                              onDocumentError: (error) {
                                Log.e(error);
                              },
                              onDocumentLoaded: (doc) {},
                              key: PageStorageKey('pdf_scroll_view_${widget.data.header}'),
                              controller: pdfController,
                              scrollDirection: Axis.vertical,
                              builders: PdfViewBuilders<DefaultBuilderOptions>(
                                options: const DefaultBuilderOptions(),
                                documentLoaderBuilder: (_) => Center(child: _loading()),
                                pageLoaderBuilder: (_) => Center(child: _loading()),
                                errorBuilder: (_, error) => Center(child: Text(error.toString())),
                              ),
                            );
                          }
                        }
                      },
                    ),
                  ),
                )
              : ZoomViewer(
                  scaleDuration: const Duration(milliseconds: 600),
                  child: SizedBox(
                    child: CachedImage(
                      imageUrl: widget.data.url,
                      fit: BoxFit.contain,
                      cacheManager: FileStore.cache,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _loading() {
    return Center(
      child: SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(context.theme.brandPrimaryLight),
        ),
      ),
    );
  }

  Widget _error() {
    return Container(
      color: context.theme.unNamedColor4Deprecated,
      child: Center(
        child: SvgPicture.asset(
          "assets/images/ic_pdf_big.svg",
          package: 'sharpsell',
        ),
      ),
    );
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyPageName: widget.viewModel.pageName,
      Analytics.propertyPageType: Analytics.analyticBulletListWithCollateral,
      Analytics.propertyContentType: Analytics.analyticOnePagerContentID,
      Analytics.propertyProductName: widget.viewModel.productName,
      Analytics.propertyPageIsDefault: widget.viewModel.analyticsIsDefaultPage,
      Analytics.propertyProductCategory: widget.viewModel.productCategory,
      Analytics.propertyPluginHeader: Utility().getPluginHeader(WidgetName.product_bundle.name),
      Analytics.propertyPluginName: Utility().getPluginName(WidgetName.product_bundle.name),
    };
  }

  Future<void> _shareOnePagerSection({bool isWhatsAppShare = false}) async {
    if (_isCommwizShareEnabled) {
      if (!mounted) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.product_bundle.name,
          ),
          contentType:
              widget.data.isPdf ? CommwizShareContentType.document : CommwizShareContentType.image,
          contentTypeUrl: widget.data.url,
          shareText: widget.data.shareOnepagerText ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixSalesBundle,
        pluginProperties: _getPluginAnalyticsProperties(),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String fileName = "${widget.viewModel.productName}-${widget.data.buttonName}";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);
      fileName = !context.isBrowser && !context.isPWA
          ? widget.data.isPdf
              ? '${widget.data.header}.pdf'
              : 'one_pager.png'
          : widget.data.isPdf
              ? "$fileName.pdf"
              : "$fileName.png";
      XFile? file;
      if (widget.data.isPdf) {
        file = XFile.fromData(
            (await Utility().getPdfBytes(pdfUrl: widget.data.url, pdfName: fileName))!,
            name: fileName,
            mimeType: lookupMimeType(fileName));
      } else {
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
      }
      if (!mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.product_bundle.name),
          pluginName: Utility().getPluginName(WidgetName.product_bundle.name),
          shareType: "private",
          contentType: widget.data.isPdf ? Analytics.contentTypePdf : Analytics.contentTypePoster,
          contentName: fileName,
          categoryName: "",
          subCategoryName: "",
          directoryName: "",
          productName: widget.viewModel.productName,
          pageName: widget.viewModel.pageName,
          pageType: Analytics.analyticBulletListWithCollateral.toString(),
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
        text: widget.data.shareOnepagerText ?? "",
      );
    } else {
      // marked for analytics
      if (!context.isMobileOrTabletBrowser) {
        widget.viewModel.sendSalesBundleShareContentEvent(
          contentType: Analytics.analyticOnePagerContentID,
          shareSource: isWhatsAppShare
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID,
        );
      }
      String fileName = "${widget.viewModel.productName}-${widget.data.buttonName}";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      if (isWhatsAppShare && !context.isDesktopBrowser) {
        widget.viewModel
            .sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticOnePagerContentID);
      }

      final HashMap<String, dynamic> eventData = HashMap();
      eventData.addAll(_getPluginAnalyticsProperties());

      Utility().shareOrDownload(
        context: context,
        isPdfContent: widget.data.isPdf,
        isScreenshotDownload: !widget.data.isPdf,
        screenshotController: screenshotController,
        isWhatsAppShare: isWhatsAppShare,
        fileName: !context.isBrowser && !context.isPWA
            ? widget.data.isPdf
                ? '${widget.data.header}.pdf'
                : 'one_pager.png'
            : widget.data.isPdf
                ? "$fileName.pdf"
                : "$fileName.png",
        urlOrClipboardContent: widget.data.url,
        isBase64File: context.isPWA,
        analyticsEventData: eventData,
        eventName: Analytics.eventBundleShare,
        featureName: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
        featureHeading: WidgetName.product_bundle.name,
        isProspectDataEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle,
        shareText: widget.data.shareOnepagerText,
        subject: UniversalPlatform.isIOS ? widget.data.shareOnepagerText : '',
      );
    }
  }
}
