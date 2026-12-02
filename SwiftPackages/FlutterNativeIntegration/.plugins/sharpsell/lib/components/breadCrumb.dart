import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class BreadCrumb extends StatelessWidget {
  final VoidCallback onClick;
  final VoidCallback onClickSubText;
  final String text;
  final String subText;
  final String subText2;

  const BreadCrumb(
      {Key? key,
      required this.text,
      required this.subText,
      required this.subText2,
      required this.onClick,
        required this.onClickSubText,})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: breadcrumbPadding.copyWith(left: SmartsellSpacingConstants().l3),
      color: context.theme.lightGrey,
      child: Row(
        children: [
          const Expanded(
            flex: 77,
            child: SizedBox(),
          ),
          Expanded(
            flex: 460,
            child: RichText(
              text: TextSpan(
                children: <TextSpan>[
                  TextSpan(
                    text: text,
                    style: context.theme.textTheme.paragraph1Dark.copyWith(
                      color: context.theme.brandPrimaryLight,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () => onClick(),
                  ),
                  if (subText2.isNotEmpty)
                    TextSpan(
                      text: " > ",
                      style: context.theme.textTheme.paragraph1Dark,
                    ),
                  if (subText2.isNotEmpty)
                    TextSpan(
                      text: subText,
                      style: context.theme.textTheme.paragraph1Dark.copyWith(
                        color: context.theme.brandPrimaryLight,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () => onClickSubText(),
                    ),
                  if (subText2.isEmpty)
                  TextSpan(
                    text: " > $subText",
                    style: context.theme.textTheme.paragraph1Dark,
                  ),

                  if (subText2.isNotEmpty)
                    TextSpan(
                      text: " > $subText2",
                      style: context.theme.textTheme.paragraph1Dark,
                    ),
                ],
              ),
            ),
          ),
          const Expanded(
            flex: 145,
            child: SizedBox(),
          ),
        ],
      ),
    );
  }
}
