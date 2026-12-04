import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/country_drop_down.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/user_text_input.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_helper.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

class MobileLogin extends StatelessWidget {
  const MobileLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((LoginViewModel model) => model);
    return _getDefaultMobileLogin(context, viewModel);
  }

  Widget _getDefaultMobileLogin(
      BuildContext context, LoginViewModel viewModel) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          viewModel.selectedLogin?.title ?? 'Mobile Number Login',
          style: context.theme.textTheme.heading3Dark
              .copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing4),
        Text(
          viewModel.selectedLogin?.subtitle ?? 'Enter your Mobile Number to login',
          style: context.theme.textTheme.paragraph1Dark
              .copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing40),
        Text(
          'Country Code',
          style: context.theme.textTheme.heading3Dark,
        ),
        ValueListenableBuilder<List<Country>>(
          valueListenable: viewModel.countryList,
          builder: (context, value, _) => CountryDropDown(value),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing16),
        Text(
          'Enter Mobile Number',
          style: context.theme.textTheme.heading3Dark
              .copyWith(fontWeight: FontWeight.w700),
        ),
        ValueListenableBuilder<Country?>(
          valueListenable: viewModel.selectedCountry,
          builder: (context, selectedCountry, _) => UserTextInput(
            inputType: UserInputType.phone,
            country: selectedCountry,
            onChanged: (mobile) {
              viewModel.updateMobileNumber(mobile);
            },
            onSubmitted: (mobile) {
              //Navigate to next screen if route is not form dummy login preview
              if (!SharpsellPreference().getIsDummyHome) {
                if (viewModel.enableMobileLoginButton.value) {
                  OTPHelper.initiateMobileOtp(
                      context: context, viewModel: viewModel);
                }
              }
            },
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing24),
        ValueListenableBuilder<bool>(
          valueListenable: viewModel.enableMobileLoginButton,
          builder: (context, isEnabled, _) => SharpsellButton(
            label: 'Next',
            hierarchy: ButtonHierarchy.filled,
            state: isEnabled ? ButtonState.default_ : ButtonState.disabled,
            onPressed: isEnabled ? () {
              OTPHelper.initiateMobileOtp(
                context: context,
                  viewModel: viewModel,
                );
              }
            : null,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing4),
      ],
    );
  }
}
