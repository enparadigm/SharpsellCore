import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_html/js.dart' as js;
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';

/// Callback type for failure events
/// Parameter: error message
typedef UrlOpenFailureCallback = void Function(dynamic error);

class ActionIntent {
  static Future<void> openFile({
    required String? filePath,
    String? type,
    String dataMissingError = 'Something went wrong. Please try again!!',
    String appMissingError = 'No application found to open this file',
  }) async {
    final BuildContext? context = globalNavigationKey.currentContext;
    try {
      if (filePath == null || filePath.isEmpty) {
        Log.e("Sharpsell - Fail path is null or empty -  $filePath");
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(dataMissingError)),
          );
        }
      } else {
        final OpenResult res = await OpenFile.open(filePath,type: type);
        /* iOS Specific
           open_file lib pushes the navigation controller if parent app push the flutter vc
           because of that  navigation bar shown on top of flutter navigation bar
           so,hiding the native navigation bar for iOS
          * */
        if (Platform.isIOS && Config.isSdk) {
          Log.e("Sharpsell - Hiding iosnav bar");
          NativeChannel.hideiOSNavigationBar();
        }
        if (res.type != ResultType.done) {
          Log.e("Sharpsell - failed to open $appMissingError");
          if (context != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(appMissingError)),
            );
          }
        }
      }
    } catch (e) {
      Log.e("Sharpsell - Open file error - $e");
      if (context != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Something went wrong. Please try again!!'),
          ),
        );
      }
    }
  }

  static Future<void> openUrl({
    required BuildContext context,
    required String? url,
    String dataMissingError = 'Something went wrong. Please try again!!',
    String appMissingError = 'No application found to open this file',
    UrlOpenFailureCallback? onFailure,
  }) async {
    try {
      if (url == null || url.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(dataMissingError)),
        );
        if (onFailure != null) {
          onFailure('URL is null or empty');
        }
      } else {
        if (context.isPWA) {
          pwaOpenURL(url);
        } else {
          await launchUrl(Uri.parse(url),
              mode: LaunchMode.externalApplication);
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No application found to open this file')),
      );
      Log.e(e);
      if (onFailure != null) {
        onFailure(e);
      }
    }
  }

  static Future<void> shareFile({
    required String? filePathOrBase64File,
    String? text,
    String? subject,
    bool isBase64File = false,
    required String? fileName,
  }) async {
    try {
      final BuildContext? context = globalNavigationKey.currentContext;
      if (filePathOrBase64File == null || filePathOrBase64File.isEmpty) {
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Something went wrong. Please try again!!'),
            ),
          );
        }
      } else {
        Rect? iPadSharePosition;
        if (context != null) {
          final box = MediaQuery.of(context);
          iPadSharePosition = Rect.fromLTRB(
            0,
            (box.size.height ?? 0) / 2,
            (box.size.width ?? 0) / 2.5,
            0,
          );
        }
        // share_plus 13 rejects "" for text and subject. Null omits the field.
        String? shareField(String? value) =>
            (value != null && value.trim().isNotEmpty) ? value : null;

        if (UniversalPlatform.isIOS) {
          await SharePlus.instance.share(
            ShareParams(
              files: [XFile(filePathOrBase64File)],
              text: shareField(text),
              subject: shareField(subject),
              sharePositionOrigin: iPadSharePosition,
            ),
          );
          return;
        } else if (isPWA()) {
          sharePWAFile(
              base64File: filePathOrBase64File,
              fileName: fileName,
              shareText: text);
        } else if (isMobileOrTabletBrowser()) {
          shareOnWeb(
            context: context!,
            filePathOrBase64File: filePathOrBase64File,
            fileName: fileName,
            iPadSharePosition: iPadSharePosition,
          );
        } else {
          await SharePlus.instance.share(
            ShareParams(
              files: [XFile(filePathOrBase64File)],
              text: shareField(text),
              subject: shareField(subject),
              sharePositionOrigin: iPadSharePosition,
            ),
          );
        }
      }
    } catch (e) {
      if (globalNavigationKey.currentContext != null &&
          e.runtimeType != PlatformException &&
          !e.toString().contains('prior share-sheet did not call back') &&
          !e.toString().toLowerCase().contains("aborterror")) {
        ScaffoldMessenger.of(globalNavigationKey.currentContext!).showSnackBar(
          const SnackBar(
              content: Text('Something went wrong. Please try again!!')),
        );
      }
      Log.e("Sharpsell - Error while sharing - $e");
    }
  }

  static Future<void> shareText({
    required BuildContext context,
    required String? text,
  }) async {
    try {
      if (text == null || text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Something went wrong. Please try again!!')),
        );
      } else {
        if (context.isPWA) {
          pwaShareText(text: text);
        } else if (isMobileOrTabletBrowser()) {
          SharePlus.instance.share(ShareParams(text: text, subject: ""));
        } else {
          final box = MediaQuery.of(context);
          final iPadSharePosition = Rect.fromLTRB(
            0,
            (box.size.height ?? 0) / 2,
            (box.size.width ?? 0) / 2.5,
            0,
          );
          SharePlus.instance.share(
              ShareParams(text: text, sharePositionOrigin: iPadSharePosition));
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Something went wrong. Please try again!!')),
      );
      Log.e(e);
    }
  }

  static Future<void> shareFileToWhatsappContact({
    required BuildContext context,
    required String filePathOrBase64File,
    String? text,
    String? phone,
    bool isBase64File = false,
    required String fileName,
  }) async {
    try {
      if (filePathOrBase64File.isEmpty) {
        Log.e("File path is empty");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Something went wrong. Please try again!!'),
          ),
        );
      } else if (context.isPWA) {
        sharePWAWhatsapp(
          context,
          base64File: filePathOrBase64File,
          phoneNumber: phone,
          fileName: fileName,
          shareText: text,
        );
      } else if (isMobileOrTabletBrowser()) {
        shareOnWeb(
            context: context,
            phone: phone,
            filePathOrBase64File: filePathOrBase64File,
            fileName: fileName);
      } else {
        await NativeChannel.shareToWhatsappContact(
          context: context,
          filePath: filePathOrBase64File,
          phone: phone,
          shareText: text,
        );
      }
    } catch (e, stacktrace) {
      Log.e("Whatsapp share failed.", e, stacktrace);
      if (e is PlatformException && e.code == "AppNotFound") {
        Toast.show(
          context: context,
          duration: const Duration(seconds: 4),
          text: 'Whatsapp is not installed on this device.',
        );
      } else {
        Log.e("Sharpsell - Error in opening an whatsapp from sharpsell - $e");
        Toast.show(
          context: context,
          duration: const Duration(seconds: 4),
          text: 'Something went wrong. Please try again!!',
        );
      }
    }
  }

  static Future<void> openUrlInApp({
    required BuildContext context,
    required String? url,
    String dataMissingError = 'Something went wrong. Please try again!!',
    String appMissingError = 'No application found to open this file',
  }) async {
    if (context.isPWA) {
      openUrl(context: context, url: url);
    } else {
      try {
        if (url == null || url.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(dataMissingError)),
          );
        } else {
          String link = url;
          if (!link.startsWith('http')) {
            link = "https://$link";
          }
          if (UniversalPlatform.isWeb) {
            await launchUrl(Uri.parse(link));
          } else {
            await ChromeSafariBrowser().open(
              url: WebUri(link),
              settings: ChromeSafariBrowserSettings(
                toolbarBackgroundColor: context.theme.white,
                preferredBarTintColor: context.theme.white,
                preferredControlTintColor: context.theme.black,
              ),
            );
          }
        }
      } catch (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(appMissingError)));
        Log.e(e);
      }
    }
  }

  static Future<void> downloadFileForWeb({
    required BuildContext context,
    required String? data,
    required String? filename,
    String errorMsg = 'Something went wrong. Please try again!!',
  }) async {
    try {
      if (data == null || data.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMsg)));
      } else {
        final touchPoints = html.window.navigator.maxTouchPoints ?? 0;
        final userAgent = html.window.navigator.userAgent.toLowerCase();
        final isIOS = userAgent.contains('ipad') ||
            userAgent.contains('iphone') ||
            userAgent.contains('ipod') ||
            // for iPad pro and iPad air
            (userAgent.contains('macintosh') && touchPoints > 0);
        if (isIOS) {
          final xhr = html.HttpRequest();
          xhr.open('GET', data);
          xhr.responseType = 'blob';

          xhr.onLoad.listen((event) {
            final blob = xhr.response as html.Blob;
            final url = html.Url.createObjectUrlFromBlob(blob);
            final anchor = html.AnchorElement()
              ..href = url
              ..download = filename
              ..style.display = 'none'
              ..setAttribute('download', filename ?? "");

            html.document.body?.append(anchor);
            anchor.click();

            // Clean up
            html.document.body?.children.remove(anchor);
            html.Url.revokeObjectUrl(url);
          });

          xhr.send();
        } else {
          final html.AnchorElement anchorElement =
              html.AnchorElement(href: data);
          anchorElement.target = "blank";
          anchorElement.download = filename;
          html.document.body!.append(anchorElement);
          anchorElement
            ..click()
            ..remove();
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMsg)));
      Log.e(e);
    }
  }

  static Future<void> shareOnWeb(
      {required BuildContext context,
      required String filePathOrBase64File,
      String? phone,
      Rect? iPadSharePosition,
      bool isBase64File = false,
      String? fileName}) async {
    if (CommwizShareConfigHelper.isShareEnabled) {
      await _openCommwizShareOnWeb(
        context: context,
        filePathOrBase64File: filePathOrBase64File,
        fileName: fileName,
      );
      return;
    }
    final shouldShare = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return PointerInterceptor(
          child: AlertDialog(
            title: const Text("Share File"),
            content: const Text("Would you like to share this file?"),
            actions: [
              SharpsellButton(
                label: 'Cancel',
                hierarchy: ButtonHierarchy.grey,
                onPressed: () =>
                    Navigator.of(context).pop(false), // User cancels
              ),
              SharpsellButton(
                label: 'Share',
                hierarchy: ButtonHierarchy.text,
                onPressed: () =>
                    Navigator.of(context).pop(true), // User confirms
              ),
            ],
          ),
        );
      },
    );
    if (shouldShare ?? false) {
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              base64.decode(filePathOrBase64File),
              name: fileName ?? "Content",
            )
          ],
          sharePositionOrigin: iPadSharePosition,
        ),
      );
    }
  }

  /// Opens CommWiz instead of the web "Share File" confirmation dialog.
  static Future<void> _openCommwizShareOnWeb({
    required BuildContext context,
    required String filePathOrBase64File,
    String? fileName,
  }) async {
    String encoded = filePathOrBase64File.trim();
    if (encoded.contains(',')) {
      encoded = encoded.split(',').last;
    }
    if (encoded.isEmpty) {
      Log.e('Sharpsell - CommWiz web share skipped: empty file bytes');
      return;
    }
    try {
      final Uint8List bytes = Uint8List.fromList(base64.decode(encoded));
      if (bytes.isEmpty) {
        Log.e('Sharpsell - CommWiz web share skipped: decoded file is empty');
        return;
      }
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: '',
          contentType: CommwizShareContent.typeFromFileName(
            fileName ?? '',
            fallback: CommwizShareContentType.document,
          ),
          previewBytes: bytes,
        ),
      );
    } catch (e, stack) {
      Log.e('Sharpsell - CommWiz web share failed to decode file - $e', e, stack);
    }
  }

  /// Triggers a browser download from in-memory bytes (vCard, etc.).
  static Future<void> downloadBytesForWeb({
    required List<int> bytes,
    required String fileName,
    String mimeType = 'application/octet-stream',
  }) async {
    final html.Blob blob = html.Blob([bytes], mimeType);
    await downloadPdfForWeb(blob: blob, fileName: fileName);
  }

  static Future<void> downloadPdfForWeb({
    required html.Blob blob,
    required String fileName,
    double pdfHeight = 0.0,
    double pdfWidth = 0.0,
    bool isOpenOnly = false,
  }) async {
    if (!isOpenOnly) {
      final anchor =
          html.AnchorElement(href: html.Url.createObjectUrlFromBlob(blob))
            ..target = 'blank'
            ..download = fileName;
      html.document.body!.append(anchor);
      anchor
        ..click()
        ..remove();
    } else {
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.document.createElement('a') as html.AnchorElement;
      anchor.target = '_blank';
      anchor.href = url;
      anchor.style.display = 'none';
      html.document.body!.children.add(anchor);
      anchor.click();
      html.document.body!.children.remove(anchor);
      html.Url.revokeObjectUrl(url);
    }
  }

  static Future<void> downloadLinkForWeb({
    required BuildContext context,
    required String? url,
    String? fileName,
    String errorMsg = 'Something went wrong. Please try again!!',
  }) async {
    try {
      if (url == null || url.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMsg)));
      } else {
        //todo: check the file download once after upgrade
        final Uint8List bytes = (await http.get(
          Uri.parse(url),
        ))
            .bodyBytes;
        final content = base64Encode(bytes);
        final anchor = html.AnchorElement(
            href:
                "data:application/octet-stream;charset=utf-16le;base64,$content")
          ..setAttribute("download", fileName!)
          ..click()
          ..remove();
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMsg)));
      Log.e(e);
    }
  }

  static Future<void> downloadLocalFileForWeb({
    required BuildContext context,
    required Uint8List? file,
    String? fileName,
    String errorMsg = 'Something went wrong. Please try again!!',
  }) async {
    try {
      if (file == null || file.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMsg)));
      } else if (context.isPWA) {
        sharePWAFile(
          base64File: base64.encode(file.toList()),
          fileName: fileName,
        );
      } else {
        final String data =
            "data:application/octet-stream;charset=utf-16le;base64,${base64Encode(file)}";
        final html.AnchorElement anchorElement = html.AnchorElement(href: data);
        anchorElement.target = "blank";
        anchorElement.download = fileName;
        html.document.body!.append(anchorElement);
        anchorElement
          ..click()
          ..remove();
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMsg)));
      Log.e(e);
    }
  }

  static bool pwaShareText({required String text}) {
    final String obj = js.context.callMethod("getAgent", []) as String;
    if (obj.containsIgnoreCase("pwa")) {
      js.context.callMethod("shareText", [
        text,
      ]);
      return true;
    }
    return false;
  }

  static bool sharePWAFile(
      {required String base64File, String? fileName, String? shareText}) {
    final String obj = js.context.callMethod("getAgent", []) as String;
    if (obj.containsIgnoreCase("pwa")) {
      js.context.callMethod("share", [
        base64File, //?? base64.encode(file!.toList()).toString(),
        fileName ?? "digital_visiting_card.png",
        shareText ?? '',
      ]);
      return true;
    }
    return false;
  }

  static Future<bool> sharePWAWhatsapp(
    BuildContext context, {
    String base64File = "",
    String fileName = "fileName",
    String? phoneNumber = "",
    String? shareText = '',
  }) async {
    final String obj = js.context.callMethod("getAgent", []) as String;
    if (obj.containsIgnoreCase("pwa")) {
      // await ActionIntent.openUrl(
      //   context: context,
      //   url: "whatsapp://send?phone=$phoneNumber&text=DemoText",
      // );
      js.context.callMethod(
        "whatsappShare",
        [base64File, fileName, phoneNumber ?? '', shareText],
      );
      return true;
    }
    return false;
  }

  static void pwaOpenURL(String url) {
    js.context.callMethod("openUrl", [url]);
  }

  static void initializeMoEngage(Map<String, dynamic> userDataString) {
    js.context.callMethod("initializeMoEngage", [jsonEncode(userDataString)]);
  }

  static void sendMoEngageEvent(
      String eventName, Map<String, dynamic> properties) {
    js.context
        .callMethod("sendMoEngageEvent", [eventName, jsonEncode(properties)]);
  }

  static void sendMoengageWebUserProperty(String name, String value) {
    js.context.callMethod("sendMoEngageProperty", [name, value]);
  }

  static void sendMoEngageWebEvent(
      String eventName, Map<String, dynamic> properties) {
    js.context.callMethod(
        "sendMoengageWebEvent", [eventName, jsonEncode(properties)]);
  }

  static void logoutMoengageWebEvent() {
    js.context.callMethod("logoutMoengageWebEvent", []);
  }

  static Future<String?> getTokenFromClientApp(
      Map<String, dynamic> args) async {
    final jsonArgs = jsonEncode(args);
    final result = await NativeChannel.getClientTokenFromSCP(jsonArgs);
    return result;
  }

  static void pwaPopSDK() {
    js.context.callMethod("pwaPopSDK", []);
  }

  static bool isPWA() {
    if (UniversalPlatform.isWeb) {
      final String obj = js.context.callMethod("getAgent", []) as String;
      return obj.containsIgnoreCase("pwa");
    }
    return false;
  }

  /// TODO setting default values for these flags, as it was causing issue of clearing cookie on parent (react native) app
  static bool disableWebviewCacheFlags() {
    return SharpsellPreference().getCompanyCode() == "lic" ||
        SharpsellPreference().getCompanyInfo()?.name == "lic";
  }

  static bool isMobileOrTabletBrowser() {
    if (UniversalPlatform.isWeb) {
      final touchPoints = html.window.navigator.maxTouchPoints ?? 0;
      final userAgent = html.window.navigator.userAgent.toLowerCase();
      return userAgent.contains('iphone') ||
          userAgent.contains('android') ||
          userAgent.contains('ipad') ||
          userAgent.contains('ipod') ||
          // for iPad pro and iPad air
          (userAgent.contains('macintosh') && touchPoints > 0);
    }
    return false;
  }

  static bool isAndroidMobileBrowser() {
    if (!isMobileOrTabletBrowser()) return false;
    return html.window.navigator.userAgent.toLowerCase().contains('android');
  }

  static bool isIosMobileBrowser() {
    if (!isMobileOrTabletBrowser()) return false;

    final touchPoints = html.window.navigator.maxTouchPoints ?? 0;
    final userAgent = html.window.navigator.userAgent.toLowerCase();
    return userAgent.contains('iphone') ||
        userAgent.contains('ipad') ||
        userAgent.contains('ipod') ||
        (userAgent.contains('macintosh') && touchPoints > 0);
  }

  static bool isDesktopBrowser() =>
      UniversalPlatform.isWeb &&
      !ActionIntent.isMobileOrTabletBrowser() &&
      isNotPWA();

  static bool isNotPWA() {
    return !isPWA();
  }
}
