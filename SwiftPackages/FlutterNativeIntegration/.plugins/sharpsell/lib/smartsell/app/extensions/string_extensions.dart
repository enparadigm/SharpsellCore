import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

// This function helps to print very Long String
void printLongString(String text) {
  final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
  pattern.allMatches(text).forEach((match) => print(match.group(0)));
}

extension StringExtensions on String {
  bool containsIgnoreCase(String? other) {
    if (other != null) {
      return toLowerCase().contains(other.toLowerCase());
    } else {
      return false;
    }
  }

  String formatDuration() {
    double durationInSeconds = double.parse(this);
    int minutes = durationInSeconds ~/ 60; // Get whole minutes
    int seconds = (durationInSeconds % 60).round(); // Get remaining seconds

    return "${minutes}m:${seconds}s"; // Format as XmYs
  }

  String removeWhitespace() {
    return replaceAll(' ', '');
  }

  String toSnakeCase() {
    // Use a regular expression to split the input string by non-alphanumeric characters
    final RegExp exp = RegExp(r'(?<=[a-z0-9])(?=[A-Z])|[\s_]+');
    final List<String> words = split(exp);

    // Convert each word to lowercase
    final List<String> lowercaseWords =
        words.map((word) => word.toLowerCase()).toList();

    // Join the words with underscores
    final String snakeCaseString = lowercaseWords.join('_');

    return snakeCaseString;
  }

  /// Converts hex code string to color
  Color get color {
    try {
      return Color(int.parse(replaceFirst('#', '0xFF')));
    } catch (e) {
      Log.i(this);
      Log.e(e);
    }
    return Colors.black;
  }

  /// converts String to mentioned font weight
  FontWeight get fontWeight => _getFontWeight(this);

  FontWeight _getFontWeight(String fontWeight) {
    switch (fontWeight) {
      case '100':
        return FontWeight.w100;
      case '200':
        return FontWeight.w200;
      case '300':
        return FontWeight.w300;
      case '400':
        return FontWeight.w400;
      case '500':
        return FontWeight.w500;
      case '600':
        return FontWeight.w600;
      case '700':
        return FontWeight.w700;
      case '800':
        return FontWeight.w800;
      case '900':
        return FontWeight.w900;
      case 'regular':
        return FontWeight.normal;
      case 'bold':
        return FontWeight.bold;
    }
    return FontWeight.normal;
  }

  String toLocalDateTime({bool onlyDateFormat = false, String dateTimeFormat = "dd-MM-yyyy HH:mm", String dateFormat = "dd-MM-yyyy"}) {
    try {
      if ([null, "null"].contains(this)) return '-';
      final DateTime dateTime = DateTime.parse(this);
      final DateTime localTime = dateTime.toLocal();
      return onlyDateFormat ? DateFormat(dateFormat).format(localTime) : DateFormat(dateTimeFormat).format(localTime);
    } catch (e) {
      // print(e);
      return this;
    }
  }

  String timeToUTC() {
    DateTime parsedDate = DateFormat('yyyy-MM-dd HH:mm:ss').parse(this);
    try {
      final DateTime utcTime = parsedDate.toUtc();
      return DateFormat('yyyy-MM-dd HH:mm:ss').format(utcTime);
    } catch (e) {
      return this;
    }
  }

  String addYearsToCurrentDate(int yearsToAdd) {
    final dateTime = DateTime.parse(this);
    final DateTime newDate = dateTime.add(Duration(days: 365 * yearsToAdd));
    return newDate.toString();
  }

  String toMonthYearFormat() {
    final dateTime = DateTime.parse(this);
    return DateFormat("dd/MM/yyyy").format(dateTime);
  }

  int convertToSeconds() {
    try {
      final List<String> parts = this.split(':'); // Split the string by ':'
      final int minutes = int.parse(parts[0]); // Parse the minutes
      final int seconds = int.parse(parts[1]); // Parse the seconds
      return (minutes * 60) + seconds;
    } catch (e) {
      return 0;
    }
    // Convert to total seconds
  }

  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + this.substring(1);
  }

  double parseAsCurrency() {
    return double.parse(replaceFirst(RegExp(r'Rs\.'), ''));
  }

  List<String> get lines => split(RegExp(r'\r?\n'));
}

extension NullableStringExtensions on String? {
  /// Returns the trimmed string, or null when null/empty/whitespace-only.
  String? get trimmedOrNull {
    final value = this;
    if (value == null) return null;
    final trimmedValue = value.trim();
    return trimmedValue.isEmpty ? null : trimmedValue;
  }
}
