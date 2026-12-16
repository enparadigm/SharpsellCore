import 'dart:developer' as dev;
import 'dart:io';

import 'package:universal_platform/universal_platform.dart';

class MemoryTracker {
  static void logMemory(String location) {
    //In web ProcessInfo.currentRss is not supported, so running only for mobile
    if (!UniversalPlatform.isWeb){
      final rss = ProcessInfo.currentRss;
      final mb = (rss / 1024 / 1024).toStringAsFixed(1);
      // dev.log('Memory at $location: ${mb}MB', name: 'MEMORY');
      print('Memory at $location: ${mb}MB');
    }

  }
}