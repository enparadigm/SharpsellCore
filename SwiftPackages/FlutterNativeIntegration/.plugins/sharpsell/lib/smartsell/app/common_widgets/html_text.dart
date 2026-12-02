import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';

class HtmlText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  const HtmlText(this.text, {Key? key, required this.style, this.textAlign}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return HtmlWidget(
      text,
      textStyle: TextStyle(
        fontFamily: style.fontFamily,
        color: style.color,
        fontWeight: style.fontWeight,
        fontSize: style.fontSize,
      ),
      onTapUrl: (link) {
        final Config? config = SharpsellPreference().getConfig();
        if (link.contains("${config?.baseUrl}/app/")) {
          DeepLinking().deepLinkRedirection(link, context);
        } else {
          launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
        }

        return true;
      },
    );
  }
}
