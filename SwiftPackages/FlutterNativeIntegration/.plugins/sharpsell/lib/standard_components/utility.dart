// ignore_for_file: use_build_context_synchronously

import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/components/mixins/consent_message_mixin.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/components/sharpsell_share_dialog.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/pdf_generator.dart';
import 'package:sharpsell/smartsell/app/common_tasks/pdf_share_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';
// import 'dart:html' as html;

class Utility with ConsentMessageMixin {
  String downloadedFilePath = "";

  Future<bool> _requestPermission() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }

  Future<void> downloadFiles(
      {required BuildContext context,
      required String fileName,
      required String url,
      required String fileType,
      Uint8List? fileBytes}) async {
    // Mobile: Download the file using Dio and save it to the device storage
    if (UniversalPlatform.isWeb) {
      if (url.endsWith(".pdf")) {
        final pdfBytes = await getPdfBytes(pdfUrl: url, pdfName: fileName);
        ActionIntent.downloadLocalFileForWeb(
            context: context, file: pdfBytes, fileName: "$fileName.pdf");
      } else {
        ActionIntent.downloadFileForWeb(context: context, data: url, filename: fileName);
      }
    } else {
      if (UniversalPlatform.isAndroid) {
        fileName = '${fileName}_${DateTime.now().millisecondsSinceEpoch}$fileType';
        if (fileBytes == null) {
          NativeChannel.downloadFileForAndroid(url, fileName, context);
        } else {
          NativeChannel.downloadFileFromBytesForAndroid(fileName, fileBytes, context);
        }
      } else {
        final Dio dio = Dio();
        CircularLoader.show(context: context);
        var status = await Permission.manageExternalStorage.status;
        if (status.isDenied) {
          status = await Permission.manageExternalStorage.request();
        }

        if (status.isPermanentlyDenied && !UniversalPlatform.isIOS) {
          // Redirect the user to settings if they permanently denied it
          openAppSettings();
        }
        if (status.isGranted || Platform.isIOS) {
          Directory? directory;
          var filePath = "";
          final String filename = '${fileName}_${DateTime.now().millisecondsSinceEpoch}$fileType';

          directory = await getApplicationDocumentsDirectory();
          filePath = '${directory.path}/$filename';

          try {
            if (fileType == ".gif") {
              try {
                File videoFile = File(filePath);
                await videoFile.writeAsBytes(fileBytes!);
                // First verify the file exists
                if (!await videoFile.exists()) {
                  throw Exception("GIF file does not exist at path: $filePath");
                }
                // Ensure the file path is valid
                final String sanitizedPath = filePath.replaceAll(" ", "%20");
                // Add file:// prefix if not present
                final String properPath =
                    sanitizedPath.startsWith('file://') ? sanitizedPath : 'file://$sanitizedPath';
                await ImageGallerySaverPlus.saveFile(properPath,
                    name: filename, isReturnPathOfIOS: Platform.isIOS);
              } catch (e) {
                ToastNew.show(
                    context: context,
                    title: 'Not able to download the file at this moment',
                    type: ToastType.error);
              }
            } else {
              final response = await dio.download(
                url,
                filePath,
                onReceiveProgress: (received, total) {},
              );

              if (response.statusCode == 200) {
                if (fileType == '.mp4') {
                  File videoFile = File(filePath);
                  Uint8List videoBytes = await videoFile.readAsBytes();
                  await ImageGallerySaverPlus.saveFile(filePath,
                      name: filename, isReturnPathOfIOS: Platform.isIOS);
                } else {
                  await ImageGallerySaverPlus.saveFile(response.data.toString(),
                      name: filename, isReturnPathOfIOS: Platform.isIOS);
                }
              }
            }

            CircularLoader.hide();
            ToastNew.show(context: context, title: 'Download completed successfully');
          } on Exception catch (e) {
            CircularLoader.hide();
            ToastNew.show(context: context, title: 'Download failed', type: ToastType.error);
          }
        } else {
          CircularLoader.hide();
          Toast.show(context: context, text: 'Please enable storage permission.');
        }
      }
    }
  }

  Future<Uint8List?> getPdfBytes({required String pdfUrl, required String pdfName}) async {
    // use Uint8List to support both web and mobile
    // as the pdf library doesn't support memory files on web yet
    Log.i("Sharpsell - Loading pdf - $pdfName and $pdfUrl");
    final File? file = await FileStore.contentCache.fetchOrDownload(pdfUrl);
    //TODO PWA-Test
    if (file != null) {
      if (UniversalPlatform.isWeb) {
        downloadedFilePath = file.path;
        return file.readAsBytes();
      } else {
        // Renaming the name to file name which will be visible to the user
        final String path = file.path;
        final lastSeparator = path.lastIndexOf(Platform.pathSeparator);
        final newPath = "${path.substring(0, lastSeparator + 1)}$pdfName.pdf";
        final File renamedFile = await file.rename(newPath);
        Log.i("Sharpsell - Renamed File path - $renamedFile");
        downloadedFilePath = renamedFile.path;
        return renamedFile.readAsBytes();
      }
    } else {
      return null;
    }
  }

  bool checkConnectivity(List<ConnectivityResult> results) {
    return results
        .where(
          (element) => element == ConnectivityResult.wifi || element == ConnectivityResult.mobile,
        )
        .toList()
        .isNotEmpty;
  }

  String formatAmount(dynamic value) {
    if (value.toString().length > 3) {
      final formatter = NumberFormat('#,##,##,000');
      return formatter.format(value);
    } else {
      return value.toString();
    }
  }

  DateTime findLastDateOfMonth(DateTime date) {
    final DateTime firstDayOfNextMonth = DateTime(date.year, date.month + 1, 1);
    final DateTime lastDayOfThisMonth = firstDayOfNextMonth.subtract(Duration(days: 1));
    return lastDayOfThisMonth;
  }

  Future<String?> getTrackableContentUrl({
    required BuildContext context,
    required String shareCtaType,
    String? url,
    Uint8List? file,
    String? fileName,
  }) async {
    final String sourceType = url != null ? "url" : "file";
    String? generatedContentUrl = "";
    CircularLoader.show(context: context);
    await SharpsellApiService()
        .restClient
        .getContentUrl(
            sourceType: sourceType,
            shareCtaType: shareCtaType,
            url: url,
            bytes: file != null ? base64.encode(file) : null,
            fileName: fileName)
        .then((contentUrlResponse) async {
      CircularLoader.hide();
      if (contentUrlResponse.shortUrl != null) {
        generatedContentUrl = contentUrlResponse.shortUrl;
      } else {
        Toast.show(context: context, text: contentUrlResponse.message);
      }
    }).onError((error, stacktrace) {
      CircularLoader.hide();
      Toast.show(context: context, text: error.toString());
    });
    return generatedContentUrl;
  }

  Future<void> shareOrDownload({
    required BuildContext context,
    bool isClipboardContent = false,
    bool isScreenshotDownload = false,
    bool isProspectDataEnabled = false,
    // isConsentMessageProspectEnabled is needed to share a consent message ,
    // when we are sharing pdf directly to prospect without intro message in customer presentation
    bool isConsentMessageProspectEnabled = false,
    bool isWhatsAppShare = false,
    bool isPdfContent = false,
    bool isPosterUrl = false,
    bool isFaqWidget = false,
    bool isPdfGeneration = false,
    bool isBlobUrl = false,
    String? shareText,
    String? featureName,
    String? featureHeading,
    bool isContainsFile = true,
    bool isBase64File = false,
    bool isOpenOnly = false,
    bool skipFirstStepOfWhatsappShare = false,
    bool onlyStep1Required = false,
    String? urlOrClipboardContent,
    Uint8List? pdfData,
    String? subject,
    String? filePathOrBase64File,
    HashMap<String, dynamic>? analyticsEventData,
    String? eventName,
    String? fileName,
    String? phoneNumber,
    Widget? child,
    String secondaryShareText = "",
    ScreenshotController? screenshotController,
    PageController? pageController,
    ScrollController? scrollController,
    double? pageHeight,
    List<ScreenshotController>? screenshotControllers,
    double? pdfHeight,
    double? pdfWidth,
    String? base64ExternalData,
    String? prospectName,
    String? prospectNumber,
    String? loaderMessage,
    bool showWebLoaderInMobile = false,
  }) async {
    String? filePathORBase64File;
    Uint8List? file;
    final bool isTrackableContentEnabled = Sharpsell().getTrackContentEnabled();

    EasyDebounce.debounce(
        'share-or-download-debounce', Duration(milliseconds: isTrackableContentEnabled ? 500 : 0),
        () async {
      // if (!context.mounted) {
      //   context = globalNavigationKey.currentContext!;
      // }
      if (!(analyticsEventData?.containsKey(Analytics.propertyPluginHeader) ?? false)) {
        analyticsEventData?[Analytics.propertyPluginHeader] = getPluginHeader(featureHeading);
      }

      if (!(analyticsEventData?.containsKey(Analytics.propertyPluginName) ?? false)) {
        analyticsEventData?[Analytics.propertyPluginName] = getPluginName(featureHeading);
      }
      if (UniversalPlatform.isWeb) {
        if (isScreenshotDownload && screenshotController != null) {
          file =
              await ScreenshotCapture.captureWeb(controller: screenshotController, pixelRatio: 4);
        } else if (isPdfContent) {
          if (pdfData == null) {
            file = await getPdfBytes(pdfUrl: urlOrClipboardContent ?? '', pdfName: fileName ?? '');
          } else {
            file = pdfData;
          }
        } else if (isFaqWidget) {
          file = await ScreenshotCapture.captureWidgetInWeb(child: child!, pixelRatio: 4);
        } else if (isPdfGeneration) {
          CircularLoaderForDownload.show(context: context, message: loaderMessage);
          file = await PdfGeneratorWeb().generatePageViewPdf(
            pageController: pageController,
            scrollController: scrollController,
            pageHeight: pageHeight,
            screenshotControllers: screenshotControllers!,
            context: context,
            fileName: fileName ?? '',
            pdfHeight: pdfHeight ?? 0,
            pdfWidth: pdfWidth ?? 0,
            isOpenOnly: isOpenOnly,
            shareToWhatsapp: isWhatsAppShare,
            phone: phoneNumber,
          );
          CircularLoaderForDownload.hide();

          /// We are returning here in case of browser web so that it doesn't trigger the share functions below as its part is done till here. [PdfGeneratorWeb.generatePageViewPdf] will be triggered download for browser web
          // if (ActionIntent.isNotPWA()) {
          //   return;
          // }
        } else if (urlOrClipboardContent != null && isBlobUrl) {
          if (isTrackableContentEnabled) {
            final String? trackableContentUrl = await getTrackableContentUrl(
                context: context,
                shareCtaType: "copy_url",
                url: urlOrClipboardContent!.replaceAll('blob:', ''),
                file: file,
                fileName: fileName);
            if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
              urlOrClipboardContent = trackableContentUrl;
              analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
              analyticsEventData?[Analytics.propertyProspectDataFlag] =
                  isProspectDataEnabled.toString();
            } else {
              sendContentGenerationFailedEvent(
                  context: context, eventName: eventName ?? '', eventProperty: analyticsEventData);
              return;
            }
            if (context.isMobileOrTabletBrowser) {
              if (isProspectDataEnabled) {
                shareText = urlOrClipboardContent;
              } else {
                ActionIntent.shareText(context: context, text: urlOrClipboardContent);
              }
            } else {
              Clipboard.setData(ClipboardData(text: urlOrClipboardContent ?? ""));
              ToastNew.show(context: context, title: 'Text copied to clipboard.');
            }
          }
          if (featureName == "external_plugin") {
            context.analytics.sendEvent(
                eventName ??
                    (context.isDesktopBrowser
                        ? Analytics.eventApplinkDownloadEvent
                        : Analytics.eventApplinkShareViaEvent),
                analyticsEventData);
          }

          if (eventName != Analytics.eventSbShare) {
            sendTrackableContentEvents(
                context: context, eventName: eventName ?? '', eventProperty: analyticsEventData);
          }
          if (!isTrackableContentEnabled) {
            if (context.isMobileOrTabletBrowser) {
              if (!isProspectDataEnabled) {
                await ActionIntent.shareFile(
                  filePathOrBase64File:
                      filePathORBase64File ?? filePathOrBase64File ?? file.toBase64,
                  subject: subject,
                  text: shareText,
                  isBase64File: isBase64File,
                  fileName: fileName ?? '',
                );
              }
            } else {
              ActionIntent.downloadLocalFileForWeb(
                  context: context, file: file, fileName: fileName);
            }
          }
        } else if (base64ExternalData != null) {
          final UriData? data = Uri.parse(base64ExternalData).data;
          file = data!.contentAsBytes();
        } else if (isPosterUrl) {
          final File? dataFile = await FileStore.contentCache.download(urlOrClipboardContent!);
          if (dataFile != null) {
            file = await dataFile.readAsBytes();
          }
        }
      }
      if (context.isBrowser) {
        if (isClipboardContent) {
          if (isTrackableContentEnabled) {
            final String? trackableContentUrl = await getTrackableContentUrl(
                context: context, shareCtaType: "copy_url", url: urlOrClipboardContent);
            if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
              urlOrClipboardContent = trackableContentUrl;
              analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
              analyticsEventData?[Analytics.propertyProspectDataFlag] =
                  isProspectDataEnabled.toString();
              if (eventName != Analytics.eventSbShare) {
                sendTrackableContentEvents(
                    context: context,
                    eventName: eventName ?? '',
                    eventProperty: analyticsEventData);
              }
            } else {
              sendContentGenerationFailedEvent(
                  context: context, eventName: eventName ?? '', eventProperty: analyticsEventData);
              return;
            }
          }
          if (context.isMobileOrTabletBrowser) {
            if (isProspectDataEnabled) {
              shareText = urlOrClipboardContent;
            } else {
              ActionIntent.shareText(context: context, text: urlOrClipboardContent);
            }
          } else {
            Clipboard.setData(ClipboardData(text: urlOrClipboardContent ?? ""));
            ToastNew.show(context: context, title: 'Text copied to clipboard.');
          }
          if (eventName == Analytics.eventSbShare) {
            sendEventSbShare(
                context: context,
                analyticsEventData: analyticsEventData,
                prospectName: prospectName ?? "",
                prospectNumber: prospectNumber ?? "");
          } else if (featureName == "external_plugin") {
            context.analytics.sendEvent(
              eventName ??
                  (context.isDesktopBrowser
                      ? Analytics.eventApplinkDownloadEvent
                      : Analytics.eventApplinkShareViaEvent),
              analyticsEventData,
            );
          } else if (context.isMobileOrTabletBrowser &&
              !isProspectDataEnabled &&
              (eventName ?? "").isNotEmpty) {
            context.analytics.sendEvent(eventName!, analyticsEventData);
          }
        } else if (file != null) {
          if (isTrackableContentEnabled) {
            final String? trackableContentUrl = await getTrackableContentUrl(
                context: context, shareCtaType: "copy_url", file: file, fileName: fileName);
            if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
              urlOrClipboardContent = trackableContentUrl;
              analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
              analyticsEventData?[Analytics.propertyProspectDataFlag] =
                  isProspectDataEnabled.toString();
              if (eventName != Analytics.eventSbShare) {
                sendTrackableContentEvents(
                    context: context,
                    eventName: eventName ?? '',
                    eventProperty: analyticsEventData);
              }
            } else {
              sendContentGenerationFailedEvent(
                  context: context, eventName: eventName ?? '', eventProperty: analyticsEventData);
              return;
            }
            if (context.isMobileOrTabletBrowser) {
              if (!isProspectDataEnabled) {
                ActionIntent.shareText(context: context, text: urlOrClipboardContent);
              }
            } else {
              Clipboard.setData(ClipboardData(text: urlOrClipboardContent ?? ""));
              ToastNew.show(context: context, title: 'Text copied to clipboard.');
              return;
            }
          }
          if (featureName == "external_plugin") {
            context.analytics
                .sendEvent(eventName ?? Analytics.eventApplinkDownloadEvent, analyticsEventData);
          } else if (eventName == Analytics.eventSbShare) {
            sendEventSbShare(
                context: context,
                analyticsEventData: analyticsEventData,
                prospectName: prospectName ?? "",
                prospectNumber: prospectNumber ?? "");
          } else if (context.isMobileOrTabletBrowser &&
              (eventName ?? "").isNotEmpty &&
              !isProspectDataEnabled) {
            context.analytics.sendEvent(eventName!, analyticsEventData);
          }
          if (!isTrackableContentEnabled) {
            if (context.isMobileOrTabletBrowser) {
              if (!isProspectDataEnabled) {
                await ActionIntent.shareFile(
                  filePathOrBase64File:
                      filePathORBase64File ?? filePathOrBase64File ?? file.toBase64,
                  subject: subject,
                  text: shareText,
                  isBase64File: isBase64File,
                  fileName: fileName ?? '',
                );
              }
            } else {
              ActionIntent.downloadLocalFileForWeb(
                  context: context, file: file, fileName: fileName);
            }
          }
        }
        if (isProspectDataEnabled && context.isMobileOrTabletBrowser) {
          await ShareAndDataCollectionWidget.show(
              context: context,
              isWhatsappShare: false,
              isProspectDataEnabled: isProspectDataEnabled,
              filePathORBase64File: isClipboardContent
                  ? urlOrClipboardContent ?? ''
                  : filePathORBase64File ?? filePathOrBase64File ?? file.toBase64,
              shareText: (shareText ?? '').isNotEmpty
                  ? StringHelper.getFormattedTextForSharing(shareText!)
                  : '',
              featureName: featureName ?? '',
              featureHeading: featureHeading,
              isContainsFile: isContainsFile && !isTrackableContentEnabled,
              url: (urlOrClipboardContent ?? '').isNotEmpty
                  ? StringHelper.getFormattedTextForSharing(urlOrClipboardContent!)
                  : '',
              isBase64File: isBase64File,
              analyticsEventData: analyticsEventData,
              fileName: fileName ?? '',
              eventName: eventName,
              secondaryShareText: secondaryShareText,
              skipFirstStepOfWhatsappShare:
                  skipFirstStepOfWhatsappShare && !isTrackableContentEnabled,
              onlyStep1Required: onlyStep1Required || isTrackableContentEnabled,
              prospectName: prospectName,
              prospectNumber: prospectNumber,
              isClipboardContent: isClipboardContent,
              isExternalPluginProspectDataCollectionOn:
                  featureName == "external_plugin" && isProspectDataEnabled,
              isInsightProspectDataCollectionOn: featureName ==
                      context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.insight_viewer)
                          .heading &&
                  (featureName != null && featureName.isNotEmpty) &&
                  isProspectDataEnabled);
        }
      } else {
        if (showWebLoaderInMobile) {
          CircularLoaderForDownload.show(context: context, message: loaderMessage);
        } else {
          /* Root Cause: In iOS and android SDK mode, sharing functionality fails due to
            attempting to access a non-existent Overlay widget in the widget tree.
            This check prevents the app from crashing in such scenarios. */
          if (Config.isSdk) {
            /* Use maybeOf() instead of of() to safely check for Overlay existence.
             - maybeOf(): Returns null if no Overlay exists */
            if (Overlay.maybeOf(context) != null) {
              CircularLoader.show(context: context);
            } else {
              Log.e('Sharpsell - Overlay context is null so not showing loader');
            }
          } else {
            CircularLoader.show(context: context);
          }
        }
        if (context.isPWA) {
          if ((isScreenshotDownload && file != null) || isPdfGeneration) {
            filePathORBase64File = file.toBase64;
          } else if (isPdfContent) {
            if (pdfData == null) {
              filePathORBase64File = file.toBase64;
            } else {
              filePathORBase64File = pdfData.toBase64;
            }
          }
        } else {
          if (isScreenshotDownload) {
            final String folder = await FileStore.getGeneratedPdfPath(
              fileName: '',
            );
            if (screenshotController != null) {
              filePathORBase64File = await ScreenshotCapture.capture(
                controller: screenshotController,
                dirPath: folder,
                fileName: fileName ?? '',
              );
            } else {
              print(">>>>>>>> screenshot");
              filePathORBase64File = await ScreenshotCapture.captureWidget(
                dirPath: folder,
                fileName: fileName ?? '',
                child: child!,
              );
            }
          } else if (isPdfContent) {
            File? file;
            if (pdfData == null) {
              file = await FileStore.cache.fetchOrDownload(urlOrClipboardContent ?? '');
            } else {
              final tempDir = await getTemporaryDirectory();
              file = await File('${tempDir.path}/temp.pdf').create();
              file.writeAsBytesSync(pdfData);
            }

            file = await PdfShareHelper.changeFileNameOnly(file!, fileName ?? '');
            filePathORBase64File = file.path;
          } else if (isPdfGeneration) {
            filePathORBase64File = await FileStore.getGeneratedPdfPath(fileName: fileName ?? '');
            final File pdf = await PdfGenerator.generatePageViewPdf(
              scrollController: scrollController,
              pageHeight: pageHeight,
              pageController: pageController,
              screenshotControllers: screenshotControllers!,
              pdfPath: filePathORBase64File!,
              screenShotDelay: Duration.zero,
            );
          } else if (base64ExternalData != null) {
            final bytes = base64Decode(base64ExternalData.split(",")[1].replaceAll('\n', ''));
            final output = UniversalPlatform.isIOS
                ? await getApplicationDocumentsDirectory()
                : await getExternalStorageDirectory();
            File file = File("${output!.path}/$fileName");
            await file.writeAsBytes(bytes.buffer.asUint8List());
            filePathORBase64File = file.path;
          } else if (isPosterUrl) {
            final File? dataFile = await FileStore.contentCache.download(urlOrClipboardContent!);
            if (dataFile != null) {
              final output = UniversalPlatform.isIOS
                  ? await getApplicationDocumentsDirectory()
                  : await getExternalStorageDirectory();
              File file = File("${output!.path}/$fileName");
              await file.writeAsBytes(await dataFile.readAsBytes());
              filePathORBase64File = file.path;
            }
          }
        }
        if (showWebLoaderInMobile) {
          CircularLoaderForDownload.hide();
        } else {
          CircularLoader.hide();
        }
        if (isWhatsAppShare || isProspectDataEnabled) {
          if (isTrackableContentEnabled) {
            final String? trackableContentUrl = await getTrackableContentUrl(
                context: context,
                shareCtaType: isWhatsAppShare ? "whatsapp_share" : "share",
                url: urlOrClipboardContent,
                file: urlOrClipboardContent == null
                    ? await File(
                        isClipboardContent
                            ? urlOrClipboardContent ?? ''
                            : filePathORBase64File ?? '',
                      ).readAsBytes()
                    : null,
                fileName: fileName);
            if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
              shareText = shareText != null && !shareText!.contains('https')
                  ? '$shareText\n$trackableContentUrl'
                  : trackableContentUrl;
              urlOrClipboardContent =
                  urlOrClipboardContent != null && !urlOrClipboardContent!.contains('https')
                      ? '$urlOrClipboardContent\n$trackableContentUrl'
                      : shareText;
              analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
              analyticsEventData?[Analytics.propertyProspectDataFlag] =
                  isProspectDataEnabled.toString();
            } else {
              sendContentGenerationFailedEvent(
                  context: context, eventName: eventName ?? '', eventProperty: analyticsEventData);
              return;
            }
          }
          await ShareAndDataCollectionWidget.show(
            context: context,
            isWhatsappShare: isWhatsAppShare,
            isProspectDataEnabled: isProspectDataEnabled,
            filePathORBase64File:
                isClipboardContent ? urlOrClipboardContent ?? '' : filePathORBase64File ?? '',
            shareText: (shareText ?? '').isNotEmpty
                ? StringHelper.getFormattedTextForSharing(shareText!)
                : '',
            featureName: featureName ?? '',
            featureHeading: featureHeading,
            isContainsFile: isContainsFile && !isTrackableContentEnabled,
            url: (urlOrClipboardContent ?? '').isNotEmpty
                ? StringHelper.getFormattedTextForSharing(urlOrClipboardContent!)
                : '',
            isBase64File: isBase64File,
            analyticsEventData: analyticsEventData,
            fileName: fileName ?? '',
            eventName: eventName,
            secondaryShareText: secondaryShareText,
            skipFirstStepOfWhatsappShare:
                skipFirstStepOfWhatsappShare && !isTrackableContentEnabled,
            onlyStep1Required: onlyStep1Required || isTrackableContentEnabled,
            prospectName: prospectName,
            prospectNumber: prospectNumber,
            isClipboardContent: isClipboardContent,
            isExternalPluginProspectDataCollectionOn:
                featureName == "external_plugin" && isProspectDataEnabled,
            isInsightProspectDataCollectionOn: featureName ==
                    context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.insight_viewer).heading &&
                (featureName != null && featureName.isNotEmpty) &&
                isProspectDataEnabled,
          );
        } else {
          if (isClipboardContent) {
            String? shareContent = urlOrClipboardContent;
            if (isTrackableContentEnabled) {
              final String? trackableContentUrl = await getTrackableContentUrl(
                  context: context, shareCtaType: "share", url: shareContent);
              if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
                shareContent = shareText != null && !shareText!.contains('https')
                    ? '$shareText\n$trackableContentUrl'
                    : trackableContentUrl;
                analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
                analyticsEventData?[Analytics.propertyProspectDataFlag] =
                    isProspectDataEnabled.toString();
                if (eventName != Analytics.eventSbShare) {
                  sendTrackableContentEvents(
                      context: context,
                      eventName: eventName ?? '',
                      eventProperty: analyticsEventData);
                }
              } else {
                sendContentGenerationFailedEvent(
                    context: context,
                    eventName: eventName ?? '',
                    eventProperty: analyticsEventData);
                return;
              }
            }
            if (eventName == Analytics.eventSbShare) {
              sendEventSbShare(
                  context: context,
                  analyticsEventData: analyticsEventData,
                  prospectName: "",
                  prospectNumber: "");
            }
            if (featureName == "external_plugin") {
              context.analytics.sendEvent(
                eventName ??
                    (context.isDesktopBrowser
                        ? Analytics.eventApplinkDownloadEvent
                        : Analytics.eventApplinkShareViaEvent),
                analyticsEventData,
              );
            }
            if (featureName != null &&
                featureName.isNotEmpty &&
                featureName ==
                    context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.insight_viewer).heading) {
              context.analytics.sendEvent(
                eventName ?? "share_content",
                analyticsEventData,
              );
            }
            var innerContext = context;
            String consentTextMessage = '';
            if (consentMessage().isNotEmpty) {
              final String consentMsg = await appendConsentMessageInShareTextIfRequired(
                isProspectDataCollectionEnabled: isConsentMessageProspectEnabled,
                prospectNumber: prospectNumber ?? '',
                context: context,
              );
              consentTextMessage = consentMsg;
              // updating context with global context here, so if the context is disposed in await then it will use the global context
              innerContext = globalNavigationKey.currentContext!;
            }

            await ActionIntent.shareText(
                context: innerContext, text: "$shareContent $consentTextMessage");
          } else {
            if (isTrackableContentEnabled) {
              final String? trackableContentUrl = await getTrackableContentUrl(
                  context: context,
                  shareCtaType: "share",
                  file: await File(filePathORBase64File ?? filePathOrBase64File!).readAsBytes(),
                  fileName: fileName);
              if (trackableContentUrl != null && trackableContentUrl.isNotEmpty) {
                shareText = shareText != null && !shareText!.contains('https')
                    ? '$shareText\n$trackableContentUrl'
                    : trackableContentUrl;
                analyticsEventData?[Analytics.propertyGeneratedUrl] = trackableContentUrl;
                analyticsEventData?[Analytics.propertyProspectDataFlag] =
                    isProspectDataEnabled.toString();
                if (eventName != Analytics.eventSbShare) {
                  sendTrackableContentEvents(
                      context: context,
                      eventName: eventName ?? '',
                      eventProperty: analyticsEventData);
                }
              } else {
                sendContentGenerationFailedEvent(
                    context: context,
                    eventName: eventName ?? '',
                    eventProperty: analyticsEventData);
                return;
              }
            }
            if (featureName == "external_plugin") {
              context.analytics
                  .sendEvent(eventName ?? Analytics.eventApplinkDownloadEvent, analyticsEventData);
            }
            if (eventName == Analytics.eventSbShare) {
              sendEventSbShare(
                  context: context,
                  analyticsEventData: analyticsEventData,
                  prospectName: "",
                  prospectNumber: "");
            }
            if (featureName != null &&
                featureName.isNotEmpty &&
                featureName ==
                    context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.insight_viewer).heading) {
              context.analytics.sendEvent(
                eventName ?? "share_content",
                analyticsEventData,
              );
            }
            var innerContext = context;
            String consentTextMessage = '';
            if (consentMessage().isNotEmpty) {
              final String consentMsg = await appendConsentMessageInShareTextIfRequired(
                isProspectDataCollectionEnabled: isConsentMessageProspectEnabled,
                prospectNumber: phoneNumber ?? '',
                context: context,
              );
              consentTextMessage = consentMsg;
              // updating context with global context here, so if the context is disposed in await then it will use the global context
              innerContext = globalNavigationKey.currentContext!;
            }
            final shareTextMessage = (shareText ?? '').isNotEmpty
                ? secondaryShareText.isNotEmpty
                    ? '${StringHelper.getFormattedTextForSharing(shareText!)} \n\n $secondaryShareText $consentTextMessage'
                    : '${StringHelper.getFormattedTextForSharing(shareText!)} $consentTextMessage'
                : '';
            if (isTrackableContentEnabled) {
              await ActionIntent.shareText(context: innerContext, text: shareTextMessage);
            } else {
              await ActionIntent.shareFile(
                filePathOrBase64File: filePathORBase64File ?? filePathOrBase64File,
                subject: subject,
                text: shareTextMessage,
                isBase64File: isBase64File,
                fileName: fileName ?? '',
              );
            }
          }
        }
      }
    });
  }

  void sendTrackableContentEvents(
      {required BuildContext context,
      required String eventName,
      required HashMap<String, dynamic>? eventProperty}) {
    context.analytics.sendEvent(eventName, eventProperty);
  }

  void sendContentGenerationFailedEvent(
      {required BuildContext context,
      required String eventName,
      required HashMap<String, dynamic>? eventProperty}) {
    eventProperty?[Analytics.eventName] = eventName;
    context.analytics.sendEvent(Analytics.eventContentGenerationFailed, eventProperty);
  }

  void sendEventSbShare({
    required HashMap<String, dynamic>? analyticsEventData,
    required String prospectName,
    required String prospectNumber,
    required BuildContext context,
  }) {
    MFSalesBundleAnalytics(context.analytics).sendSbShare(
      category: (analyticsEventData?["category"] as String?) ?? "",
      subCategory: (analyticsEventData?["subCategory"] as String?) ?? "",
      productName: (analyticsEventData?["productName"] as String?) ?? "",
      pageType: (analyticsEventData?["pageType"] as SbPageType?) ?? SbPageType.none,
      pageName: (analyticsEventData?["pageName"] as String?) ?? "",
      shareType: analyticsEventData?["shareType"] as SbShareType,
      shareContentName: (analyticsEventData?["shareContentName"] as String?) ?? "",
      shareContentType: (analyticsEventData?["shareContentType"] as String?) ?? "",
      generatedUrl: (analyticsEventData?[Analytics.propertyGeneratedUrl] as String?) ?? "",
      prospectDataFlag: (analyticsEventData?[Analytics.propertyProspectDataFlag] as String?) ?? "",
      prospectName: prospectName,
      prospectNumber: prospectNumber,
    );
  }

  String getPluginHeader(String? widgetName) {
    final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
    if (loginResponse != null) {
      final List<ActivePlugin?> plugin =
          loginResponse.activePlugins.where((element) => element?.name == widgetName).toList();
      if (plugin.isNotEmpty) {
        if (plugin.first != null) {
          return plugin.first?.heading ?? "";
        }
      }
    }
    return "";
  }

  String getPluginName(String? widgetName) {
    final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
    if (loginResponse != null) {
      final List<ActivePlugin?> plugin =
          loginResponse.activePlugins.where((element) => element?.name == widgetName).toList();
      if (plugin.isNotEmpty) {
        if (plugin.first != null) {
          return plugin.first?.name ?? "";
        }
      }
    }
    return "";
  }

  String getFileExtensionFromBase64(String base64String) {
    final parts = base64String.split(RegExp(r'/|;'));
    if (parts.length >= 2) {
      return parts[1];
    }
    return '';
  }

  static bool shouldHandleError(error, BuildContext context) {
    if (error is DioException) {
      if (error.response?.data != null) {
        if (error.response?.data['message'] != null) {
          ToastNew.show(
              context: context,
              title: error.response!.data['message'].toString(),
              type: ToastType.error);
          return false;
        }
      }
    }
    ToastNew.show(
        context: context,
        title: SharpsellStringConstants.defaultAPIErrorMessage,
        type: ToastType.error);
    return true;
  }

  static void showError(ErrorData? errorData, BuildContext context) {
    if (errorData != null) {
      if (errorData?.errors.isNotEmpty ?? false) {
        String message = errorData?.errors[0].error ?? "";
        ToastNew.show(context: context, title: message, type: ToastType.error);
        return;
      }
    }
    ToastNew.show(
        context: context,
        title: SharpsellStringConstants.defaultAPIErrorMessage,
        type: ToastType.error);
  }

  bool shouldShowBackButton(BuildContext context) {
    // Get value from shared preference
    bool showBackButtonFromPref = SharpsellPreference().shouldShowAppBarBackButton;

    // Check route stack state
    try {
      final router = GoRouter.of(context);

      // Case 1: Only one route in the stack (current route)
      // This happens when web app is opened directly to a specific URL
      if (!context.canPop()) {
        // Only show if shared pref is true (already checked above)
        return showBackButtonFromPref;
      }

      // Get all route matches in the stack
      final matches = router.routerDelegate.currentConfiguration.matches;

      // Case 2: Two routes in the stack (home + current route)
      if (matches.length == 2) {
        // If shared pref flag is false, don't show back button
        // if (!showBackButtonFromPref) {
        //   return false;
        // }

        // Get the first/root route in the stack (should be home)
        final firstMatch = matches.first;
        final String? rootRoute = firstMatch.matchedLocation;

        // Check if root route is home screen
        final bool isRootHome = rootRoute == '/${AppRouter.home}' ||
            rootRoute == '/${AppRouter.home}/' ||
            rootRoute?.endsWith('/${AppRouter.home}') == true ||
            rootRoute?.contains('/${AppRouter.home}') == true;

        // Show back button only if root is home and shared pref is true
        if (isRootHome) {
          return showBackButtonFromPref;
        } else {
          return true;
        }
      }

      // More than 2 routes or root is not home - show back button
      return true;
    } catch (e, stackTrace) {
      // If any error occurs, default to not showing back button
      SentryService().captureException(e, stackTrace: stackTrace, tag: FeatureTag.deeplink);
      return false;
    }
  }
}
