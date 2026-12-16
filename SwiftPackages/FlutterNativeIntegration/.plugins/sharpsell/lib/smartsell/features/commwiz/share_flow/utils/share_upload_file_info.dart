import 'dart:typed_data';

import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';

/// `file_name` + `file_type` for `POST /commwiz/share/uploads`.
class ShareUploadFileInfo {
  const ShareUploadFileInfo({
    required this.fileName,
    required this.fileType,
  });

  final String fileName;
  final String fileType;

  factory ShareUploadFileInfo.fromContent(CommwizShareContent content) {
    final String plugin = content.pluginName.trim().isEmpty ? 'share' : content.pluginName.trim();
    final String url = content.contentTypeUrl.trim();
    final String basename = _basenameFromUrl(url);
    final Uint8List? preview = content.previewBytes;

    // Personalized posters send preview bytes. Keep the source URL
    // extension so a `.gif` upload is not rewritten as `png` (POTD
    // already works because it sends the URL with no preview bytes).
    if (preview != null && preview.isNotEmpty) {
      final String ext = basename.isNotEmpty
          ? fileTypeFromName(basename, content.contentType)
          : _fallbackType(content.contentType);
      return ShareUploadFileInfo(
        fileName: '$plugin.$ext',
        fileType: ext == 'jpg' ? 'jpeg' : ext,
      );
    }

    if (basename.isNotEmpty) {
      return ShareUploadFileInfo(
        fileName: basename,
        fileType: fileTypeFromName(basename, content.contentType),
      );
    }

    final String fallbackType = _fallbackType(content.contentType);
    return ShareUploadFileInfo(
      fileName: '$plugin.$fallbackType',
      fileType: fallbackType == 'jpg' ? 'jpeg' : fallbackType,
    );
  }

  /// Maps a filename / URL extension to the uploads allowlist.
  static String fileTypeFromName(
    String fileName, [
    CommwizShareContentType contentType = CommwizShareContentType.image,
  ]) {
    final String ext = _extension(fileName);
    switch (ext) {
      case 'jpeg':
        return 'jpeg';
      case 'jpg':
        return 'jpg';
      case 'png':
        return 'png';
      case 'pdf':
        return 'pdf';
      case 'gif':
        return 'gif';
      case 'csv':
        return 'csv';
      default:
        return _fallbackType(contentType);
    }
  }

  static String _fallbackType(CommwizShareContentType contentType) {
    switch (contentType) {
      case CommwizShareContentType.document:
        return 'pdf';
      case CommwizShareContentType.image:
      case CommwizShareContentType.video:
      case CommwizShareContentType.text:
        return 'png';
    }
  }

  static String _basenameFromUrl(String url) {
    if (url.isEmpty) return '';
    final String withoutQuery = url.split('?').first;
    final List<String> parts = withoutQuery.split('/');
    final String last = parts.isEmpty ? '' : parts.last;
    return last.trim();
  }

  static String _extension(String fileName) {
    final int dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) return '';
    return fileName.substring(dot + 1).trim().toLowerCase();
  }
}
