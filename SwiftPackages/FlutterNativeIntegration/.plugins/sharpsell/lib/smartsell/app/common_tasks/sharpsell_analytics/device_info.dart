import 'dart:io' show Platform;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:universal_io/io.dart';

DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

class DeviceInfo {
  bool _didFetch = false;
  String? platform = 'unknown';
  String? device = 'unknown';
  String? os = Platform.operatingSystem;
  String deviceId = "";

  Future<void> getDeviceInfo() async {
    if (_didFetch) return;
    try {
      if (kIsWeb) {
        final deviceData = await deviceInfo.webBrowserInfo;
        platform = 'Web';
        device = deviceData.appName;
      } else {
        if (Platform.isMacOS) {
          final deviceData = await deviceInfo.macOsInfo;
          platform = 'MacOS';
          device = deviceData.model;
        }

        if (Platform.isLinux) {
          final deviceData = await deviceInfo.linuxInfo;
          platform = 'Linux';
          device = deviceData.name;
        }

        if (Platform.isWindows) {
          final deviceData = await deviceInfo.windowsInfo;
          platform = 'Windows';
          device = deviceData.computerName;
        }

        if (Platform.isIOS) {
          final deviceData = await deviceInfo.iosInfo;
          platform = 'iOS';
          device = deviceData.model;
          deviceId = deviceData.identifierForVendor ?? "";
        }

        if (Platform.isAndroid) {
          final deviceData = await deviceInfo.androidInfo;
          platform = 'Android';
          device = deviceData.model;
          deviceId = deviceData.id ?? "";
        }
      }
      _didFetch = true;
      Log.d(
          'Sharpsell - Device info: platform - $platform, device - $device, os - $os');
    } catch (e) {
      Log.w('Sharpsell - Fetching device info failed. Error - $e');
    }
  }
}
