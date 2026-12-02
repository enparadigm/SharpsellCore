import 'dart:collection';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_analytics/device_info.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/models/network/private_share_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum ShareTypes { whatsapp, email, sms }

class PrivateShareAnalyticModel {
  String? pluginDisplayName;
  String? pluginName;
  String? shareType;
  String? contentType;
  String? contentName;
  String? categoryName;
  String? subCategoryName;
  String? directoryName;
  String? productName;
  String? pageName;
  String? pageType;
  String? pageIsDefault;
  String? contentLanguage;
  String? clickSource;
  String? applinkName;
  String? applinkId;

  PrivateShareAnalyticModel({
    this.pluginDisplayName,
    this.pluginName,
    this.shareType,
    this.contentType,
    this.contentName,
    this.categoryName,
    this.subCategoryName,
    this.directoryName,
    this.productName,
    this.pageName,
    this.pageType,
    this.pageIsDefault,
    this.contentLanguage,
    this.clickSource,
    this.applinkName,
    this.applinkId,
  });

  // Optional: Add factory constructor for creating instances from JSON
  factory PrivateShareAnalyticModel.fromJson(Map<String, dynamic> json) {
    return PrivateShareAnalyticModel(
      pluginDisplayName: json['plugin_display_name'] as String?,
      pluginName: json['plugin_name'] as String?,
      shareType: json['share_type'] as String?,
      contentType: json['content_type'] as String?,
      contentName: json['content_name'] as String?,
      categoryName: json['category_name'] as String?,
      subCategoryName: json['sub_category_name'] as String?,
      directoryName: json['directory_name'] as String?,
      productName: json['product_name'] as String?,
      pageName: json['page_name'] as String?,
      pageType: json['page_type'] as String?,
      pageIsDefault: json['page_is_default'] as String?,
      contentLanguage: json['content_language'] as String?,
      clickSource: json['click_source'] as String?,
      applinkName: json['applink_name'] as String?,
      applinkId: json['applink_id'] as String?,
    );
  }

  // Optional: Add a method for converting instances to JSON
  Map<String, dynamic> toJson() {
    return {
      'plugin_display_name': pluginDisplayName,
      'plugin_name': pluginName,
      'share_type': shareType,
      'content_type': contentType,
      'content_name': contentName,
      'category_name': categoryName,
      'sub_category_name': subCategoryName,
      'directory_name': directoryName,
      'product_name': productName,
      'page_name': pageName,
      'page_type': pageType,
      'page_is_default': pageIsDefault,
      'content_language': contentLanguage,
      'click_source': clickSource,
      'applink_name': applinkName,
      'applink_id': applinkId,
    };
  }
}

Future<Map<String, double>> calculateFileSizes(XFile? file, String url) async {
  double fileSizeInMB = 0;
  double base64SizeInMB = 0;

  try {
    if (file != null) {
      // Get file bytes
      final fileBytes = await file!.readAsBytes();

      // Calculate file size in MB
      fileSizeInMB = fileBytes.length / (1024 * 1024);

      // Encode file bytes to Base64
      final base64String = base64Encode(fileBytes);

      // Calculate Base64 size in MB
      base64SizeInMB = base64String.length / (1024 * 1024);
    } else if (url.isNotEmpty) {
      // File is null, calculate Base64 size for the URL
      final base64String = base64Encode(utf8.encode(url));
      fileSizeInMB = 0; // No file, so file size is 0
      base64SizeInMB = base64String.length / (1024 * 1024);
    }
  } catch (e) {
    print("Error calculating file sizes: $e");
  }

  return {
    "fileSizeInMB": fileSizeInMB,
    "base64SizeInMB": base64SizeInMB,
  };
}

class ShareOption {
  final IconData icon;
  final String title;
  final Color color;
  final ShareTypes type;

  ShareOption(this.icon, this.title, this.color, this.type);
}

class ShareBottomSheet extends StatelessWidget {
  final XFile? file;
  final String fileName;
  final String text;
  final PrivateShareAnalyticModel analyticsModel;
  final String url;

