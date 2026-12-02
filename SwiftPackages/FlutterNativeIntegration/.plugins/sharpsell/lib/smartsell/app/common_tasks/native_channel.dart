import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';

/// Callback type for failure events
/// Parameter: error
typedef AppLaunchFailureCallback = void Function(dynamic error);

class NativeChannel {
  static const MethodChannel _channel = MethodChannel('sharpsell');
  static const MethodChannel _iosChannel =
      MethodChannel('secureScreenshotChannel');

  static Future<String> get platformVersion async {
    final String version =
        await _channel.invokeMethod('getPlatformVersion') as String;
    return version;
  }

  static Future<void> initialiseMoEngage(String moengageAppId) async {
    const String initMoEngagae = "initializeMoengage";
    if (UniversalPlatform.isAndroid) {
      await _channel
          .invokeMethod(initMoEngagae, {"moEngageAppId": moengageAppId}).then(
              (value) =>
                  Log.i("Sharpsell - Initialise MoEngage status $value"));
      await _channel
          .invokeMethod("inapp_click", {"moEngageAppId": moengageAppId}).then(
              (value) =>
                  Log.i("Sharpsell - Initialise MoEngage status $value"));
    } else if (UniversalPlatform.isIOS) {
      // For iOS we are not using method channel from sharpsell side because initializing mo enaaage flutter inside swiftsharpsellplugin is not possible due to import moengage_flutter is failing
      const MethodChannel('enableMoEngageChannel')
          .invokeMethod(initMoEngagae, {"moEngageAppId": moengageAppId});
    }
  }

  static Future<void> downloadFileForAndroid(
      String url, String fileName, BuildContext context) async {
    try {
      print("downloadFileForAndroid");
      final downloadId = await _channel.invokeMethod('downloadFile', {
        'url': url,
        'fileName': fileName,
      });
      print('Download started with ID: $downloadId');
      ToastNew.show(context: context, title: 'Download started successfully');
    } on PlatformException catch (e) {
      print('Error: ${e.message}');
      ToastNew.show(
          context: context, title: 'Download failed', type: ToastType.error);
    }
  }

  static Future<void> downloadFileFromBytesForAndroid(
      String fileName, List<int> bytes, BuildContext context) async {
    try {
      print("downloadFileFromBytesForAndroid");
      final downloadId = await _channel.invokeMethod('downloadFileFromBytes', {
        'fileName': fileName,
        'bytes': bytes,
      });
      ToastNew.show(context: context, title: 'Download completed successfully');
      print('Download started with ID: $downloadId');
    } on PlatformException catch (e) {
      print('Error: ${e.message}');
      ToastNew.show(
          context: context, title: 'Download failed', type: ToastType.error);
    }
  }

  static Future<void> moEngageAttachNativeActivity() async {
    if (UniversalPlatform.isAndroid) {
      Log.d("Sharpsell MoEngage - Attaching activity");
      await _channel.invokeMethod<bool>('moEngageAttachNativeActivity');
    }
  }

  static Future<void> enableScreenShotBasedOnGlobalValue() async {
    if (SharpsellPreference().getIsScreenshotEnabled) {
      Log.i("Sharpsell - Global Screenshot enabled");
      if (UniversalPlatform.isAndroid) {
        await _channel.invokeMethod('disable_screenshot', false);
      } else if (UniversalPlatform.isIOS && !Config.isSdk) {
        _iosChannel.invokeMethod("unSecureiOS");
      }
    } else {
      Log.i("Sharpsell - Global Screenshot Disabled");
      if (UniversalPlatform.isAndroid) {
        await _channel.invokeMethod('disable_screenshot', true);
      } else if (UniversalPlatform.isIOS && !Config.isSdk) {
        _iosChannel.invokeMethod("secureiOS");
      }
    }
  }

  static Future<void> disableScreenShot() async {
    if (UniversalPlatform.isAndroid) {
      await _channel.invokeMethod('disable_screenshot', true);
    } else if (UniversalPlatform.isIOS && !Config.isSdk) {
      _iosChannel.invokeMethod("secureiOS");
    }
  }

