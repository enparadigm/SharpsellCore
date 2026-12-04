// Flutter imports:
import 'package:flutter/material.dart';

class SharpsellWrap extends StatelessWidget {
  final List<Widget> items;

  const SharpsellWrap({
    required this.items,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final maxW = constraint.maxWidth.isFinite ? constraint.maxWidth : 0.0;
        final itemWidth = _itemWidth(maxW);
        return Wrap(
          children: [
            for (final w in items) SizedBox(width: itemWidth, child: w),
          ],
        );
      },
    );
  }

  /// ~300px per column, at most 3 columns (same idea as before).
  static double _itemWidth(double maxAvailableWidth) {
    if (!maxAvailableWidth.isFinite || maxAvailableWidth <= 0) return 0;
    var perRow = (maxAvailableWidth / 300).floor();
    if (perRow < 1) perRow = 1;
    if (perRow > 3) perRow = 3;
    return maxAvailableWidth / perRow;
  }
}
