import 'dart:collection';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart' as m;
import 'package:flutter/services.dart' show rootBundle;
import 'package:mime/mime.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/util/get_saved_profile_image_command.dart';
import 'package:sharpsell/util/remove_slash_in_filename_command.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/view/single_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:universal_platform/universal_platform.dart';

enum OutputState { processing, showUi }

class OutputViewModel {
  final ProductPresentationOutput presentationOutput;
  final UserSignature signature;
  final Analytics analytics;
  final List<_SinglePageAttributes> pageAttributes = [];
  final state = m.ValueNotifier(OutputState.processing);
  List<ScreenshotController> screenshotControllers = [];
  m.PageController pageController = m.PageController();
  ProfilePicInfo? _profilePicInfo;
  m.ValueNotifier<double> currentPage = m.ValueNotifier(0);
  final m.ValueNotifier<int> pageNumber = m.ValueNotifier(1);

  Uint8List? pdfData;
  Uint8List? downloadPdfData;

  OutputViewModel({
    required this.presentationOutput,
    required this.signature,
    required this.analytics,
  });

  final double _paddingOffset = 8;

  PageWithInfo getPage(int index) {
    return presentationOutput.pagesWithInfo[index];
  }

  Future<void> calculateCardConstraints({
    required double maxHeight,
    required double maxWidth,
    required m.BuildContext context,
  }) async {
    state.value = OutputState.processing;
    _profilePicInfo = await GetSavedProfileImageCommand().run(signature);
    await Future.delayed(const Duration(microseconds: 1));

    Future.forEach(presentationOutput.pagesWithInfo, (PageWithInfo ele) {
      pageAttributes.add(
        _SinglePageAttributes(
          maxHeight: maxHeight,
          maxWidth: maxWidth,
          page: ele.page,
        ),
      );
    }).then((value) async {
      pdfData = await generateDocument(context, maxHeight, maxWidth);
      downloadPdfData = Uint8List.fromList(pdfData!.buffer.asUint8List());
      return state.value = OutputState.showUi;
    });
  }

  Future<Uint8List> generateDocument(
    m.BuildContext buildContext,
    double maxHeight,
    double maxWidth,
  ) async {
    final doc = pw.Document();

    final opensans = await PdfGoogleFonts.notoSansRegular();
    final opensansBold = await PdfGoogleFonts.notoSansBold();

    Future.forEach(presentationOutput.pagesWithInfo, (PageWithInfo ele) {
      pageAttributes.add(
        _SinglePageAttributes(
          maxHeight: maxHeight,
          maxWidth: maxWidth,
          page: ele.page,
        ),
      );
    });
    for (int i = 0; i < presentationOutput.pagesWithInfo.length; i++) {
      final String? bgFileUrl = presentationOutput.pagesWithInfo[i].bgFileUrl;
      var image = null;
      if (UniversalPlatform.isWeb || presentationOutput.pagesWithInfo[i].bgFile == null) {
        image = await networkImage(
          bgFileUrl!,
        );
      }

      List<pw.Widget> imageWidgets = await _getImageWidgets(
        presentationOutput.pagesWithInfo[i],
        i,
      );
      doc.addPage(pw.Page(
          pageTheme: pw.PageTheme(
            orientation: getPageHeight(i) < getPageWidth(i)
                ? pw.PageOrientation.landscape
                : pw.PageOrientation.portrait,
            margin: pw.EdgeInsets.zero,
            pageFormat: /*getPageHeight(i) < getPageWidth(i)  ? null :*/ PdfPageFormat(
              getPageWidth(i),
              getPageHeight(i),
            ),
            theme: pw.ThemeData.withFont(
              base: opensans,
              bold: opensansBold,
              boldItalic: opensans,
              fontFallback: [opensans],
            ),
          ),
          build: (pw.Context context) {
            final File? bgFile = presentationOutput.pagesWithInfo[i].bgFile;
            return pw.Container(
                height: getPageHeight(i),
                width: getPageWidth(i),
                child: pw.Padding(
                  padding: pw.EdgeInsets.all(0),
                  child: pw.Column(
                    mainAxisSize: pw.MainAxisSize.max,
                    children: [
                      //   pw.SizedBox(height: getPageTopOffset(i)),
                      pw.Container(
                        height: getPageHeight(i),
                        width: getPageWidth(i),
                        child: pw.Stack(
                          children: [
                            pw.ClipRRect(
                              horizontalRadius: 4.0,
                              verticalRadius: 4.0,
                              child: bgFile == null
                                  ? pw.Container(
                                      color: PdfColors.white,
                                      height: getPageHeight(i),
                                      width: getPageWidth(i),
                                    )
                                  : UniversalPlatform.isWeb
                                      ? pw.Image(
                                          (image as pw.ImageProvider?)!,
                                          height: getPageHeight(i),
                                          width: getPageWidth(i),
                                          fit: pw.BoxFit.fill,
                                        )
                                      : pw.Image(
                                          pw.MemoryImage(
                                            bgFile.readAsBytesSync(),
                                          ),
                                          height: getPageHeight(i),
                                          width: getPageWidth(i),
                                          fit: pw.BoxFit.fill,
                                        ),
                            ),
                            ..._getTextWidgets(presentationOutput.pagesWithInfo[i], i),
                            ...imageWidgets,
                          ],
                        ),
                      ),
                    ],
                  ),
                ));
          }));
    }

    return doc.save();
  }

