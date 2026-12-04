import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/user_text_input.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_helper.dart';
import 'package:sharpsell/string_constants.dart';

class EmailLogin extends StatelessWidget {
  const EmailLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((LoginViewModel model) => model);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          viewModel.selectedLogin?.title ?? 'Email Login',
          style: context.theme.textTheme.heading3Dark.copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing4),
        Text(
          viewModel.selectedLogin?.subtitle ?? 'Enter your email address to login',
          style: context.theme.textTheme.paragraph1Dark.copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing40),
        UserTextInput(
          inputType: viewModel.selectedLogin?.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier ? UserInputType.email : UserInputType.text,
          hintText: viewModel.selectedLogin?.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier ? 'Enter your email' : 'Enter ID',
          onChanged: (email) {
            viewModel.updateEmail(email, validateEmail : viewModel.selectedLogin?.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier);
          },
          onSubmitted: (email) {
            //Navigate to next screen if route is not form dummy login preview 
            if (!SharpsellPreference().getIsDummyHome) {
              if (viewModel.enableEmailLoginButton.value) {
                OTPHelper.initiateEmailOtp(context: context, viewModel: viewModel);
              }
            }
          },
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing24),
        ValueListenableBuilder<bool>(
          valueListenable: viewModel.enableEmailLoginButton,
          builder: (context, isEnabled, _) => SharpsellButton(
            label: 'Next',
            hierarchy: ButtonHierarchy.filled,
            state: isEnabled ? ButtonState.default_ : ButtonState.disabled,
            onPressed: isEnabled ? () => OTPHelper.initiateEmailOtp(context: context, viewModel: viewModel) : null,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing4),
      ],
    );
  }
}
