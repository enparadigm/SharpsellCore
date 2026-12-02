/// Phone-number display formatting, shared by every Commwiz model.
///
/// Lives in the models layer rather than a screen util because both the
/// conversations DTOs and the UI models need it, and neither should reach into
/// a widget package for a string helper.
class CommwizPhone {
  const CommwizPhone._();

  /// Renders `+91 9029080380` from a number and its country code.
  ///
  /// Returns the number unchanged when no country code is available — the
  /// messages endpoint doesn't send one, so the chat header falls back to the
  /// bare number.
  ///
  /// Works on masked numbers too (`+91 ******0380`), since masking only
  /// replaces digits.
  static String? format(String? number, {String? countryCode}) {
    final String? trimmed = number?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;

    // Already prefixed by the server — don't double it up.
    if (trimmed.startsWith('+')) return trimmed;

    final String code =
        (countryCode ?? '').trim().replaceAll('+', '').replaceAll(' ', '');
    if (code.isEmpty) return trimmed;

    return '+$code $trimmed';
  }
}
