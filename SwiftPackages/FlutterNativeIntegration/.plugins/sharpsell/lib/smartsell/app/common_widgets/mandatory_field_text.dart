import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class MandatoryFieldText extends StatelessWidget {
  final String title;

  const MandatoryFieldText({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: title,
        style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.darkGrey),
        children: [
          TextSpan(
              text: ' *', style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.vermilionDark),),
        ],
      ),
    );
  }
}