  static Future<void> clearNotification(int notificationId) async {
    if (UniversalPlatform.isAndroid) {
      await _channel.invokeMethod('clear_notification', notificationId);
    }
  }

  /// On iOS, returns the local notification payload if the app was launched
  /// from a notification tap (e.g. killed state). Returns null otherwise or on Android.
  static Future<String?> getStoredLaunchPayload() async {
    if (!UniversalPlatform.isIOS) return null;
    try {
      final String? payload =
          await _channel.invokeMethod<String>('getStoredLaunchPayload');
      return payload;
    } on PlatformException catch (e) {
      Log.w('Sharpsell - getStoredLaunchPayload failed: ${e.message}');
      return null;
    } catch (_) {
      return null;
    }
  }

  /// On iOS, clears the stored local notification launch payload from UserDefaults.
  /// This is useful when you want to clear the payload after handling a notification tap
  /// without retrieving it (e.g., after redirecting to home and handling the deeplink).
  static Future<void> clearStoredLaunchPayload() async {
    if (!UniversalPlatform.isIOS) return;
    try {
      await _channel.invokeMethod('clearStoredLaunchPayload');
      Log.i('Sharpsell - Cleared stored launch payload');
    } on PlatformException catch (e) {
      Log.w('Sharpsell - clearStoredLaunchPayload failed: ${e.message}');
    } catch (e) {
      Log.w('Sharpsell - clearStoredLaunchPayload error: $e');
    }
  }

  static Future<void> share(HashMap<String, String?> map) async {
    await _channel.invokeMethod('shareVia', map);
  }

  static Future<void> showPdf(String? path) async {
    if (UniversalPlatform.isIOS) {
      await _channel.invokeMethod('show_pdf', {"file_path": path});
    }
  }

  static Future<void> initVideoUploadService(String arg) async {
    Log.i("Sharpsell - Video init upload service \n $arg");
    //   await _channel.invokeMethod('init_video_upload_service', arg);
  }

  static Future<void> startVideoUploadService(String arg) async {
//    await _channel.invokeMethod('start_video_upload_service', arg);
  }

  static Future<void> shareToWhatsappContact({
    required BuildContext context,
    String? shareText,
    String? filePath,
    String? phone,
  }) async {
    final map = HashMap<String, String?>();
    map['appName'] = 'whats_app';
    map['shareText'] = shareText;
    if (filePath != null) {
      map['shareFile'] = filePath;
    }
    map['phone'] = (phone != null && phone.length == 10) ? '91$phone' : phone;
    try {
      await share(map);
    } catch (err, stacktrace) {
      Log.e("Sharpsell - Error in WhatsApp share : $err \n $stacktrace");
      Toast.show(
        context: context,
        text: 'Whatsapp is not installed on this device.',
      );
    }
  }

  static MethodChannel get channel => _channel;

  static Future<void> popSdk() {
    return _redirectOrClose('back');
  }

  /// SharpSell session is already cleared. The host should show its login screen.
  static Future<void> logoutSdk() {
    return _redirectOrClose('logout');
  }

  static Future<void> _redirectOrClose(String path) async {
    if (Sharpsell.redirect != null && Config.isSdk) {
      Sharpsell.redirect!(path);
    } else if (UniversalPlatform.isIOS) {
      try {
        final result = await _channel.invokeMethod('navigate_back');
        Log.d('iOS Method Channel : $result');
      } on PlatformException catch (e) {
        Log.d("iOS Method Channel : '${e.message}'.");
      }
    } else if (UniversalPlatform.isAndroid) {
      SystemNavigator.pop();
    } else if (ActionIntent.isPWA()) {
      ActionIntent.pwaPopSDK();
    }
  }

  static Future<bool> isLockScreen() async {
    if (!UniversalPlatform.isAndroid && !UniversalPlatform.isIOS) {
      return false;
    }
    try {
      final result = await _channel.invokeMethod('is_lock_screen');
      if (result is bool) {
        return result;
      }
      return '$result'.toLowerCase().contains('true');
    } on PlatformException catch (e) {
      Log.d("Sharpsell - is_lock_screen platform error: '${e.message}'");
      return false;
    }
  }

