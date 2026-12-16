import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:url_launcher/url_launcher.dart';

class NotSupportedBrowserWidget extends StatelessWidget {
  final String headingText;

  const NotSupportedBrowserWidget({
    Key? key,
    required this.headingText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SmartsellSpacingConstants.spacing32),
        Text(
          headingText,
          style: context.theme.textTheme.heading3Dark,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing8),
        RichText(
          text: TextSpan(
            children: <TextSpan>[
              TextSpan(
                text: 'Please use ',
                style: context.theme.textTheme.paragraph1Dark,
              ),
              TextSpan(
                text: 'Chrome ',
                style: context.theme.textTheme.paragraph1Dark.copyWith(
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = () async {
                  await launchUrl(Uri.parse('https://www.google.com/chrome/'));
                },
              ),
              TextSpan(
                text: "or ",
                style: context.theme.textTheme.paragraph1Dark,
              ),
              TextSpan(
                text: 'Firefox ',
                style: context.theme.textTheme.paragraph1Dark.copyWith(
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = () async {
                  await launchUrl(Uri.parse(' https://www.mozilla.org/en-US/firefox/new/'));
                },
              ),
              TextSpan(
                text: "browser ",
                style: context.theme.textTheme.paragraph1Dark,
              ),
            ],
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/chrome.png",
              package: 'sharpsell',
              height: 35,
              width: 35,
            ),
            SizedBox(width: SmartsellSpacingConstants.spacing12),
            Image.asset(
              "assets/images/firefox.png",
              package: 'sharpsell',
              height: 35,
              width: 35,
            ),
          ],
        ),
        const Spacer(),
      ],
    );
  }
}