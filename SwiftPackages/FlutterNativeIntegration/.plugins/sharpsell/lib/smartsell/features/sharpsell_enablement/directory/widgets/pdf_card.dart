import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mime/mime.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/directory_with_info.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';

class PdfCard extends StatefulWidget {
  final Pdf pdf;
  final DirectoryWithInfo directoryWithInfo;

  const PdfCard(this.pdf, this.directoryWithInfo, {Key? key}) : super(key: key);

  @override
  State<PdfCard> createState() => _PdfCardState();
}

class _PdfCardState extends State<PdfCard> {
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  Size _textSize(String text, TextStyle style) {
    final TextPainter textPainter = TextPainter(
        text: TextSpan(text: text, style: style), maxLines: 1, textDirection: TextDirection.ltr)
      ..layout(maxWidth: 112);
    return textPainter.size;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((DirectoryViewModel model) => model);
    final h = context.watch<SmartsellAppTexts>().featureHomePrimary;
    return SizedBox(
      height: 160,
      width: 120,
      child: Card(
        key: ValueKey<String>("pdfItem${widget.pdf.id}"),
        clipBehavior: Clip.none,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: InkWell(
          onTap: () {
            RouterCommands.pushMcPdf(
              context: context,
              id: widget.pdf.id.toString(),
              directoryId: widget.directoryWithInfo.directory.id.toString(),
              contentSource: viewModel.getName(widget.directoryWithInfo),
              extra: const SkipPluginSync(),
            );
          },
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(4.0)),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    color: context.theme.unNamedColor4Deprecated,
                  ),
                ),
                Positioned.fill(
                  child: Column(
                    children: [
                      Expanded(
                        child: CachedImage(
                          imageUrl: widget.pdf.thumbnailUrl,
                          fit: BoxFit.cover,
                          memCacheHeight: 304,
                          cacheManager: FileStore.contentCache,
                          placeHolder: SvgPicture.asset(
                            "assets/images/ic_pdf_big.svg",
                            package: 'sharpsell',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      const Spacer(),
                      Container(
                        constraints: const BoxConstraints(minHeight: 40),
                        width: double.infinity,
                        // height: 54,
                        color: context.theme.fullBlack.withOpacity(0.7),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: SmartsellSpacingConstants.spacing4,
                            vertical: SmartsellSpacingConstants.spacing2,
                          ),
                          child: Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              // 'keep growing the container from the bottom till it reaches the tag then we will truncate with ellipsis like this...',
                              viewModel.getName(widget.pdf),
                              style: context.theme.textTheme.paragraph2Light,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 130 ~/
                                  _textSize('ABC', context.theme.textTheme.paragraph2Light).height,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showPdf(
    BuildContext context,
    DirectoryViewModel viewModel,
  ) async {
    final String language = viewModel.getLanguage(widget.pdf.getLanguageId());

    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty.putIfAbsent(Analytics.propertyContentName, () {
      return widget.pdf.name;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentType, () {
      return Analytics.contentTypePdf;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentLanguage, () {
      return language;
    });
    eventProperty.putIfAbsent(Analytics.propertyViewContentSource, () {
      return viewModel.getName(widget.directoryWithInfo);
    });
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.marketing_collateral.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.marketing_collateral.name);
    context.analytics.sendEvent(Analytics.eventViewContent, eventProperty);

    String isPdfConfidential = "false";
    if (widget.directoryWithInfo.directory.isConfidential) {
      isPdfConfidential = "true";
    }
    if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
      RouterCommands.pushToPdfView(
        context: context,
        pdfName: widget.pdf.name,
        pdfUrl: widget.pdf.getFileDownloadUrl(),
        pdfShareText: widget.pdf.shareText ?? "",
        isConfidential: isPdfConfidential,
      );
    } else {
      showDialog(
          context: context,
          useRootNavigator: false,
          builder: (_) => OrientationBuilder(builder: (context, _) {
                return FullScreenPopup(
                  pdfUrl: widget.pdf.getFileDownloadUrl(),
                  pdfName: widget.pdf.name,
                  isForMultipager: true,
                  pdfShareText: widget.pdf.shareText ?? "",
                  isPdfConfidential: widget.directoryWithInfo.directory.isConfidential,
                  isPdfPopup: true,
                  heading: widget.pdf.name,
                  accentButton: !widget.directoryWithInfo.directory.isConfidential
                      ? SharpsellButtonSettings(
                          text: _isCommwizShareEnabled ||
                                  SharpsellPreference().isPrivateShareEnabled()
                              ? SharpsellStringConstants.privateShareText
                              : (context.isDesktopBrowser
                                  ? SharpsellStringConstants.downloadButtonText
                                  : SharpsellStringConstants.getShareButtonText()),
                          prefix: _isCommwizShareEnabled ||
                                  SharpsellPreference().isPrivateShareEnabled()
                              ? Icons.share_outlined
                              : (context.isDesktopBrowser
                                  ? Icons.download_outlined
                                  : Icons.share_outlined),
                          onTap: _sharePdf,
                        )
                      : null,
                );
              }));
    }
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    final DirectoryViewModel viewModel = context.read<DirectoryViewModel>();
    return <String, dynamic>{
      Analytics.propertyContentId: widget.pdf.id.toString(),
      Analytics.propertyContentName: widget.pdf.name,
      Analytics.propertyContentType: Analytics.contentTypePdf,
      Analytics.propertyContentLanguage: viewModel.getLanguage(widget.pdf.getLanguageId()),
      Analytics.propertyShareContentSource: viewModel.getName(widget.directoryWithInfo),
    };
  }

  Future<void> _sharePdf() async {
    final DirectoryViewModel viewModel = context.read<DirectoryViewModel>();
    if (_isCommwizShareEnabled) {
      final pluginProperties = _getPluginAnalyticsProperties();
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
            contentTypeUrl: widget.pdf.getFileDownloadUrl(),
            thumbnailUrl: widget.pdf.thumbnailUrl,
            shareText: widget.pdf.shareText ?? ''),
        pluginSuffix: Analytics.commwizPluginSuffixMarketingCollateral,
        pluginProperties: pluginProperties,
      );
      return;
    }
    if (SharpsellPreference().isPrivateShareEnabled()) {
      XFile? file;
      final String fileName = widget.pdf.name;

      file = XFile.fromData(
          (await Utility()
              .getPdfBytes(pdfUrl: widget.pdf.getFileDownloadUrl(), pdfName: fileName))!,
          name: fileName,
          mimeType: lookupMimeType(fileName));

      if (!mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.marketing_collateral.name),
          pluginName: Utility().getPluginName(WidgetName.marketing_collateral.name),
          shareType: "private",
          contentType: Analytics.contentTypePdf,
          contentName: widget.pdf.name,
          categoryName: "",
          subCategoryName: "",
          directoryName: widget.directoryWithInfo.directory.name,
          productName: "",
          pageName: "",
          pageType: "",
          pageIsDefault: "",
          contentLanguage: viewModel.getLanguage(widget.pdf.getLanguageId()),
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: file,
        fileName: widget.pdf.name,
        text: widget.pdf.shareText ?? "",
      );
    } else {
      Utility().shareOrDownload(
        context: context,
        isPdfContent: true,
        urlOrClipboardContent: widget.pdf.getFileDownloadUrl(),
        fileName: widget.pdf.name,
        shareText: widget.pdf.shareText ?? "",
      );
    }
  }

  // TODO:: What is this for ? and why is it not used
  void sendAnalyticsEvent(BuildContext context) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty.putIfAbsent(Analytics.propertyContentName, () {
      return widget.pdf.getName();
    });
    eventProperty.putIfAbsent(Analytics.propertyContentType, () {
      return Analytics.contentTypePdf;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentLanguage, () {
      return widget.pdf.languageId;
    });
    // eventProperty.putIfAbsent(Analytics.propertyShareContentSource, () {
    //   return widget.posterInfo.contentSource;
    // });
    // eventProperty.putIfAbsent(Analytics.propertyContentId, () {
    //   return widget.posterInfo.poster.id.toString();
    // });
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.marketing_collateral.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.marketing_collateral.name);
    context.analytics.sendEvent(
        context.isDesktopBrowser ? Analytics.eventDownloadContent : Analytics.eventShareContent,
        eventProperty);
  }
}
