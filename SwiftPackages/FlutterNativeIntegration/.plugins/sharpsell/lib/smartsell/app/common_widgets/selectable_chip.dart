import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SelectableChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final double? width;

  const SelectableChip({
    super.key,
    required this.text,
    required this.isSelected,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final primaryLight = context.theme.brandSecondaryLight;
    final defaultSuffixIcon = isSelected ? Icons.check_circle_outlined : null;
    final displaySuffixIcon = suffixIcon ?? defaultSuffixIcon;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing8),
        decoration: BoxDecoration(
          color: isSelected ? primaryLight.withOpacity(0.1) : context.theme.white,
          border: Border.all(
            color: primaryLight.withOpacity(0.3),
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? null
              : [
                  context.theme.mediumShadow,
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixIcon != null) ...[
              Icon(
                prefixIcon,
                color: primaryLight,
                size: 16,
              ),
               SizedBox(width: SmartsellSpacingConstants.spacing8),
            ],
            Expanded(
              child: Text(
                text,
                style: context.theme.textTheme.heading5Dark.copyWith(
                  color: primaryLight,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (displaySuffixIcon != null) ...[
               SizedBox(width:  SmartsellSpacingConstants.spacing8),
              Icon(
                displaySuffixIcon,
                color: primaryLight,
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ChipRow extends StatelessWidget {
  final List<Widget> chips;
  final double spacing;
  final MainAxisAlignment mainAxisAlignment;

  const ChipRow({
    super.key,
    required this.chips,
    this.spacing = 8.0,
    this.mainAxisAlignment = MainAxisAlignment.spaceEvenly,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: chips
          .map((chip) => Expanded(
                child: chip,
              ))
          .toList()
          .fold<List<Widget>>(
        [],
        (list, chip) {
          if (list.isNotEmpty) {
            list.add(SizedBox(width: spacing));
          }
          list.add(chip);
          return list;
        },
      ),
    );
  }
}
