import 'package:sharpsell/smartsell/app/common_tasks/youtube_url.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:universal_platform/universal_platform.dart';

/// Utility command that builds a YouTube thumbnail URL from a video URL.
///
/// On web, the thumbnail URL is proxied through the backend to avoid
/// CORS issues. On native platforms the raw `img.youtube.com` URL is
/// returned.
class GetYoutubeThumbnailUrlCommand {
  /// Returns the thumbnail URL for the given YouTube [url].
  String run(String url) {
    final String thumbnailUrl =
        "https://img.youtube.com/vi/${YoutubeUrl.convertUrlToId(url)}/mqdefault.jpg";
    if (UniversalPlatform.isWeb) {
      String baseUrl = SharpsellPreference().getConfig()!.baseUrl; // Safe: only called after login when config is set. Nullable only before login.
      baseUrl = baseUrl.substring(0, baseUrl.indexOf('.com') + 4);
      return "$baseUrl/pyapi/app/getImage?url=$thumbnailUrl";
    } else {
      return thumbnailUrl;
    }
  }
}
