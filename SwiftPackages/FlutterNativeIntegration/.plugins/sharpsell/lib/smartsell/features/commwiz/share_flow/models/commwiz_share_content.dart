import 'dart:typed_data';

import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/youtube_url.dart';

/// Wire `content_type` for CommWiz share (`POST /commwiz/share/templates`).
///
/// Must be one of: `text`, `image`, `document`, `video`.
enum CommwizShareContentType {
  text,
  image,
  document,
  video;

  /// API payload value (`content_type`).
  String get apiValue => name;
}

/// Content being shared when CommWiz share is opened from a plugin.
class CommwizShareContent {
  const CommwizShareContent({
    this.pluginName = '',
    this.contentType = CommwizShareContentType.image,
    this.contentTypeUrl = '',
    this.thumbnailUrl = '',
    this.shareText = '',
    this.previewBytes,
    this.shareVideoAsLink = false,
  });

  static const CommwizShareContent empty = CommwizShareContent();

  /// Plugin the seller shared from (`digital_visiting_card`, …).
  final String pluginName;

  /// Asset type sent to the templates API.
  final CommwizShareContentType contentType;

  /// URL of the shared asset. Empty when not yet uploaded.
  ///
  /// For video this is the file / YouTube / Dropbox link used on send —
  /// never the Template Preview image. Use [previewMediaUrl] for that.
  final String contentTypeUrl;

  /// Poster from the parent plugin screen (same image as the share button).
  ///
  /// Template Preview only. Send still uses [contentTypeUrl].
  final String thumbnailUrl;

  /// Parent plugin share copy. Sent as a free-form text message when the
  /// recipient's 24h window is open. Empty when the parent has none.
  ///
  /// [CommwizShare.show] runs this through
  /// [withResolvedSharePlaceholders] so `#first_name#` / `#email#` match
  /// native share. Call sites may still pass the raw template.
  final String shareText;

  /// Local preview bytes (e.g. a DVC screenshot) when there is no URL yet.
  final Uint8List? previewBytes;

  /// MC / insights / MF / launchpad / sales-bundle native share: put the
  /// video URL in copy and skip the free-form media POST. Templates still
  /// use [contentType] video.
  final bool shareVideoAsLink;

  /// Replaces signature tokens (`#first_name#`, `#email#`, …) the same
  /// way native share does.
  CommwizShareContent withResolvedSharePlaceholders({
    String Function(String text)? formatShareText,
  }) {
    if (shareText.isEmpty) return this;
    final String Function(String) format =
        formatShareText ?? StringHelper.getFormattedTextForSharing;
    return CommwizShareContent(
      pluginName: pluginName,
      contentType: contentType,
      contentTypeUrl: contentTypeUrl,
      thumbnailUrl: thumbnailUrl,
      shareText: format(shareText),
      previewBytes: previewBytes,
      shareVideoAsLink: shareVideoAsLink,
    );
  }

  /// Hosted YouTube link (not an uploaded video file).
  bool get isYoutubeVideo {
    return contentType == CommwizShareContentType.video &&
        YoutubeUrl.convertUrlToId(contentTypeUrl) != null;
  }

  /// `content_type` for `POST /commwiz/share/templates`.
  ///
  /// YouTube cannot use video templates, so the API is asked for text
  /// templates only.
  CommwizShareContentType get templatesApiContentType {
    return templatesApiType(contentType: contentType, contentTypeUrl: contentTypeUrl);
  }

  /// Maps a share payload to the templates API `content_type`.
  static CommwizShareContentType templatesApiType({
    required CommwizShareContentType contentType,
    required String contentTypeUrl,
  }) {
    if (contentType == CommwizShareContentType.video &&
        YoutubeUrl.convertUrlToId(contentTypeUrl) != null) {
      return CommwizShareContentType.text;
    }
    return contentType;
  }

  /// Image URL for Template Preview. Never the raw video file.
  ///
  /// YouTube keeps the old empty header (no poster). AWS / Dropbox use
  /// [thumbnailUrl] from the parent screen. Image / document / text use
  /// [contentTypeUrl].
  String get previewMediaUrl {
    if (contentType == CommwizShareContentType.video) {
      if (isYoutubeVideo) return '';
      return thumbnailUrl.trim();
    }
    final String explicit = thumbnailUrl.trim();
    if (explicit.isNotEmpty) return explicit;
    return contentTypeUrl;
  }

  /// Infers [CommwizShareContentType] from a filename extension.
  ///
  /// Unknown extensions use [fallback] (image for files, text for links).
  static CommwizShareContentType typeFromFileName(
    String fileName, {
    CommwizShareContentType fallback = CommwizShareContentType.image,
  }) {
    final String lower = fileName.toLowerCase();
    if (lower.endsWith('.pdf') || lower.endsWith('.csv')) {
      return CommwizShareContentType.document;
    }
    if (lower.endsWith('.mp4') || lower.endsWith('.mov') || lower.endsWith('.webm')) {
      return CommwizShareContentType.video;
    }
    if (lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.gif') ||
        lower.endsWith('.webp')) {
      return CommwizShareContentType.image;
    }
    return fallback;
  }
}
