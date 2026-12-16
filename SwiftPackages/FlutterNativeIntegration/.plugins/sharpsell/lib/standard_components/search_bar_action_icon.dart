import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell_design_library/app/tokens/app_spacing.dart';
import 'package:sharpsell_design_library/app/tokens/primitive/brand/brand_colors.dart';

/// A right-action icon for use inside [AppSearchBar.rightActions].
///
/// Replicates the exact appearance and behaviour of the old
/// `StandardSearchBar` suffix-icon slots: a [SharpsellIconButton] with an
/// optional filled-circle badge at the top-right corner.
class SearchBarActionIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final bool showActiveBadge;

  const SearchBarActionIcon({
    super.key,
    required this.icon,
    this.onPressed,
    this.showActiveBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        SharpsellIconButton(
          isSmallerButton: true,
          icon: icon,
          onButtonPressed: onPressed,
          isButtonDisabled: onPressed == null,
          isBackgroundCircled: showActiveBadge,
          backgroundColor:
              BrandColors.brandSecondaryLight10,
          isThemedIcon: showActiveBadge,
        ),
        if (showActiveBadge)
          InkWell(
            onTap: onPressed,
            child: Container(
              padding: EdgeInsets.all(AppSpacing.spacing4),
              child: Icon(
                Icons.circle,
                size: 12,
                color: context.theme.brandSecondaryLight,
              ),
            ),
          ),
      ],
    );
  }
}
