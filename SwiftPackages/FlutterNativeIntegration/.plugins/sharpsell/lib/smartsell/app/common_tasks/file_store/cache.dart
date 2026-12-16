import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

mixin Cache {
  String get directoryName;

  CacheManager get cacheManager;

  Future<List<String>> get savedUrls async {
    final repo = await _fetchRepo();
    final objects = await repo.getAllObjects();
    final List<String> imageUrls = objects.map((e) => e.url).toList();
    return imageUrls;
  }

  Future<CacheInfoRepository> _fetchRepo() async {
    CacheInfoRepository provider;
    if (UniversalPlatform.isAndroid || UniversalPlatform.isIOS || UniversalPlatform.isMacOS) {
      provider = CacheObjectProvider(
        databaseName: directoryName,
      );
    } else {
      provider = JsonCacheInfoRepository(
        databaseName: directoryName,
      );
    }
    await provider.open();
    return provider;
  }

  Future<File?> fetch(String url) async {
    try {
      final FileInfo? fileInfo = await cacheManager.getFileFromCache(url);
      return fileInfo?.file;
    } catch (e) {
      return null;
    }
  }

  Future<File?> download(String url) async {
    try {
      final FileInfo fileInfo = await cacheManager.downloadFile(
        url,
        authHeaders: const {"Access-Control-Allow-Origin": "*"},
      );
      return fileInfo.file;
    } catch (error, stackTrace) {
      await SentryService().captureException(
          error,
          stackTrace: stackTrace,
          tag: FeatureTag.sync,
          extra: {"url": url},
      );
      return null;
    }
  }

  Future<File?> fetchOrDownload(String url) async {
    try {
      File? file = await fetch(url);
      return file ??= await download(url);
    } catch (e) {
      Log.e(e);
      return null;
    }
  }
}
