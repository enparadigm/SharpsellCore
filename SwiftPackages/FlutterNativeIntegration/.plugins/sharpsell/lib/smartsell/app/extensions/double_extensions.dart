import 'package:intl/intl.dart';
import 'dart:math' as math;

extension DoubleHelpers on double {
  String get asCurrency =>
      '₹${NumberFormat("##,##,##,###").format(this == -0 ? 0 : this)}';
  String get format => '${NumberFormat('##,##,##,###').format(this)}';
  String get asDecimalFormat => '${NumberFormat('##,##,##,###.#####').format(this)}';
  String get asShortCurrency {
    if (this / 10000000 >= 1) {
      return '₹${(this / 10000000).toStringAsFixed(1)} Crore';
    }
    if (this / 100000 >= 1) {
      return '₹${(this / 100000).toStringAsFixed(1)} Lakh';
    }
    if (this / 1000 >= 1) {
      return '₹${(this / 1000).toStringAsFixed(1)} Thousand';
    }
    return asCurrency;
  }

  String get asYears => (this == 1) ? '$this year' : '$this years';

  String get asPercentage => '${this == -0 ? 0 : this}%';
}

extension OptionalDoubleHelpers on double? {
  String? get asCurrency =>
      this == null ? null : '₹${NumberFormat("##,##,##,###").format(this)}';
  String? get asPercentage => this == null ? null : '$this%';
  String get asYears => (this == 1) ? '$this year' : '$this years';

  String? get asShortCurrency {
    if (this == null) return null;
    if (this! / 10000000 >= 1) {
      return '₹${(this! / 10000000).toStringAsFixed(1)} Crore';
    }
    if (this! / 100000 >= 1) {
      return '₹${(this! / 100000).toStringAsFixed(1)} Lakh';
    }
    if (this! / 1000 >= 1) {
      return '₹${(this! / 1000).toStringAsFixed(1)} Thousand';
    }
    return asCurrency;
  }
}

extension DoubleListHelpers on List<double> {
  double get sum => isEmpty ? 0.0 : reduce((value, element) {
    return value + element;
  });
  double get max => reduce(math.max);
  double get min => reduce(math.min);
  List<double> get compact => where((val) => val != null).toList();
}

