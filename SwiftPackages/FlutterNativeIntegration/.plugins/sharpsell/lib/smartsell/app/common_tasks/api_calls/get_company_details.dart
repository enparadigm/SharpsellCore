import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart' as sharpsellConfig;
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/features/sync/widgets/info_widgets.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:sharpsell_fonts/sharpsell_fonts.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';

class GetCompanyDetails {
  static Future<void> run({
    required BuildContext? context,
    required void Function(CompanyResponse response) onSuccess,
    required Function(String error) onFailure,
    bool isFromSplash = false,
    bool checkAppUpdate = false,
  }) async {
    if (!UniversalPlatform.isWeb && context != null && isFromSplash) CircularLoader.show(context: context);
    SharpsellApiService().restClient.getCompany().then((CompanyResponse companyResponse) async {
      CircularLoader.hide();
      if (companyResponse.success) {
        // Setup Sentry Entry point
        final sentryKey = companyResponse.data.global.sentryKey;
        if (sentryKey != null && sentryKey.isNotEmpty) {
          try {
            Log.i("Sharpsell - Initializing sentry before SDK login");
            await SentryService().initialize(dsn: sentryKey);
          } catch (error) {
            Log.e(error);
          }
        }

        /// Check App Update And Force Logout flags
        if (checkAppUpdate && isFromSplash) {
          final result = await checkForcedLogoutAndAppUpdate(context, companyResponse.data);
          if (!result) {
            return;
          }
        }

        onSuccess(companyResponse);
      } else {
        Log.e("Sharpsell - Company API call NOT success - ${companyResponse.message}");
        onFailure(companyResponse.message);
      }
    }).catchError((onError, stackTrace) {
      onFailure(onError.toString());
      CircularLoader.hide();
      Log.e("Sharpsell - Error getting company info - $onError \n\n $stackTrace");
    });
  }

  static Future<bool> checkForcedLogoutAndAppUpdate(
      BuildContext? context, CompanyInfo response) async {
    if (context != null && context.mounted) {
      final SyncState? status = await checkAppUpdateStatus(response);
      if (status == SyncState.infoKill ||
          status == SyncState.infoKillForceLogout) {
        await showForceUpdateDialog(context, response,
            isForceLogout: status == SyncState.infoKillForceLogout);
        return false;
      } else if (status == SyncState.forceLogout) {
        if (response.forcedLogoutSettings?.forcedLogoutMessage != null &&
            response.forcedLogoutSettings!.forcedLogoutMessage!.isNotEmpty) {
          await showAppUpdateDialog(
            context,
            heading: 'You have been logged out!',
            message: response.forcedLogoutSettings!.forcedLogoutMessage!,
            dismissDialogOnBack: false,
            onButtonClick: () async {
              RouterCommands.pop(context);
              await Logout.logout(context, moveToSplash: false);
            },
          );
        } else {
          await Logout.logout(context, moveToSplash: false);
        }
      }
    }
    return true;
  }

  static Future<bool> checkForcedLogoutStatus(
      CompanyInfo companyResponse) async {
    final LoginResponseData? loginResponse =
        SharpsellPreference().getLoginNewData();
    final DateTime? forcedLogoutTimestamp =
        companyResponse.forcedLogoutSettings?.forcedLogoutTimestamp != null
            ? DateTime.parse(
                companyResponse.forcedLogoutSettings!.forcedLogoutTimestamp!)
            : null;
    if ((companyResponse.forcedLogoutSettings?.isEnable ?? false) &&
        loginResponse != null &&
        forcedLogoutTimestamp != null) {
      final DateTime? userLoginTime = SharpsellPreference().getUserLoginTime();
      return userLoginTime == null ||
          (forcedLogoutTimestamp!.isAfter(userLoginTime) &&
              forcedLogoutTimestamp.isBefore(DateTime.now()));
    }
    return false;
  }

