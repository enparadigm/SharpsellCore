import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/dashboard_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class ManagerDashboardViewModel extends ChangeNotifier {
  DashboardResponse? response;

  final RestClient api;
  final SharpsellPreference pref;
  bool isApiCalling = false;
  bool isApiError = false;
  String? selectedId;
  String? selectedCategory;
  String embedId = "";

  /// Renders the dashboard inside the WebView instead of the native Flutter
  /// one. Opt-in through the `web=1` query parameter on the route.
  final bool forceWebView;
  AppDashboards? selectedDashboard;
  int? selectedSubID;
  String reactUrl = "/analytics-react-app/app?embed_id=";

  InAppWebViewController? inAppWebViewController;
  WebViewXController? webViewXController;

  void setSelectedId([String? id]) {
    if (id != null) {
      selectedId = id;
      selectedSubID = null;
      selectedDashboard = response!.data!.appDashboards!
          .where((element) => element.id == selectedId)
          .first;
      selectedSubID =
          selectedSubID ?? selectedDashboard!.subDashboards!.first.id;
    } else {
      selectedId = selectedId ?? response!.data!.appDashboards![0].id;
      selectedDashboard = response!.data!.appDashboards!
          .where((element) => element.id == selectedId)
          .first;
      selectedSubID =
          selectedSubID ?? selectedDashboard!.subDashboards!.first.id;
      selectedCategory =
          selectedCategory ?? selectedDashboard!.subDashboards!.first.title;
    }
    notifyListeners();
    if (UniversalPlatform.isWeb) {
      webViewXController?.loadContent(
          "${selectedDashboard!.subDashboards!.where((element) => element.id == selectedSubID).first.embedUrl}&platform=web" ??
              "");
    } else {
      inAppWebViewController?.loadUrl(
        urlRequest: URLRequest(
          url: WebUri.uri(
            Uri.parse(
              "${selectedDashboard!.subDashboards!.where((element) => element.id == selectedSubID).first.embedUrl}&platform=mobile" ??
                  "",
            ),
          ),
        ),
      );
    }
  }

  void setSubID(int id) {
    selectedSubID = id;
    notifyListeners();
    if (UniversalPlatform.isWeb) {
      webViewXController?.loadContent(
        "${selectedDashboard!.subDashboards!.where((element) => element.id == selectedSubID).first.embedUrl}&platform=web" ??
            "",
      );
    } else {
      inAppWebViewController?.loadUrl(
        urlRequest: URLRequest(
          url: WebUri.uri(
            Uri.parse(
              "${selectedDashboard!.subDashboards!.where((element) => element.id == selectedSubID).first.embedUrl}&platform=mobile" ??
                  "",
            ),
          ),
        ),
      );
    }
  }

  ManagerDashboardViewModel({
    required this.api,
    required this.pref,
    required this.embedId,
    this.forceWebView = false,
  });

  Future<void> getDashboardResponse() async {
    isApiCalling = true;
    isApiError = false;
    notifyListeners();
     await api.getAnalyticsDashboard().then((value) {
       response = value;
       isApiCalling = false;
       setSelectedId();
       notifyListeners();
    },).catchError((error){
      if(error is DioException)
        {
          if(error.response?.statusCode == 403)
            {
              isApiCalling = false;
              isApiError = true;
              notifyListeners();
            }
        }
    });

  }

  void sendAnalyticsEvent(Analytics analytics, String eventName,
          HashMap<String, dynamic>? eventProperty) =>
      analytics.sendEvent(eventName, eventProperty);
}
