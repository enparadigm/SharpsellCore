import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class EmptyView extends StatelessWidget {
  final String heading;
  final String desc;
  final String asset;

  const EmptyView({
    Key? key,
    required this.heading,
    required this.asset,
    required this.desc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Spacer(),
        SvgPicture.asset(asset, package: 'sharpsell'),
        SizedBox(height: SmartsellSpacingConstants().m),
        Text(
          heading,
          style: context.theme.textTheme.heading2Dark,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: SmartsellSpacingConstants().s),
        Text(
          desc,
          style: context.theme.textTheme.heading4Dark,
          textAlign: TextAlign.center,
        ),
        const Spacer(),
      ],
    );
  }
}
