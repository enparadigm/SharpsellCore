import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ShadowedContainer extends StatelessWidget {
  const ShadowedContainer({
    super.key,
    required this.child, this.padding, this.shadowColor,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.only(top: SmartsellSpacingConstants.spacing16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: context.theme.white,
        boxShadow: [BoxShadow(color: shadowColor ?? context.theme.black.withOpacity(0.2), blurRadius: 3)],
      ),
      child: child,
    );
  }
}