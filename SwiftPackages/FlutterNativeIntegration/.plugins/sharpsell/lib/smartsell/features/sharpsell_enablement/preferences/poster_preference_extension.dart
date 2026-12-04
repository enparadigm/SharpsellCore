import 'dart:convert';

import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

/// Key for poster editor / React bridge metadata (same string as `main_v2`).
const String kPosterMetaPreferenceKey = 'POSTER_META';

/// Enablement (poster personalisation) preferences on [SharpsellPreference].
///
/// Uses [SharpsellPreference.prefSetString] / [prefGetString] like other modules
/// so core stays lean.
extension PosterPreferenceExtension on SharpsellPreference {
  /// Persists poster metadata for the embedded web app (e.g. Flutter web → React).
  void setPosterMeta(Map<String, dynamic> posterMetaData) {
    prefSetString(kPosterMetaPreferenceKey, jsonEncode(posterMetaData));
  }

  /// Reads poster metadata written by [setPosterMeta].
  Map<String, dynamic>? getPosterMeta() {
    final String? data = prefGetString(kPosterMetaPreferenceKey);
    if (data != null) {
      return jsonDecode(data) as Map<String, dynamic>;
    }
    return null;
  }
}
