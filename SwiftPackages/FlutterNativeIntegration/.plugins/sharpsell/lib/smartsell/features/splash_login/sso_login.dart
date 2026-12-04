import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_dialogs.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

class SsoLogin extends StatefulWidget {
  const SsoLogin({
    Key? key,
  }) : super(key: key);

  @override
  SsoLoginScreenState createState() => SsoLoginScreenState();
}

class SsoLoginScreenState extends State<SsoLogin> {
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
  }

  @override
  Widget build(BuildContext context) {
    final Config? config = SharpsellPreference().getConfig();
    return Stack(
      children: [
        InAppWebView(
          key: webViewKey,
          initialUrlRequest: URLRequest(
              url: WebUri.uri(Uri.parse("${config?.baseUrl}/app/index.html"))),
          pullToRefreshController: pullToRefreshController,
          onWebViewCreated: (controller) {
            mobileInAppWebViewController = controller;
            Future.delayed(
              const Duration(seconds: 2),
              () {
                mobileInAppWebViewController!.loadUrl(
                    urlRequest: URLRequest(
                        url: WebUri.uri(Uri.parse(
                            "${config?.baseUrl}${RestClient.coreService}sso/login?type=2"))));
              },
            );
          },
          initialOptions: InAppWebViewGroupOptions(
              crossPlatform:
                  InAppWebViewOptions(useShouldOverrideUrlLoading: true)),
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            final uri = navigationAction.request.url!;
            if (![
              "http",
              "https",
              "file",
              "chrome",
              "data",
              "javascript",
              "about"
            ].contains(uri.scheme)) {
              if (await canLaunchUrl(uri)) {
                // Launch the App
                await launchUrl(uri);
                // and cancel the request
                return NavigationActionPolicy.CANCEL;
              }
            }
            return NavigationActionPolicy.ALLOW;
          },
          onLoadStop: (controller, url) async {
            pullToRefreshController?.endRefreshing();
            currentUrl = url.toString();
            if (currentUrl.contains("processSso")) {
              final urlWithAccessToken =
                  Uri.dataFromString(currentUrl); //converts string to a uri
              final Map<String, String> params =
                  urlWithAccessToken.queryParameters;
              Log.i(
                  "Sharpsell - SSO have a valid URL and proceeding to filter token");
              final accessToken = params['token'];
              if ((accessToken != null) && (accessToken != "")) {
                Log.i(
                    "Sharpsell - SSO have a valid token and proceeding to Login");
                if (!isLoginApiCalled) {
                  controller.stopLoading();
                  isLoginApiCalled = true;
                  Log.i("Sharpsell - Calling Login API from SSO");
                  _doLoginAndRedirect(accessToken, context);
                }
              } else {
                Log.e(
                    "Sharpsell - SSO token is not available for the logged in user");
                const String message =
                    "The login credentials you have entered are invalid. Please try again!";

                isLoginApiCalled = false;
                showWrongCredentialsDialog(
                  context: context,
                  loginType: SharpsellStringConstants.ssoLoginType,
                  userInput: viewModel.inputMobileNumber,
                  errorTitle: "Oh Snap!",
                  errorMessage: message,
                  onClickCancel: () {
                    RouterCommands.goToSplash(context);
                  },
                  onClickTryAnotherLogin: () async {
                    RouterCommands.goToSplash(context);
                  },
                );
              }
            }
          },
          onProgressChanged: (controller, progress) {
            if (progress == 100) {
              pullToRefreshController?.endRefreshing();
            }

            this.progress = progress / 100;
          },
          onUpdateVisitedHistory: (controller, url, androidIsReload) {
            currentUrl = url.toString();
          },
          onConsoleMessage: (controller, consoleMessage) {},
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{}..add(
            Factory<DragGestureRecognizer>(
                  () => VerticalDragGestureRecognizer(),
            ),
          ),
        ),
        if (progress < 1.0)
          LinearProgressIndicator(value: progress)
        else
          Container(),
      ],
    );
  }

  Future<void> _doLoginAndRedirect(
      String? accessToken, BuildContext context) async {
    if (accessToken != null) {
      if (!await SharpsellApiService().isInternetConnected()) {
        SharpsellApiService().showNoInternetPopUp(context: context);
        return;
      }

      CircularLoader.show(context: context);
      final ApiResponse<LoginResponseNew, ErrorResponse> res =
          await viewModel.doSSOLogin(context, accessToken);
      CircularLoader.hide();
      if (!mounted) return;
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }

      if (res.isSuccess && res.response != null) {
        Log.i("Sharpsell - SSO Login Successful and redirecting to home");
        DeepLinking.clearAuthDeepLinkPathIfNeeded();
        await AppGate.goToHomeIfAllowed(context);
      } else if (res.code == -1) {
        isLoginApiCalled = false;
        ToastNew.show(
          context: context,
          duration: const Duration(seconds: 4),
          message: res.errorMessage,
          type: ToastType.error,
        );
        RouterCommands.goToSplash(context);
      } else {
        Log.e("Sharpsell - SSO Login failed. Response code - ${res.code} ");
        isLoginApiCalled = false;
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
    } else {
      Log.e("Sharpsell SSO login failed due to null access token");
      ToastNew.show(
        context: context,
        duration: const Duration(seconds: 4),
        message: "SSO login failed due to internal server error",
        type: ToastType.error,
      );
      RouterCommands.goToSplash(context);
    }
  }
}
