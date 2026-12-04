import 'package:intl/intl.dart';

extension DateHelpers on DateTime {
  static DateTime get today => DateTime(DateTime.now().year,
      DateTime.now().month, DateTime.now().day, 0, 0, 0, 0, 0);

  static DateTime get tomorrow => today.add(const Duration(days: 1));
  static DateTime get yesterday => today.subtract(const Duration(days: 1));

  String get asDb => DateFormat('yyyy-MM-dd').format(this);

  int toAge() {
    var age = DateTime.now().year - year;
    if (month > DateTime.now().month) {
      age--;
    } else if (month == DateTime.now().month) {
      final day1 = DateTime.now().day;
      final day2 = day;
      if (day2 > day1) {
        age--;
      }
    }
    return age;
  }

  static DateTime? fromAge(int? age, {int minAgeInDays = 0}) {
    if (age == null) return null;
    final now = DateTime.now();
    return DateTime(
      now.year - age,
      now.month,
      now.day - (age == 0 ? minAgeInDays : 0),
    );
  }
}