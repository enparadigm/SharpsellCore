import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SharpsellColoredContainerText extends StatelessWidget {
  final Color backgroundColor;
  final String text;
  final bool isSuffixWidgetVisible;
  final Icon? suffixIcon;
  final VoidCallback? onSuffixClicked;

  const SharpsellColoredContainerText({
    super.key,
    required this.backgroundColor,
    required this.text,
    this.isSuffixWidgetVisible = false,
    this.suffixIcon,
    this.onSuffixClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(SmartsellSpacingConstants.spacing4)),
        color: backgroundColor,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing8, vertical: SmartsellSpacingConstants.spacing2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Text(text, style: context.theme.textTheme.paragraph3Dark.copyWith(fontWeight: FontWeight.w400),textAlign: TextAlign.center)),
            if (isSuffixWidgetVisible)
              Padding(
                padding: EdgeInsets.only(left: SmartsellSpacingConstants.spacing4),
                child: InkWell(
                  onTap: onSuffixClicked,
                  child: suffixIcon ??
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: context.theme.darkGrey,
                      ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
