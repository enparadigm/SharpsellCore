import 'package:flutter/material.dart';
import 'package:sharpsell/components/splash_screen_shell.dart';

class CommonSplashScreen extends StatelessWidget {
  final Color bgColor;
  final String appName;
  final String desc;
  final Widget? child;

  const CommonSplashScreen({
    this.child,
    Key? key,
    this.bgColor = Colors.white,
    this.appName = "",
    this.desc = "",
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SplashScreenShell(
      appName: appName,
      bgColor: bgColor,
      desc: desc,
      child: child,
    );
  }
}
