import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellLinearIndicator extends StatelessWidget {

  final double lineHeight;
  final double percent;
  final double barRadius;
  final EdgeInsets? padding;

  const SharpsellLinearIndicator({
    Key? key,
    required this.lineHeight, required this.percent, required this.barRadius, this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LinearPercentIndicator(
      lineHeight: lineHeight,
      barRadius: Radius.circular(barRadius),
      backgroundColor: context.theme.darkGrey2,
      progressColor: context.theme.brandSecondaryLight,
      percent: percent,
    );
  }
}
