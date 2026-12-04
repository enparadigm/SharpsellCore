import 'package:flutter/material.dart';
import 'package:sharpsell/components/default_login_screen.dart';

class CommonLoginScreen extends StatelessWidget {
  final Color bgColor;
  final String? ssoButtonTitle;

  const CommonLoginScreen({
    Key? key,
    required this.bgColor,
    this.ssoButtonTitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultLoginScreen(bgColor: bgColor,ssoButtonTitle: ssoButtonTitle);
  }
}
