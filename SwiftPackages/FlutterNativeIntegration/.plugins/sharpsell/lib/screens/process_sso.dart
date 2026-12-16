import 'package:flutter/material.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/authentication_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/html_mobile.dart' if (dart.library.js) 'dart:html' as html;
import 'package:sharpsell/smartsell/features/splash_login/login_dialogs.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class ProcessSSOPage extends StatefulWidget {
  String? accessToken;
  ProcessSSOPage({Key? key, this.accessToken}) : super(key: key);

  @override
  State<ProcessSSOPage> createState() => _ProcessSSOPageState();
}

class _ProcessSSOPageState extends State<ProcessSSOPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      doSsoLogin(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: const Center(
        child: Center(child: CircularLoader()),
      ),
    );
  }

  void showPopup() {
    showWrongCredentialsDialog(
      context: context,
      loginType: SharpsellStringConstants.ssoLoginType,
      userInput: "",
      errorTitle: "Oh Snap!",
      errorMessage: "The login credentials you have entered are invalid. Please try again!.",
      onClickCancel: () {
        RouterCommands.goToLogin(context, loginType: SharpsellStringConstants.ssoLoginType);
      },
      onClickTryAnotherLogin: () {
        RouterCommands.goToLogin(context, loginType: SharpsellStringConstants.ssoLoginType);
      },
    );
  }

  //API Calls
  Future<void> doSsoLogin(BuildContext context) async {
    if (UniversalPlatform.isWeb) {
      final urlWithAccessToken = Uri.dataFromString(html.window.location.href); //converts string to a uri
      final Map<String, String> params = urlWithAccessToken.queryParameters; // query parameters automatically populated
      widget.accessToken = params['token'] ?? "";
    }
    if (widget.accessToken != null && widget.accessToken != '') {
      Log.i("Sharpsell - Process SSO token available and proceeding to login");
      Map<String, dynamic> loginParams = {};
      loginParams = {"token": widget.accessToken};

      final ApiResponse<LoginResponseNew, ErrorResponse> loginResponse = await AuthenticationHelper.doLogin(
        context: context,
        loginType: SharpsellStringConstants.ssoLoginType,
        loginParams: loginParams,
      );

      if (loginResponse.isSuccess && loginResponse.response != null) {
        Log.i("Sharpsell - Web SSO Login Successful and redirecting to home");
        DeepLinking.clearAuthDeepLinkPathIfNeeded();
        await AppGate.goToHomeIfAllowed(context);
      } else if (loginResponse.code == 401 || loginResponse.code == 404 || loginResponse.code == 403) {
        Log.e("Sharpsell - Web SSO Login failed due to status code - ${loginResponse.code}");
        ToastNew.show(
          context: context,
          duration: const Duration(seconds: 4),
          message: loginResponse.errorResponse!.message ?? "Something went wrong",
          type: ToastType.error,
        );
        // showWrongOtpDialog(
        //   context: context,
        //   loginType: LoginType.sso,
        //   errorTitle: "",
        //   errorMessage: loginResponse.errorResponse!.message,
        // );
        RouterCommands.goToSplash(context);
      } else {
        Log.e("Sharpsell - Web SSO Login failed due to undefinded status code - ${loginResponse.code}");
        ToastNew.show(
          context: context,
          duration: const Duration(seconds: 4),
          message: loginResponse.errorMessage,
          type: ToastType.error,
        );
        RouterCommands.goToSplash(context);
      }
    } else {
      Log.e("Sharpsell - SSO login failed due to null access token");
      ToastNew.show(
        context: context,
        duration: const Duration(seconds: 4),
        message: "Not able to process at this moment. Please try again after some time. Sorry for the inconvenience",
        type: ToastType.error,
      );
      RouterCommands.goToSplash(context);
    }
  }
}

