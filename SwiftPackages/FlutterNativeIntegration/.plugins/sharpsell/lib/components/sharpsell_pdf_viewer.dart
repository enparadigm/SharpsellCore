import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mime/mime.dart';
import 'package:pdfx/pdfx.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class SharpsellPdfViewer extends StatefulWidget {
  final String pdfUrl;
  final String pdfName;
  final String pdfShareText;
  final bool isConfidential;
  final Uint8List? pdfData;

  /// When false, hides Share Via / download. Used for conversation
  /// detail, where the PDF is already shared content.
  final bool showShareButton;

  const SharpsellPdfViewer({
    Key? key,
    required this.pdfUrl,
    required this.pdfName,
    required this.pdfShareText,
    required this.isConfidential,
    this.pdfData,
    this.showShareButton = true,
  }) : super(key: key);

  @override
  State<SharpsellPdfViewer> createState() => _SharpsellPdfViewerState();
}

class _SharpsellPdfViewerState extends State<SharpsellPdfViewer> {
  String downloadedFilePath = '';
  File? file;

  @override
  Widget build(BuildContext context) {
    if (context.isBrowser) {
      return Scaffold(
        backgroundColor: context.theme.black.withOpacity(0.9),
        appBar: AppBar(
          backgroundColor: context.theme.black.withOpacity(0.9),
          title: Text(
            widget.pdfName,
            style: context.theme.textTheme.heading2Light,
          ),
          centerTitle: true,
          actions: [
            if (!widget.isConfidential && widget.showShareButton)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Material(
                  color: context.theme.brandPrimaryLight,
                  borderRadius: BorderRadius.circular(8),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: InkWell(
                    onTap: () {
                      createPdf(context: context);
                    },
                    child: Padding(
                      padding: EdgeInsets.all(SmartsellSpacingConstants().s),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.transparent,
                            maxRadius: 13,
                            child: ConfigurableImage(
                              imageName: SharpsellPreference().isPrivateShareEnabled() ||
                                      context.isMobileOrTabletBrowser
                                  ? context.theme.appIcons.iconShare.icon
                                  : context.theme.appIcons.iconDownload.icon,
                              height: 20,
                              width: 20,
                              filter: context.theme.white,
                            ),
                          ),
                          SizedBox(width: SmartsellSpacingConstants().xS),
                          Text(
                            !context.isDesktopBrowser
                                ? SharpsellStringConstants.getShareButtonText()
                                : SharpsellStringConstants.downloadButtonText,
                            style: context.theme.textTheme.heading5Light,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            SizedBox(width: SmartsellSpacingConstants().l2),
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
        body: FutureBuilder<Uint8List?>(
          future: widget.pdfData == null
              ? _getPdfBytes(pdfUrl: widget.pdfUrl)
              : Future.value(widget.pdfData!),
          builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _circularLoader();
            } else {
              if (snapshot.hasError || snapshot.data == null) {
                return _error();
              } else {
                return _webOutputView(snapshot.data!);
              }
            }
          },
        ),
      );
    } else {
      return Material(
        elevation: 6,
        child: FutureBuilder<Uint8List?>(
          future: widget.pdfData == null
              ? _getPdfBytes(pdfUrl: widget.pdfUrl)
              : Future.value(widget.pdfData!),
          builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _circularLoader();
            } else {
              if (snapshot.hasError || snapshot.data == null) {
                return _error();
              } else {
                final PdfController pdfController =
                    PdfController(document: PdfDocument.openData(snapshot.data!));
                return Scaffold(
                  appBar: AppBar(
                    backgroundColor: context.theme.brandSecondaryLight,
                    title: Text(
                      widget.pdfName,
                      style: context.theme.textTheme.heading2Light,
                    ),
                    actions: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.navigate_before),
                        onPressed: () {
                          pdfController.previousPage(
                            curve: Curves.ease,
                            duration: const Duration(milliseconds: 100),
                          );
                        },
                      ),
                      PdfPageNumber(
                        controller: pdfController,
                        builder: (_, loadingState, page, pagesCount) => Container(
                          alignment: Alignment.center,
                          child: Text(
                            '$page/${pagesCount ?? 0}',
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.navigate_next),
                        onPressed: () {
                          pdfController.nextPage(
                            curve: Curves.ease,
                            duration: const Duration(milliseconds: 100),
                          );
                        },
                      ),
                      if (!widget.isConfidential && widget.pdfData != null)
                        IconButton(
                          icon: const Icon(Icons.ios_share),
                          onPressed: () => createPdf(context: context),
                        ),
                    ],
                  ),
                  body: PdfView(
                    controller: pdfController,
                    backgroundDecoration: BoxDecoration(color: context.theme.black),
                    key: PageStorageKey('pdf_scroll_view_${widget.pdfName}'),
                    scrollDirection: Axis.vertical,
                    builders: PdfViewBuilders<DefaultBuilderOptions>(
                      options: const DefaultBuilderOptions(),
                      documentLoaderBuilder: (_) => Center(child: _circularLoader()),
                      pageLoaderBuilder: (_) => Center(child: _circularLoader()),
                      errorBuilder: (_, error) => Center(child: Text(error.toString())),
                    ),
                  ),
                );
              }
            }
          },
        ),
      );
    }
  }

  Widget _webOutputView(Uint8List uint8list) {
    final PdfController pdfController = PdfController(document: PdfDocument.openData(uint8list));
    return Row(
      children: [
        Expanded(
          child: Stack(
            children: [
              PdfView(
                controller: pdfController,
                backgroundDecoration: BoxDecoration(color: context.theme.black),
                key: PageStorageKey('pdf_scroll_view_${widget.pdfName}'),
                scrollDirection: Axis.vertical,
                builders: PdfViewBuilders<DefaultBuilderOptions>(
                  options: const DefaultBuilderOptions(),
                  documentLoaderBuilder: (_) => Center(child: _circularLoader()),
                  pageLoaderBuilder: (_) => Center(child: _circularLoader()),
                  errorBuilder: (_, error) => Center(child: Text(error.toString())),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: PdfPageNumber(
                  controller: pdfController,
                  builder: (_, loadingState, page, pagesCount) => Container(
                    padding: EdgeInsets.symmetric(
                      vertical: SmartsellSpacingConstants().m,
                      horizontal: SmartsellSpacingConstants().l1,
                    ),
                    alignment: Alignment.bottomCenter,
                    child: Text(
                      '$page/${pagesCount ?? 0}',
                      style: context.theme.textTheme.heading5Dark,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: EdgeInsets.only(
                      right: SmartsellSpacingConstants().l2,
                      bottom: SmartsellSpacingConstants().l2),
                  child: Column(
                    children: [
                      const Expanded(
                        child: SizedBox(),
                      ),
                      PdfPageNumber(
                        controller: pdfController,
                        builder: (_, loadingState, page, pagesCount) => Container(
                          padding: EdgeInsets.symmetric(
                            vertical: SmartsellSpacingConstants().m,
                            horizontal: SmartsellSpacingConstants().l1,
                          ),
                          alignment: Alignment.bottomRight,
                          child: FloatingActionButton(
                            onPressed: () {
                              if (page != 1) {
                                pdfController.previousPage(
                                  curve: Curves.ease,
                                  duration: const Duration(milliseconds: 500),
                                );
                              }
                            },
                            backgroundColor:
                                page == 1 ? context.theme.darkGrey2Deprecated : context.theme.white,
                            child: ConfigurableImage(
                              imageName: "assets/images/ic_arrow_up.svg",
                              height: 20,
                              width: 20,
                              filter: context.theme.black,
                            ),
                          ),
                        ),
                      ),
                      PdfPageNumber(
                        controller: pdfController,
                        builder: (_, loadingState, page, pagesCount) => Container(
                          padding: EdgeInsets.symmetric(
                            vertical: SmartsellSpacingConstants().m,
                            horizontal: SmartsellSpacingConstants().l1,
                          ),
                          alignment: Alignment.bottomRight,
                          child: FloatingActionButton(
                            onPressed: () {
                              if (page != pagesCount) {
                                pdfController.nextPage(
                                  curve: Curves.ease,
                                  duration: const Duration(milliseconds: 500),
                                );
                              }
                            },
                            backgroundColor: page == pagesCount
                                ? context.theme.darkGrey2Deprecated
                                : context.theme.white,
                            child: ConfigurableImage(
                              imageName: "assets/images/ic_arrow_down.svg",
                              height: 20,
                              width: 20,
                              filter: context.theme.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> createPdf({required BuildContext context}) async {
    if (SharpsellPreference().isPrivateShareEnabled()) {
      String fileName = "${widget.pdfName}.pdf";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      XFile? file;

      if (widget.pdfData == null) {
        file = XFile.fromData(
            (await Utility().getPdfBytes(pdfUrl: widget.pdfUrl, pdfName: fileName))!,
            name: fileName,
            mimeType: lookupMimeType(fileName));
      } else {
        file = XFile.fromData(widget.pdfData!, name: fileName, mimeType: lookupMimeType(fileName));
      }

      if (!mounted) return;
      PrivateShareUtility().showShareBottomSheet(
          context: context,
          file: file,
          fileName: fileName,
          text: widget.pdfShareText ?? "",
          analyticsModel: PrivateShareAnalyticModel(
            pluginDisplayName: Utility().getPluginHeader(WidgetName.marketing_collateral.name),
            pluginName: Utility().getPluginName(WidgetName.marketing_collateral.name),
            shareType: "private",
            contentType: Analytics.contentTypePdf,
            contentName: widget.pdfName,
            categoryName: "",
            subCategoryName: "",
            directoryName: "",
            productName: "",
            pageName: "",
            pageType: "",
            pageIsDefault: "",
            // Passing null for boolean
            contentLanguage: "",
            clickSource: "",
            applinkName: "",
            applinkId: "",
          ));
    } else {
      String fileName = "${widget.pdfName}.pdf";
      fileName = RemoveSlashInFileNameCommand().run(fileName: fileName);

      // AnalyticEvent :
      final HashMap<String, dynamic> eventProperty = HashMap();

      eventProperty.putIfAbsent(Analytics.propertyContentName, () {
        return widget.pdfName;
      });
      eventProperty.putIfAbsent(Analytics.propertyContentType, () {
        return Analytics.contentTypePdf;
      });
      eventProperty.putIfAbsent(Analytics.propertyContentUrl, () {
        return widget.pdfUrl;
      });

      eventProperty[Analytics.propertyPluginHeader] =
          Utility().getPluginHeader(WidgetName.marketing_collateral.name);
      eventProperty[Analytics.propertyPluginName] =
          Utility().getPluginName(WidgetName.marketing_collateral.name);
      if (!context.isBrowser) {
        context.analytics.sendEvent(Analytics.eventShareContent, eventProperty);
      }

      Utility().shareOrDownload(
        context: context,
        isPdfContent: true,
        urlOrClipboardContent: widget.pdfData == null ? widget.pdfUrl : null,
        pdfData: widget.pdfData,
        fileName: fileName,
        isBase64File: context.isPWA,
        shareText: widget.pdfShareText,
        analyticsEventData: eventProperty,
        eventName: Analytics.eventShareContent,
        isProspectDataEnabled: SharpsellPreference()
            .getProspectCollectionConfig()
            .collectProspectDataMarketingCollateral,
      );
    }
  }

  Future<Uint8List?> _getPdfBytes({required String pdfUrl}) async {
    // use Uint8List to support both web and mobile
    // as the pdf library doesn't support memory files on web yet
    Log.i("Sharpsell - Loading pdf - ${widget.pdfName} and ${widget.pdfUrl}");
    file ??= await FileStore.contentCache.fetchOrDownload(pdfUrl);
    if (file != null) {
      if (UniversalPlatform.isWeb) {
        downloadedFilePath = file!.path;
        return file!.readAsBytes();
      } else {
        // Renaming the name to file name which will be visible to the user
        final String path = file!.path;
        final lastSeparator = path.lastIndexOf(Platform.pathSeparator);
        final newPath = "${path.substring(0, lastSeparator + 1)}${widget.pdfName}.pdf";
        final File renamedFile = await file!.rename(newPath);
        Log.i("Sharpsell - Renamed File path - $renamedFile");
        downloadedFilePath = renamedFile.path;
        return renamedFile.readAsBytes();
      }
    } else {
      return null;
    }
  }

  Widget _circularLoader() {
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
    Log.e("Sharpsell - Unable to load pdf - ${widget.pdfName} and ${widget.pdfUrl}");
    return ColoredBox(
      color: context.theme.unNamedColor4Deprecated,
      child: Center(
        child: SvgPicture.asset(
          "assets/images/ic_pdf_big.svg",
          package: 'sharpsell',
        ),
      ),
    );
  }
}
