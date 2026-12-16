import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/authentication_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_helper.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:url_launcher/url_launcher.dart';

class OtpViewModel {
  final String loginType;
  late final int otpLength;
  final RestClient api;
  final SharpsellPreference pref;
  final Analytics analytics;
  final String userInputMobileOrEmail;
  final String countryCode;
  final bool? isGoogleSignEnabled;
  final String? redirectionUrl;
  ValueNotifier<bool> enableOtpButton = ValueNotifier(false);
  String inputOtp = "";
  String inputPassword = "";
  AppLogin? selectedLogin;

  OtpViewModel({
    required this.loginType,
    required this.api,
    required this.pref,
    required this.analytics,
    required this.userInputMobileOrEmail,
    required this.countryCode,
    this.isGoogleSignEnabled,
    this.redirectionUrl,
  }) {
    selectedLogin = SharpsellPreference().getLoginTypeDetails(loginType: loginType);

    if (isEmailLogin()) {
      otpLength = 6;
    } else {
      otpLength = 6;
    }
  }

  String get getLoginType => selectedLogin?.loginType ?? loginType;
  bool isMobileLogin() =>
      selectedLogin?.loginIdentifier ==
          SharpsellStringConstants.phoneLoginIdentifier ;

  bool isEmailLogin() =>
      selectedLogin?.loginIdentifier ==
          SharpsellStringConstants.emailLoginIdentifier;

  bool isExternalUniqueIdLogin() =>
      selectedLogin?.loginIdentifier ==
          SharpsellStringConstants.externalUniqueIdLoginIdentifier;

  double get otpWidgetWidth {
    const padding = 10;
    return otpSingleFieldWidth * otpLength + padding * (otpLength - 1);
  }

  String get getGoBackText {
    if (isEmailLogin()) {
      return "Wrong email?";
    } else if (isMobileLogin()) {
      return "Wrong number?";
    } else {
      return "Wrong ID?";
    }
  }
  double get otpSingleFieldWidth {
    return 32;
  }

  void updateOtp(String otp) {
    inputOtp = otp;
    toggleOtpButton();
  }

  void updatePassword(String password) {
    inputPassword = password;
    toggleOtpButton();
  }

  void toggleOtpButton() {
    final bool otpValid = inputOtp.length == otpLength;
    final bool passwordValid = inputPassword.isNotEmpty;
    final bool showOtp = selectedLogin?.otpValidation ?? false;
    final bool showPassword = selectedLogin?.passwordValidation ?? false;

    if (showOtp && showPassword) {
      // Both fields are present - both must be valid
      enableOtpButton.value = otpValid && passwordValid;
    } else if (showOtp) {
      // Only OTP field is present
      enableOtpButton.value = otpValid;
    } else if (showPassword) {
      // Only password field is present
      enableOtpButton.value = passwordValid;
    } else {
      // No fields (shouldn't happen, but handle it)
      enableOtpButton.value = false;
    }
  }

  Future<ApiResponse<LoginResponseNew, ErrorResponse>> verifyOtp(
    BuildContext context,
  ) async {
    Map<String, dynamic> userDetails = {};
    // Add phone or email based on login type
    if (isMobileLogin()) {
      userDetails["phone"] = userInputMobileOrEmail;
    } else if (isExternalUniqueIdLogin()) {
      userDetails["username"] = userInputMobileOrEmail;
    } else {
      userDetails["email"] = userInputMobileOrEmail;
    }

    // Always add OTP key (empty string or null if not present)
    if (inputOtp.isNotEmpty && inputOtp.length == otpLength) {
      userDetails["otp"] = inputOtp;
    } else {
      userDetails["otp"] = inputOtp.isNotEmpty ? inputOtp : '';
    }

    // Always add password key (empty string or null if not present)
    userDetails[selectedLogin?.passwordVariable ?? 'password'] = inputPassword.isNotEmpty ? inputPassword : '';

    final Map<String, dynamic> parameter = {
      "user_details": userDetails,
      "login_type": getLoginType,
    };

    return AuthenticationHelper.doLogin(
      context: context,
      loginType: getLoginType,
      loginParams: parameter,
    );
  }

  Future<void> signInWithGoogle() async {
    final url = redirectionUrl;
    if (url == null || url.isEmpty) return;
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    try {
      await DeepLinking.persistDeepLinkForGoogleOAuth();
      if (kIsWeb) {
        await launchUrl(uri, webOnlyWindowName: '_self');
      } else {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e, stackTrace) {
      await SentryService().captureException(
        e,
        stackTrace: stackTrace,
        tag: FeatureTag.login,
      );
    }
  }

  void resendOtp(BuildContext context, LoginViewModel loginViewModel,
      [Map<String, dynamic>? payload]) {
    if (isMobileLogin()) {
      OTPHelper.initiateMobileOtp(
          context: context,
          viewModel: loginViewModel,
          isFromResendOTP: true,
          payload: payload);
    } else {
      OTPHelper.initiateEmailOtp(
          context: context,
          viewModel: loginViewModel,
          isFromResendOTP: true,
          payload: payload);
    }
  }
}
