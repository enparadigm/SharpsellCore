import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Placeholder for pending / failed / missing media.
class BubbleMediaPlaceholder extends StatelessWidget {
  const BubbleMediaPlaceholder({
    this.height = 150,
    this.label,
    super.key,
  });

  final double height;

  /// Optional status / error copy (e.g. `media_failure_reason`).
  final String? label;

  @override
  Widget build(BuildContext context) {
    final String? trimmed = label?.trim();
    return ColoredBox(
      color: BrandColors.grey200,
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing12,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.image_not_supported_outlined,
                  color: BrandColors.grey400,
                ),
                if (trimmed != null && trimmed.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spacing6),
                  Text(
                    trimmed,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: BrandTypography.p3Mob.copyWith(
                      color: BrandColors.grey400,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
