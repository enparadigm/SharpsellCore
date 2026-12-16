import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Section title with optional View More / View Less toggle.
class RecipientSectionHeader extends StatelessWidget {
  const RecipientSectionHeader({
    required this.title,
    super.key,
    this.toggleLabel,
    this.onToggle,
  });

  final String title;
  final String? toggleLabel;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spacing16,
        AppSpacing.spacing12,
        AppSpacing.spacing16,
        AppSpacing.spacing8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: BrandTypography.p2Mob.copyWith(
                color: BrandColors.grey600,
              ),
            ),
          ),
          if (toggleLabel != null && onToggle != null)
            _SectionToggle(
              label: toggleLabel!,
              onTap: onToggle!,
            ),
        ],
      ),
    );
  }
}

class _SectionToggle extends StatelessWidget {
  const _SectionToggle({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: BrandTypography.h5Mob.copyWith(
              color: BrandColors.brandPrimaryLight,
            ),
          ),
          const SizedBox(width: AppSpacing.spacing8),
          Icon(
            label == 'View Less' ? Icons.expand_less : Icons.expand_more,
            size: 20,
            color: BrandColors.brandPrimaryLight,
          ),
        ],
      ),
    );
  }
}
