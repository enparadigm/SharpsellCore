import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

/// Builds in-app deep link URLs of the form `{baseUrl}/app/#/{path}`.
///
/// Centralises the `{baseUrl}/app/#/...` construction that individual features
/// (insights, pitchwiz, co-pilot, etc.) would otherwise duplicate. Pass a
/// route path such as `insightsDetail/123`; a leading slash is optional.
class DeepLinkBuilder {
  const DeepLinkBuilder._();

  /// Configured app base URL, or an empty string when unavailable.
  static String get baseUrl =>
      SharpsellPreference().getConfig()?.baseUrl ?? '';

  /// Returns `{baseUrl}/app/#/{path}` using the configured app base URL.
  ///
  /// When the base URL is unavailable, an app-relative `/app/#/{path}` is
  /// returned (matching the previous inline behaviour where an empty base URL
  /// produced a relative link).
  static String forPath(String path) {
    final String cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return '$baseUrl/app/#/$cleanPath';
  }
}
