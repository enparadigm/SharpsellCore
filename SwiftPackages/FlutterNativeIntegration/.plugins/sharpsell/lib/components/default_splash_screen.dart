import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';

class DefaultSplashScreen extends StatelessWidget {
  final Color bgColor;
  final String appName;
  final String desc;

  const DefaultSplashScreen({
    Key? key,
    required this.bgColor,
    required this.appName,
    required this.desc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          Container(
            constraints: const BoxConstraints.expand(),
            child:  SvgPicture.asset(
              "assets/company_specific_images/splash.svg",
              package: 'sharpsell',
              fit: BoxFit.cover,
            ),
          ),
          const Center(child: CircularLoader()),
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.stretch,
          //   children: [
          //     SizedBox(height: SmartsellSpacingConstants().sixXL),
          //     Text(
          //       appName,
          //       textAlign: TextAlign.center,
          //       style: context.theme.textTheme.secondaryStyle.copyWith(
          //         fontSize: 44,
          //         fontWeight: FontWeight.bold,
          //         color: context.theme.black,
          //       ),
          //     ),
          //     SizedBox(height: SmartsellSpacingConstants().xS),
          //     Text(
          //       desc,
          //       textAlign: TextAlign.center,
          //       style: context.theme.textTheme.heading3Dark,
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