  ShareBottomSheet({
    Key? key,
    required this.file,
    required this.fileName,
    required this.text,
    required this.analyticsModel,
    required this.url,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWeb =
            constraints.maxWidth > 600; // Define a threshold for web view
        // return FutureBuilder<Map<String, double>>(
        //   future: calculateFileSizes(file, url),
        //   builder: (context, snapshot) {
        // final fileSize = snapshot.data?["fileSizeInMB"] ?? 0.0;
        // final base64Size = snapshot.data?["base64SizeInMB"] ?? 0.0;
        return DraggableScrollableSheet(
          initialChildSize: 0.25,
          minChildSize: 0.25,
          maxChildSize: 0.25,
          builder: (context, scrollController) {
            return Container(
              constraints: isWeb ? const BoxConstraints(maxWidth: 500) : null,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                      ),
                      const Icon(
                        Icons.share_outlined,
                        size: 24,
                      ),
                      Container(
                        width: 8,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                      ),
                      Expanded(
                        child: Text(
                          "Share via",
                          maxLines: 1,
                          style: context.theme.textTheme.heading3Dark,
                        ),
                      ),
                      Container(
                        width: 16,
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          Icons.close_outlined,
                        ),
                        iconSize: 24,
                      ),
                      Container(width: 12),
                    ],
                  ),
                  Container(
                    height: 1,
                    color: context.theme.grey2,
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.all(16.0),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         "File Details",
                  //         style: context.theme.textTheme.paragraph3Dark
                  //             .copyWith(
                  //           fontWeight: FontWeight.bold,
                  //         ),
                  //       ),
                  //       const SizedBox(height: 8),
                  //       Text(
                  //         "File Size: ${fileSize.toStringAsFixed(2)} MB",
                  //         style: context.theme.textTheme.paragraph3Dark,
                  //       ),
                  //       const SizedBox(height: 4),
                  //       Text(
                  //         "Base64 Size: ${base64Size.toStringAsFixed(2)} MB",
                  //         style: context.theme.textTheme.paragraph3Dark,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(12.0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, // Adjust based on device type
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        mainAxisExtent: 96,
                      ),
                      itemCount: getOptions(context: context).length,
                      itemBuilder: (context, index) {
                        return _buildShareOption(
                            getOptions(context: context)[index], context);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
        //   },
        // );
      },
    );
  }

  Widget _buildShareOption(ShareOption option, BuildContext context) {
    return InkWell(
      hoverColor: context.theme.grey2,
      splashColor: context.theme.grey2,
      onTap: () async {
        await shareFile(
          file: file,
          type: option.type,
          text: text,
          context: context,
          fileName: fileName,
          url: url,
        );
        if (!context.mounted) return;
        // Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacing12,
          vertical: AppSpacing.spacing8,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: context.theme.grey2),
          borderRadius: const BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              option.icon,
              size: 32,
              color: option.color,
            ),
            const SizedBox(height: AppSpacing.spacing8),
            Text(
              option.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.theme.textTheme.paragraph3Dark
                  .copyWith(fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<ShareOption> getOptions({required BuildContext context}) {
    List<String> options = SharpsellPreference().getShareOptions();
    List<ShareOption> shareOptions = [];

    bool showSMS = true;

    if (fileName.toLowerCase().contains(".png") ||
        fileName.toLowerCase().contains(".jpg") ||
        fileName.toLowerCase().contains(".jpeg") ||
        fileName.toLowerCase().contains(".gif") ||
        fileName.toLowerCase().contains(".pdf")) {
      showSMS = false;
    }

    if (options.contains("SMS") && showSMS) {
      shareOptions.add(
        ShareOption(
          AppIcons.comments,
          "SMS",
          context.theme.brandSecondaryLight,
          ShareTypes.sms,
        ),
      );
    }
    if (options.contains("Email")) {
      shareOptions.add(
        ShareOption(
          Icons.email_outlined,
          "Email",
          context.theme.brandSecondaryLight,
          ShareTypes.email,
        ),
      );
    }
    if (options.contains("Whatsapp")) {
      shareOptions.add(
        ShareOption(
          AppIcons.whatsApp,
          "WhatsApp",
          context.theme.brandSecondaryLight,
          ShareTypes.whatsapp,
        ),
      );
    }

    return shareOptions;
  }

  Future<String?> convertXFileToBase64(XFile? xfile) async {
    try {
      // Read the file as bytes
      if (xfile != null) {
        final fileBytes = await xfile.readAsBytes();

        // Convert bytes to Base64 string
        final base64String = base64Encode(fileBytes);

        return base64String;
      } else {
        return null;
      }
    } catch (e) {
      print('Error converting XFile to Base64: $e');
      return null; // Return null if an error occurs
    }
  }

  Future<void> shareFile({
    required XFile? file,
    required ShareTypes type,
    required String text,
    required BuildContext context,
    required String fileName,
    required String url,
  }) async {
    CircularLoader.show(context: context);

    var deviceInfo = DeviceInfo();
    await deviceInfo.getDeviceInfo();
    Map<String, dynamic> clientData =
        SharpsellPreference().getClientDataJson() ?? {};

    clientData["deviceId"] = deviceInfo.deviceId;
    String? base64 = "";
    base64 = await convertXFileToBase64(file);
    print("base64");
    print(base64);
    print(url);
    print(fileName);
    if (base64 == null) {
      if (url.isNotEmpty) {
        base64 = base64Encode(utf8.encode(url));
      }
    }
    debugPrint(
        jsonEncode({
          "file_base64": base64,
          "file_name": fileName,
          "share_text": text,
          "share_medium": type.name.toLowerCase(),
          "client_data": clientData,
          "test_flag": true
        }),
        wrapWidth: 1080);
    String preShareEventId;
    if (type == ShareTypes.whatsapp) {
      preShareEventId = "pre-share_whatsapp";
    } else if (type == ShareTypes.email) {
      preShareEventId = "pre-share_email";
    } else {
      preShareEventId = "pre-share_sms";
    }
    if (preShareEventId.isNotEmpty) {
      Analytics().sendEvent(
        preShareEventId,
        HashMap.from(analyticsModel.toJson()),
      );
    }
    await SharpsellApiService().restClient.privateShare({
      "file_base64": base64,
      "file_name": fileName,
      "share_text": text,
      "share_medium": type.name.toLowerCase(),
      "client_data": clientData,
      "test_flag": true
    }).then((PrivateShareResponse privateShareResponse) async {
      CircularLoader.hide();
      if (privateShareResponse.privateShareData != null) {
        String shareEventId = "";
        if (type == ShareTypes.whatsapp) {
          shareEventId = "share_whatsapp";
        } else if (type == ShareTypes.email) {
          shareEventId = "share_email";
        } else {
          shareEventId = "share_sms";
        }
        if (shareEventId.isNotEmpty) {
          Analytics().sendEvent(
            shareEventId,
            HashMap.from(analyticsModel.toJson()),
          );
        }
        ToastNew.show(
            context: context,
            title: privateShareResponse.message ?? "",
            type: ToastType.grey);
      } else {
        if (privateShareResponse.errorData != null &&
            privateShareResponse.errorData!.errors.isNotEmpty &&
            privateShareResponse.errorData!.errors.first.error.isNotEmpty) {
          ToastNew.show(
              context: context,
              title: privateShareResponse.errorData!.errors.first.error,
              type: ToastType.error);
        } else {
          ToastNew.show(
              context: context,
              title: privateShareResponse.message ?? "",
              type: ToastType.error);
        }
      }
    }).catchError((error, stacktrace) {
      CircularLoader.hide();
      if (error is DioException) {
        if (error.response?.statusCode == 504) {
          ToastNew.show(
              context: context,
              title: "Server timed out. Please try again after sometime.",
              type: ToastType.error);
          return;
        } else if (error.response?.statusCode == 500) {
          return;
        }
      }
      Log.e(
          'Sharpsell - Failed to get the conv roleplay details. Error - $error');
      print('Stacktrace - $stacktrace');
      ToastNew.show(
          context: context,
          title: "Something went wrong. Please try again!.",
          type: ToastType.error);
      return null;
    });
    Navigator.of(context).pop();
  }
}

class PrivateShareUtility {
  Future<void> showShareBottomSheet({
    required BuildContext context,
    required XFile? file,
    required String fileName,
    required String text,
    String url = "",
    required PrivateShareAnalyticModel analyticsModel,
  }) async {
    Map<String, dynamic>? clientData =
        SharpsellPreference().getClientDataJson();

    if (clientData == null ||
        (clientData.containsKey("landingPage") &&
            clientData["landingPage"].toString().toLowerCase() == "home")) {
      ToastNew.show(
          context: context,
          title:
              "You are not allowed to share contents through this entry point",
          duration: const Duration(seconds: 4),
          type: ToastType.grey);
      return;
    }
    Analytics().sendEvent(
      "share",
      HashMap.from(analyticsModel.toJson()),
    );
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ShareBottomSheet(
        file: file,
        fileName: fileName,
        text: text,
        analyticsModel: analyticsModel,
        url: url,
      ),
    );
  }
}
