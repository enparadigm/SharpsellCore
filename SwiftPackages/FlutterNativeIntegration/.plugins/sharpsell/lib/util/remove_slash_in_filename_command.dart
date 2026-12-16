/// Utility command to strip forward slashes from file names.
///
/// Used across core features when building file paths that must not
/// contain directory separators.
class RemoveSlashInFileNameCommand {
  /// Returns [fileName] with all `/` characters removed.
  String run({required String fileName}) {
    return fileName.replaceAll("/", "");
  }
}
