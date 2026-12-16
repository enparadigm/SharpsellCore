import 'dart:convert';

import 'package:moengage_flutter/moengage_flutter.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:universal_platform/universal_platform.dart';

class SharpsellMoEngageNotification {
  static final SharpsellMoEngageNotification _singleton = SharpsellMoEngageNotification._internal();
  MoEngageFlutter? moEngagePlugin;
  String? deepLinkPath;

  factory SharpsellMoEngageNotification() {
    return _singleton;
  }

  SharpsellMoEngageNotification._internal();

  Future<void> initialise() async {
    // Log.d("Sharpsell  - Is MoEngage Enabled - ${SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageEnabled}");
    if (SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageEnabled ?? false) {
      if (ActionIntent.isNotPWA() && !UniversalPlatform.isWeb) {
        final User? loggedInUserData = SharpsellPreference().getLoginNewData()?.user;
        if (moEngagePlugin == null && loggedInUserData != null) {
          Log.i("Sharpsell - Initializing MoEngage");
          final String moEngageAppId = await Sharpsell().getMoEngageCompanyId();
          moEngagePlugin?.configureLogs(LogLevel.DEBUG, isEnabledForReleaseBuild: true);

          moEngagePlugin = MoEngageFlutter(
            moEngageAppId,
            moEInitConfig: MoEInitConfig(pushConfig: PushConfig.defaultConfig()),
          );
          await NativeChannel.initialiseMoEngage(moEngageAppId);
          moEngagePlugin?.setPushClickCallbackHandler(
            _moEngageCustomClickListener,
          );
          moEngagePlugin?.setInAppClickHandler(_onInAppClicked);
          moEngagePlugin?.initialise();
          if (UniversalPlatform.isIOS) {
            moEngagePlugin?.registerForPushNotification();
          }
          moEngagePlugin?.identifyUser(loggedInUserData.id);
          moEngagePlugin?.setUserName(loggedInUserData.phone ?? "");
          moEngagePlugin?.setFirstName(loggedInUserData.firstName ?? "");
          moEngagePlugin?.setLastName(loggedInUserData.lastName ?? "");
          moEngagePlugin?.setEmail(loggedInUserData.email ?? "");
          moEngagePlugin?.setPhoneNumber(loggedInUserData.phone ?? "");
          await NativeChannel.moEngageAttachNativeActivity();
          moEngagePlugin?.showInApp();
          moEngagePlugin?.showNudge();
        } else {
          Log.e("Sharpsell - MoEngage init is not done");
        }
      } else if (UniversalPlatform.isWeb && ActionIntent.isPWA()) {
        final User? loggedInUserData = SharpsellPreference().getLoginNewData()?.user;
        final Map<String, dynamic> moEngageMap = {
          "moEngageAppId": await Sharpsell().getMoEngageCompanyId(),
          "id": loggedInUserData?.id ?? "",
          "userName": loggedInUserData?.phone ?? "",
          "firstName": loggedInUserData?.firstName ?? "",
          "lastName": loggedInUserData?.lastName ?? "",
          "email": loggedInUserData?.email ?? "",
          "phone": loggedInUserData?.phone ?? "",
        };
        ActionIntent.initializeMoEngage(moEngageMap);
      } else if (UniversalPlatform.isWeb && ActionIntent.isNotPWA()) {
        final User? loggedInUserData = SharpsellPreference().getLoginNewData()?.user;

        ActionIntent.sendMoengageWebUserProperty("moEngageAppId", await Sharpsell().getMoEngageCompanyId());
        ActionIntent.sendMoengageWebUserProperty("id", loggedInUserData?.id ?? "");
        ActionIntent.sendMoengageWebUserProperty("userName", loggedInUserData?.phone ?? "");
        ActionIntent.sendMoengageWebUserProperty("firstName", loggedInUserData?.firstName ?? "");
        ActionIntent.sendMoengageWebUserProperty("lastName", loggedInUserData?.lastName ?? "");
        ActionIntent.sendMoengageWebUserProperty("email", loggedInUserData?.email ?? "");
        ActionIntent.sendMoengageWebUserProperty("phone", loggedInUserData?.phone ?? "");
      }
    }
  }

  Future<bool> showNotification(String notificationJson) async {
    if (notificationJson.isNotEmpty) {
      final Map<String, dynamic> notificationMap = json.decode(notificationJson) as Map<String, dynamic>;
      if (SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageEnabled ?? false) {
        if (notificationMap.containsKey("push_from") && notificationMap["push_from"] == "moengage") {
          await initialise();
          moEngagePlugin?.passFCMPushPayload(json.decode(notificationJson) as Map<String, dynamic>);
          Log.i("Sharpsell - Showing MoEngage Notification and payload is- $notificationJson");
          return true;
        }
      }
    }
    return false;
  }

  void _onInAppClicked(ClickData data) {
    final action = data.action;
    if (action is! NavigationAction || action.navigationUrl.isEmpty) return;
    final context = globalNavigationKey.currentContext;
    if (context == null) {
      Log.e('Sharpsell - MoEngage in-app click: navigator not ready');
      return;
    }
    DeepLinking().deepLinkRedirection(action.navigationUrl, context);
  }

  Future<void> _moEngageCustomClickListener(PushCampaignData message) async {
    Log.d("Sharpsell MoEngage - Push click");
  }
}
