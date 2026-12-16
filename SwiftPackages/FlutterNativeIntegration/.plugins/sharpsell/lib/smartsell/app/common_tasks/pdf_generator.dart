import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/pdf_web_worker.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class PdfGenerator {
  static Future<File> generatePageViewPdf({
    PageController? pageController,
    ScrollController? scrollController,
    double? pageHeight,
    required List<ScreenshotController> screenshotControllers,
    required String pdfPath,
    Duration screenShotDelay = const Duration(milliseconds: 20),
  }) async {
    print("Before Screenshotes ${DateTime.now().toIso8601String()}");
    final List<String> screenshotPaths = await _getScreenshots(
      pageController: pageController,
      scrollController: scrollController,
      pageHeight: pageHeight,
      screenshotControllers: screenshotControllers,
      screenShotDelay: screenShotDelay,
    );
    print("After Screenshotes ${DateTime.now().toIso8601String()}");
    return _createPdf(_PdfData(
      imagePaths: screenshotPaths,
      savePath: pdfPath,
    ));
  }

  static Future<List<String>> _getScreenshots({
    PageController? pageController,
    ScrollController? scrollController,
    double? pageHeight,
    required List<ScreenshotController> screenshotControllers,
    required Duration screenShotDelay,
  }) async {
    final String dirPath = await FileStore.getScreenShotFolderPath();
    final List<String> imagePaths = [];
    for (var i = 0; i < screenshotControllers.length; i++) {
      if (scrollController != null) {
        scrollController.jumpTo(
          i * (pageHeight ?? 0),
          // duration: screenShotDelay,
          // curve: Curves.easeInOut,
        );
      } else if (pageController != null) {
        pageController.jumpToPage(i);
      }
      final String? path = await ScreenshotCapture.capture(
        delay: screenShotDelay == Duration.zero
            ? const Duration(milliseconds: 100)
            : screenShotDelay,
        fileName: '_page_$i.jpeg',
        dirPath: dirPath,
        pixelRatio: 2,
        controller: screenshotControllers[i],
      );
      if (path != null) imagePaths.add(path);
    }
    return imagePaths;
  }

  static Future<File> _createPdf(_PdfData pdfData) async {
    //final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    String? outputPath =
        await NativeChannel.generatePdf(pdfData.imagePaths, pdfData.savePath);
    print("After outputPath ${DateTime.now().toIso8601String()}");
    // for (final String imagePath in pdfData.imagePaths) {
    //   final image = pw.MemoryImage(File(imagePath).readAsBytesSync());
    //
    //   pdf.addPage(
    //     pw.Page(
    //       pageFormat: PdfPageFormat(
    //         image.width?.toDouble() ?? PdfPageFormat.a4.width,
    //         image.height?.toDouble() ?? PdfPageFormat.a4.height,
    //       ),
    //       build: (pw.Context context) {
    //         return pw.Center(child: pw.Image(image));
    //       },
    //     ),
    //   );
    // }
    // print("After pdfFile ${DateTime.now().toIso8601String()}");
    // final file = File(pdfData.savePath);
    // Uint8List data = await pdf.save();
    // print("After Data ${DateTime.now().toIso8601String()}");
    // await file.writeAsBytes(data);
    // print("After File Writing ${DateTime.now().toIso8601String()}");
    // return file;
    return File(outputPath ?? "");
  }
}

class PdfGeneratorWeb {
  Future<Uint8List?> generatePageViewPdf({
    required String fileName,
    required BuildContext context,
    PageController? pageController,
    ScrollController? scrollController,
    double? pageHeight,
    required List<ScreenshotController> screenshotControllers,
    Duration screenShotDelay = const Duration(milliseconds: 20),
    double pdfWidth = 0.0,
    double pdfHeight = 0.0,
    bool isOpenOnly = false,
    bool shareToWhatsapp = false,
    String? phone,
  }) async {
    final List<Uint8List> images = await _getScreenshots(
      pageController: pageController,
      scrollController: scrollController,
      pageHeight: pageHeight,
      screenshotControllers: screenshotControllers,
      screenShotDelay: screenShotDelay,
    );
    final pdfFile = await _createPdf(_PdfDataWeb(images: images));
    return pdfFile;
    if (context.isPWA) {
      final pdfFile = await _createPdf(_PdfDataWeb(images: images));
      return pdfFile;
      // if (shareToWhatsapp) {
      //   ActionIntent.sharePWAWhatsapp(context,
      //       base64File: pdfFile.toBase64, fileName: fileName, phoneNumber: phone);
      // } else {
      //   ActionIntent.sharePWAFile(base64File: pdfFile.toBase64, fileName: fileName);
      // }
    } else {
      final bytesString =
          json.encode(images.map((b) => String.fromCharCodes(b)).toList());

      PdfWebWorker.pdfBuilderServiceWorker.postMessage({
        'name': fileName,
        'bytes_string': bytesString,
        'pdfHeight': pdfHeight,
        'pdfWidth': pdfWidth,
        'is_open_only': isOpenOnly,
      });
    }
    return null;

    // generate pdf via flutter pdf
    // final pdf = pw.Document();
    // Uint8List? pdfData;
    // for(int i =0;i<images.length;i++)
    //   {
    //     final image = pw.MemoryImage(
    //       images[i],
    //     );
    //     pdf.addPage(pw.Page(
    //         pageFormat: PdfPageFormat.undefined,
    //         build: (context) {
    //           return pw.Image(image);
    //         }));
    //     pdfData=  await pdf.save();
    //   }
    //
    // ActionIntent.downloadLocalFileForWeb(
    //   context: context,
    //   file: pdfData,
    //   fileName: "$fileName",
    // );
  }

  static Future<List<Uint8List>> _getScreenshots({
    PageController? pageController,
    ScrollController? scrollController,
    double? pageHeight,
    required List<ScreenshotController> screenshotControllers,
    required Duration screenShotDelay,
  }) async {
    final List<Uint8List> images = [];
    for (var i = 0; i < screenshotControllers.length; i++) {
      if (scrollController != null) {
        scrollController.animateTo(
          i * (pageHeight ?? 0),
          duration: screenShotDelay,
          curve: Curves.easeInOut,
        );
      } else if (pageController != null) {
        pageController.jumpToPage(i);
      }
      await Future.delayed(const Duration(milliseconds: 500));
      final Uint8List? image = await ScreenshotCapture.captureWeb(
        delay: screenShotDelay,
        controller: screenshotControllers[i],
        pixelRatio: 2,
      );
      if (image != null) images.add(image);
    }
    return images;
  }

  static Future<Uint8List> _createPdf(_PdfDataWeb pdfData) async {
    final pdf = pw.Document();
    for (final Uint8List imageBytes in pdfData.images) {
      final image = pw.MemoryImage(imageBytes);
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(
            image.width?.toDouble() ?? PdfPageFormat.a4.width,
            image.height?.toDouble() ?? PdfPageFormat.a4.height,
          ),
          build: (pw.Context context) {
            return pw.Center(child: pw.Image(image));
          },
        ),
      );
    }
    return pdf.save();
  }
}

class _PdfData {
  List<String> imagePaths;
  String savePath;

  _PdfData({
    required this.imagePaths,
    required this.savePath,
  });
}

class _PdfDataWeb {
  List<Uint8List> images;

  _PdfDataWeb({required this.images});
}
