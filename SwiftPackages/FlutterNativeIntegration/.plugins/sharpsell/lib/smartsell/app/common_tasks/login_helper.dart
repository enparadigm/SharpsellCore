import 'dart:collection';
import 'dart:convert';
import 'dart:io' as io;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:sharpsell/module/app_gate.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/timer_challenge_config.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/profile/commands/set_user_signature_command.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

class LoginHelper {
  /// ~ This functions helps to update the signature data with user data from meta rules
  /// ~ Download icons from config api and home screen layout
  /// ~ Return the modified response
  static Future<LoginResponseData?> modifyLoginResponseAndDownloadIcons({
    required LoginResponseData loginResponse,
    bool isDownloadIcon = false,
  }) async {
    loginResponse.metaRules.sort((a, b) => a.order - b.order);

    ///Signature Setup
    // fetching old signature
    // because we are not deleting it during logout
    final LinkedHashMap<String, MetaRule> map = LinkedHashMap();
    final User userData = loginResponse.user;

    for (final metaRule in loginResponse.metaRules) {
      // Add only the app-user meta from the list of meta rules
      if (metaRule.roleCode == "app-user" && metaRule.isActive) {
        final MetaRule metaValueEdited = MetaRule(
          id: metaRule.id,
          metaName: "#${metaRule.metaName}#",
          roleCode: metaRule.roleCode,
          displayName: metaRule.displayName,
          metaType: metaRule.metaType,
          isMandatory: metaRule.isMandatory,
          isVisible: metaRule.isVisible,
          isActive: metaRule.isActive,
          isEditable: metaRule.isEditable,
          defaultValue: _getSignatureValues(
              metaRule: metaRule, userDetails: loginResponse.user),
          order: metaRule.order,
        );
        map["#${metaRule.metaName}#"] = metaValueEdited;
      }
    }

    final UserSignature signature = UserSignature(
      userId: userData.id,
      profilePicFileName: userData.profileImageUrl,
      signatureFieldMap: map,
    );
    // Keep preferences and in-memory app model in sync (when available).
    SetUserSignatureCommand().run(signature);

    /*Manually creating SmartsellPref instead of getting it from context providers
    * because this method can be called before the providers are setup
    * */
    LoginResponseData? modifiedRes;
    if (!UniversalPlatform.isWeb && isDownloadIcon) {
      /// Download icons and replace the company api icon data and home screen icon values to file name
      modifiedRes = await _downloadAppIcons(loginResponse);
      modifiedRes ??= loginResponse;
    } else {
      modifiedRes = loginResponse;
    }
    SharpsellPreference().setLoginNewResponse(modifiedRes);
    // In future, if client wants to send analytics data to their portal then pass their api url in the array
    SharpsellPreference().setSharpsellAnalyticsDestinations([]);

    return modifiedRes;
  }

  static Future<LoginResponseData?> _downloadAppIcons(
      LoginResponseData response) async {
    if (UniversalPlatform.isWeb) {
      // no need to download icons if platform is web
      return response;
    }

    final downloadFolder = await FileStore.getConfigurableIconsFolderPath();

    final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
    if (companyInfo != null &&
        companyInfo.branding != null &&
        companyInfo.branding!.iconConfig != null) {
      final IconConfig iconConfig = companyInfo.branding!.iconConfig!;
      final Map<String, String> iconsToDownload = {
        "back_icon_url": iconConfig.backIconUrl ?? "",
        "download_icon_url": iconConfig.downloadIconUrl ?? "",
        "duration_icon_url": iconConfig.durationIconUrl ?? "",
        "end_time_icon_url": iconConfig.endTimeIconUrl ?? "",
        "profile_icon_url": iconConfig.profileIconUrl ?? "",
        "sync_icon_url": iconConfig.syncIconUrl ?? "",
        "search_icon_url": iconConfig.searchIconUrl ?? "",
        "share_icon_text": iconConfig.shareIconUrl ?? "",
        "filter_icon_url": iconConfig.filterIconUrl ?? "",
        "score_icon_url": iconConfig.scoreIconUrl ?? "",
      };

      bool isSuccess = true;

      for (final entry in iconsToDownload.entries) {
        final file = await _downloadSingleIcon(
          name: entry.key,
          url: entry.value,
          downloadFolder: downloadFolder,
        );
        if (file != null) {
          // storing only file name in shared pref
          // not storing file path because the root path changes in iOS
          // every time the APP / OS is updated
          iconsToDownload[entry.key] = p.basename(file.path);
        } else {
          isSuccess = false;
          break;
        }
      }

      if (!isSuccess) {
        Log.e("Sharpsell - Failed to download company API icon config icons");
      } else {
        // Updated downloaded company icon to the company data
        SharpsellPreference().setCompanyInfo(
          companyInfo.copyWith(
            branding: companyInfo.branding?.copyWith(
              iconConfig: iconConfig.copyWith(
                backIconUrl: iconsToDownload["back_icon_url"],
                downloadIconUrl: iconsToDownload["download_icon_url"],
                durationIconUrl: iconsToDownload["duration_icon_url"],
                endTimeIconUrl: iconsToDownload["end_time_icon_url"],
                profileIconUrl: iconsToDownload["profile_icon_url"],
                syncIconUrl: iconsToDownload["sync_icon_url"],
                searchIconUrl: iconsToDownload["search_icon_url"],
                shareIconUrl: iconsToDownload["share_icon_text"],
                filterIconUrl: iconsToDownload["filter_icon_url"],
                scoreIconUrl: iconsToDownload["score_icon_url"],
              ),
            ),
          ),
        );
      }
    }
    return null;
  }

