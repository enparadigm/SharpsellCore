import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_view_model.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/api_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/otp_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';

class OTPHelper {
  static Future<void> initiateMobileOtp({
    required BuildContext context,
    required LoginViewModel viewModel,
    bool isFromResendOTP = false,
    Map<String, dynamic>? payload,
  }) async {
    FocusScope.of(context).unfocus();
    if (!await SharpsellApiService().isInternetConnected()) {
      SharpsellApiService().showNoInternetPopUp(context: context);
      return;
    }

    CircularLoader.show(context: context);
    final ApiResponse<OtpResponse, OtpResponse> apiResponse =
        await viewModel.initiateMobileOtp(payload);
    CircularLoader.hide();
    if (apiResponse.isSuccess) {
      if (isFromResendOTP) {
        ToastNew.show(
          context: context,
          message: "OTP Sent Successfully",
        );
      } else {
        RouterCommands.goToOtp(
          context: context,
          loginType: viewModel.loginType,
          userInput: viewModel.inputMobileNumber,
          countryCode: viewModel.selectedCountry.value!.code,
          loginViewModel: viewModel,
          isGoogleSignEnabled: apiResponse.response?.enableGoogleSignin,
          redirectionUrl: apiResponse.response?.googleSigninRedirectUrl,
        );
      }
    } else if (apiResponse.code == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(apiResponse.errorMessage),
        ),
      );
    } else if (apiResponse.code == 504) {
      Log.e("Sharpsell - Server time out");
      showLoginFailedDialog(
        context: context,
        onClickOk: () {},
      );
    } else {
      showWrongCredentialsDialog(
        context: context,
        loginType: viewModel.loginType,
        userInput: viewModel.inputMobileNumber,
        errorTitle: "Oh Snap!",
        errorMessage: apiResponse.errorResponse?.message,
        onClickCancel: () {},
        onClickTryAnotherLogin: () {
          RouterCommands.goToLogin(context, loginIdentifier: SharpsellStringConstants.emailLoginIdentifier);
        },
      );
    }
  }

  static Future<void> initiateEmailOtp({
    required BuildContext context,
    required LoginViewModel viewModel,
    bool isFromResendOTP = false,
    Map<String, dynamic>? payload,
    // String? customLoginType,
  }) async {
    FocusScope.of(context).unfocus();
    if (!await SharpsellApiService().isInternetConnected()) {
      SharpsellApiService().showNoInternetPopUp(context: context);
      return;
    }

    CircularLoader.show(context: context);
    final ApiResponse<OtpResponse, OtpResponse> apiResponse =
        await viewModel.initiateEmailOtp(payload);

    CircularLoader.hide();
    if (apiResponse.isSuccess) {
      if (isFromResendOTP) {
        ToastNew.show(
          context: context,
          message: "OTP Sent Successfully",
          type: ToastType.success,
        );
      } else {
        RouterCommands.goToOtp(
          context: context,
          loginType: viewModel.loginType,
          userInput: viewModel.inputEmail,
          countryCode: "",
          loginViewModel: viewModel,
          isGoogleSignEnabled: apiResponse.response?.enableGoogleSignin,
          redirectionUrl: apiResponse.response?.googleSigninRedirectUrl,
        );
      }
    } else if (apiResponse.code == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(apiResponse.errorMessage),
        ),
      );
    } else if (apiResponse.code == 504) {
      Log.e("Sharpsell - Server time out");
      showLoginFailedDialog(
        context: context,
        onClickOk: () {},
      );
    } else {
      showWrongCredentialsDialog(
        context: context,
        loginType: viewModel.loginType,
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

  static Future<void> verifyOtp({
    required BuildContext context,
    required OtpViewModel viewModel,
  }) async {
    FocusScope.of(context).unfocus();
    // if (!await SharpsellApiService().isInternetConnected()) {
    //   SharpsellApiService().showNoInternetPopUp(context: context);
    //   return;
    // }
    HomeScreenShell.startTime = DateTime.now().millisecondsSinceEpoch;
    HomeScreenShell.lastActionTime = DateTime.now().millisecondsSinceEpoch;
    HomeScreenShell.sendLogs("LOGIN STARTED ", "LOGIN");
    CircularLoader.show(context: context);
    final ApiResponse<LoginResponseNew, ErrorResponse> res = await viewModel.verifyOtp(context);
    HomeScreenShell.sendLogs("LOGIN FINISHED AND REDIRECTING ... ", "LOGIN");
    CircularLoader.hide();
    if (res.isSuccess && res.response != null) {
      if (res.response?.data?.user.isSignupRequired ?? false) {
        RouterCommands.goToProfileDetails(context);
      } else {
        await AppGate.goToHomeIfAllowed(context);
      }
    } else if (res.code == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.errorMessage),
        ),
      );
    } else {
      // Show alert dialog for all the error code which coming from api and it have data on the response
      showWrongOtpDialog(
        context: context,
        loginType: viewModel.selectedLogin!.loginType,
        errorTitle: "Oh Snap!",
        errorMessage: res.errorResponse!.message,
      );
    }
  }
}
