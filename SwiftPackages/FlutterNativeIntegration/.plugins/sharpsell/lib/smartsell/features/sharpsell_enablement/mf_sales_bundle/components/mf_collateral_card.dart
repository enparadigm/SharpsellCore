import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class MfCollateralCard extends StatelessWidget {
  List<Widget> collateralButtons;
  BuildContext? context;
  String? collateralHeading;
  Color? cardBackgroundColor;

  MfCollateralCard({
    Key? key,
    required this.collateralButtons,
    this.context,
    this.collateralHeading,
    this.cardBackgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if(collateralButtons.isEmpty){
      return const SizedBox();
    }
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: cardBackgroundColor ?? context.theme.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(color: context.theme.black.withOpacity(0.16), blurRadius: 6, offset: const Offset(0, 1)),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: MediaQuery.of(context).size.width,),
            Text(
              collateralHeading ?? "",
              style: context.theme.textTheme.heading5Dark,
            ),
            SizedBox(
              height: SmartsellSpacingConstants.spacing8,
            ),
            Wrap(
              spacing: SmartsellSpacingConstants.spacing8,
              runSpacing: SmartsellSpacingConstants.spacing8,
              children: collateralButtons,
            ),
          ],
        ),
      ),
    );
  }
}