  static Future<io.File?> _downloadSingleIcon({
    required String name,
    required String url,
    required String downloadFolder,
  }) async {
    /*Manually creating ApiService insted of getting it from context providers
    * because this method can be called before the providers are setup
    * */
    return SharpsellApiService().restClient.downloadFile(url).then((res) async {
      const String contentTypeKey = io.HttpHeaders.contentTypeHeader;
      final String? contentTypeVal = res.response.headers[contentTypeKey]?[0];
      if (contentTypeVal != null) {
        final contentType = io.ContentType.parse(contentTypeVal);
        final fileName = "${name}_${DateTime.now().millisecondsSinceEpoch}";
        final ext = contentType.fileExtension;
        final io.File file = io.File('$downloadFolder/$fileName$ext');
        await file.writeAsBytes(res.data);
        return file;
      }
      Log.e("Couldn't download icon\nname : $name\nurl : $url");
      return null;
    }).catchError((error, stackTrace) async {
      await SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.login,
        extra: {"url": url},
      );
      Log.e("Couldn't download icon\nname : $name\nurl : $url");
      return null;
    });
  }

  static Future<void> updateThemeAndStartSdk({
    required BuildContext context,
    String? route,
    String? arg,
  }) async {
    Log.i(
        "Sharpsell - Updating theme and navigating to route $route with args - $arg");
    if (route == AppRouter.productPresentationInput) {
      RouterCommands.goToProductPresentationInput(
        context: context,
        presentationInput: arg,
      );
    } else if (route == "launchpad") {
      if (ModuleRegistry.isAvailable(SharpsellModuleName.launchpad)) {
        Analytics().sendEvent(Analytics.eventLpLaunchedHomeScreen, null);
        AppRouter().router.goNamed(AppRouter.courses);
      }
    } else if (route == AppRouter.mcDirectory) {
      int directoryId = -1;
      bool isCustomDirectory;
      final Map? jsonArgs = jsonDecode(arg!) as Map?;
      if ((jsonArgs?.containsKey(AppRouter.argSdkMcEntryPoint) ?? false) &&
          jsonArgs![AppRouter.argSdkMcEntryPoint] != null) {
        directoryId = int.parse(
            (jsonArgs[AppRouter.argSdkMcEntryPoint].toString()) ?? '-1');
        isCustomDirectory = true;
      } else {
        final HomeDirectoryContent? homeDirectory =
            await context.db.directoryDao.getHomeDirectoryContent();
        if (homeDirectory != null) {
          directoryId = homeDirectory.contentId;
        }
        isCustomDirectory = false;
      }

      RouterCommands.goToMcDirectory(
        context: context,
        directoryId: directoryId,
        isTwoTier: !isCustomDirectory,
        isFirstPage: !isCustomDirectory,
        isCustomEntryPoint: isCustomDirectory,
      );
    } else if (route == AppRouter.potd) {
      RouterCommands.goToPotd(context);
    } else if (route == AppRouter.dvc) {
      RouterCommands.goToDvc(context);
    } else if (route == AppRouter.tcHome) {
      TimerChallengeConfigs.openTimerChallenge(context, context.preferences,
          isFirstPage: true);
    } else if (route == AppRouter.pitchwizList) {
      RouterCommands.pushToConvRoleplay(context);
    } else if (route == AppRouter.productBundle) {
      RouterCommands.goToProductBundle(context);
    } else if (route == AppRouter.quickLinks) {
      RouterCommands.goToQuickLinks(context);
    } else if (route == AppRouter.yourProgress) {
      RouterCommands.goToYourProgress(context);
    } else if (route == AppRouter.profile) {
      RouterCommands.goToProfile(context);
    } else if (route == AppRouter.customAppURL) {
      Map argumentAsJson = {};
      if (arg != null) {
        argumentAsJson = jsonDecode(arg) as Map;
      }
      Log.i("Sharpsell - Argument from SDK from custom URL - $argumentAsJson");
      Log.i("Sharpsell - AppUrl from custom URL - $argumentAsJson");
      if (argumentAsJson.containsKey(AppRouter.argAppUrl)) {
        final String customAppLocation =
            argumentAsJson[AppRouter.argAppUrl] as String;
        Log.i("Sharpsell - Pushing to location - $customAppLocation");
        context.go(customAppLocation);
        // if (customAppLocation.contains("https")) {
        //   Log.i("Sharpsell - Opening Web view from custom URl - $customAppLocation");
        //   final String widgetAppUrl = context.appModel.userSignature.value!.replaceSignaturePlaceHolders(customAppLocation);
        //   final Map<String, String> params = {AppRouter.argAppUrl: widgetAppUrl};
        //   context.goNamed(AppRouter.customAppURL, params: params);
        // } else {
        //   context.go(customAppLocation);
        // }
      }
    } else if (await DeepLinking().checkForRedirectionWithoutSync(context)) {
      DeepLinking().checkDeepLinkAndRedirect(context, isInitialRedirection: true);
    } else {
      await AppGate.goToHomeIfAllowed(context, notificationJson: arg);
    }
  }

  static String _getSignatureValues(
      {required MetaRule metaRule, required User? userDetails}) {
    final String metaName = metaRule.metaName;
    if (userDetails != null) {
      switch (metaName) {
        case "first_name":
          return userDetails.firstName;
        case "last_name":
          return userDetails.lastName ?? "";
        case "profile_image_url":
          return userDetails.profileImageUrl ?? "";
        case "reporting_to":
          return userDetails.reportingTo ?? "";
        case "external_unique_id":
          return "";
        // return userDetails.externalUniqueId;
        case "email":
          return userDetails.email ?? "";
        case "phone":
          return userDetails.phone ?? "";
        case "id":
          return userDetails.id;
        case "admin_previous_login_at":
          return userDetails.adminPreviousLoginAt?.join(", ") ?? "";
        case "created_via_signup":
          return "${userDetails.createdViaSignup ?? false}";
        case "is_signup_required":
          return "${userDetails.isSignupRequired ?? false}";
        case "is_registered":
          return "${userDetails.isRegistered ?? false}";
        default:
          if (userDetails.userMetaData != null &&
              userDetails.userMetaData!.containsKey(metaName)) {
            return "${userDetails.userMetaData![metaName] ?? ""}" ?? "";
          }
          return metaRule.defaultValue ?? "";
      }
    } else {
      return metaRule.defaultValue ?? "";
    }
  }

  static void updatePosterURLOnAppConfig({required String posterUrl}) {
    ///Update Post URL on the config which is available in preference
    final preference = SharpsellPreference();
    final Config? config = preference.getConfig();
    if (config != null) {
      final Config updatedConfig = Config(
        baseUrl: config.baseUrl,
        sharpsellAPIKey: config.sharpsellAPIKey,
        posterUrl: posterUrl,
        userUniqueId: config.userUniqueId,
        countryCode: config.countryCode,
        fcmToken: config.fcmToken,
      );
      preference.setConfig(updatedConfig);
      Log.i(
          "Sharpsell - Updated poster url on config as ${preference.getConfig()?.posterUrl}");
    }
  }
}