  static Future<bool> requestCameraPermissionForIOS() async {
    try {
      final result = await _channel.invokeMethod('request_camera_permission');
      Log.d('Is iOS Camera permission granted : $result');
      if ('$result'.contains('true')) {
        return true;
      }
      return false;
    } on PlatformException catch (e) {
      Log.d(
          "iOS Method Channel Camera permission platform error  : '${e.message}'");
      return false;
    }
  }

  static Future<bool> checkMicrophonePermissionGrantedForIOS() async {
    try {
      final result =
          await _channel.invokeMethod('check_microphone_permission_status');
      Log.d('Is iOS microphone permission granted : $result');
      if ('$result'.contains('true')) {
        return true;
      }
      return false;
    } on PlatformException catch (e) {
      Log.d(
          "iOS Method Channel microphone permission platform error  : '${e.message}'");
      return false;
    }
  }

  static Future<bool> requestMicrophonePermissionForIOS() async {
    try {
      final result =
          await _channel.invokeMethod('request_microphone_permission');
      Log.d('Is iOS microphone permission granted : $result');
      if ('$result'.contains('true')) {
        return true;
      }
      return false;
    } on PlatformException catch (e) {
      Log.d(
          "iOS Method Channel microphone permission platform error  : '${e.message}'");
      return false;
    }
  }

  static Future<bool> checkTopVcIsNavigationControllerForIOS() async {
    try {
      final result = await _channel.invokeMethod('check_iOS_topVC');
      Log.d('Is iOS top view controller available : $result');
      if ('$result'.contains('true')) {
        return true;
      }
      return false;
    } on PlatformException catch (e) {
      Log.d(
          "iOS Method Channel Top View controller check platform error  : '${e.message}'");
      return false;
    }
  }

  static Future<void> hideiOSNavigationBar() async {
    if (UniversalPlatform.isIOS) {
      try {
        final result = await _channel.invokeMethod('hide_navigation_bar');
        Log.d('iOS Method Channel : $result');
      } on PlatformException catch (e) {
        Log.d("iOS Method Channel : '${e.message}'.");
      }
    }
  }

  static Future<void> initMoEngageForIos() async {
    if (UniversalPlatform.isIOS) {
      try {
        final result = await _channel.invokeMethod('enableMoEngage');
        Log.d('iOS Method Channel : $result');
      } on PlatformException catch (e) {
        Log.d("iOS Method Channel : '${e.message}'.");
      }
    }
  }

  /// SCP - Session Content Provider
  static Future<String?> getClientTokenFromSCP(String args) async {
    String? result;
    try {
      if (UniversalPlatform.isAndroid) {
        Log.d('Client Token requested via Method Channel');
        result = await _channel.invokeMethod('get_data_from_scp', args);
      } else if (UniversalPlatform.isIOS) {
        const String getToken = "getToken";
        final argsMap = jsonDecode(args) as Map<String, dynamic>;
        result = await const MethodChannel('nativeCommunicationChannel')
            .invokeMethod(getToken, {
          "attrAccSessionToken": argsMap["attrAccSessionToken"],
          "attrService": argsMap["attrService"],
          "attrAccessGroup": argsMap["attrAccessGroup"],
        });
        if ((result ?? "").isNotEmpty) {
          if (result!.startsWith("{")) {
            result = "[$result]";
          }
        }
      } else {
        Log.e(
            "Sharpsell - Unimplemented method called for the current platform");
        result = null;
      }
    } on PlatformException catch (e) {
      Log.e(
          "Sharpsell - Error while communicating to client app: ${e.message}");
      result = null;
    }

    return result?.toString();
  }

  static Future<String?> generatePdf(
      List<String> imagePaths, String outputPath) async {
    try {
      final String? result = await _channel.invokeMethod('generatePdf', {
        'imagePaths': imagePaths,
        'outputPath': outputPath,
      });
      return result;
    } on PlatformException catch (e) {
      print("Error generating PDF: ${e.message}");
      return null;
    }
  }