  static Future<SyncState?> checkAppUpdateStatus(CompanyInfo response) async {
    bool isAppNeedsMandatoryUpdate = false;
    bool isAppNeedsSoftUpdate = false;
    bool isAppNeedsForceLogout = false;
    if (!sharpsellConfig.Config.isSdk) {
      Log.i("Sharpsell - Checking killable and warnable");
      // 1. Check Killable and warnable
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final int currentVersionNumber = getExtendedVersionNumber(packageInfo.version);
      final int latestVersionNumberAvailable = getVersionNumberForPlatform(
        response.versioning ??
            Versioning(
              web: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              android: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              ios: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
            ),
      );
      isAppNeedsMandatoryUpdate = getIsKillableForPlatform(
        response.versioning ??
            Versioning(
              web: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              android: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              ios: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
            ),
      );
      isAppNeedsSoftUpdate = getIsWarnableForPlatform(
        response.versioning ??
            Versioning(
              web: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              android: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
              ios: PlatformVersion(appVersion: '1.0.0', isWarnable: false, isKillable: false),
            ),
      );
      isAppNeedsForceLogout = await checkForcedLogoutStatus(response);

      if (currentVersionNumber < latestVersionNumberAvailable) {
        if (isAppNeedsMandatoryUpdate) {
          if (isAppNeedsForceLogout) {
            return SyncState
                .infoKillForceLogout; // App needs force logout and mandatory update
          } else {
            return SyncState
                .infoKill; // App needs mandatory update but not force logout
          }
        } else if (isAppNeedsForceLogout) {
          return SyncState
              .forceLogout; // App needs force logout but version is up to date
        } else if (isAppNeedsSoftUpdate) {
          return SyncState
              .infoWarn; // App needs soft update but not force logout
        }
      } else if (isAppNeedsForceLogout) {
        return SyncState
            .forceLogout; // App needs force logout but version is up to date
      }
    }
    return null;
  }

  static Future<void> showSoftUpdateDialog(BuildContext context, CompanyInfo response) async {
    await showAppUpdateDialog(
      context,
      heading: context.isBrowser ? "Outdated app version detected" : "New version available!",
      message: context.isBrowser
          ? "Update now for new enhancements. Clear cache and reload to update."
          : "Please update the app to access the latest enhancements, as you are currently using an older version.",
      buttonText: context.isBrowser ? 'Guide to clear cache' : 'Upgrade',
      linkButtonText: 'Later',
      onLinkButtonClick: () {
        final HashMap<String, dynamic> prop = HashMap();
        prop[Analytics.propertyPopupType] = "Warning Popup";
        context.analytics.sendEvent(Analytics.eventUpdateLater, prop);
        RouterCommands.pop(context);
      },
      onButtonClick: () async {
        final appDownloadUrl = UniversalPlatform.isAndroid ? response.versioning?.android.downloadUrl : response.versioning?.ios.downloadUrl;
        final HashMap<String, dynamic> prop = HashMap();
        prop[Analytics.propertyPopupType] = "Warning Popup";
        context.analytics.sendEvent(Analytics.eventUpdateNow, prop);
        if (context.isBrowser) {
          launchUrl(
            Uri.parse(
              "${context.preferences.getConfig()!.baseUrl}/user-guide/Clear-cache/instruction.html",
            ),
          );
        } else if (appDownloadUrl != null && appDownloadUrl!.isNotEmpty) {
          launchUrl(
            Uri.parse(
              appDownloadUrl!,
            ),
          );
        } else {
          String appStoreId = getAppStoreAppId();
          if (UniversalPlatform.isIOS && appStoreId.trim().isEmpty) {
            appStoreId = const String.fromEnvironment('appstoreAppId');
          }
          await _openStoreListing(appStoreId);
        }
      },
    );
  }

  static Future<void> showForceUpdateDialog(BuildContext context, CompanyInfo response, {
    bool isForceLogout = false,
    bool moveToSplash = false,
  }) async {

    await showAppUpdateDialog(
      context,
      dismissDialogOnBack: false,
      heading: context.isBrowser
          ? "Outdated app version detected"
          : "New version available!",
      message: context.isBrowser
          ? "Update now for new enhancements. Clear cache and reload to update."
          : isForceLogout
              ? 'Your current app version is no longer supported. Please update to the latest version and sign in to access the latest enhancements.'
              : "Your current app version is no longer supported. Please update the app to access the latest enhancements.",
      buttonText: context.isBrowser ? 'Guide to clear cache' : 'Upgrade',
      onButtonClick: () async {
        final appDownloadUrl = UniversalPlatform.isAndroid
            ? response.versioning?.android.downloadUrl
            : response.versioning?.ios.downloadUrl;
        final HashMap<String, dynamic> prop = HashMap();
        prop[Analytics.propertyPopupType] = "Killing Popup";
        context.analytics.sendEvent(Analytics.eventUpdateNow, prop);
        if (context.isBrowser) {
          launchUrl(
            Uri.parse(
              "${context.preferences.getConfig()!.baseUrl}/user-guide/Clear-cache/instruction.html",
            ),
          );
        } else if (appDownloadUrl != null && appDownloadUrl.isNotEmpty) {
          launchUrl(
            Uri.parse(
              appDownloadUrl,
            ),
          );
        } else {
          String appStoreId = getAppStoreAppId();
          if (UniversalPlatform.isIOS && appStoreId.trim().isEmpty) {
            appStoreId = const String.fromEnvironment('appstoreAppId');
          }
          await _openStoreListing(appStoreId);
        }
        if (isForceLogout) {
          await Logout.logout(context, moveToSplash: false);
        }
        if (moveToSplash) {
          context.theme.setDefaultValues();
          RouterCommands.pop(context);
          RouterCommands.goToSplash(context);
        }
      },
    );
  }

