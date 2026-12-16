/// Validation helpers for CommWiz recipient name / phone fields.
class RecipientFieldValidators {
  const RecipientFieldValidators._();

  static const int nameMinLength = 3;
  static const int nameMaxLength = 80;

  /// Empty → "Can't be empty."; too short / long → Figma messages.
  static String? validateName(String? value) {
    final String input = value?.trim() ?? '';
    if (input.isEmpty) return "Can't be empty.";
    if (input.length < nameMinLength) {
      return 'Minimum $nameMinLength characters required.';
    }
    if (input.length > nameMaxLength) {
      return 'Maximum $nameMaxLength characters allowed.';
    }
    return null;
  }

  /// Empty → "Can't be empty."; otherwise a 10-digit mobile excluding `+91`
  /// / `+91-` / `91`.
  ///
  /// Accepted unmasked forms:
  /// `8807861025`, `08807861025`, `0 88078 61025`, `+918807861025`,
  /// `+91-8807861025`, `918807861025`.
  ///
  /// Masked values (`+91-xxxxxx1135`, `7405******`) never fail — including
  /// when the mask still represents a 10-digit number.
  static String? validatePhone(String? value) {
    final String input = value?.trim() ?? '';
    if (input.isEmpty) return "Can't be empty.";
    if (isMaskedPhone(input)) return null;
    if (_hasTenDigitMobile(input)) return null;
    return 'Mobile number is not valid.';
  }

  /// True when [input] is a 10-digit Indian mobile (starts 6–9), after
  /// stripping `+91` / `91` / a leading `0` / separators.
  static bool _hasTenDigitMobile(String input) {
    return RegExp(r'^[6-9]\d{9}$').hasMatch(localMobileDigits(input));
  }

  /// Digits of the local 10-digit number, with country / trunk prefix stripped.
  ///
  /// Used for validation and to treat `+91 88843 04331`, `08884304331`,
  /// and `+918884304331` as the same phonebook identity.
  static String localMobileDigits(String input) {
    String compact = input.replaceAll(RegExp(r'[\s-]'), '');
    if (compact.startsWith('+91')) {
      compact = compact.substring(3);
    } else if (compact.startsWith('91') && compact.length == 12) {
      compact = compact.substring(2);
    }
    String digits = compact.replaceAll(RegExp(r'\D'), '');
    // India trunk prefix: `0` + 10-digit mobile (e.g. `0880786 51025`).
    if (digits.length == 11 && digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    return digits;
  }

  /// True when [phone] already contains a mask (`*` or runs of `x`).
  static bool isMaskedPhone(String? phone) {
    final String input = phone?.trim() ?? '';
    if (input.isEmpty) return false;
    if (input.contains('*')) return true;
    return RegExp(r'x{3,}', caseSensitive: false).hasMatch(input);
  }

  /// Prefers [unmasked] when present. Never returns a masked [maybeMasked]
  /// (`7624******`); falls back to [fallback] instead.
  static String preferUnmaskedPhone({
    required String fallback,
    String? unmasked,
    String? maybeMasked,
  }) {
    final String unmaskedTrimmed = (unmasked ?? '').trim();
    if (unmaskedTrimmed.isNotEmpty) return unmaskedTrimmed;

    final String maybeMaskedTrimmed = (maybeMasked ?? '').trim();
    if (maybeMaskedTrimmed.isNotEmpty && !isMaskedPhone(maybeMaskedTrimmed)) {
      return maybeMaskedTrimmed;
    }
    return fallback.trim();
  }

  /// API masked phone as returned (`7624******`). Null when [maybeMasked]
  /// is empty or is a full number.
  static String? apiMaskedPhone(String? maybeMasked) {
    final String trimmed = (maybeMasked ?? '').trim();
    if (trimmed.isEmpty || !isMaskedPhone(trimmed)) return null;
    return trimmed;
  }

  /// Confirm / list display phone when share-config masking is on.
  ///
  /// Shows the API string as-is. Does not convert `*` → `x` or apply a
  /// client-side mask.
  static String formatPhoneForMaskedDisplay(String phone) {
    return phone.trim();
  }
}
