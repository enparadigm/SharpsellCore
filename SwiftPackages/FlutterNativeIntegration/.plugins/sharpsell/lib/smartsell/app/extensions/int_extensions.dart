import 'package:intl/intl.dart';
import 'dart:math' as math;

extension IntExtensions on int? {
  String toMinutesSeconds() {
    if (this == null) {
      return '-';
    } else {
      final int minutes = this! ~/ 60;
      final int seconds = this! % 60;

      final String minutesString = minutes.toString().padLeft(2, '0');
      final String secondsString = seconds.toString().padLeft(2, '0');

      return '${minutesString}m:${secondsString}s';
    }
  }

  String? get asCurrency =>
      this == null ? null : '₹${NumberFormat("##,##,##,###").format(this)}';

  String? get asShortCurrency {
    if (this == null) return null;
    if (this! / 10000000 >= 1) {
      return '₹${(this!.toDouble() / 10000000).toStringAsFixed(1)} Crore';
    }
    if (this! / 100000 >= 1) {
      return '₹${(this!.toDouble() / 100000).toStringAsFixed(1)} Lakh';
    }
    if (this! / 1000 >= 1) {
      return '₹${(this!.toDouble() / 1000).toStringAsFixed(1)} Thousand';
    }
    return asCurrency;
  }

  String get asYears => (this == 1) ? '$this year' : '$this years';

  String? get asPercentage => this == null ? null : '$this%';
}

extension IntHelpers on int {
  String get asCurrency => '₹${NumberFormat("##,##,##,###").format(this)}';

  String get asShortCurrency {
    if (this / 10000000 >= 1) {
      return '₹${(toDouble() / 10000000).toStringAsFixed(1)} Crore';
    }
    if (this / 100000 >= 1) {
      return '₹${(toDouble() / 100000).toStringAsFixed(1)} Lakh';
    }
    if (this / 1000 >= 1) {
      return '₹${(toDouble() / 1000).toStringAsFixed(1)} Thousand';
    }
    return asCurrency;
  }

  String get asYears => (this == 1) ? '$this year' : '$this years';

  String get asPercentage => '$this%';
}

extension IntListHelpers on List<int> {
  int get sum => reduce((value, element) => value + element);
  int get max => reduce(math.max);
  int get min => reduce(math.min);
}