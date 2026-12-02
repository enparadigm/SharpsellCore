import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class EmptyStateWidget extends StatelessWidget {
  final String errorHeading;
  final String errorSubHeading;
  final String errorImage;
  /// Pubspec package name for [errorImage] when it is an asset path.
  final String imagePackage;
  final bool? showGoBackButton;
  final Widget? actionButton;
  final Function? onGoBackPressed;
  final String buttonText;

  const EmptyStateWidget({
    required this.errorHeading,
    required this.errorSubHeading,
    required this.errorImage,
    super.key,
    this.imagePackage = 'sharpsell',
    this.onGoBackPressed,
    this.showGoBackButton = false,
    this.actionButton,
    this.buttonText = "Go Back",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 480,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SvgPicture.asset(
            height: 120,
            width: 120,
            errorImage,
            package: imagePackage,
          ),
          const SizedBox(height: 12),
          if (errorHeading.isNotEmpty)
            Text(
              errorHeading,
              style: context.theme.textTheme.heading3Dark,
              textAlign: TextAlign.center,
            ),
          if (errorHeading.isNotEmpty) const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
            child: Text(
              errorSubHeading,
              style: context.theme.textTheme.heading4Dark,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing16),
          if (showGoBackButton!)
            SharpsellButton(
              label: buttonText,
              hierarchy: ButtonHierarchy.filled,
              onPressed: () => onGoBackPressed!(),
            ),
          if (showGoBackButton!) SizedBox(height: SmartsellSpacingConstants().l5),
          if (actionButton != null) actionButton!,
          if (actionButton != null) SizedBox(height: SmartsellSpacingConstants.spacing32),
        ],
      ),
    );
  }
}
