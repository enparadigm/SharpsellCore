import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ChoiceHeader extends StatelessWidget {
  final int number;
  final String heading;

  const ChoiceHeader({Key? key, required this.number, required this.heading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.theme.grey3,
            shape: BoxShape.circle,
          ),
          padding: EdgeInsets.all(SmartsellSpacingConstants().s),
          child: Text(
            "$number",
            style: context.theme.textTheme.primaryStyle.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 11,
              color: context.theme.white,
            ),
          ),
        ),
        SizedBox(width: SmartsellSpacingConstants().l1),
        Expanded(
          child: Text(
            heading,
            style: context.theme.textTheme.heading5Dark,
          ),
        ),
      ],
    );
  }
}
