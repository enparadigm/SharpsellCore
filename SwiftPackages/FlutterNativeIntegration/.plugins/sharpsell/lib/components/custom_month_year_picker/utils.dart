import 'package:flutter/material.dart';


DateTime monthYearOnly(DateTime dateTime) {
  return DateTime(dateTime.year, dateTime.month);
}

bool debugCheckHasMonthYearPickerLocalizations(BuildContext context) {
  assert(() {

      throw FlutterError.fromParts([
        ErrorSummary('No MonthYearPickerLocalizations found.'),
        ErrorDescription(
          '${context.widget.runtimeType} widgets require '
              'MonthYearPickerLocalizations to be provided by a Localizations '
              'widget ancestor.',
        ),
        ErrorDescription(
          'The month_year_picker2 library uses Localizations to generate '
              'messages, labels, and abbreviations.',
        ),
        ErrorHint(
          'To introduce a MonthYearPickerLocalizations, add a Localization '
              'widget with a MonthYearPickerLocalizations delegate.',
        ),
      ]);
    return true;
  }());
  return true;
}