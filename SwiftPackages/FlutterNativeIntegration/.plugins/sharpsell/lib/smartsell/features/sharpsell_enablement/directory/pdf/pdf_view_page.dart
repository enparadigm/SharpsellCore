import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mime/mime.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/language.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/pdf.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/mc_pdf_data.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/content_item.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/directory_with_info.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';

class PdfViewPage extends StatefulWidget {
  final int pdfId;
  final int directoryId;

  const PdfViewPage(
      {required this.pdfId, required String contentSource, required this.directoryId, Key? key})
      : super(key: key);

  @override
  _PdfViewPageState createState() => _PdfViewPageState();
}

class _PdfViewPageState extends State<PdfViewPage> {
  //region Property Declaration
  MethodChannel iosSecureScreenShotChannel = const MethodChannel('secureScreenshotChannel');
  McPdfData? mcPdfData;
  bool isPluginSyncDone = false;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  //endregion Property Declaration

  //region Override Declaration
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // this method to the user can take screenshots of your application
    iosSecureScreenShotChannel.invokeMethod("unSecureiOS");
    // TODO: implement dispose
    super.dispose();
  }

  //endregion Override Declaration

  //region Widgets Declaration
  Widget _pluginBody({
    required BuildContext context,
    required WidgetBuilder bodyBuilder,
  }) {
    if (isPluginSyncDone) {
      return bodyBuilder(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: (_) {
        if (!mounted) return;
        setState(() => isPluginSyncDone = true);
        getPdfData();
      },
      bodyBuilder: bodyBuilder,
    );
  }

  @override
  Widget build(BuildContext context) {
    if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
      if (mcPdfData?.isScreenshotEnabled ?? false) {
        NativeChannel.enableScreenShotBasedOnGlobalValue();
      } else {
        NativeChannel.disableScreenShot();
      }
      return Scaffold(
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: mcPdfData?.pdf.name ?? "",
          actions: [
            if (mcPdfData != null &&
                (context.preferences.getCompanyInfo()?.global.allowDownloadMarketingContent ??
                    false) &&
                !mcPdfData!.isConfidential &&
                !context.isDesktopBrowser)
              buildDownloadButton()
          ],
        ),
        body: _pluginBody(
          context: context,
          bodyBuilder: (_) =>
              (mcPdfData != null) ? mobileScreenBody() : const Center(child: CircularLoader()),
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            currentRoute: AppRouter.mcDirectory,
            settings: PageHeaderSettings(
              title: mcPdfData?.pdf.name ?? "",
              isBackVisible: true,
              // Shown only when the accent button is Share, so the icon is the download.
              iconButton2: (mcPdfData != null &&
                      _isCommwizShareEnabled &&
                      (context.preferences.getCompanyInfo()?.global.allowDownloadMarketingContent ??
                          false) &&
                      !mcPdfData!.isConfidential &&
                      !SharpsellPreference().isPrivateShareEnabled())
                  ? buildDownloadButton()
                  : null,
              filledButton: (mcPdfData != null && (!mcPdfData!.isConfidential))
                  ? SharpsellButtonSettings(
                      text: _shareButtonText(context),
                      prefix: _shareButtonPrefix(context),
                      onTap: () {
                        _onPdfShared();
                      },
                    )
                  : null,
            ),
            breadcrumbs: [
              Breadcrum(
                title: 'Home',
                function: () => RouterCommands.goToHome(context),
              ),
              Breadcrum(
                title: context.homeScreenWidgetInfo
                    .getWidgetInfo(WidgetName.marketing_collateral)
                    .heading,
                function: () => RouterCommands.pop(context),
              ),
              Breadcrum(
                title: mcPdfData?.pdf.name ?? "",
                function: () => null,
              ),
            ],
            child: _pluginBody(
              context: context,
              bodyBuilder: (_) {
                if (mcPdfData == null) {
                  return const Center(child: CircularLoader());
                }
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                            ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                            : 0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: AppSpacing.spacing16,
                              ),
                              child: _getPdfCard(),
                            ),
                          ),
                          SizedBox(
                            height: AppSpacing.spacing24,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.spacing12,
                            ),
                            child: Text(
                              mcPdfData?.pdf.description ?? "",
                              maxLines: 6,
                              style: context.theme.textTheme.paragraph3Dark,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
    }
  }

  IconButton buildDownloadButton() => IconButton(
        onPressed: () async {
          final HashMap<String, dynamic> eventProperty = getAnalyticsProperties(isView: true);
          context.analytics.sendEvent(Analytics.eventDownloadContent, eventProperty);
          Utility().downloadFiles(
              context: context,
              fileName: mcPdfData!.pdf.name,
              url: mcPdfData!.pdf.pdfUrl,
              fileType: '.pdf');
        },
        icon: Icon(
          Icons.download_outlined,
          color: context.theme.black,
        ),
      );

  Widget mobileScreenBody() {
    return Column(
      children: [
        SizedBox(
            height: SmartsellSpacingConstants().doubleXL, width: MediaQuery.of(context).size.width),
        _getPdfCard(),
        const Expanded(child: SizedBox()),
        if (mcPdfData!.isConfidential || context.getBreakPoint != BreakPoint.mobile)
          const SizedBox()
        else
          Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.spacing12,
              right: AppSpacing.spacing12,
            ),
            child: _isCommwizShareEnabled
                ? SizedBox(
                    width: double.infinity,
                    child: SharpsellButton(
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: const Icon(Icons.share_outlined),
                      label: SharpsellStringConstants.privateShareText,
                      onPressed: () => _onPdfShared(),
                    ),
                  )
                : ShareButtons(
                    onTapShare: (isWhatsappShare) => _onPdfShared(isWhatsapp: isWhatsappShare),
                    shouldExpandInWidth: true,
                    isHorizontalStack: true,
                  ),
          ),
        SizedBox(height: AppSpacing.spacing16),
      ],
    );
  }

  Widget _getPdfCard() {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: context.theme.white,
        borderRadius: BorderRadius.all(
            Radius.circular([BreakPoint.mobile].contains(context.getBreakPoint) ? 16 : 8)),
        boxShadow: [
          BoxShadow(
            color: context.theme.black.withOpacity(0.15),
            spreadRadius: 0.5,
            blurRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(
            Radius.circular([BreakPoint.mobile].contains(context.getBreakPoint) ? 16 : 8)),
        child: GestureDetector(
          onTap: () {
            final HashMap<String, dynamic> eventProperty = getAnalyticsProperties(isView: true);
            context.analytics.sendEvent(Analytics.eventViewContent, eventProperty);
            if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
              RouterCommands.pushToPdfView(
                context: context,
                pdfName: mcPdfData!.pdf.name,
                pdfUrl: mcPdfData!.pdf.getFileDownloadUrl(),
                pdfShareText: mcPdfData!.pdf.shareText ?? "",
                isConfidential: mcPdfData!.isConfidential.toString(),
              );
            } else {
              showDialog(
                context: context,
                useRootNavigator: false,
                builder: (_) => OrientationBuilder(
                  builder: (context, _) {
                    return FullScreenPopup(
                      pdfUrl: mcPdfData!.pdf.getFileDownloadUrl(),
                      pdfName: mcPdfData!.pdf.name,
                      isForMultipager: true,
                      pdfShareText: mcPdfData!.pdf.shareText ?? "",
                      isPdfConfidential: mcPdfData!.isConfidential,
                      isPdfPopup: true,
                      heading: mcPdfData!.pdf.name,
                      accentButton: !mcPdfData!.isConfidential
                          ? SharpsellButtonSettings(
                              text: _shareButtonText(context),
                              prefix: _shareButtonPrefix(context),
                              onTap: _onPdfShared,
                            )
                          : null,
                    );
                  },
                ),
              );
            }
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 320,
                width: 240,
                color: context.theme.grey2,
                child: CachedImage(
                  imageUrl: mcPdfData!.pdf.getThumbnailUrl(),
                  height: 320,
                  width: 240,
                  fit: BoxFit.contain,
                  cacheManager: FileStore.contentCache,
                  errorWidget: SvgPicture.asset(
                    "assets/images/ic_pdf_big.svg",
                    package: 'sharpsell',
                    height: 320,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: SmartsellSpacingConstants.spacing16,
                    vertical: SmartsellSpacingConstants.spacing12),
                child: Text(
                  [BreakPoint.mobile].contains(context.getBreakPoint)
                      ? mcPdfData!.pdf.name
                      : 'Click to view pdf',
                  style: context.theme.textTheme.heading3Dark,
                ),
              ),
              if ((mcPdfData!.pdf.description ?? "").isNotEmpty &&
                  [BreakPoint.mobile].contains(context.getBreakPoint))
                Padding(
                  padding: EdgeInsets.only(
                    left: SmartsellSpacingConstants.spacing16,
                    right: SmartsellSpacingConstants.spacing16,
                    bottom: SmartsellSpacingConstants.spacing12,
                  ),
                  child: Text(
                    mcPdfData!.pdf.description ?? "",
                    maxLines: context.getBreakPoint == BreakPoint.mobile ? 2 : null,
                    style: context.getBreakPoint == BreakPoint.mobile
                        ? context.theme.textTheme.heading4Dark
                        : context.theme.textTheme.paragraph3Dark,
                    textAlign: context.getBreakPoint == BreakPoint.mobile ? null : TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  //endregion Widgets Declaration

  //region Functions Declaration

  // All the plugin related properties for analytics are added here
  HashMap<String, dynamic> getAnalyticsProperties({required bool isView}) {
    // Analytics Event Properties :
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty.putIfAbsent(Analytics.propertyContentName, () {
      return mcPdfData?.pdf.name ?? '';
    });
    eventProperty.putIfAbsent(Analytics.propertyContentType, () {
      return Analytics.contentTypePdf;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentLanguage, () {
      return mcPdfData?.language ?? '';
    });
    eventProperty.putIfAbsent(
        isView ? Analytics.propertyViewContentSource : Analytics.propertyShareContentSource, () {
      return mcPdfData?.contentSource ?? '';
    });
    eventProperty.putIfAbsent(Analytics.propertyContentId, () {
      return mcPdfData?.pdf.id.toString();
    });

    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.marketing_collateral.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.marketing_collateral.name);

    return eventProperty;
  }

  String _shareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return SharpsellStringConstants.privateShareText;
    }
    if (Sharpsell().getTrackContentEnabled()) {
      return SharpsellStringConstants.copyUrlButtonText;
    }
    if (context.isDesktopBrowser) {
      return SharpsellStringConstants.downloadButtonText;
    }
    return SharpsellStringConstants.getShareButtonText();
  }

  IconData _shareButtonPrefix(BuildContext context) {
    if (_isCommwizShareEnabled ||
        SharpsellPreference().isPrivateShareEnabled() ||
        context.isMobileOrTabletBrowser) {
      return Icons.share_outlined;
    }
    if (Sharpsell().getTrackContentEnabled()) {
      return Icons.content_copy_outlined;
    }
    return Icons.download_outlined;
  }

  Future<void> _onPdfShared({bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      if (mcPdfData == null) return;
      final pluginProperties = getAnalyticsProperties(isView: false);
      pluginProperties.addAll({
        Analytics.propertyShareMedium: Analytics.analyticsShareViaCommwiz,
      });
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
            pluginName: Utility().getPluginName(
              WidgetName.marketing_collateral.name,
            ),
            contentType: CommwizShareContentType.document,
            contentTypeUrl: mcPdfData!.pdf.getFileDownloadUrl(),
            thumbnailUrl: mcPdfData?.pdf.thumbnailUrl ?? '',
            shareText: mcPdfData!.pdf.shareText ?? ''),
        pluginSuffix: Analytics.commwizPluginSuffixMarketingCollateral,
        pluginProperties: pluginProperties,
      );
      return;
    }

    bool isTrackableContentUrlEnabled = Sharpsell().getTrackContentEnabled();
    String? shareText = mcPdfData!.pdf.shareText;

    if (SharpsellPreference().isPrivateShareEnabled()) {
      XFile? file;
      final String fileName = '${mcPdfData!.pdf.name}.pdf';

      file = XFile.fromData(
          (await Utility().getPdfBytes(pdfUrl: mcPdfData!.pdf.pdfUrl, pdfName: fileName))!,
          name: fileName,
          mimeType: lookupMimeType(fileName));

      if (!mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.marketing_collateral.name),
          pluginName: Utility().getPluginName(WidgetName.marketing_collateral.name),
          shareType: "private",
          contentType: Analytics.contentTypePdf,
          contentName: mcPdfData?.pdf.name ?? "",
          categoryName: "",
          subCategoryName: "",
          directoryName: mcPdfData?.contentSource ?? "",
          productName: "",
          pageName: "",
          pageType: "",
          pageIsDefault: "",
          contentLanguage: mcPdfData?.language,
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: shareText ?? "",
      );
    } else {
      // Analytic Event Properties :
      final HashMap<String, dynamic> eventProperty = getAnalyticsProperties(isView: false);

      if (!context.isDesktopBrowser) {
        eventProperty.putIfAbsent(Analytics.propertyShareMedium, () {
          return isWhatsapp
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID;
        });
      }

      if (!isTrackableContentUrlEnabled) {
        Analytics().sendEvent(
          context.isDesktopBrowser
              ? Analytics.eventDownloadContent
              : isWhatsapp
                  ? Analytics.eventContentIntentShareViaWhatsapp
                  : Analytics.eventContentIntentShareViaApps,
          eventProperty,
        );
      }

      // already handled inside shareOrDownload line number 530
      // this commented code is working fine for web but not for android/ios because of whatsapp flag
      //  554: about to sendEvent (file
      if (!context.isBrowser) {
        if (!(SharpsellPreference()
                    .getProspectCollectionConfig()
                    .collectProspectDataMarketingCollateral ||
                isWhatsapp) &&
            !context.isDesktopBrowser &&
            !isTrackableContentUrlEnabled) {
          Analytics().sendEvent(Analytics.eventShareContent, eventProperty);
        }
      }

      Utility().shareOrDownload(
        isPdfContent: true,
        fileName: '${mcPdfData!.pdf.name}.pdf',
        urlOrClipboardContent: mcPdfData!.pdf.pdfUrl,
        context: context,
        isWhatsAppShare: isWhatsapp,
        featureName:
            context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.marketing_collateral).heading,
        featureHeading: WidgetName.marketing_collateral.name,
        isProspectDataEnabled: SharpsellPreference()
            .getProspectCollectionConfig()
            .collectProspectDataMarketingCollateral,
        shareText: shareText,
        analyticsEventData: eventProperty,
        eventName: context.isDesktopBrowser
            ? Analytics.eventDownloadContent
            : isWhatsapp && !context.isMobileOrTabletBrowser
                ? Analytics.eventContentIntentShareViaWhatsapp
                : Analytics.eventShareContent,
      );
    }
  }

  Future<void> getPdfData() async {
    final db = context.db;

    final Pdf? pdf = await db.directoryDao.getPdfById(pdfId: widget.pdfId);
    if (pdf != null) {
      final Language? language =
          await db.directoryDao.getLanguageById(languageId: pdf.getLanguageId());
      final DirectoryWithInfo? directoryWithInfo = widget.directoryId > 0
          ? await db.directoryDao.getDirectoryById(
              directoryId: widget.directoryId,
            )
          : await db.directoryDao.getDirectoryForContentId(
              contentId: pdf.id,
              contentTypeId: ContentItem.video,
            );
      if (language != null && directoryWithInfo != null) {
        mcPdfData = McPdfData(
          pdf: pdf,
          isConfidential: directoryWithInfo.directory.isConfidential,
          isScreenshotEnabled: directoryWithInfo.directory.isScreenshotEnabled,
          contentSource: directoryWithInfo.directory.name,
          language: language.language,
        );
      }
    }
    setState(() {});
  }
//endregion Functions Declaration
}
