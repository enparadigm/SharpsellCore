import 'package:intl/intl.dart';

extension DoubleHelpers on double {
  String get asCurrency => '₹${NumberFormat('##,##,##,###').format(this)}';
  String get asPercentage => '$this%';
}

extension IntHelpers on int {
  String get asCurrency => '₹${NumberFormat('##,##,##,###').format(this)}';
  String get asPercentage => '$this%';
}
