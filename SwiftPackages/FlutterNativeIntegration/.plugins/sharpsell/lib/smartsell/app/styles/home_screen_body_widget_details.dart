import 'dart:collection';

import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class HomeScreenBodyWidgetDetails extends ChangeNotifier {
  late HashMap<String, NewHomeScreenBody> _widgetInfoMap;


  List<AppLinkResponse> get allAppLinks {
    final List<AppLinkResponse> appLinks = <AppLinkResponse>[];
    final Set<int> seenIds = <int>{};
    if (loginResponseData != null) {
      for (final plugin in loginResponseData!.activePlugins) {
        final AppLinkResponse? appLink = plugin?.appLink;
        if (appLink != null) {
          appLinks.add(appLink);
          seenIds.add(appLink.appLinkId);
        }
      }
    }
    for (final AppLinkResponse appLink
        in SharpsellPreference().getCachedBannerHighlightAppLinks()) {
          // checking for duplicate app links by appLinkId
      if (!seenIds.contains(appLink.appLinkId)) {
        appLinks.add(appLink);
        seenIds.add(appLink.appLinkId);
      }
    }
    appLinks.sort((a, b) => (b.updatedAt ?? DateTime.now())
        .compareTo(a.updatedAt ?? DateTime.now()));
    return appLinks;
  }

  NewHomeScreenLayout? get homeLayout => SharpsellPreference().getLoginNewData()?.homeScreenLayout;

  LoginResponseData? get loginResponseData => SharpsellPreference().getLoginNewData();

  HomeScreenBodyWidgetDetails(NewHomeScreenLayout? homeScreenLayoutBody) {
    init(homeScreenLayoutBody);
  }

  void updateHomeScreenBody() {
    init(homeLayout);
  }

  void init(NewHomeScreenLayout? homeScreenLayoutBody) {
    _widgetInfoMap = HashMap();
    if (homeScreenLayoutBody != null) {
      for (final tab in homeScreenLayoutBody.tabs) {
        for (final grid in tab.grids) {
          // if (widget.name == WidgetName.unknown) continue;
          if (grid.gridType == GridType.mfSalesBundle) {
            _widgetInfoMap[WidgetName.mf_sales_bundle.name] = NewHomeScreenBody(
              background: grid.background,
              description: grid.description ?? '',
              fontColor: grid.fontColor ?? 'dark',
              heading: grid.heading ?? '',
              hint: grid.hint ?? '',
              iconUrl: grid.iconUrl ?? '',
              name: grid.name ?? '',
            );
          } else if (grid.gridType == GridType.productBundle) {
            _widgetInfoMap[WidgetName.product_bundle.name] = NewHomeScreenBody(
              background: grid.background,
              description: grid.description ?? '',
              fontColor: grid.fontColor ?? 'dark',
              heading: grid.heading ?? '',
              hint: grid.hint ?? '',
              iconUrl: grid.iconUrl ?? '',
              name: grid.name ?? '',
            );
          } else if (grid.gridType == GridType.launchpad) {
            _widgetInfoMap[WidgetName.launchpad.name] = NewHomeScreenBody(
              background: grid.background,
              description: grid.description ?? '',
              fontColor: grid.fontColor ?? 'dark',
              heading: grid.heading ?? '',
              hint: grid.hint ?? '',
              iconUrl: grid.iconUrl ?? '',
              name: grid.name ?? '',
            );
          } else if (grid.gridType == GridType.highlights) {
            _widgetInfoMap[WidgetName.highlights.name] = NewHomeScreenBody(
              background: grid.background,
              description: grid.description ?? '',
              fontColor: grid.fontColor ?? 'dark',
              heading: grid.heading ?? '',
              hint: grid.hint ?? '',
              iconUrl: grid.iconUrl ?? '',
              name: grid.name ?? '',
            );
          } else if (grid.gridType == GridType.banners) {
            _widgetInfoMap[WidgetName.banners.name] = NewHomeScreenBody(
              background: grid.background,
              description: grid.description ?? '',
              fontColor: grid.fontColor ?? 'dark',
              heading: grid.heading ?? '',
              hint: grid.hint ?? '',
              iconUrl: grid.iconUrl ?? '',
              name: grid.name ?? '',
            );
          } else {
            for (final widget in grid.widgets) {
              _widgetInfoMap[widget.name] = widget;
            }
          }
        }
      }
    }
  }

  String resolveHeader(WidgetName feature) {
    String heading= resolveHeaderFromRoute(feature);
    if (heading.isNotEmpty) {
      return heading;
    }
    heading= resolveHeaderFromActivePlugins(feature);
if (heading.isNotEmpty) {
      return heading;
    }
    return '';
  }


  String resolveHeaderFromActivePlugins(WidgetName feature) {
    if (loginResponseData != null) {
      final ActivePlugin? plugin = loginResponseData!.activePlugins.firstWhereOrNull((plugin) => plugin?.name == feature.name && (plugin?.isEnabled??false));
      if (plugin != null) {
        return plugin.heading.trim();
      }
      }
    return '';
  }
  String normalizeRouteForComparison(String routeOrUrl) {
    if (routeOrUrl.isEmpty) return '';
    final Uri parsed = Uri.parse(routeOrUrl);

    // sort all the query parameters by key for easier comparison
    // SplayTreeMap is a sorted map based on the key
    final SplayTreeMap<String, String> sortedQuery = SplayTreeMap();
    for (final entry in parsed.queryParameters.entries) {
      sortedQuery[entry.key] = entry.value;
    }

    final String normalizedQuery = sortedQuery.entries
        .map(
          (entry) =>
              '${Uri.encodeQueryComponent(entry.key)}=${Uri.encodeQueryComponent(entry.value)}',
        )
        .join('&');

    return normalizedQuery.isEmpty ? parsed.path : '${parsed.path}?$normalizedQuery';
  }

  String resolveHeaderFromRoute(WidgetName feature) {
    try {
      final config = AppRouter().router.routerDelegate.state;

      String matchedLocation = config.matchedLocation;
      final Uri uri = config.uri;



      String routeOrUrlToMatch = matchedLocation;
      // Rebuild full path with dynamic query parameters for matching.
      String fullPathWithParams = matchedLocation;
      if (uri.queryParameters.isNotEmpty) {
        final paramString = uri.queryParameters.entries
            .map((e) => '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}')
            .join('&');
        fullPathWithParams = '$matchedLocation?$paramString';
      }
      routeOrUrlToMatch = fullPathWithParams;
      final String normalizedRouteOrUrlToMatch =
          normalizeRouteForComparison(routeOrUrlToMatch);

      for (final appLink in allAppLinks) {
        // try to split the url with # and compare the last segment with the matchedLocation along with the full url check as well
        final List<String> nativeUrlSegments = appLink.nativeUrl.split('#');
        final List<String> webUrlSegments = appLink.webUrl.split('#');
        if(nativeUrlSegments.isNotEmpty || webUrlSegments.isNotEmpty) {
          final String normalizedNativeRoute = nativeUrlSegments.isNotEmpty
              ? normalizeRouteForComparison(nativeUrlSegments.last)
              : '';
          final String normalizedWebRoute = webUrlSegments.isNotEmpty
              ? normalizeRouteForComparison(webUrlSegments.last)
              : '';
          if ((normalizedNativeRoute.isNotEmpty &&
                  normalizedNativeRoute == normalizedRouteOrUrlToMatch) ||
              (normalizedWebRoute.isNotEmpty &&
                  normalizedWebRoute == normalizedRouteOrUrlToMatch)) {
            return appLink.displayName ?? '';
          }
        }
      }
    } catch (_) {}
    return '';
  }

  NewHomeScreenBody getWidgetInfo(WidgetName feature) {
    updateHomeScreenBody();
    final NewHomeScreenBody? widgetTile = _widgetInfoMap[feature.name];
    // if the widget tile is not null but the heading is empty then resolve the heading from the active plugins or the route
    if (widgetTile == null || ((widgetTile.heading).trim().isEmpty)) {
      final heading = resolveHeader(feature);
      Log.e(
          "Sharpsell - Trying to get details of $feature but $feature widget is not available in home screen layout body.");
      return NewHomeScreenBody(
          background: BackgroundColor.primaryLight.name,
          description: '',
          fontColor: 'light',
          heading: heading,
          hint: '',
          iconUrl: '',
          name: "");
    } else {
      // This is a hotfix done for ABSSL
      // If there is no heading configured for these widgets then it will show the following default heading
      if (feature == WidgetName.insight_creator &&
          widgetTile.heading.trim().isEmpty) {
        widgetTile.heading = "Reels Studio";
      } else if (feature == WidgetName.insight_approver &&
          widgetTile.heading.trim().isEmpty) {
        widgetTile.heading = "Sales Reels Approval";
      }
      return widgetTile;
    }
  }
}
