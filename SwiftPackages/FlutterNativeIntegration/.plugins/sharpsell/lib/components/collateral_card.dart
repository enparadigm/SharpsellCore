import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class CollateralCard extends StatelessWidget {
  Widget? firstButton;
  Widget? thirdButton;
  Widget? secondButton;
  BuildContext? context;
  String? relatedCollateral;

  CollateralCard({
    Key? key,
    required this.firstButton,
    this.thirdButton,
    this.secondButton,
    this.context,
    this.relatedCollateral,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.getBreakPoint == BreakPoint.mobile ? SmartsellSpacingConstants.spacing16 : 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: context.theme.black.withOpacity(0.16), blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                relatedCollateral ?? "",
                style: context.theme.textTheme.heading5Dark,
              ),
              SizedBox(
                height: SmartsellSpacingConstants.spacing16,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  firstButton ?? const SizedBox(),
                  SizedBox(
                    width: SmartsellSpacingConstants.spacing32,
                  ),
                  secondButton ?? const SizedBox(),
                  SizedBox(
                    width: SmartsellSpacingConstants.spacing32,
                  ),
                  thirdButton ?? const SizedBox(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
