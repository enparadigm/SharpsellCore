import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Selectable WhatsApp template card on the Choose Template list.
///
class TemplateListCard extends StatelessWidget {
  const TemplateListCard({
    required this.template,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.onPreview,
  });

  final ShareTemplate template;
  final bool isSelected;

  /// Selects this template for send (does not open the preview).
  final VoidCallback onTap;

  /// Eye icon: opens the full-sheet WhatsApp-style preview.
  final VoidCallback? onPreview;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(AppSpacing.spacing16);

    // Shadow lives on the outer decoration so it is not clipped by Material /
    // InkWell. Matches Figma Template Card elevation: x 0, y 1, blur 6.
    return DecoratedBox(
      decoration: BoxDecoration(
        // Figma `Primary/PrimaryLight10%Opaque`: 10% brand secondary over white.
        color: isSelected
              ? Color.alphaBlend(
                BrandColors.brandSecondaryLight10,
                BrandColors.white,
              )
            : BrandColors.white,
        borderRadius: radius,
        border: Border.all(
          color: isSelected ? BrandColors.brandSecondaryLight : BrandColors.grey200,
        ),
        boxShadow: AppShadow.small,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.spacing12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        template.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: BrandTypography.h3Mob.copyWith(
                          color: BrandColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.spacing4),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 24,
                        minHeight: 24,
                      ),
                      visualDensity: VisualDensity.compact,
                      onPressed: onPreview,
                      icon: const Icon(
                        Icons.visibility_outlined,
                        size: 24,
                        color: BrandColors.black,
                      ),
                    ),
                  ],
                ),
                if (template.bodyText.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spacing8),
                  Text(
                    template.bodyText.replaceAll(RegExp(r'[\r\n]+'), ' '),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: BrandTypography.p3Mob.copyWith(
                      color: BrandColors.black,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.spacing8),
                const Divider(height: 1, color: BrandColors.grey200),
                const SizedBox(height: AppSpacing.spacing8),
                Row(
                  children: [
                    Expanded(
                      child: template.footerText.isEmpty
                          ? const SizedBox.shrink()
                          : Text(
                              template.footerText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: BrandTypography.p3Mob.copyWith(
                                color: BrandColors.grey600,
                              ),
                            ),
                    ),
                    const SizedBox(width: AppSpacing.spacing8),
                    Icon(
                      template.contentType.icon,
                      size: 16,
                      color: BrandColors.grey600,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
