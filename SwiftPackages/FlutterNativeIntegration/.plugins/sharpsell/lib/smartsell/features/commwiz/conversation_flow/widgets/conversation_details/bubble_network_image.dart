import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Remote image inside a chat bubble.
///
/// Exists for one reason: **WABA media URLs are pre-signed**, so the same asset
/// comes back with a different signature on every fetch. Keyed on the full URL
/// — which is what `Image.network` and a bare [CachedNetworkImage] both do —
/// every refetch of the thread invalidates every image and re-downloads the
/// lot. [cacheKeyFor] drops the query string so the key follows the asset
/// rather than the signature.
///
/// [placeholder] defaults to [fallback]. That matters: unlike `Image.network`,
/// which resolves synchronously out of Flutter's in-memory `ImageCache`,
/// [CachedNetworkImage] reads through a disk cache and so is asynchronous even
/// on a hit. Rendering the same widget for "loading" and "failed" means that
/// read shows the sized placeholder already in the layout instead of a hole.
class BubbleNetworkImage extends StatelessWidget {
  const BubbleNetworkImage({
    required this.url,
    required this.fallback,
    super.key,
    this.placeholder,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String url;

  /// Shown when the image fails, and while it loads unless [placeholder] is
  /// given. Must be self-sizing or sized to match, or the bubble will jump.
  final Widget fallback;

  /// Overrides [fallback] for the loading state only.
  final Widget? placeholder;

  final double? width;
  final double? height;
  final BoxFit fit;

  /// The URL with its query string and fragment removed.
  ///
  /// Returns [url] unchanged when it isn't parseable as an absolute URI, which
  /// keeps behaviour identical to keying on the raw string for anything
  /// unexpected. If a deployment ever puts the signature in the *path*, this
  /// degrades to per-fetch keys — no worse than before, just no better.
  static String cacheKeyFor(String url) {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) return url;
    return Uri(
      scheme: uri.scheme,
      userInfo: uri.userInfo.isEmpty ? null : uri.userInfo,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
    ).toString();
  }

  @override
  Widget build(BuildContext context) {
    if (url.trim().isEmpty) return fallback;

    return CachedNetworkImage(
      imageUrl: url,
      cacheKey: cacheKeyFor(url),
      width: width,
      height: height,
      fit: fit,
      // No cross-fade. A fade here reads as a flicker when the image was
      // already cached, which is the common case.
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholderFadeInDuration: Duration.zero,
      placeholder: (_, __) => placeholder ?? fallback,
      errorWidget: (_, __, ___) => fallback,
    );
  }
}
