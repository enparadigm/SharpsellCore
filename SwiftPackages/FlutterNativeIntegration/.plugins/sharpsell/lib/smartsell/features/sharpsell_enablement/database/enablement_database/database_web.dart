import 'dart:async';
import 'package:drift/drift.dart';
import 'package:drift/web.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:universal_platform/universal_platform.dart';
import 'dart:html' if (dart.library.js) 'dart:html' as html;

LazyDatabase openConnection() {
  return LazyDatabase(() async {
    try {
      // Check if IndexedDB is supported
      final supportsIndexedDb = await DriftWebStorage.supportsIndexedDb();

      if (supportsIndexedDb) {
        // Check if localStorage key exists - if it does, migration is needed
        final hasLocalStorageData = _hasLocalStorageData();

        // Use IndexedDB with automatic migration from localStorage only if localStorage data exists
        // This will migrate existing data from localStorage to IndexedDB on first run
        // The migration happens automatically when the storage is first opened,
        // ensuring users don't lose their data when upgrading to IndexedDB storage
        final storage = DriftWebStorage.indexedDb(
          'smartsell_db',
        );

        if (hasLocalStorageData) {
          Log.i('Sharpsell Database - Migrating database');
          // Schedule cleanup after a delay to allow migration to complete
          // Migration happens when database is first opened (lazy), so we wait a bit
          Future.delayed(const Duration(seconds: 2), () {
            _cleanupLocalStorageAfterMigration();
          });
        } else {
          Log.i('Sharpsell Database - No migration needed');
          // Also check and clean up on every launch in case localStorage key still exists
          // This handles edge cases where cleanup didn't happen previously
          _cleanupLocalStorageAfterMigration();
        }

        return WebDatabase.withStorage(storage);
      } else {
        // Fallback to localStorage if IndexedDB is not supported
        Log.i(
            'Sharpsell Database - IndexedDB not supported, using localStorage');
        return WebDatabase('smartsell_db');
      }
    } catch (e, stackTrace) {
      // If migration fails, fallback to localStorage to prevent data loss
      Log.e('Sharpsell Database - Error migrating database', e, stackTrace);
      return WebDatabase('smartsell_db');
    }
  });
}

const smartsellLocalDbKeys = [
  'moor_db_str_smartsell_db',
  'moor_db_version_smartsell_db'
];

/// Checks if localStorage contains database data
bool _hasLocalStorageData() {
  if (!UniversalPlatform.isWeb) return false;

  try {
    // Drift typically uses the database name directly or with a prefix
    // Check for both possible key formats

    for (final key in smartsellLocalDbKeys
) {
      if (html.window.localStorage.containsKey(key)) {
        return true;
      }
    }
    return false;
  } catch (e) {
    // If we can't check, assume no data (safer to not migrate than to lose data)
    Log.w('Sharpsell Database - Error checking database: $e');
    return false;
  }
}

/// Cleans up localStorage key after migration to IndexedDB
/// Checks for common Drift localStorage key patterns and removes them
void _cleanupLocalStorageAfterMigration() {
  if (!UniversalPlatform.isWeb) return;

  try {
    // Drift typically uses the database name directly or with a prefix
    // Check for both possible key formats
    // clearing the db and its version key

    for (final key in smartsellLocalDbKeys
) {
      if (html.window.localStorage.containsKey(key)) {
        html.window.localStorage.remove(key);
        Log.i('Sharpsell Database - Migration cleanup completed');
      }
    }
  } catch (e) {
    // Silently handle errors - this is a cleanup operation
    Log.w('Sharpsell Database - Error cleaning up migration: $e');
  }
}
