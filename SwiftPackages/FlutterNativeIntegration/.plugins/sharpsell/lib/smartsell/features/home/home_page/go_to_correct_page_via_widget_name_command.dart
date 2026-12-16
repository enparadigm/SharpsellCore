import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/timer_challenge_config.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/home_directory_content.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:universal_platform/universal_platform.dart';

class HomeScreenNavigationHelper {
  final SharpsellPreference pref = SharpsellPreference();

  /// Navigates to the marketing collateral directory using home directory
  /// content and sends the analytics event.
  Future<void> _openMarketingCollateral(BuildContext context) async {
    int directoryId = -1;
    final HomeDirectoryContent? homeDirectory =
        await context.db.directoryDao.getHomeDirectoryContent();
    if (homeDirectory != null) {
      directoryId = homeDirectory.contentId;
    }

    context.analytics.sendEvent(Analytics.eventMarketingCollateral, null);
    RouterCommands.pushMcDirectory(
        context: context, directoryId: directoryId, isTwoTier: true, isFirstPage: true);
  }

  void _deepLinkRedirection(BuildContext context, String url) {
    Log.d("Sharpsell Deeplink Redirection - $url");
    String? path;
    final List<String> pathList = url.split("app/#");
    if (pathList.isNotEmpty && pathList.length > 1) {
      path = pathList[1];
    }
    if (path != null && path.isNotEmpty) {
      Log.i("Sharpsell Deeplink Redirection path - $url");
      final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
      if (loginResponse != null) {
        RouterCommands.pushToLocation(context: context, location: path);
      }
    }
  }

  /// Whether an app link asks for the WebView dashboard, via `web=1`.
  ///
  /// Checks the fragment as well as the query string. App links are written as
  /// `https://host/app/#/route?web=1`, which puts the parameter *after* the
  /// `#` — so it lands in `Uri.fragment`, and a plain `queryParameters` lookup
  /// would silently never match.
  bool _wantsWebDashboard(String? url) {
    if (url == null || url.isEmpty) return false;
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    if (uri.queryParameters[AppRouter.argWebDashboard] == '1') return true;

    final fragment = uri.fragment;
    final mark = fragment.indexOf('?');
    if (mark < 0) return false;
    try {
      final params = Uri.splitQueryString(fragment.substring(mark + 1));
      return params[AppRouter.argWebDashboard] == '1';
    } on FormatException {
      return false;
    }
  }

  Future<void> openViaRouteLocation({
    required BuildContext context,
    required NewHomeScreenBody selectedWidgetDetails,
  }) async {
    String? url;
    if (selectedWidgetDetails.appLink != null) {
      if (UniversalPlatform.isWeb && (selectedWidgetDetails.appLink?.webUrl ?? "").isNotEmpty) {
        url = selectedWidgetDetails.appLink?.webUrl;
      } else if (!UniversalPlatform.isWeb &&
          (selectedWidgetDetails.appLink?.nativeUrl ?? "").isNotEmpty) {
        url = selectedWidgetDetails.appLink?.nativeUrl;
      }
    }
    // For marketing Collateral default route will be handled in older way
    if (selectedWidgetDetails.name == WidgetName.marketing_collateral.name) {
      await _openMarketingCollateral(context);
      return;
    } else if (selectedWidgetDetails.name == WidgetName.timer_challenge.name) {
      TimerChallengeConfigs.openTimerChallenge(context, pref);
      return;
    } else if (selectedWidgetDetails.name ==
        WidgetName.manager_dashboards.name) {
      // The app link decides which renderer: `web=1` on it opts back into the
      // WebView, anything else gets the native one. `url` is already the link
      // for this platform — web_url on web, native_url otherwise — so a company
      // can move one platform without touching the other.
      RouterCommands.goToManagerDashboards(
        context,
        forceWebView: _wantsWebDashboard(url),
      );
      return;
    } else if (selectedWidgetDetails.name == WidgetName.mf_sales_bundle.name) {
      RouterCommands.pushMfSalesBundle(context);
      return;
    }

    ///Navigate to widget location, if the location is not null and not empty
    ///else navigate to next screen for the internal widgets
    if (url != null) {
      final String widgetLocation = url;
      if (widgetLocation.isNotEmpty) {
        if (widgetLocation.contains("https")) {
          // Check for internal redirection before opening webview
          final Config? config = SharpsellPreference().getConfig();
          final signature =
              context.appModel.userSignature.value ?? SharpsellPreference().getSignature();
          String widgetAppUrl = signature.replaceSignaturePlaceHolders(widgetLocation);
          if (widgetLocation.contains("${config?.baseUrl}/app/")) {
            _deepLinkRedirection(context, widgetAppUrl);
            return;
          } else {
            if (selectedWidgetDetails.name != WidgetName.banners.name &&
                selectedWidgetDetails.name != WidgetName.highlights.name) {
              final HashMap<String, dynamic> eventProperty = HashMap();
              eventProperty[Analytics.propertyCustomPluginName] = selectedWidgetDetails.name;
              if (selectedWidgetDetails.appLink != null) {
                Map<String, dynamic> appLinkMap = selectedWidgetDetails.appLink!.toJson();
                appLinkMap[Analytics.propertyAppLinkName] = selectedWidgetDetails.appLink!.name;
                appLinkMap[Analytics.propertyAppLinkDisplayName] =
                    selectedWidgetDetails.appLink!.displayName;
                eventProperty.addAll(appLinkMap);
              }
              context.analytics.sendEvent(Analytics.eventExternalPluginClick, eventProperty);
            }
            final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
            if (selectedWidgetDetails.appLinkId == null && selectedWidgetDetails.appLink != null) {
              selectedWidgetDetails.appLinkId = selectedWidgetDetails.appLink?.appLinkId;
            }
            if (widgetAppUrl.contains("{user_id}") && loginResponse != null) {
              widgetAppUrl =
                  widgetAppUrl.replaceAll("{user_id}", "user_id=${loginResponse.user.id}");
            }
            if (selectedWidgetDetails.appLink != null && selectedWidgetDetails.appLinkId != null) {
              if ((UniversalPlatform.isWeb && selectedWidgetDetails.appLink!.isWebOpenInternal) ||
                  (!UniversalPlatform.isWeb &&
                      selectedWidgetDetails.appLink!.isNativeOpenInternal)) {
                final HashMap<String, dynamic> eventProperty = HashMap();
                eventProperty[Analytics.propertyCustomPluginName] = selectedWidgetDetails.name;
                eventProperty[Analytics.propertyCustomPluginUrl] = widgetAppUrl;
                context.analytics.sendEvent(Analytics.eventCustomPluginClick, eventProperty);

                RouterCommands.pushToURL(
                  context: context,
                  url: widgetAppUrl,
                  widgetName: selectedWidgetDetails.heading.isNotEmpty
                      ? selectedWidgetDetails.heading
                      : selectedWidgetDetails.appLink?.displayName ?? '',
                  id: selectedWidgetDetails.appLinkId.toString(),
                  appLinks: selectedWidgetDetails.appLink,
                );
              } else {
                ActionIntent.openUrl(context: context, url: widgetAppUrl);
              }
            }
          }
        } else {
          if (widgetLocation.contains("sdk/")) {
            if (Sharpsell.redirect != null) {
              Sharpsell.redirect!.call(widgetLocation);
            }
          } else {
            // Open with location
            RouterCommands.pushToLocation(context: context, location: widgetLocation);
          }
        }
      } else {
        Log.e("Sharpsell - App URL is empty for custom plugin");
        openViaRouteName(
          context: context,
          widgetName: selectedWidgetDetails.name,
        );
      }
    } else {
      Log.i(
          "Sharpsell - App URL is null for ${selectedWidgetDetails.name} plugin. So, navigating using route name");
      // todo: navigate to internal plugins if any is available
      openViaRouteName(
        context: context,
        widgetName: selectedWidgetDetails.name,
      );
    }
  }