  List<m.Widget> getPages() {
    pageController.addListener(() {
      currentPage.value = pageController.page!;
    });
    final int length = presentationOutput.pagesWithInfo.length;
    final List<m.Widget> res = [];
    screenshotControllers.clear();
    for (int index = 0; index < length; index++) {
      final ScreenshotController controller = _addNewController();
      res.add(SinglePage(index, controller));
    }
    return res;
  }

  List<pw.Widget> _getTextWidgets(
    PageWithInfo page,
    int index,
  ) {
    final List<pw.Widget> list = [];
    for (final element in page.textElements) {
      list.add(
        pw.Positioned(
          top: getTop(element.topMargin.toDouble(), index),
          left: getLeft(element.leftMargin.toDouble(), index),
          right: getRight(element.rightMargin.toDouble(), index),
          child: pw.Text(getFormattedText(element.defaultValue),
              textAlign: getPdfAlign(element.textAlign),
              style: pw.TextStyle(
                color: PdfColor.fromInt(element.color.value),
                fontSize: getFont(element.fontSize.toDouble(), index),
              )),
        ),
      );
    }
    return list;
  }

  Future<List<pw.Widget>> _getImageWidgets(
    PageWithInfo page,
    int index,
  ) async {
    final List<pw.Widget> list = [];
    for (final element in page.imageElements) {
      final Uint8List? imageBytes = updatedLogo;
      pw.Widget widget;

      if (!element.isProfileImage && imageBytes != null) {
        widget = pw.Image(
          pw.MemoryImage(
            imageBytes,
          ),
          height: getHeight(element.height.toDouble(), index),
          width: getWidth(element.width.toDouble(), index),
          fit: pw.BoxFit.contain,
        );
      } else if (element.isProfileImage &&
          profilePicInfo != null &&
          (profilePicInfo?.profilePicExists ?? false)) {
        pw.ImageProvider? image;

        if (!profilePicInfo!.isLocalPath || UniversalPlatform.isWeb) {
          image = await networkImage(profilePicInfo!.path!);
        }
        if (profilePicInfo!.isLocalPath) {
          widget = UniversalPlatform.isWeb
              ? pw.Image(
                  image!,
                  height: getHeight(element.height.toDouble(), index),
                  width: getWidth(element.width.toDouble(), index),
                  fit: pw.BoxFit.cover,
                )
              : pw.Image(
                  pw.MemoryImage(
                    File(profilePicInfo!.path).readAsBytesSync(),
                  ),
                  height: getHeight(element.height.toDouble(), index),
                  width: getWidth(element.width.toDouble(), index),
                  fit: pw.BoxFit.cover,
                );
        } else {
          widget = pw.Image(
            image!,
            height: getHeight(element.height.toDouble(), index),
            width: getWidth(element.width.toDouble(), index),
            fit: pw.BoxFit.cover,
          );
        }
      } else {
        if (!showPlaceHolderImage(element)) continue;
        String svg = await rootBundle
            .loadString('packages/sharpsell/assets/images/ic_profile_pic_default.svg');
        widget = pw.Container(
          height: getHeight(element.height.toDouble(), index),
          width: getWidth(element.width.toDouble(), index),
          decoration: const pw.BoxDecoration(
            shape: pw.BoxShape.circle,
          ),
          child: pw.SvgImage(svg: svg),
        );
      }

      if (element.imageShape == ImageElementShape.circle) {
        widget = pw.ClipOval(child: widget);
      }
      list.add(
        pw.Positioned(
          top: getTop(element.topMargin.toDouble(), index),
          left: getLeft(element.leftMargin.toDouble(), index),
          child: widget,
        ),
      );
    }
    return list;
  }

