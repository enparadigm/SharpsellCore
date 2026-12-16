import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

import 'common_splash_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CommonSplashScreen(
      appName: "SmartSell",
      desc: 'For Sales Superheroes',
      bgColor: context.theme.white,
    );
  }
}
