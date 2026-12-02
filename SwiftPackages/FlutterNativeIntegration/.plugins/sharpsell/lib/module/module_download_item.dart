/// A single downloadable item provided by a feature module during sync.
///
/// Core uses this to download module-owned assets alongside its own content.
class ModuleDownloadItem {
  /// Database or content identifier for this item.
  final int id;

  /// Remote URL to download.
  final String url;

  /// Content type descriptor (e.g. `'video'`, `'poster'`, `'pdf'`).
  final String type;

  /// Creates a [ModuleDownloadItem].
  const ModuleDownloadItem({
    required this.id,
    required this.url,
    required this.type,
  });
}

/// Result of a module's [SharpsellModule.onSync] call.
///
/// Carries success flag plus optional download items and URLs so the core
/// can build the download list and clean orphaned files without separate
/// [getDownloadItems] / [getAllDownloadUrls] methods on the module.
class ModuleSyncResult {
  /// Whether this module's sync succeeded.
  final bool success;

  /// Items this module wants the sync flow to download. Empty if none.
  final List<ModuleDownloadItem> downloadItems;

  /// All download URLs owned by this module (for orphan cleanup). Empty if none.
  final Set<String> allDownloadUrls;

  const ModuleSyncResult({
    required this.success,
    this.downloadItems = const [],
    this.allDownloadUrls = const {},
  });

  /// No-op sync: success with no downloads.
  static const ModuleSyncResult empty = ModuleSyncResult(success: true);
}
