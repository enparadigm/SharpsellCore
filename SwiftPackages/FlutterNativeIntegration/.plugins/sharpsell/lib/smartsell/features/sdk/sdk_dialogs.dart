import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SdkLoginFailed extends StatelessWidget {
  final String? errorTitle;
  final String? errorMessage;
  final Function onClickOk;

  const SdkLoginFailed({
    Key? key,
    required this.onClickOk,
    this.errorTitle,
    this.errorMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(height: SmartsellSpacingConstants().xL),
        SvgPicture.asset(
          'assets/images/ic_oh_snap.svg',
          height: 120,
          width: 240,
          package: 'sharpsell',
        ),
        SizedBox(height: SmartsellSpacingConstants().l5),
        HtmlText(
          errorTitle ?? "<b>Oh snap!</b>",
          style: context.theme.textTheme.heading2Dark,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: SmartsellSpacingConstants().s),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
          child: HtmlText(
            errorMessage ?? 'Something went wrong!!.\nPlease try again after sometime.',
            style: context.theme.textTheme.heading4Dark,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants().tripleXL),
        SharpsellButton(
          label: 'OK',
          hierarchy: ButtonHierarchy.filled,
          onPressed: () {
            RouterCommands.pop(context);
            onClickOk();
          },
        ),
        SizedBox(height: SmartsellSpacingConstants().xL),
      ],
    );
  }
}

void showLoginFailedDialog({
  required BuildContext context,
  required Function onClickOk,
  String? errorTitle,
  String? errorMessage,
}) {
  showDialog(
    context: context,
    useRootNavigator: false,
    barrierColor: context.theme.fullBlack.withOpacity(0.9),
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: SdkLoginFailed(
          errorMessage: errorMessage,
          errorTitle: errorTitle,
          onClickOk: onClickOk,
        ),
      );
    },
  );
}

void showSdkLoginStartDialog(BuildContext context) {
  showDialog(
    useRootNavigator: false,
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [const Text("Just a sec! We are getting your experience ready!"),
              SizedBox(height: SmartsellSpacingConstants().l5),
              LinearProgressIndicator(
                backgroundColor: context.theme.darkGrey.withOpacity(0.5),
                valueColor: AlwaysStoppedAnimation<Color>(
                  context.theme.brandSecondaryLight,
                ),),
            ],
          ),
        ),
      );
    },
  );
}
