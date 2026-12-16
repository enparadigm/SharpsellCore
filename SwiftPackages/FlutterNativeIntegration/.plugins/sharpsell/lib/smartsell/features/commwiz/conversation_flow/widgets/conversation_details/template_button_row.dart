import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// One CTA row under a [TemplateBubble] (Figma "View votes" rows).
@immutable
class TemplateButtonAction {
  const TemplateButtonAction({
    required this.label,
    this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;
}

/// Stacked full-width template CTAs with brandSecondaryLight top dividers.
///
/// Figma: vertical padding is `AppSpacing.spacing8`. Label is
/// brandSecondaryLight, with a top border at brandSecondaryLight @ 30%.
class TemplateButtonRow extends StatelessWidget {
  const TemplateButtonRow({
    required this.buttons,
    super.key,
  });

  final List<TemplateButtonAction> buttons;

  @override
  Widget build(BuildContext context) {
    if (buttons.isEmpty) return const SizedBox.shrink();

    final Color borderColor = BrandColors.brandSecondaryLight30;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final TemplateButtonAction button in buttons)
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: button.onPressed,
              child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.spacing8,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: borderColor, width: 0.33),
                  ),
                ),
                child: Text(
                  button.label,
                  style: BrandTypography.p1Mob.copyWith(
                    color: BrandColors.brandSecondaryLight,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
