import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/theme_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_dialogs.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_login.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';

class SdkLoginPage extends StatefulWidget {
  final bool shouldRelogin;
  final String? route;
  final String? arg;

  const SdkLoginPage({
    Key? key,
    required this.shouldRelogin,
    this.route,
    this.arg,
  }) : super(key: key);

  @override
  _SdkLoginPageState createState() => _SdkLoginPageState();
}

class _SdkLoginPageState extends State<SdkLoginPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      if (widget.shouldRelogin) {
        Toast.show(
          context: context,
          text: "Authorization Failed!!. Trying to Re-Initialize",
        );
      } else if (SdkLogin().isInErrorState()) {
        SdkLogin().start(null);
      }
      showSdkLoginStartDialog(context);
      SdkLogin()
          .apiLister
          .listen((ApiResponse<LoginResponseData, MsgResponse> apiResponse) {
        switch (apiResponse.state) {
          case ApiState.start:
            Log.i("Sharpsell - Initiating SDK Login");
            break;
          case ApiState.success:
            Log.i("Sharpsell - SDK Login Success 🥳");
            if (!mounted) return;
            ThemeHelper.setCompanyBranding(context);
            final SmartsellConfigs? config =
                context.preferences.getSmartsellConfigsData();
            if (config != null) {
              Provider.of<SmartsellAppTexts>(context, listen: false)
                  .setValuesFromServer(config);
            }
            setScreenshotConfig();
            RouterCommands.pop(context);
            // Align with app: no sync at login. Sync runs in-place on plugin screens (bootstrap shell).
            Log.i("Sharpsell - SDK: Navigating directly; sync at plugin via interceptor");
            SharpsellMoEngageNotification().initialise();
            LoginHelper.updateThemeAndStartSdk(
              context: context,
              route: widget.route,
              arg: widget.arg,
            );
            break;
          case ApiState.error:
            Log.i("Sharpsell -  Initiating SDK Login Error ❌ ");
            String? errMessage = apiResponse.errorResponse?.message;
            if (errMessage != null &&
                errMessage.contains("No address associated with hostname")) {
              errMessage = "Invalid Company Code !!";
            }
            if (!mounted) return;
            RouterCommands.pop(context);
            showLoginFailedDialog(
              context: context,
              errorTitle: apiResponse.errorResponse?.title,
              errorMessage: errMessage,
              onClickOk: () {
                NativeChannel.popSdk();
              },
            );
            break;
        }
      });
    });
  }

  void setScreenshotConfig() {
    if (SharpsellPreference().getIsScreenshotEnabled) {
      NativeChannel.enableScreenShotBasedOnGlobalValue();
    } else {
      NativeChannel.disableScreenShot();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SizedBox());
  }
}
