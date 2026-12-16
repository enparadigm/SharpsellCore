import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_selector_page.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/user_text_input.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';

class UserPassLogin extends StatelessWidget {
  const UserPassLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((LoginViewModel model) => model);
    return _getDefaultUserPassLogin(context, viewModel);
  }

  Widget _getDefaultUserPassLogin(BuildContext context, LoginViewModel viewModel) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding:
              EdgeInsets.only(left: SmartsellSpacingConstants.spacing24, right: SmartsellSpacingConstants.spacing24),
          child: Text(
            'Login',
            style: context.theme.textTheme.heading2Dark,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing8),
        Text(
          'Enter your Username and Password to continue',
          style: context.theme.textTheme.paragraph1Dark,
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing48),
        Text(
          'Username',
          style: context.theme.textTheme.heading3Dark,
        ),
        UserTextInput(
          inputType: UserInputType.text,
          onChanged: (username) {
            viewModel.updateUsername(username);
          },
          onSubmitted: (username) {
            if (!SharpsellPreference().getIsDummyHome) {
              if (viewModel.enableUserPassLoginButton.value) {
                doUserPassLogin(context, viewModel);
              }
            }
          },
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing24),
        Text(
          'Password',
          style: context.theme.textTheme.heading3Dark,
        ),
        UserTextInput(
          inputType: UserInputType.password,
          onChanged: (password) {
            viewModel.updatePassword(password);
          },
          onSubmitted: (password) {
            if (!SharpsellPreference().getIsDummyHome) {
              if (viewModel.enableUserPassLoginButton.value) {
                doUserPassLogin(context, viewModel);
              }
            }
          },
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing24),
        ValueListenableBuilder<bool>(
          valueListenable: viewModel.enableUserPassLoginButton,
          builder: (context, isEnabled, _) => SharpsellButton(
            label: 'Next',
            hierarchy: ButtonHierarchy.filled,
            state: isEnabled ? ButtonState.default_ : ButtonState.disabled,
            onPressed: isEnabled
                ? () {
                    if (!SharpsellPreference().getIsDummyHome) {
                      doUserPassLogin(context, viewModel);
                    }
                  }
                : null,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing4),
      ],
    );
  }

  Future<void> doUserPassLogin(
    BuildContext context,
    LoginViewModel viewModel,
  ) async {
    FocusScope.of(context).unfocus();
    if (viewModel.inputUsername.isEmpty || viewModel.inputPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill your username & password"),
        ),
      );
      return;
    }
    if (!await SharpsellApiService().isInternetConnected()) {
      SharpsellApiService().showNoInternetPopUp(context: context);
      return;
    }
    CircularLoader.show(context: context);
    final ApiResponse<LoginResponseNew, ErrorResponse> apiResponse = await viewModel.doUserPassLogin(context);
    CircularLoader.hide();
    if (apiResponse.isSuccess) {
      await AppGate.goToHomeIfAllowed(context);
    } else if (apiResponse.code == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(apiResponse.errorMessage),
        ),
      );
    } else if (apiResponse.code == 504) {
      Log.e("Sharpsell - Server timed out");
      showLoginFailedDialog(
        context: context,
        onClickOk: () {},
      );
    } else {
      showWrongCredentialsDialog(
        context: context,
        loginType: SharpsellStringConstants.usernameLoginType,
        userInput: viewModel.inputEmail,
        errorTitle: "Oh Snap!",
        errorMessage: apiResponse.errorResponse?.message,
        onClickCancel: () {},
        onClickTryAnotherLogin: () {
          RouterCommands.goToLogin(context, loginIdentifier:SharpsellStringConstants.phoneLoginIdentifier);
        },
      );
    }
  }
}
