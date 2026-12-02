import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

enum STRowPosition { START, MIDDLE, END }

enum STCellPosition { START, MIDDLE, END, START_END }

enum STCellHorizontalAlignment {
  auto, // aligns STCellPosition.START to left, and rest to right
  center,
  right,
  left,
  justify,
}

class SimpleTable extends StatelessWidget {
  final List<SimpleTableRow> children;

  const SimpleTable({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: children
          .asMap()
          .entries
          .map((e) => e.value.build(context,
              rowPosition: getRowPosition(e.key, children.length),
            ),
          )
          .toList(),
    );
  }

  STRowPosition getRowPosition(int currentIndex, int length) {
    if (currentIndex == 0) {
      return STRowPosition.START;
    } else if (currentIndex == length - 1) {
      return STRowPosition.END;
    } else {
      return STRowPosition.MIDDLE;
    }
  }
}

class SimpleTableRow extends StatelessWidget {
  late final List<SimpleTableCell> children;

  final Color backgroundColor;
  final STCellHorizontalAlignment horizontalAlignment;
  final bool isBold;
  final bool isNoRiders;
  final bool isYouPayGetTable;

  SimpleTableRow(
      {Key? key,
      required this.children,
      this.backgroundColor = Colors.transparent,
      this.horizontalAlignment = STCellHorizontalAlignment.auto,
      this.isBold = false,
      this.isNoRiders = false,
    this.isYouPayGetTable = false,
  }) : super(key: key);

