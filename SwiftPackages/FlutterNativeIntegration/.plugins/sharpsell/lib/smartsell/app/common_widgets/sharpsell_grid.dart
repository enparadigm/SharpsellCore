// Flutter imports:
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellGrid extends StatelessWidget {
  final List<Widget> items;
  final bool withDivider;
  final Widget? widgetDivider;
  final int? noOfColumns;
  const SharpsellGrid({
    Key? key,
    required this.items,
    this.withDivider = false,
    this.widgetDivider,
    this.noOfColumns,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // loop rows and cols to render items in each cell
    // on basis of screen width, decide how many items to render in one row
    final int itemsPerRow = noOfColumns ?? getPerRowItemsCount(context);
    final int rowCount = (items.length / itemsPerRow).ceil();
    return Column(
      children: [
        // Loop rows
        ...List.generate(
          rowCount,
          (rowIndex) => Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  // Loop columns and render items
                  children: List.generate(itemsPerRow, (colIndex) {
                    final int itemIndex = (rowIndex * itemsPerRow) + colIndex;
                    // render Container() for extra spaces on right side, when there is less items in last row
                    return Expanded(child: (itemIndex >= items.length) ? Container() : items[itemIndex]);
                  }),
                ),
              ),
              // render an optional divider for cases where design expects a line between rows. This can be any widget passed as widgetDivider.
              if (withDivider && rowIndex < (rowCount - 1)) widgetDivider ?? Divider(height: 1, color: context.theme.grey2),
            ],
          ),
        )
      ],
    );
  }

  int getPerRowItemsCount(BuildContext context) {
    if (BreakPoint.mobile == context.getBreakPoint) return 1;
    if ([BreakPoint.tabletPortrait, BreakPoint.tabletLandscape].contains(context.getBreakPoint)) return 2;

    return 3;
  }
}
