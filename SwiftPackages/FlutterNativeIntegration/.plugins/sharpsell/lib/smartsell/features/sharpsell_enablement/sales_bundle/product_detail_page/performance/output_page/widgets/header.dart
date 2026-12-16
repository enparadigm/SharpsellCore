import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class Header extends StatelessWidget {
  final String title;

  const Header({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: context.theme.textTheme.heading5Dark,
          maxLines: 1,
        ),
        SizedBox(height: SmartsellSpacingConstants().s),
        Divider(
          height: 1,
          thickness: 1,
          color: context.theme.brandPrimaryLight,
        ),
      ],
    );
  }
}
