import 'dart:io';

import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

class PdfShareHelper {
  static Future<File?> copyPdfWithProperName({
    required File? originalFile,
    required String originalUrl,
    bool deleteOlderFiles = true,
    String fileName = "file.pdf",
  }) async {
    if (originalFile == null) return null;

    final String? newFileName = _getPdfFileNameFromUrl(originalUrl);
    if (newFileName == null) return originalFile;

    final String path = await FileStore.getPdfPathForShowing(
      fileName: fileName.isNotEmpty ? (fileName.endsWith(".pdf") ? fileName : "$fileName.pdf") : "$newFileName.pdf",
      deleteOlderFiles: deleteOlderFiles,
    );
    return originalFile.copy(path);
  }

  static Future<File> changeFileNameOnly(File file, String newFileName) {
    final path = file.path;
    final lastSeparator = path.lastIndexOf(Platform.pathSeparator);
    final newPath = path.substring(0, lastSeparator + 1) + newFileName;
    return file.rename(newPath);
  }

  static String? _getPdfFileNameFromUrl(String url) {
    try {
      if (url.contains('.pdf')) {
        final int endIndex = url.indexOf('.pdf') + 4;
        final int starIndex = url.substring(0, endIndex).lastIndexOf('/');
        return url.substring(starIndex + 1, endIndex);
      }
    } catch (e) {
      Log.e(e);
    }
    return null;
  }
}
