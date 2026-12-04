import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

class ScreenshotCapture {
  static Future<String?> capture({
    required ScreenshotController controller,
    required String dirPath,
    required String fileName,
    double pixelRatio = 3,
    Duration delay = const Duration(milliseconds: 20),
  }) async {
    return controller.captureAndSave(
      dirPath,
      fileName: fileName,
      pixelRatio: pixelRatio,
      delay: delay,
    );
  }
  static Future<Uint8List?> captureBytes({
    required ScreenshotController controller,
    double pixelRatio = 3,
    Duration delay = const Duration(milliseconds: 20),
  }) async {


    return controller.capture(
      pixelRatio: pixelRatio,
      delay: delay,
    );
  }

  static Future<String?> captureWidget({
    required String dirPath,
    required String fileName,
    required Widget child,
    Duration delay = const Duration(milliseconds: 20),
  }) async {
    return ScreenshotController()
        .captureFromWidget(
      child,
      delay: delay,
    )
        .then((bytes) async {
      final File file = File(p.join(dirPath, fileName));
      await file.writeAsBytes(bytes);
      return file.path;
    }).catchError((err) {
      Log.e(err);
    });
  }

  static Future<Uint8List?> captureWeb({
    required ScreenshotController controller,
    double pixelRatio = 1,
    Duration delay = const Duration(milliseconds: 20),
  }) async {
    return controller.capture(pixelRatio: pixelRatio, delay: delay);
  }

  static Future<Uint8List?> captureWidgetInWeb({
    required Widget child,
    double pixelRatio = 1,
    Duration delay = const Duration(milliseconds: 20),
  }) async {
    return ScreenshotController().captureFromWidget(child, delay: delay).then((bytes) async {
      return bytes;
    }).catchError((err) {
      Log.e(err);
    });
  }
}