  Future<void> openViaRouteName({
    required BuildContext context,
    required String widgetName,
  }) async {
    if (widgetName == WidgetName.roleplay.name) {
      ToastNew.show(
          context: context,
          title: "Deprecated Feature",
          message: "Contact admin for more info.",
          type: ToastType.error);
    } else if (widgetName == WidgetName.profile.name) {
      RouterCommands.pushProfile(context);
    } else if (widgetName == WidgetName.marketing_collateral.name) {
      await _openMarketingCollateral(context);
    } else if (widgetName == WidgetName.customer_presentation.name) {
      RouterCommands.pushProductPresentationInput(context: context);
    } else if (widgetName == WidgetName.poster_of_the_day.name) {
      RouterCommands.pushPotd(context);
    } else if (widgetName == WidgetName.digital_visiting_card.name) {
      RouterCommands.pushDvc(context);
    } else if (widgetName == WidgetName.quick_links.name) {
      RouterCommands.pushQuickLinks(context);
    } else if (widgetName == WidgetName.your_progress.name) {
      RouterCommands.goToYourProgress(context);
    } else if (widgetName == WidgetName.launchpad.name) {
      if (Config.isPluginEnabled(pluginName: WidgetName.launchpad.name)) {
        RouterCommands.pushToLaunchPadCourses(context);
      } else {
        Log.e("Sharpsell - Launchpad is not enabled or module not available");
      }
    } else if (widgetName == WidgetName.product_bundle.name) {
      RouterCommands.pushProductBundle(context);
    } else if (widgetName == WidgetName.home.name) {
      RouterCommands.goToHome(context);
    } else if (widgetName == WidgetName.timer_challenge.name) {
      TimerChallengeConfigs.openTimerChallenge(context, pref);
    } else if (widgetName == WidgetName.manager_dashboards.name) {
      RouterCommands.goToManagerDashboards(context);
    } else if (widgetName == WidgetName.pitchwiz.name) {
      Log.i('Sharpsell - Pushing to conv roleplay');
      RouterCommands.pushToConvRoleplay(context);
    } else if (widgetName == WidgetName.pitchwiz_reviewer_dashboard.name) {
      Log.i('Sharpsell - Pushing to conv roleplay');
      RouterCommands.pushToReviewerDashboardListScreen(context);
    } else if (widgetName == WidgetName.agenda.name) {
      Log.i('Sharpsell - Pushing to agenda');
      RouterCommands.pushAgenda(context);
    } else if (widgetName == WidgetName.commwiz.name) {
      RouterCommands.pushToCommwiz(context);
    } else {
      Toast.show(context: context, text: "Not a valid path. Try again later.");
      Log.e(
          "Sharpsell - $widgetName is not a internal widget. So, not able to navigate via route name");
    }
  }
}
