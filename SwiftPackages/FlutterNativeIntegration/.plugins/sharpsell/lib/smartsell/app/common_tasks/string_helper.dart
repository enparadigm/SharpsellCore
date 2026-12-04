import 'package:flutter/services.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

class StringHelper {
  static String capitalize(String value) {
    if (value.trim().isEmpty) return "";
    return value
        .split(" ")
        .map((word) {
          if (word.isEmpty) return "";
          return "${word[0].toUpperCase()}${word.substring(1).toLowerCase()}";
        })
        .join(" ");
  }

  static String getFormattedTextForSharing(String text) {
    final SharpsellPreference pref = SharpsellPreference();
    final UserSignature signature = pref.getSignature();
    return signature.replaceSignaturePlaceHolders(text);
  }

  /// Fills recipient tokens in share copy after the seller picks a contact.
  static String replaceProspectPlaceholders(
    String text, {
    required String prospectName,
    required String prospectNumber,
  }) {
    return text
        .replaceAll('#prospectname#', prospectName)
        .replaceAll('#prospectmobilenumber#', prospectNumber)
        .replaceAll('#prospectnumber#', prospectNumber);
  }

  /// Appends [url] to share copy. FAQ / MF video uses a blank line;
  /// DPE / insights use a space; MC / launchpad / sales-bundle video
  /// uses ` : `.
  static String appendShareUrl(String shareText, String url, {String separator = ' \n\n '}) {
    final String text = shareText.trim();
    final String link = url.trim();
    if (link.isEmpty) return shareText;
    if (text.isEmpty) return link;
    return '$text$separator$link';
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: StringHelper.capitalize(newValue.text),
      selection: newValue.selection,
    );
  }
}
