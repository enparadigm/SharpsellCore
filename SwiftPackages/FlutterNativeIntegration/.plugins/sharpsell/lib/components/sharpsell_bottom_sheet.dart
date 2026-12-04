import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SharpsellBottomSheet {
  // use await while calling this function if you want this to be executed before the code written after this function call
  static Future show({required BuildContext context, required List<Widget> children, bool wrapBottomSheet = true}) async {
    await showModalBottomSheet(
      showDragHandle: true,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(SmartsellSpacingConstants.spacing24),
          topRight: Radius.circular(SmartsellSpacingConstants.spacing24),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: SmartsellSpacingConstants.spacing24,
            right: SmartsellSpacingConstants.spacing24,
            bottom: SmartsellSpacingConstants.spacing24,
          ),
          child: ListView(
            shrinkWrap: wrapBottomSheet,
            children: children,
          ),
        );
      },
    );
  }
}
