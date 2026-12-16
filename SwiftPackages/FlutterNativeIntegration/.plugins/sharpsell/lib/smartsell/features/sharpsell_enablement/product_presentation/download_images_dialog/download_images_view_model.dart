import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/page_with_info.dart';

class DownloadImagesViewModel {
  ValueNotifier<String> percentageCompletedText = ValueNotifier('');
  ValueNotifier<String> completedText = ValueNotifier('');
  ValueNotifier<double> percentageCompleted = ValueNotifier(0);
  bool _downloadCancelled = false;

  final List<PageWithInfo> pagesToDownload;

  DownloadImagesViewModel(this.pagesToDownload);

  Future<void> startImageDownload({
    required Function() onSuccess,
    required Function() onFailed,
  }) async {
    final int totalPages = pagesToDownload.length;
    int totalSuccess = 0;
    int totalFailed = 0;
    _updateUI(totalPages: totalPages, totalSuccess: totalSuccess);
    for (final PageWithInfo pageInfo in pagesToDownload) {
      if (_downloadCancelled) break;
      final File? file = await FileStore.cache.download(pageInfo.page.bgImage);
      if (file != null) {
        pageInfo.bgFile = file;
        pageInfo.bgFileUrl = pageInfo.page.bgImage;
        totalSuccess++;
        _updateUI(totalPages: totalPages, totalSuccess: totalSuccess);
      } else {
        totalFailed++;
      }
    }
    if (_downloadCancelled) return;
    if (totalFailed == 0) {
      onSuccess();
    } else {
      onFailed();
    }
  }

  void cancelDownload() {
    _downloadCancelled = true;
  }

  void _updateUI({
    required int totalPages,
    required int totalSuccess,
  }) {
    final double percentage = totalSuccess / totalPages * 100;
    percentageCompletedText.value = "${percentage.floor()}%";
    completedText.value = "$totalSuccess/$totalPages";
    percentageCompleted.value = totalSuccess / totalPages;
  }
}
