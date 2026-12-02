import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_widgets/pin_code_fields.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/user_text_input.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_helper.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_view_model.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';

class DefaultOtpScreen extends StatelessWidget {
  final Color bgColor;

  const DefaultOtpScreen({
    required this.bgColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((OtpViewModel model) => model);
    final loginViewModel = context.select((LoginViewModel model) => model);
    return _getDefaultOTPPage(
      context,
      viewModel,
      loginViewModel,
      () => viewModel.resendOtp(context, loginViewModel),
    );
  }

  Widget _getDefaultOTPPage(
    BuildContext context,
    OtpViewModel viewModel,
    LoginViewModel loginViewModel,
    VoidCallback onResendOTPPressed,
  ) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          Container(
            constraints: const BoxConstraints.expand(),
            child: SvgPicture.asset(
              "assets/company_specific_images/splash.svg",
              package: 'sharpsell',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
            child: Align(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: SmartsellSpacingConstants().xL),
                    Container(
                      alignment: Alignment.center,
                      child: Image.asset(
                        "assets/company_specific_images/ic_login.png",
                        package: 'sharpsell',
                        fit: BoxFit.cover,
                        height: 80,
                      ),
                    ),
                    Container(height: 16),
                    Container(
                      alignment: Alignment.center,
                      constraints: const BoxConstraints(maxWidth: 480, minWidth: 328),
                      child: OtpWidget(
                        viewModel: viewModel,
                        loginViewModel: loginViewModel,
                        onVerifyOTPPressed: () {
                          OTPHelper.verifyOtp(context: context, viewModel: viewModel);
                        },
                        onResendOTPPressed: onResendOTPPressed,
                      ),
                    ),
                    // On smaller screens, add some space between the otp widget and the bottom of the screen. So google signing in button is not hidden behind the keyboard.
                    SizedBox(height: SmartsellSpacingConstants().xL),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OtpWidget extends StatefulWidget {
  final VoidCallback onVerifyOTPPressed;
  final VoidCallback onResendOTPPressed;
  final OtpViewModel viewModel;
  final LoginViewModel loginViewModel;

  const OtpWidget({
    required this.viewModel,
    required this.loginViewModel,
    required this.onVerifyOTPPressed,
    required this.onResendOTPPressed,
    Key? key,
  }) : super(key: key);

  @override
  _OtpWidgetState createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> with WidgetsBindingObserver {
  TextEditingController textEditingController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  bool _isPasswordVisible = false;
  bool _otpSubmitted = false;
  AppLogin? _currentAppLogin;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    DeepLinking.setupLoginAuthUriListener();
    _findCurrentAppLogin();
    // Auto-focus password field if only password field is shown
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_showOtpField && _showPasswordField) {
        passwordFocusNode.requestFocus();
      }
    });
  }

  void _findCurrentAppLogin() {
    // Use the selectedLogin from OtpViewModel which is already fetched using loginType
    _currentAppLogin = widget.viewModel.selectedLogin;
    _isPasswordVisible = !(_currentAppLogin?.passwordMasked ?? false);
  }

  bool get _showOtpField => _currentAppLogin?.otpValidation ?? false;
  bool get _showPasswordField => _currentAppLogin?.passwordValidation ?? false;

  void _submitOtp() {
    setState(() => _otpSubmitted = true);
    _unfocusPin();
    widget.onVerifyOTPPressed();
  }

  void _unfocusPin() {
    focusNode.unfocus();
    passwordFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  String get _loginTypeLabel {
    if (_currentAppLogin == null) {
      return widget.viewModel.isEmailLogin() ? 'email address' : 'mobile number';
    }

    final loginIdentifier = _currentAppLogin!.loginIdentifier;
    final supportIdentifier = _currentAppLogin!.supportIdentifier;

    // Check loginIdentifier first
    if (loginIdentifier == SharpsellStringConstants.emailLoginIdentifier) {
      return 'email address';
    } else if (loginIdentifier == SharpsellStringConstants.phoneLoginIdentifier) {
      return 'mobile number';
    } else if (loginIdentifier == SharpsellStringConstants.externalUniqueIdLoginIdentifier) {
      // For external_unique_id, check supportIdentifier
      if (supportIdentifier == SharpsellStringConstants.emailLoginIdentifier) {
        return 'email address';
      } else if (supportIdentifier == SharpsellStringConstants.phoneLoginIdentifier) {
        return 'mobile number';
      }
    }

    // Fallback to viewModel check
    return widget.viewModel.isEmailLogin() ? 'email address' : 'mobile number';
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    DeepLinking.cancelLoginAuthUriListener();
    passwordController.dispose();
    focusNode.dispose();
    passwordFocusNode.dispose();
    // textEditingController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      DeepLinking.handleLoginAuthDeeplinkOnResume();
      if (_otpSubmitted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _otpSubmitted) _unfocusPin();
        });
      }
    }
  }

  Widget _buildPasswordVisibilityIcon() {
    // When password is visible, show eye with slash (visibility_off)
    // When password is hidden, show open eye (visibility)
    return GestureDetector(
      onTap: () {
        setState(() {
          _isPasswordVisible = !_isPasswordVisible;
        });
      },
      child: Icon(
        _isPasswordVisible
            ? Icons.visibility_outlined // Password is visible, show eye with slash
            : Icons.visibility_off_outlined, // Password is hidden, show open eye
        color: context.theme.brandPrimaryLight,
        size: 20,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Build subheading text
    String subheadingText = '';
    if (_showOtpField && _showPasswordField) {
      subheadingText =
          'Enter the 6-digit OTP sent to your $_loginTypeLabel & your ${_currentAppLogin?.passwordLabel ?? ''}';
    } else if (_showOtpField) {
      subheadingText = 'Enter the 6-digit OTP sent to your $_loginTypeLabel';
    } else if (_showPasswordField) {
      subheadingText = 'Enter your ${_currentAppLogin?.passwordLabel ?? ''}';
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: SmartsellSpacingConstants.spacing24,
          left: SmartsellSpacingConstants.spacing24,
          right: SmartsellSpacingConstants.spacing24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'Verify your identity',
              style: context.theme.textTheme.heading3Dark,
              textAlign: TextAlign.center,
            ),
            if (subheadingText.isNotEmpty) ...[
              SizedBox(height: SmartsellSpacingConstants.spacing4),
              Text(
                subheadingText,
                style: context.theme.textTheme.paragraph1Dark,
                textAlign: TextAlign.center,
              ),
            ],
            SizedBox(height: SmartsellSpacingConstants.spacing8),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing16),
                  child: Text(
                    widget.viewModel.userInputMobileOrEmail,
                    style: context.theme.textTheme.heading4Dark,
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(width: 1, color: context.theme.grey2, height: 26),
                const SizedBox(width: 4),
                SharpsellButton(
                  label: widget.viewModel.getGoBackText,
                  hierarchy: ButtonHierarchy.text,
                  size: ButtonSize.small,
                  onPressed: () {
                    RouterCommands.goToLogin(context, loginType: widget.viewModel.loginType);
                  },
                ),
              ],
            ),

            // OTP Field (if required)
            if (_showOtpField) ...[
              SizedBox(height: SmartsellSpacingConstants.spacing24),
              Align(
                child: SizedBox(
                  width: widget.viewModel.otpWidgetWidth,
                  child: PinCodeTextField(
                    appContext: context,
                    autoFocus: !_otpSubmitted,
                    controller: textEditingController,
                    focusNode: focusNode,
                    cursorColor: context.theme.black,
                    animationType: AnimationType.fade,
                    length: widget.viewModel.otpLength,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textStyle: context.theme.textTheme.secondaryStyle.copyWith(
                      color: context.theme.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.underline,
                      selectedColor: context.theme.brandPrimaryLight,
                      activeColor: context.theme.brandPrimaryLight,
                      inactiveColor: context.theme.brandPrimaryLight,
                      fieldWidth: widget.viewModel.otpSingleFieldWidth,
                    ),
                    onChanged: (String value) {
                      widget.viewModel.updateOtp(value);
                    },
                    onCompleted: (String value) {
                      if (!_showPasswordField) {
                        _submitOtp();
                        textEditingController.clear();
                      } else {
                        FocusScope.of(context).requestFocus(passwordFocusNode);
                      }
                    },
                    beforeTextPaste: (value) {
                      return false;
                    },
                  ),
                ),
              ),
              if (_showOtpField) ResendOTPWidget(onClickResend: widget.onResendOTPPressed),
            ],

            // Password Field (if required)
            if (_showPasswordField) ...[
              SizedBox(height: SmartsellSpacingConstants.spacing24),
              Text(
                _currentAppLogin?.passwordLabel ?? 'Password',
                style: context.theme.textTheme.paragraph2Dark,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing2),
              Center(
                child: SizedBox(
                  width: widget.viewModel.otpWidgetWidth,
                  child: UserTextInput(
                    inputType: UserInputType.password,
                    obscureText: !_isPasswordVisible,
                    suffixIconWidget: _buildPasswordVisibilityIcon(),
                    focusNode: passwordFocusNode,
                    autoFocus: !_showOtpField && _showPasswordField,
                    onChanged: (value) {
                      passwordController.text = value;
                      widget.viewModel.updatePassword(value);
                    },
                    onSubmitted: (value) {
                      if (_showOtpField &&
                          widget.viewModel.inputOtp.length == widget.viewModel.otpLength) {
                        _submitOtp();
                      } else if (!_showOtpField) {
                        _submitOtp();
                      }
                    },
                  ),
                ),
              ),
            ],
            SizedBox(height: SmartsellSpacingConstants.spacing24),
            ValueListenableBuilder<bool>(
              valueListenable: widget.viewModel.enableOtpButton,
              builder: (context, isEnabled, _) => Align(
                child: SharpsellButton(
                  label: 'Enter',
                  hierarchy: ButtonHierarchy.filled,
                  state: isEnabled ? ButtonState.default_ : ButtonState.disabled,
                  onPressed: isEnabled ? _submitOtp : null,
                ),
              ),
            ),
            if ((widget.viewModel.isGoogleSignEnabled ?? false) &&
                (widget.viewModel.redirectionUrl?.isNotEmpty ?? false)) ...[
              SizedBox(height: SmartsellSpacingConstants.spacing12),
              Align(
                child: SharpsellButton(
                  hierarchy: ButtonHierarchy.text,
                  label: 'Sign In with Google',
                  leftIcon: FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                          height: 20,
                          width: 20,
                          child: SvgPicture.asset(
                            'assets/images/ic_google.svg',
                            package: 'sharpsell',
                          ))),
                  onPressed: widget.viewModel.signInWithGoogle,
                ),
              ),
            ],
            SizedBox(height: SmartsellSpacingConstants.spacing16),
          ],
        ),
      ),
    );
  }
}

class ResendOTPWidget extends StatefulWidget {
  final VoidCallback onClickResend;

  const ResendOTPWidget({required this.onClickResend, Key? key}) : super(key: key);

  @override
  State<ResendOTPWidget> createState() => _ResendOTPWidgetState();
}

class _ResendOTPWidgetState extends State<ResendOTPWidget> {
  late Timer _timer;
  int _start = 45;

  void startTimer() {
    _start = 45;
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer timer) {
        if (_start == 0) {
          setState(() => timer.cancel());
        } else {
          setState(() => _start--);
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) => startTimer());
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  bool get isButtonEnabled => _start == 0;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 48,
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing6,
                vertical: SmartsellSpacingConstants.spacing4,
              ),
              child: Text(
                "00:${_start.toString().padLeft(2, '0')}",
                style: context.theme.textTheme.paragraph3Light.withColor(context.theme.black),
              ),
            ),
            SharpsellButton(
              label: "Resend OTP",
              hierarchy: ButtonHierarchy.text,
              size: ButtonSize.small,
              state: isButtonEnabled ? ButtonState.default_ : ButtonState.disabled,
              onPressed: isButtonEnabled
                  ? () {
                      widget.onClickResend();
                      startTimer();
                    }
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}
