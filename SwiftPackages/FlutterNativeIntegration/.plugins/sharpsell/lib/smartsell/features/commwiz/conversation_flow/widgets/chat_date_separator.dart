import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Centered pill marking a change of day in the thread.
///
/// Figma date pill — white, grey border, px spacing12, py spacing2.
class ChatDateSeparator extends StatelessWidget {
  const ChatDateSeparator({required this.date, super.key});

  final DateTime date;

  /// `Today` / `Yesterday` for the recent days, `dd/MM/yy` beyond that.
  static String label(DateTime value, {required DateTime now}) {
    final DateTime day = DateTime(value.year, value.month, value.day);
    final DateTime today = DateTime(now.year, now.month, now.day);

    if (day == today) return 'Today';
    if (day == today.subtract(const Duration(days: 1))) return 'Yesterday';
    return DateFormat('dd/MM/yy').format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacing12,
          vertical: AppSpacing.spacing2,
        ),
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: context.theme.grey2),
        ),
        child: Text(
          label(date, now: DateTime.now()),
          style: context.theme.textTheme.paragraph3Dark,
        ),
      ),
    );
  }
}
