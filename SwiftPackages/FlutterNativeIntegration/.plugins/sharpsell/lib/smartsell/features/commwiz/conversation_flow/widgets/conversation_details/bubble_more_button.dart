import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Figma Forward / more_vert control beside every message bubble.
///
/// 32×32 grey2 circle, 24×24 more_vert icon. Vertically centered next to the
/// bubble — left of outbound, right of inbound.
class BubbleMoreButton extends StatelessWidget {
  const BubbleMoreButton({
    this.onPressed,
    super.key,
  });

  static const double size = 32;
  static const double iconSize = 24;
  static const double gapToBubble = AppSpacing.spacing8;

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.grey200,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: Icon(
              Icons.more_vert,
              size: iconSize,
              color: BrandColors.grey600,
            ),
          ),
        ),
      ),
    );
  }
}
