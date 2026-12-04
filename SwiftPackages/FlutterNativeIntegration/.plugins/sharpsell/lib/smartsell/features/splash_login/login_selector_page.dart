import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

enum LoginType { mobile, email, userPass,sso, sdk, both,  client }

class LoginSelectorPage extends StatelessWidget {
  const LoginSelectorPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.lightGrey,
      body: Stack(
        children: [
          Container(
            constraints: const BoxConstraints.expand(),
            child: Image.asset(
              "assets/images/login_bg.png",
              package: 'sharpsell',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l2,
              right: SmartsellSpacingConstants().l2,
              bottom: SmartsellSpacingConstants().l2,
              top: SmartsellSpacingConstants().sixXL,
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: SmartsellSpacingConstants().xL),
                  Text(
                    'Login to get started',
                    style: context.theme.textTheme.heading2Dark,
                  ),
                  SizedBox(height: SmartsellSpacingConstants().xS),
                  Text(
                    'Choose a mode to login',
                    style: context.theme.textTheme.paragraph1Dark,
                  ),
                  SizedBox(height: SmartsellSpacingConstants().tripleXL),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _getLoginButton(
                        onTap: () {
                          // SharpsellRouter.pushNamed(
                          //   SmartsellRouter.login,
                          //   arguments: LoginType.mobile,
                          // );
                        },
                        asset: 'assets/images/ic_phone.svg',
                        text: 'Mobile number',
                        context: context,
                      ),
                      SizedBox(width: SmartsellSpacingConstants().l2),
                      _getLoginButton(
                        onTap: () {
                          // SharpsellRouter.pushNamed(
                          //   SmartsellRouter.login,
                          //   arguments: LoginType.email,
                          // );
                        },
                        asset: 'assets/images/ic_email.svg',
                        text: 'Email',
                        context: context,
                      ),
                    ],
                  ),
                  SizedBox(height: SmartsellSpacingConstants().fiveXL),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getLoginButton({
    required Function() onTap,
    required String asset,
    required String text,
    required BuildContext context,
  }) {
    return SharpsellButton(
      label: text,
      hierarchy: ButtonHierarchy.filled,
      leftIcon: SvgPicture.asset(
        asset,
        height: 20,
        width: 20,
        package: 'sharpsell',
      ),
      onPressed: onTap,
    );
  }
}
