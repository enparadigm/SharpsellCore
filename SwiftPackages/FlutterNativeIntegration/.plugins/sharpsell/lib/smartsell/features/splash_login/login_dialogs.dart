import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/company_settings/app_flags.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/string_constants.dart';

class WrongOtp extends StatelessWidget {
  final String loginType;
  final String? errorTitle;
  final String? errorMessage;
  AppLogin? appLogin;

  WrongOtp({
    Key? key,
    required this.loginType,
    this.errorTitle,
    this.errorMessage,
    this.appLogin,
  }) : super(key: key) {
    appLogin ??= SharpsellPreference().getLoginTypeDetails(loginType: loginType);
  }

  @override
  Widget build(BuildContext context) {
    String message;
    if (appLogin?.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier ||
        appLogin?.supportIdentifier == SharpsellStringConstants.emailLoginIdentifier) {
      message = errorMessage ?? 'Security code is not valid. Please try again after sometime.';
    } else {
      message = errorMessage ?? 'OTP is not valid. Please try again after sometime.';
    }

    return Container(
      constraints: const BoxConstraints(minWidth: 420),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(height: SmartsellSpacingConstants().xL),
          SvgPicture.asset(
            'assets/images/ic_oh_snap.svg',
            height: 120,
            width: 240,
            package: 'sharpsell',
          ),
          SizedBox(height: SmartsellSpacingConstants().l4),
          HtmlText(
            errorTitle ?? "<b>Oh snap!</b>",
            style: context.theme.textTheme.heading2Dark,
          ),
          SizedBox(height: SmartsellSpacingConstants().s),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
            child: HtmlText(
              message,
              style: context.theme.textTheme.heading4Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants().tripleXL),
          SharpsellButton(
            label: 'Okay',
            hierarchy: ButtonHierarchy.filled,
            onPressed: () {
              RouterCommands.pop(context);
            },
          ),
          SizedBox(height: SmartsellSpacingConstants().xL),
        ],
      ),
    );
  }
}

class WrongCredentials extends StatelessWidget {
  final String loginType;
  final String userInput;
  final bool isBothLoginEnabled;
  final String? errorTitle;
  final String? errorMessage;
  final Function() onClickCancel;
  final Function() onClickTryAnotherLogin;
  AppLogin? appLogin;
  WrongCredentials({
    Key? key,
    required this.loginType,
    required this.userInput,
    this.isBothLoginEnabled = false,
    this.errorTitle,
    this.errorMessage,
    required this.onClickCancel,
    required this.onClickTryAnotherLogin,
    this.appLogin,
  }) : super(key: key){
    appLogin ??= SharpsellPreference().getLoginTypeDetails(loginType: loginType);
  }

