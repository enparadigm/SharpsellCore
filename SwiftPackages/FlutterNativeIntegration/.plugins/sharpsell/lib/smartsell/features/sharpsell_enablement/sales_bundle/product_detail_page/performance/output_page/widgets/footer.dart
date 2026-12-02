import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class Footer extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const Footer({
    Key? key,
    required this.currentPage,
    required this.totalPages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: SmartsellSpacingConstants().doubleXS),
        Divider(
          height: 1,
          thickness: 1,
          color: context.theme.lightGrey,
        ),
        SizedBox(height: SmartsellSpacingConstants().doubleXS),
        Align(
          alignment: Alignment.bottomRight,
          child: Text(
            'Page $currentPage of $totalPages',
            style: context.theme.textTheme.paragraph1Dark.size(8),
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
