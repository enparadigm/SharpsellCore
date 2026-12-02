import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/cache.dart';

const Duration _cacheStalePeriod = Duration(days: 36500);
const int _cacheMaxObj = 10000;

class FileStore {
  static const String _generatedPdf = 'generated_pdf';
  static const String _screenshots = 'sharpsell_screenshots';
  static const String _profilePic = 'sharpsell_profile_pic';
  static const String _configurableIcons = 'sharpsell_configurable_icons';
  static const String _showPdf = 'sharpsell_show_pdf';
  static const String _sharedFiles = 'sharpsell_shared_files';
  static const String _databases = 'databases';

  static Future<String> _getDir({required String dirName}) async {
    final extDir = await getApplicationDocumentsDirectory();
    final directoryPath = p.join(extDir.path, dirName);
    await Directory(directoryPath).create(recursive: true);
    return directoryPath;
  }

  static Future<void> _deleteDir({required String dirName}) async {
    final extDir = await getApplicationDocumentsDirectory();
    final directoryPath = p.join(extDir.path, dirName);
    if (await Directory(directoryPath).exists()) {
      await Directory(directoryPath).delete(recursive: true);
    }
  }

  static Future<String> _getFileInDir({
    required String dirName,
    required String fileName,
  }) async {
    final directoryPath = await _getDir(dirName: dirName);
    return p.join(directoryPath, fileName);
  }

  static Future<String> getDatabasePath() async {
    return _getDir(dirName: _databases);
  }
  
  static Future<String> getGeneratedPdfPath({
    bool deleteOlderFiles = true,
    required String fileName,
  }) async {
    // using getApplicationSupportDirectory instead of getApplicationDocumentsDirectory
    // because android doesn't have inbuilt support to share files from  getApplicationDocumentsDirectory

    // getApplicationSupportDirectory uses => getFilesDir() in android
    // getApplicationDocumentsDirectory uses => getDir() in android
    // files from getFilesDir() can be shared easily
    // files from getDir() required some extra step to share
    // https://developer.android.com/reference/androidx/core/content/FileProvider

    final extDir = await getApplicationSupportDirectory();
    final directoryPath = p.join(extDir.path, _generatedPdf);

    if (deleteOlderFiles) {
      if (await Directory(directoryPath).exists()) {
        await Directory(directoryPath).delete(recursive: true);
      }
    }

    await Directory(directoryPath).create(recursive: true);
    return p.join(directoryPath, fileName);
  }

  static Future<String> getScreenShotFolderPath({
    bool deleteOlderFiles = true,
  }) async {
    // using getApplicationSupportDirectory instead of getApplicationDocumentsDirectory
    // because android doesn't have inbuilt support to share files from  getApplicationDocumentsDirectory

    // getApplicationSupportDirectory uses => getFilesDir() in android
    // getApplicationDocumentsDirectory uses => getDir() in android
    // files from getFilesDir() can be shared easily
    // files from getDir() required some extra step to share
    // https://developer.android.com/reference/androidx/core/content/FileProvider

    final extDir = await getApplicationDocumentsDirectory();
    final directoryPath = p.join(extDir.path, _screenshots);

    if (deleteOlderFiles) {
      if (await Directory(directoryPath).exists()) {
        await Directory(directoryPath).delete(recursive: true);
      }
    }

    await Directory(directoryPath).create(recursive: true);
    return directoryPath;
  }

  static Future<String> getProfilePicturePath({
    required String fileName,
    bool deleteOlderFiles = true,
  }) async {
    if (deleteOlderFiles) await _deleteDir(dirName: _profilePic);
    return _getFileInDir(
      dirName: _profilePic,
      fileName: fileName,
    );
  }

  static Future<String> getConfigurableIconsFolderPath({
    bool deleteOlderFiles = true,
  }) async {
    if (deleteOlderFiles) await _deleteDir(dirName: _configurableIcons);
    return _getDir(dirName: _configurableIcons);
  }

  static Future<String> getPdfPathForShowing({
    required String fileName,
    bool deleteOlderFiles = true,
  }) async {
    //copy pdf to this path with proper name while opening the file
    //because cache stores file names with unique id
    if (deleteOlderFiles) await _deleteDir(dirName: _showPdf);
    return _getFileInDir(
      dirName: _showPdf,
      fileName: fileName,
    );
  }

  static Future<String> getPathForSharedFiles({
    required String fileName,
    bool deleteOlderFiles = true,
  }) async {
    if (deleteOlderFiles) await _deleteDir(dirName: _sharedFiles);
    return _getFileInDir(dirName: _sharedFiles, fileName: fileName);
  }

  static _ContentCache get contentCache => _ContentCache();

  static _GenericCache get cache => _GenericCache();
}

class _ContentCache extends CacheManager with Cache {
  static const String dir = 'sharpsell_content_cache';

  static final _ContentCache _instance = _ContentCache._();

  factory _ContentCache() {
    return _instance;
  }

  _ContentCache._()
      : super(Config(
          dir,
          stalePeriod: _cacheStalePeriod,
          maxNrOfCacheObjects: _cacheMaxObj,
        ),);

  @override
  String get directoryName => dir;

  @override
  CacheManager get cacheManager => _instance;
}

class _GenericCache extends CacheManager with Cache {
  static const String dir = 'sharpsell_generic_cache';

  static final _GenericCache _instance = _GenericCache._();

  factory _GenericCache() {
    return _instance;
  }

  _GenericCache._()
      : super(Config(
          dir,
          stalePeriod: _cacheStalePeriod,
          maxNrOfCacheObjects: _cacheMaxObj,
        ),);

  @override
  String get directoryName => dir;

  @override
  CacheManager get cacheManager => _instance;
}