  @override
  Widget build(BuildContext context) {
    String message = "";
    String buttonText = "";

    if (appLogin?.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier) {
      message = errorMessage?.replaceAll('#email#', userInput) ?? '<b>$userInput is an invalid email id.</b>';
      if (isBothLoginEnabled) {
        buttonText = 'Try mobile number';
      }
    } else if (appLogin?.loginIdentifier == SharpsellStringConstants.phoneLoginIdentifier) {
      message =
          errorMessage?.replaceAll('#mobilenumber#', userInput) ?? '<b>$userInput is an invalid mobile number.</b> ';
      if (isBothLoginEnabled) {
        buttonText = 'Try email address';
      }
    } else if (appLogin?.loginIdentifier == SharpsellStringConstants.externalUniqueIdLoginIdentifier) {
      message = errorMessage?.replaceAll('#unique_id#', userInput) ?? '<b>$userInput is an invalid mobile number.</b> ';
    } else if (loginType == SharpsellStringConstants.usernameLoginType) {
      //TODO: need design to give the error message here
      message = errorMessage ?? '<b>Invalid username & password.</b> ';
      if (isBothLoginEnabled) {
        buttonText = 'Try mobile number';
      }
    } else if (loginType == SharpsellStringConstants.ssoLoginType) {
      message = errorMessage ?? 'Not able to login to SSO. Please try again later';
      buttonText = '';
    } else {
      if (AppFlags.isMobileLoginOnly) {
        message =
            errorMessage?.replaceAll('#mobilenumber#', userInput) ?? '<b>$userInput is an invalid mobile number.</b> ';
        buttonText = '';
      } else {
        message =
            errorMessage?.replaceAll('#mobilenumber#', userInput) ?? '<b>$userInput is an invalid mobile number.</b> ';
        if (isBothLoginEnabled) {
          buttonText = 'Try email address';
        }
      }
    }

    return Container(
      constraints: const BoxConstraints(minWidth: 420),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(height: SmartsellSpacingConstants().xL),
          SvgPicture.asset(
            'assets/images/ic_oh_snap.svg',
            height: 120,
            width: 240,
            package: 'sharpsell',
          ),
          SizedBox(height: SmartsellSpacingConstants().l4),
          HtmlText(
            errorTitle ?? "<b>Oh snap!</b>",
            style: context.theme.textTheme.heading2Dark,
          ),
          SizedBox(height: SmartsellSpacingConstants().s),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
            child: HtmlText(
              message,
              style: context.theme.textTheme.heading4Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants().fourXL),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              addCancelButton(context, buttonText),
              addTryWithAnotherLoginButton(context, buttonText, loginType),
            ],
          ),
          SizedBox(height: SmartsellSpacingConstants().l4),
        ],
      ),
    );
  }

  Widget addCancelButton(BuildContext context, String buttonText) {
    if (AppFlags.isMobileLoginOnly || buttonText == "") {
      return SharpsellButton(
        label: "Okay",
        hierarchy: ButtonHierarchy.filled,
        onPressed: () {
          RouterCommands.pop(context);
          onClickCancel();
        },
      );
    } else {
      return SharpsellButton(
        label: "Cancel",
        hierarchy: ButtonHierarchy.text,
        onPressed: () {
            RouterCommands.pop(context);
            onClickCancel();
          },
      );
    }
  }

  Widget addTryWithAnotherLoginButton(BuildContext context, String buttonText, String loginType) {
    if (AppFlags.isMobileLoginOnly || buttonText == '' || loginType == SharpsellStringConstants.ssoLoginType) {
      return const SizedBox();
    }
    return Padding(
      padding: EdgeInsets.only(left: SmartsellSpacingConstants().l3),
      child: SharpsellButton(
        label: buttonText,
        hierarchy: ButtonHierarchy.text,
        onPressed: () {
          RouterCommands.pop(context);
          onClickTryAnotherLogin();
        },
      ),
    );
  }
}

void showWrongCredentialsDialog({
  required BuildContext context,
  required String loginType,
  required String userInput,
  bool isBothLoginEnabled = false,
  String? errorTitle,
  String? errorMessage,
  required Function() onClickCancel,
  required Function() onClickTryAnotherLogin,
}) {
  showDialog(
    context: context,
    useRootNavigator: false,
    barrierColor: context.theme.fullBlack.withOpacity(0.9),
    builder: (BuildContext context) {
      return PrimaryPopup(
        child: Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            constraints: const BoxConstraints(minWidth: 412),
            child: WrongCredentials(
              loginType: loginType,
              userInput: userInput,
              isBothLoginEnabled: isBothLoginEnabled,
              errorTitle: errorTitle,
              errorMessage: errorMessage,
              onClickCancel: onClickCancel,
              onClickTryAnotherLogin: onClickTryAnotherLogin,
            ),
          ),
        ),
      );
    },
  );
}

void showWrongOtpDialog({
  required BuildContext context,
  required String loginType,
  String? errorTitle,
  String? errorMessage,
}) {
  showDialog(
    context: context,
    useRootNavigator: false,
    barrierColor: context.theme.fullBlack.withOpacity(0.9),
    builder: (BuildContext context) {
      return PrimaryPopup(
        child: Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: WrongOtp(
            loginType: loginType,
            errorMessage: errorMessage,
            errorTitle: errorTitle,
          ),
        ),
      );
    },
  );
}