  static Future<void> shareToWhatsApp({
    required String imagePath,
    required String text,
    required String phoneNumber,
  }) async {
    try {
      await _channel.invokeMethod('shareViaWhatsApp', {
        'imagePath': imagePath,
        'text': text,
        'phoneNumber': phoneNumber,
      });
    } on PlatformException catch (e) {
      print("Error sharing to WhatsApp: ${e.message}");
    }
  }

  static Future<void> openThirdPartyApp({
    String? packageName,
    String? urlScheme,
    Map<String, String>? params,
    String? storeUrl,
    AppLaunchFailureCallback? onFailure,
  }) async {
    try {
      if (UniversalPlatform.isAndroid && packageName != null) {
        final result = await _channel.invokeMethod('openThirdPartyApp', {
          'packageName': packageName,
          'params': params,
        });
        if (result == 'APP_NOT_FOUND' && storeUrl != null) {
          await launchUrl(Uri.parse(storeUrl),
              mode: LaunchMode.externalApplication);
        }
      } else if (UniversalPlatform.isIOS && urlScheme != null) {
        final result = await _channel.invokeMethod('openThirdPartyApp', {
          'urlScheme': urlScheme,
          'params': params,
        });
        if ((result == 'APP_LAUNCH_FAILED' || result == 'INVALID_URL') &&
            storeUrl != null) {
          await launchUrl(Uri.parse(storeUrl),
              mode: LaunchMode.externalApplication);
        }
      } else {
        throw Exception("Missing required arguments for the current platform");
      }
    } on PlatformException catch (e) {
      print("Error launching app: ${e.message}");
      if (storeUrl != null) {
        await launchUrl(Uri.parse(storeUrl),
            mode: LaunchMode.externalApplication);
      } else {
        if (onFailure != null) {
          onFailure(e);
        }
      }
    } catch (e) {
      if (onFailure != null) {
        onFailure(e);
      }
    }
  }

  /// Force route audio to device speaker (Android implementation required)
  static Future<void> forceSpeakerOn(bool enable) async {
    try {
      await _channel.invokeMethod('setSpeaker', {'enable': enable});
    } catch (e) {
      print('Failed to set speaker: $e');
    }
  }

  /// Opens the device storage settings page.
  ///
  /// - Android: Opens internal storage settings (Settings.ACTION_INTERNAL_STORAGE_SETTINGS).
  ///   Falls back to app settings if storage settings are unavailable on the device.
  /// - iOS: Opens the app's settings page where users can manage storage.
  ///   Apple does not provide a direct API to open Storage settings.
  static Future<bool> openStorageSettings() async {
    if (!UniversalPlatform.isAndroid && !UniversalPlatform.isIOS) {
      Log.w('Sharpsell - openStorageSettings is only supported on Android and iOS');
      return false;
    }

    try {
      final result = await _channel.invokeMethod<bool>('openStorageSettings');
      return result ?? false;
    } on PlatformException catch (e) {
      Log.e('Sharpsell - Error opening storage settings: ${e.message}');
      return false;
    } catch (e) {
      Log.e('Sharpsell - Unexpected error opening storage settings: $e');
      return false;
    }
  }

  /// Gets the available storage space on the device in bytes.
  ///
  /// This method calls the native platform to determine the available storage.
  /// Only works on Android and iOS platforms.
  ///
  /// Returns:
  /// - Available storage in bytes as an integer
  /// - null if the platform is not supported or an error occurs
  ///
  /// Note: Storage is retrieved from internal storage on Android and
  /// available volume capacity on iOS.
  static Future<int?> getAvailableStorage() async {
    if (!UniversalPlatform.isAndroid && !UniversalPlatform.isIOS) {
      Log.w('Sharpsell - getAvailableStorage is only supported on Android and iOS');
      return null;
    }

    try {
      final dynamic result = await _channel.invokeMethod('getAvailableStorage');
      if (result is int) {
        return result;
      } else if (result is double) {
        return result.toInt();
      } else if (result != null) {
        // Try to parse as int if it's a string or other type
        return int.tryParse(result.toString());
      }
      return null;
    } on PlatformException catch (e) {
      Log.e('Sharpsell - Error getting available storage: ${e.message}');
      return null;
    } catch (e) {
      Log.e('Sharpsell - Unexpected error getting available storage: $e');
      return null;
    }
  }
}