  ScreenshotController _addNewController() {
    final ScreenshotController controller = ScreenshotController();
    screenshotControllers.add(controller);
    return controller;
  }

  Map<String, dynamic> _getPluginAnalyticsProperties() {
    return <String, dynamic>{
      Analytics.propertyPresentationName:
          presentationOutput.presentation.name,
      Analytics.propertyPresentationCategory:
          presentationOutput.categoryName,
    };
  }

  Future<void> createPdf({
    required m.BuildContext context,
    bool shareToWhatsapp = false,
    bool isOpenOnly = false,
  }) async {
    if (CommwizShareConfigHelper.isShareEnabled) {
      if (!context.mounted) return;
      final Uint8List? shareBytes = downloadPdfData;
      if (shareBytes == null || shareBytes.isEmpty) return;
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(
            WidgetName.customer_presentation.name,
          ),
          contentType: CommwizShareContentType.document,
          previewBytes: Uint8List.fromList(shareBytes),
          shareText: shareTextBody ?? '',
        ),
        prospectName: commwizProspectName,
        prospectNumber: commwizProspectNumber,
        pluginSuffix: Analytics.commwizPluginSuffixCustomerPresentation,
        pluginProperties: _getPluginAnalyticsProperties(),
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      final String fileName = RemoveSlashInFileNameCommand().run(
        fileName:
            '${context.appTexts.presentationNamePrefix}-${presentationOutput.presentation.name}.pdf',
      );
      XFile? file;

      file = XFile.fromData(
        pdfData!,
        name: fileName,
        mimeType: lookupMimeType(fileName),
      );
      if (!context.mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.customer_presentation.name),
          pluginName: Utility().getPluginName(WidgetName.customer_presentation.name),
          shareType: "private",
          contentType: Analytics.contentTypePdf,
          contentName: fileName,
          categoryName: presentationOutput.categoryName,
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
        ),
        context: context,
        file: file,
        fileName: fileName,
        text: shareTextBody ?? "",
      );
    } else {
      final String fileName = RemoveSlashInFileNameCommand().run(
        fileName:
            '${context.appTexts.presentationNamePrefix}-${presentationOutput.presentation.name}.pdf',
      );
      final HashMap<String, dynamic> eventProperty = HashMap();

      eventProperty[Analytics.propertyPluginHeader] =
          Utility().getPluginHeader(WidgetName.customer_presentation.name);
      eventProperty[Analytics.propertyPluginName] =
          Utility().getPluginName(WidgetName.customer_presentation.name);
      if (context.isDesktopBrowser) {
        eventProperty[Analytics.propertyPresentationName] = presentationOutput.presentation.name;
        eventProperty[Analytics.propertyPresentationCategory] = presentationOutput.categoryName;
        if (_prospectCollectionConfigForPresentation) {
          eventProperty[Analytics.propertyProspectName] = inputProspectName;
          eventProperty[Analytics.propertyProspectNumber] = inputProspectMobileNumber;
        }
        if (!Sharpsell().getTrackContentEnabled()) {
          analytics.sendEvent(
            Analytics.eventDownloadCustomerPresentation,
            eventProperty,
          );
        }
      } else {
        eventProperty[Analytics.propertyPresentationName] = presentationOutput.presentation.name;
        eventProperty[Analytics.propertyPresentationCategory] = presentationOutput.categoryName;
        if (_prospectCollectionConfigForPresentation) {
          eventProperty[Analytics.propertyProspectName] = inputProspectName;
          eventProperty[Analytics.propertyProspectNumber] = inputProspectMobileNumber;
        }

        if (!Sharpsell().getTrackContentEnabled()) {
          if (!context.isBrowser) {
            analytics.sendEvent(
              Analytics.eventShareCustomerPresentation,
              eventProperty,
            );
          }

          if (shareToWhatsapp) {
            analytics.sendEvent(
              Analytics.eventSendCustomerPresentationWhatsapp,
              eventProperty,
            );
          }
        }
      }

      //removed prospect data popup from presentation because of repeat step in share
      await Utility().shareOrDownload(
        context: context,
        isWhatsAppShare: shareToWhatsapp,
        isPdfContent: true,
        pdfData: downloadPdfData,
        fileName: fileName,
        featureName:
            context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.customer_presentation).heading,
        shareText: shareTextBody,
        pdfHeight: getPageHeight(0),
        pdfWidth: getPageWidth(0),
        isOpenOnly: isOpenOnly,
        subject: shareTextSubject,
        phoneNumber: inputProspectMobileNumber,
        isConsentMessageProspectEnabled:
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataPresentation,
        skipFirstStepOfWhatsappShare: true,
        analyticsEventData: eventProperty,
        eventName: context.isDesktopBrowser
            ? Analytics.eventDownloadCustomerPresentation
            : shareToWhatsapp
                ? Analytics.eventSendCustomerPresentationWhatsapp
                : Analytics.eventShareCustomerPresentation,
        featureHeading: WidgetName.customer_presentation.name,
      );
    }
  }

  String getFormattedText(String text) {
    String result = signature.replaceSignaturePlaceHolders(text);

    final ele1 = presentationOutput.presentation.textElement1;
    result = result.replaceAll(ele1.placeHolder, presentationOutput.inputOne);

    final ele2 = presentationOutput.presentation.textElement2;
    return result.replaceAll(ele2.placeHolder, presentationOutput.inputTwo);
  }

  String? get shareTextBody {
    final String? text = presentationOutput.presentation.shareTextBody;
    if (text == null) return null;
    return getFormattedText(text);
  }

  String? get shareTextSubject {
    final String? text = presentationOutput.presentation.shareTextSubject;
    if (text == null) return null;
    return getFormattedText(text);
  }

  double getPageWidth(int index) {
    return pageAttributes[index].pageWidth;
  }

  double getPageHeight(int index) {
    return pageAttributes[index].pageHeight;
  }

  double get paddingOffset => _paddingOffset;

  double getTop(double top, int index) {
    return pageAttributes[index].heightMultiplier * top;
  }

  double getLeft(double left, int index) {
    return pageAttributes[index].widthMultiplier * left;
  }

  double getRight(double right, int index) {
    return pageAttributes[index].widthMultiplier * right;
  }

  double getHeight(double height, int index) {
    return pageAttributes[index].heightMultiplier * height;
  }

  double getWidth(double width, int index) {
    return pageAttributes[index].widthMultiplier * width;
  }

  double getFont(double font, int index) {
    return pageAttributes[index].widthMultiplier * font;
  }

  double getPageTopOffset(int index) {
    return pageAttributes[index].pageTopOffset;
  }

  ProfilePicInfo? get profilePicInfo => _profilePicInfo;

  Uint8List? get updatedLogo => presentationOutput.inputLogo;

  bool showPlaceHolderImage(PageImageElement element) {
    if (element.isProfileImage) {
      return true;
    } else {
      if (presentationOutput.presentation.imageElement.isMandatory) {
        return true;
      } else {
        return false;
      }
    }
  }

  void sendSharePresentationEvent({
    required String presentationName,
    required String presentationCategoryName,
    required bool shareToWhatsapp,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPresentationName] = presentationName;
    eventProperty[Analytics.propertyPresentationCategory] = presentationCategoryName;
    //TODO: Sumit to confirm in which events we want PDC here
    if (_prospectCollectionConfigForPresentation) {
      eventProperty[Analytics.propertyProspectName] = inputProspectName;
      eventProperty[Analytics.propertyProspectNumber] = inputProspectMobileNumber;
    }

    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.customer_presentation.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.customer_presentation.name);

    if (!UniversalPlatform.isWeb) {
      analytics.sendEvent(
        Analytics.eventShareCustomerPresentation,
        eventProperty,
      );
    }

    if (shareToWhatsapp) {
      analytics.sendEvent(
        Analytics.eventSendCustomerPresentationWhatsapp,
        eventProperty,
      );
    }
  }

  void sendDownloadPresentationEvent({
    required String presentationName,
    required String presentationCategoryName,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPresentationName] = presentationName;
    eventProperty[Analytics.propertyPresentationCategory] = presentationCategoryName;
    if (_prospectCollectionConfigForPresentation) {
      eventProperty[Analytics.propertyProspectName] = inputProspectName;
      eventProperty[Analytics.propertyProspectNumber] = inputProspectMobileNumber;
    }
    analytics.sendEvent(
      Analytics.eventDownloadCustomerPresentation,
      eventProperty,
    );
  }

  String? get inputProspectMobileNumber {
    final Presentation presentation = presentationOutput.presentation;
    String? mobileNumber;
    if (presentation.textElement1.isMobileNumber) {
      mobileNumber = presentationOutput.inputOne;
    }
    if (presentation.textElement2.isMobileNumber) {
      mobileNumber = presentationOutput.inputTwo;
    }
    if (mobileNumber != null && mobileNumber.isNotEmpty) {
      if (!mobileNumber.startsWith('91') && mobileNumber.length <= 10) {
        mobileNumber = "91$mobileNumber";
      }
    }
    return mobileNumber;
  }

  /// Valid presentation mobile for CommWiz Confirm Recipient, or null.
  ///
  /// Null when the presentation has no number field, the field is empty,
  /// or the value fails CommWiz phone validation — so share falls back to
  /// LMS / client-data / [RecipientMode] flags.
  String? get commwizProspectNumber {
    final String? phone = inputProspectMobileNumber?.trim();
    if (phone == null || phone.isEmpty) return null;
    if (RecipientFieldValidators.validatePhone(phone) != null) return null;
    return phone;
  }

  /// Name to prefill when [commwizProspectNumber] is set.
  String? get commwizProspectName {
    if (commwizProspectNumber == null) return null;
    final String? name = inputProspectName?.trim();
    if (name == null || name.isEmpty) return null;
    return name;
  }

  String? get inputProspectName {
    final Presentation presentation = presentationOutput.presentation;
    String? prospectName;
    if (!presentation.textElement1.isMobileNumber) {
      prospectName = presentationOutput.inputOne;
    }
    if (!presentation.textElement2.isMobileNumber) {
      prospectName = presentationOutput.inputTwo;
    }
    return prospectName;
  }

  bool get _prospectCollectionConfigForPresentation =>
      SharpsellPreference().getProspectCollectionConfig().collectProspectDataPresentation;

  pw.TextAlign getPdfAlign(m.TextAlign textAlign) {
    if (textAlign == m.TextAlign.left) {
      return pw.TextAlign.left;
    } else if (textAlign == m.TextAlign.right) {
      return pw.TextAlign.right;
    } else if (textAlign == m.TextAlign.center) {
      return pw.TextAlign.center;
    } else if (textAlign == m.TextAlign.justify) {
      return pw.TextAlign.justify;
    } else if (textAlign == m.TextAlign.start) {
      return pw.TextAlign.start;
    } else if (textAlign == m.TextAlign.end) {
      return pw.TextAlign.end;
    }
    return pw.TextAlign.center;
  }
}

// class to calculate and hold attributes of each page of the pdf
// like height, width
class _SinglePageAttributes {
  late final double pageWidth;
  late final double pageHeight;
  late final double pageTopOffset;
  late final double heightMultiplier;
  late final double widthMultiplier;

  _SinglePageAttributes({
    required double maxHeight,
    required double maxWidth,
    required Page page,
  }) {
    pageWidth = maxWidth;
    // server is sending 0 for default case
    final int widthFromServer = page.width == 0 ? 300 : page.width;
    final int heightFromServer = page.height == 0 ? 400 : page.height;
    final double ratio = widthFromServer / heightFromServer;
    // because card height should not exceed the max available height
    pageHeight = math.min(maxHeight, pageWidth / ratio);

    final double heightLeft = maxHeight - pageHeight;
    if (heightLeft > 0) {
      pageTopOffset = heightLeft / 2;
    } else {
      pageTopOffset = 0;
    }

    heightMultiplier = pageHeight / heightFromServer;
    widthMultiplier = pageWidth / widthFromServer;
  }
}
