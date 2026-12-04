import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subTitle;

  SectionTitle(
    this.title, {
    super.key,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
        decoration: BoxDecoration(
          color: context.theme.primaryLight,
        ),
        child: Column(
          children: [
            Text(
              title, textAlign: TextAlign.center, style: context.theme.textTheme.paragraph2Light,
              // theme.textTheme.headlineMedium?.copyWith(color: AppColors.fontColorLight, fontSize: 16, fontWeight: FontWeight.w700),
            ),
            if (subTitle != null && subTitle!.isNotEmpty) ...[
              SizedBox(height: SmartsellSpacingConstants.spacing4),
              Text(
                subTitle!,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.paragraph1Light,
                // style: theme.textTheme.headlineMedium?.copyWith(color: AppColors.fontColorLight, fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