  @override
  Widget build(
    BuildContext context, {
    STRowPosition rowPosition = STRowPosition.MIDDLE,
  }) {
    return IntrinsicHeight(
      child: Container(
        constraints: BoxConstraints(
          minHeight: isYouPayGetTable ? 22 : 20,
          minWidth: 152,
        ),
        color: backgroundColor,
        child: Row(
          children: children
              .asMap()
              .entries
              .map((e) => e.value.build(
                    context,
                    cellPosition: getCellPosition(e.key, children.length),
                    rowPosition: rowPosition,
                    rowLevelCellAlignment: horizontalAlignment,
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  STCellPosition getCellPosition(int currentIndex, int length) {
    if (currentIndex == 0 && currentIndex == length - 1) {
      return STCellPosition.START_END;
    } else if (currentIndex == 0) {
      return STCellPosition.START;
    } else if (currentIndex == length - 1) {
      return STCellPosition.END;
    } else {
      return STCellPosition.MIDDLE;
    }
  }
}

abstract class SimpleTableCell extends StatelessWidget {
  final int flex;

  SimpleTableCell._(this.flex);

  @override
  Widget build(
    BuildContext context, {
    STRowPosition? rowPosition,
    STCellPosition? cellPosition,
    STCellHorizontalAlignment? rowLevelCellAlignment,
    bool? isRowBold,
  });
}

class SimpleTableTextCell extends SimpleTableCell {
  final String text;
  final String? subText;
  final bool isExpanded;
  @override
  final int flex;
  final STCellHorizontalAlignment? cellAlignment;
  final bool isBold;
  final Color textColor;
  final Color? subTextColor;
  final Color backgroundColor;
  final double horizontalPadding;
  final double verticalPadding;
  final double fontSize;
  final bool isBorderRequired;
  final bool autoSizeCurrency;
  final String? longestText;
  final int? rowLength;
  final String? svgAssetPath;
  final bool isPlanDetails;
  final TextStyle? textStyle;
  SimpleTableTextCell(
      {required this.text,
      this.subText,
      this.isExpanded = true,
      this.flex = 1,
      // ignore: avoid_init_to_null
      this.cellAlignment = null,
      this.isBold = false,
      this.textColor = const Color(0xFF221F20),
      this.subTextColor = const Color(0xFF221F20),
      this.backgroundColor = Colors.transparent,
      this.horizontalPadding = 10,
      this.verticalPadding = 7,
      this.fontSize = 12,
    this.isBorderRequired = false,
    this.autoSizeCurrency = false,
      this.rowLength,
      this.longestText,
      this.svgAssetPath,
    this.isPlanDetails = false,
    this.textStyle,
  }) : super._(flex);

  final noBorder = BorderSide.none;

  double _resizeCurrency(String text, double fontsize) {
    if (longestText != null && rowLength != null && rowLength! > 5) {
      final int _length = longestText!.length; //7
      if (_length > 8) {
        return fontsize - (_length - 6);
      } else if (_length > 6) return fontsize - (_length - 5); // 10 - (8-5) == 7
      // else if (text.length > 6) return fontsize - (text.length - 6) / 1;
    }
    if (!text.startsWith('₹ ')) return fontsize;
    if (text.length > 14) return fontsize - (text.length - 14) / 2;
    return fontsize;
  }

  @override
  Widget build(
    BuildContext context, {
    STRowPosition? rowPosition = STRowPosition.MIDDLE,
    STCellPosition? cellPosition = STCellPosition.MIDDLE,
    STCellHorizontalAlignment? rowLevelCellAlignment =
        STCellHorizontalAlignment.auto,
    bool? isRowBold = false,
  }) {
    final resolvedAlignment = cellAlignment ?? rowLevelCellAlignment;
    Widget content;
    if (svgAssetPath != null) {
      content = Align(
          alignment: alignmentFor(resolvedAlignment, cellPosition),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
              padding: EdgeInsets.fromLTRB(0, 0, SmartsellSpacingConstants.spacing8, 0),
              child: BIConfigurableImage(
                imageUrl: svgAssetPath!,
                width: 32,
                  height: 32,
                  // color: textColor,
                ),
              ),
              Expanded(
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    textAlign:
                        textAlignmentFor(resolvedAlignment, cellPosition),
                    style: context.theme.textTheme.heading5Dark.copyWith(
                      color: context.theme.iconGrey,
                      fontSize: autoSizeCurrency ? _resizeCurrency(text, fontSize) : 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subText != null)
                    Text(
                        '$subText',
                        softWrap: true,
                      textAlign:
                          textAlignmentFor(resolvedAlignment, cellPosition),
                      style: context.theme.textTheme.heading3Dark.copyWith(
                        color: context.theme.accentDark,
                        fontSize: autoSizeCurrency ? _resizeCurrency(text, fontSize) : 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
              ),
            ],
        ),
      );
    } else {
      content = Align(
        alignment: alignmentFor(resolvedAlignment, cellPosition),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MediaQuery(
              data: const MediaQueryData(),
              child: Text(
                text,
                textAlign: textAlignmentFor(resolvedAlignment, cellPosition),
                style: textStyle?.copyWith(
                      fontSize: autoSizeCurrency ? _resizeCurrency(text, fontSize) : fontSize,
                      fontWeight: isRowBold! || isBold ? FontWeight.w700 : FontWeight.w400,
                    ) ??
                    TextStyle(
                  fontFamily: 'Arial',
                  fontSize: autoSizeCurrency
                      ? _resizeCurrency(text, fontSize)
                      : fontSize,
                  color: (isPlanDetails && !(isRowBold! || isBold)) ? context.theme.accentDark : textColor,
                  fontWeight:
                      isRowBold! || isBold ? FontWeight.w400 : FontWeight.w700,
                ),
              ),
            ),
            if (subText != null)
              MediaQuery(
                data: const MediaQueryData(),
                child: Text(
                  subText!,
                  textAlign: textAlignmentFor(resolvedAlignment, cellPosition),
                  style: TextStyle(
                    fontFamily: 'Arial',
                    fontSize: autoSizeCurrency
                        ? _resizeCurrency(subText!, fontSize)
                        : fontSize,
                    color: textColor,
                    fontWeight:
                        isRowBold! || isBold ? FontWeight.w400 : FontWeight.w100,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    final Widget textField = Container(
      constraints: BoxConstraints(
          minHeight: svgAssetPath != null
              ? 22
              : isPlanDetails
                  ? 28
                  : 20,
        minWidth: 136,
      ),
      padding: EdgeInsets.fromLTRB(
        isPlanDetails ? SmartsellSpacingConstants.spacing8 : SmartsellSpacingConstants.spacing8,
        svgAssetPath != null
            ? SmartsellSpacingConstants.spacing8
            : isPlanDetails
                ? SmartsellSpacingConstants.spacing12
                : SmartsellSpacingConstants.spacing6,
        isPlanDetails ? SmartsellSpacingConstants.spacing8 : SmartsellSpacingConstants.spacing8,
        svgAssetPath != null
            ? SmartsellSpacingConstants.spacing8
            : isPlanDetails
                ? SmartsellSpacingConstants.spacing12
                : SmartsellSpacingConstants.spacing6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: borderFor(context, rowPosition, cellPosition),
      ),
      child: content,
    );

    return isExpanded
        ? Expanded(
            flex: flex,
            child: textField,
          )
        : textField;
  }

  Alignment alignmentFor(STCellHorizontalAlignment? cellAlignment,
      STCellPosition? cellPosition,) {
    switch (cellAlignment) {
      case STCellHorizontalAlignment.left:
        return Alignment.centerLeft;
      case STCellHorizontalAlignment.center:
        return Alignment.center;
      case STCellHorizontalAlignment.right:
        return Alignment.centerRight;
      case STCellHorizontalAlignment.auto:
        return cellPosition == STCellPosition.START ||
                cellPosition == STCellPosition.START_END
            ? Alignment.centerLeft
            : Alignment.centerRight;
      default:
        return Alignment.center;
    }
  }

  TextAlign textAlignmentFor(STCellHorizontalAlignment? cellAlignment,
      STCellPosition? cellPosition,) {
    if (cellAlignment == null) return TextAlign.center;
    switch (cellAlignment) {
      case STCellHorizontalAlignment.left:
        return TextAlign.left;
      case STCellHorizontalAlignment.center:
        return TextAlign.center;
      case STCellHorizontalAlignment.justify:
        return TextAlign.justify;
      case STCellHorizontalAlignment.right:
        return TextAlign.right;
      case STCellHorizontalAlignment.auto:
        return cellPosition == STCellPosition.START ||
                cellPosition == STCellPosition.START_END
            ? TextAlign.left
            : TextAlign.right;
    }
  }

  Border borderFor(BuildContext context, STRowPosition? rowPosition, STCellPosition? cellPosition) {
    final outsideBorder = BorderSide(
      color: context.theme.grey2,
      width: 0.06,
    );

    final headerInsideBorder = BorderSide(
      color: context.theme.grey2,
      width: 0.06,
    );

    final insideBorder = BorderSide(
      color: context.theme.grey2,
      width: 0.06,
    );
    if (!isBorderRequired) {
      return Border(
        top: noBorder,
        left: noBorder,
        right: noBorder,
        bottom: noBorder,
      );
    }

    if (rowPosition == STRowPosition.START) {
      if (cellPosition == STCellPosition.START) {
        return Border(
          top: outsideBorder,
          left: outsideBorder,
          right: isBold ? headerInsideBorder : insideBorder,
          bottom: isBold ? headerInsideBorder : insideBorder,
        );
      } else if (cellPosition == STCellPosition.MIDDLE) {
        return Border(
          top: outsideBorder,
          left: isBold ? headerInsideBorder : insideBorder,
          right: isBold ? headerInsideBorder : insideBorder,
          bottom: isBold ? headerInsideBorder : insideBorder,
        );
      } else if (cellPosition == STCellPosition.END) {
        return Border(
          top: outsideBorder,
          left: isBold ? headerInsideBorder : insideBorder,
          right: outsideBorder,
          bottom: isBold ? headerInsideBorder : insideBorder,
        );
      } else if (cellPosition == STCellPosition.START_END) {
        return Border(
          top: outsideBorder,
          left: outsideBorder,
          right: outsideBorder,
          bottom: isBold ? headerInsideBorder : insideBorder,
        );
      }
    } else if (rowPosition == STRowPosition.MIDDLE) {
      if (cellPosition == STCellPosition.START) {
        return Border(
          top: insideBorder,
          left: outsideBorder,
          right: insideBorder,
          bottom: insideBorder,
        );
      } else if (cellPosition == STCellPosition.MIDDLE) {
        return Border(
          top: insideBorder,
          left: insideBorder,
          right: insideBorder,
          bottom: insideBorder,
        );
      } else if (cellPosition == STCellPosition.END) {
        return Border(
          top: insideBorder,
          left: insideBorder,
          right: outsideBorder,
          bottom: insideBorder,
        );
      } else if (cellPosition == STCellPosition.START_END) {
        return Border(
          top: insideBorder,
          left: outsideBorder,
          right: outsideBorder,
          bottom: insideBorder,
        );
      }
    } else if (rowPosition == STRowPosition.END) {
      if (cellPosition == STCellPosition.START) {
        return Border(
          top: insideBorder,
          left: outsideBorder,
          right: insideBorder,
          bottom: outsideBorder,
        );
      } else if (cellPosition == STCellPosition.MIDDLE) {
        return Border(
          top: insideBorder,
          left: insideBorder,
          right: insideBorder,
          bottom: outsideBorder,
        );
      } else if (cellPosition == STCellPosition.END) {
        return Border(
          top: insideBorder,
          left: insideBorder,
          right: outsideBorder,
          bottom: outsideBorder,
        );
      } else if (cellPosition == STCellPosition.START_END) {
        return Border(
          top: insideBorder,
          left: outsideBorder,
          right: outsideBorder,
          bottom: outsideBorder,
        );
      }
    }
    return Border.all();
  }
}

class SimpleTableCompositeCell extends SimpleTableCell {
  final SimpleTable child;

  SimpleTableCompositeCell({
    required this.child,
    int flex = 1,
  }) : super._(flex);

  @override
  Widget build(
    BuildContext context, {
    STRowPosition? rowPosition = STRowPosition.MIDDLE,
    STCellPosition? cellPosition = STCellPosition.MIDDLE,
    STCellHorizontalAlignment? rowLevelCellAlignment =
        STCellHorizontalAlignment.left,
    bool? isRowBold = false,
  }) {
    return Expanded(
      flex: flex,
      child: child,
    );
  }
}