  /// Opens the current app's store listing. iOS uses the App Store id.
  /// Android uses this app's package name, which is what store_redirect did
  /// when no Android id was passed.
  static Future<void> _openStoreListing(String appStoreId) async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    final Uri uri = UniversalPlatform.isIOS
        ? Uri.parse('https://apps.apple.com/app/id$appStoreId')
        : Uri.parse('market://details?id=${info.packageName}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  /// This function will return app version number in integer
  static int getExtendedVersionNumber(String version) {
    Log.i("Sharpsell - Checking extendedVersionNumber - $version");
    List versionCells = version.split('.');
    versionCells = versionCells.map((i) => int.parse(i as String)).toList();
    return (versionCells[0] as int) * 1000000 + (versionCells[1] as int) * 1000 + (versionCells[2] as int);
  }

  /// This function will return app version number according to the platform
  static int getVersionNumberForPlatform(Versioning versioning) {
    if (UniversalPlatform.isWeb) {
      return getExtendedVersionNumber(versioning.web.appVersion ?? "0.0.0");
    } else if (UniversalPlatform.isAndroid) {
      return getExtendedVersionNumber(versioning.android.appVersion ?? "0.0.0");
    } else if (UniversalPlatform.isIOS) {
      return getExtendedVersionNumber(versioning.ios.appVersion ?? "0.0.0");
    } else {
      return getExtendedVersionNumber("0.0.0");
    }
  }

  /// This function will return if the version is killable according to the platform
  static bool getIsKillableForPlatform(Versioning versioning) {
    if (UniversalPlatform.isWeb) {
      return versioning.web.isKillable;
    } else if (UniversalPlatform.isAndroid) {
      return versioning.android.isKillable;
    } else if (UniversalPlatform.isIOS) {
      return versioning.ios.isKillable;
    } else {
      return false;
    }
  }

  /// This function will return if the version is warnable according to the platform
  static bool getIsWarnableForPlatform(Versioning versioning) {
    if (UniversalPlatform.isWeb) {
      return versioning.web.isWarnable;
    } else if (UniversalPlatform.isAndroid) {
      return versioning.android.isWarnable;
    } else if (UniversalPlatform.isIOS) {
      return versioning.ios.isWarnable;
    } else {
      return false;
    }
  }

  static Future<void> verifyAndDownloadFonts(Branding companyBranding) async {
    Log.i("Sharpsell - Loading sharpsell fonts...");
    final Map<String, String> fontFamilies = {
      companyBranding.companyColorsV2.primaryFontFamily: companyBranding.companyColorsV2.primaryFontFamilyUrl,
      companyBranding.companyColorsV2.secondaryFontFamily: companyBranding.companyColorsV2.secondaryFontFamilyUrl,
    };

    fontFamilies.forEach((fontFamily, fontFamilyURL) async {
      try {
        GoogleFonts.getFont(fontFamily);
      } on Exception catch (_) {
        Log.i("Sharpsell - Downloading non - google, $fontFamily font from custom font URL");
        if (fontFamilyURL.isNotEmpty) {
          try {
            SharpsellFonts.downloadFont(fontDetails: {fontFamily: fontFamilyURL});
          } on Exception catch (error, stackTrace) {
            await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.sync);
            Log.i("Sharpsell - Error in downloading font - $fontFamilyURL");
            Log.e("Sharpsell - $error");
          }
        } else {
          Log.e("Sharpsell - Trying to download non-google font but font URL is empty");
        }
      }
    });
  }

  static Future<void> showAppUpdateDialog(
    BuildContext context, {
    required String heading,
    required String message,
    required VoidCallback onButtonClick,
    VoidCallback? onLinkButtonClick,
    String buttonText = 'Okay',
    String? linkButtonText,
    bool dismissDialogOnBack = true,
  }) async {
    await showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      barrierColor: context.theme.transparent,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => dismissDialogOnBack,
          child: PrimaryPopup(
            child: Dialog(
              backgroundColor: context.theme.transparent,
              insetPadding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: SharpsellDynamicSheet(
                shouldPopOnAction: dismissDialogOnBack,
                headerSettings: ModalHeaderSettings(
                  heading: heading,
                ),
                footerSettings: ModalFooterSettings(
                  linkButton: linkButtonText != null
                      ? SharpsellButtonSettings(
                          text: linkButtonText,
                          onTap: onLinkButtonClick,
                        )
                      : null,
                  accentButton: SharpsellButtonSettings(
                    text: buttonText,
                    onTap: onButtonClick,
                  ),
                ),
                isForDialog: true,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      message,
                      textAlign: TextAlign.left,
                      style: context.theme.textTheme.paragraph1Dark,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
