import 'package:flutter/material.dart';
import 'package:sharpsell/components/default_otp_screen.dart';

class CommonOtpScreen extends StatelessWidget {
  final Color bgColor;

  const CommonOtpScreen({
    Key? key,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultOtpScreen(bgColor: bgColor);
  }
}
