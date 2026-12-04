import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/extensions/js_mobile.dart' if (dart.library.js) 'dart:js'
    as js;
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart' as sharpsellApi;
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

class Logout {
  static Future<void> clearData() async {
    //Call logout API
    final String? accessToken = SharpsellPreference().getAccessToken();

    if (accessToken != null) {
      try {
        sharpsellApi.SharpsellApiService().restClient.doLogout({
          sharpsellApi.RestClient.propClientData: SharpsellPreference().getClientDataJson(),
        });
      } catch (e) {
        print(e);
      }
      await _clearPreference();
    } else {
      await _clearPreference();
    }
  }

  static Future<void> _clearPreference() async {
    /*Manually creating SmartsellPref instead of getting it from context providers
    * because this method can be called before the providers are setup
    * */

    /*clear everything except user signature and config
    * - not removing config because config is initialized at main()
    * - not removing prominent disclosure because config is initialized at main()
    * and main() is not executed again when logout is called*/

    final SharpsellPreference pref = SharpsellPreference();
    // final UserSignature userSignature = pref.getSignature();
    final Config? config = pref.getConfig();
    // final LoginType loginType = pref.getLoginType();
    final bool cameraDisclosureStatus = pref.isCameraDisclosureShown;
    final bool isScreenshotEnabled = pref.getIsScreenshotEnabled;
    final bool galleryDisclosureStatus = pref.isGalleryDisclosureShown;
    final bool microPhoneDisclosureStatus = pref.isMicrophoneDisclosureShown;
    final bool contactDisclosureStatus = pref.isContactDisclosureShown;
    final bool locationDisclosureStatus = pref.isLocationDisclosureShown;
    final String companyCode = pref.getCompanyCode();
    final bool isSDK = pref.getIsSdkLogin;
    final bool isFirstWrapperInstall = pref.getFirstWrapperInstall();
    final bool potdFlag = pref.getPotdFlag();
    final int potdSelectedLanguageId = pref.getPotdLanguageId();
    final Map<String, int> showcaseCompleted = pref.copyIntsWithPrefix(
      SharpsellPreference.showcaseLmsCompletedPrefix,
    );
    // final String? companyData = pref.getCompanyData();

    if (UniversalPlatform.isWeb) {
      js.context.callMethod('clearCookies');
    }
    await pref.clear();
    await SentryService().clearUser();

    await ModuleRegistry.onLogoutAll();
    await OpenSmartSellDb.db.syncDao.deleteAllTableData();
    // pref.setLoginType(loginType);
    pref.setCameraDisclosureShown(cameraDisclosureStatus);
    pref.setIsScreenshotEnabled(isScreenshotEnabled);
    pref.setGalleryDisclosureShown(galleryDisclosureStatus);
    pref.setMicrophoneDisclosureShown(microPhoneDisclosureStatus);
    pref.setContactDisclosureShown(contactDisclosureStatus);
    pref.setLocationDisclosureShown(locationDisclosureStatus);
    pref.setCompanyCode(companyCode);
    pref.setIsSdkLogin(isSdk: isSDK);
    pref.setPotdFlag(value: potdFlag);
    pref.setPotdLanguageId(value: potdSelectedLanguageId);
    pref.setFirstWrapperInstall(value: isFirstWrapperInstall);
    // pref.setSignature(userSignature);
    if (config != null) {
      pref.setConfig(config);
    }
    await pref.restoreInts(showcaseCompleted);
  }

  static void _moveToSplash(BuildContext context) {
    RouterCommands.goToSplash(context);
  }

  static Future<void> logout(
    BuildContext context, {
    bool moveToSplash = true,
    bool shouldClearData = true,
  }) async {
    if (!UniversalPlatform.isWeb &&
        (SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageEnabled ?? false)) {
      SharpsellMoEngageNotification().moEngagePlugin?.logout();
    }
    sharpSellEventBus.fire(OnLogout());
    DeepLinking.clearAuthDeepLinkPathIfNeeded();
    DeepLinking.cancelLoggedInUriListener();
    DeepLinking.cancelLoginAuthUriListener();
    if (shouldClearData) {
      Log.i('Sharpsell - Clearing user data in logout');
      await clearData();
      try {
        final LeadContextNotifier leadContext = context.read<LeadContextNotifier>();
        leadContext.clearContext(reason: 'logout');
      } catch (_) {
        Log.e("Sharpsell - Error in LMS Context Logout");
      }
    }
    if (Config.isSdk) {
      if (context.isPWA) {
        Log.i('Sharpsell - Navigation to pwa');
        ActionIntent.pwaPopSDK();
      } else {
        Log.i('Sharpsell - Navigation to parent login');
        NativeChannel.logoutSdk();
      }
      return;
    }
    if (moveToSplash) {
      context.theme.setDefaultValues();
      _moveToSplash(context);
    }
  }
}
