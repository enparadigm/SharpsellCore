import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class AppToAppLogin extends StatefulWidget {
  const AppToAppLogin({
    Key? key,
  }) : super(key: key);

  @override
  AppToAppLoginScreenState createState() => AppToAppLoginScreenState();
}

class AppToAppLoginScreenState extends State<AppToAppLogin> {
  late LoginViewModel viewModel;
  final GlobalKey webViewKey = GlobalKey();
  InAppWebViewController? mobileInAppWebViewController;
  PullToRefreshController? pullToRefreshController;
  String currentUrl = "";
  double progress = 0;
  bool isLoginApiCalled = false;
  WebViewXController? webViewController;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<LoginViewModel>();
    Future.delayed(Duration.zero, () {
      _doLoginAndRedirect();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: LinearProgressIndicator(value: progress, backgroundColor: Colors.white),
    );
  }

  /// Performs a custom login operation and redirects to appropriate screens based on the result.
  ///
  /// This function:
  /// 1. Shows a loading indicator while login is in progress
  /// 2. Attempts to log in the user using encrypted client data
  /// 3. Handles success by redirecting to the appropriate page
  /// 4. Handles failures with appropriate error messages and redirects
  ///
  /// @throws Potential exceptions from API calls or navigation
  /// @return A Future that completes when the login and navigation process is finished
  Future<void> _doLoginAndRedirect() async {
    // Log beginning of login process
    Log.i("Sharpsell - CustomLogin  Starting custom login process");
    Log.i("Sharpsell - CustomLogin Current deeplink path: ${Sharpsell().deepLinkPath}");
    // Show loading indicator
    CircularLoader.show(context: context);
    try {
      // Prepare request data and call login API
      final clientData = {"encrypted_user_data": viewModel.encryptedClientData.replaceAll(" ", "+")};
      final ApiResponse<LoginResponseNew, ErrorResponse> res = await viewModel.doCustomLogin(
          context,
          loginType: SharpsellStringConstants.clientLoginType,
          clientDataJson: clientData
      );
      // Hide loader when API call completes
      CircularLoader.hide();
      // Check if widget is still mounted
      if (!mounted) return;
      // Close any open dialogs if possible
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      // Handle successful login
      if (res.isSuccess && res.response != null) {
        // Extract landing page information
        viewModel.pageId = (res.response?.data?.clientMetaData?['landingPage'] ?? "").toString();
        Log.i("Sharpsell - CustomLogin Login successful, preparing navigation");
        Log.i("Sharpsell - CustomLogin Client metadata: ${res.response?.data?.clientMetaData}");
        // Navigate based on pageId or deeplink
        if (viewModel.pageId.isNotEmpty) {
          // Clear deeplink path if pageId exists (specific for certain clients like Axis)
          if (viewModel.pageId == "home" || true) {
            Log.i("Sharpsell - CustomLogin Clearing deeplink path for pageId navigation");
            Sharpsell().deepLinkPath = "";
          }
          await AppGate.goToHomeIfAllowed(context);
        } else {
          Log.i("Sharpsell - CustomLogin Navigating to home with deeplink: ${Sharpsell().deepLinkPath}");
          await AppGate.goToHomeIfAllowed(context);
        }
      }
      // Handle session expired or user logged in on another device (-1 code)
      else if (res.code == -1) {
        isLoginApiCalled = false;
        await doOldUserLogout();
        // Show error toast
        if (!context.mounted) return;
        ToastNew.show(
          context: context,
          title: res.errorMessage,
          type: ToastType.error,
          duration: const Duration(seconds: 5),
        );

        RouterCommands.goToSplash(context);
      }
      // Handle other login failures
      else {
        Log.e("Sharpsell - CustomLogin Login failed. Response code: ${res.code}");
        isLoginApiCalled = false;
        await doOldUserLogout();
        // Show error dialog with retry options
        if (!context.mounted) return;
        showWrongCredentialsDialog(
          context: context,
          loginType: SharpsellStringConstants.ssoLoginType,
          userInput: '',
          errorTitle: "Oh Snap!",
          errorMessage: res.errorResponse!.message,
          onClickCancel: () {
            RouterCommands.goToSplash(context);
          },
          onClickTryAnotherLogin: () async {
            RouterCommands.goToSplash(context);
          },
        );
      }
    } catch (e) {
      // Handle unexpected exceptions
      Log.e("Sharpsell - CustomLogin Exception during login: $e");
      CircularLoader.hide();
      await doOldUserLogout();
      if (!mounted) return;
      ToastNew.show(
        context: context,
        title: "Login failed. Please try again.",
        type: ToastType.error,
        duration: const Duration(seconds: 5),
      );
      RouterCommands.goToSplash(context);
    }
  }

  Future<void> doOldUserLogout() async {
    // Logout the old user if it is logged already
    final LoginResponseData? loginResponseData = SharpsellPreference().getLoginNewData();
    if (loginResponseData != null) await Logout.logout(context,moveToSplash: false);
  }
}
