import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class InvalidPathPage extends StatelessWidget {
  final bool isFromTimerChallenge;
  InvalidPathPage({super.key, this.isFromTimerChallenge = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing12,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/images/ic_oh_snap.svg',
                package: 'sharpsell',
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing16),
              Text(
                "Oh No!",
                style: context.theme.textTheme.heading2Dark,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing8),
              Text(
                "This link is no longer available or may be broken.",
                style: context.theme.textTheme.heading3Dark,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: SmartsellSpacingConstants.spacing16,
              ),
              SharpsellButton(
                label: isFromTimerChallenge
                    ? "Go to Home"
                    : Navigator.of(context).canPop()
                        ? "Go Back"
                        : "Go to Home ",
                hierarchy: ButtonHierarchy.filled,
                onPressed: () => isFromTimerChallenge
                    ? RouterCommands.pushTcHome(context)
                    : Navigator.of(context).canPop()
                        ? RouterCommands.pop(context)
                        : RouterCommands.goToHome(context),
              ),
              // ButtonElevated(
              //   primary: context.theme.primaryLight,
              //   side: BorderSide(color: context.theme.primaryLight),
              //   onPressed: () =>
              //       Navigator.of(context).canPop() ? RouterCommands.pop(context) : RouterCommands.goToHome(context),
              //   text: Navigator.of(context).canPop() ? "Go Back" : "Go to Home ",
              //   textStyle: context.theme.textTheme.heading5Light,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
