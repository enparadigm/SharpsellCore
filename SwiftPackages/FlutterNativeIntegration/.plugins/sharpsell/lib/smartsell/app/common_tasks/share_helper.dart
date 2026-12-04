import 'dart:io';

import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

class ShareHelper {
  static Future<File?> copyFileWithProperName({
    required File? originalFile,
    required String newFileName,
    bool deleteOlderFiles = true,
  }) async {
    if (originalFile == null) return null;

    final String? fileExtension = _getFileExtension(originalFile.path);

    if (fileExtension == null) return null;

    final String path = await FileStore.getPathForSharedFiles(
      fileName: "$newFileName.$fileExtension",
      deleteOlderFiles: deleteOlderFiles,
    );
    return originalFile.copy(path);
  }

  static String? _getFileExtension(String path) {
    try {
      final int length = path.length;
      final int lastDotIndex = path.lastIndexOf('.');
      if (length > 0 && lastDotIndex > 0) {
        return path.substring(lastDotIndex + 1, length);
      }
    } catch (e) {
      Log.e(e);
    }
    return null;
  }
}
