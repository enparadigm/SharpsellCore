import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';

class DraggableActionButtonAnalytics {
  static final _analytics = Analytics();

  /// Get current page URL from GoRouter
  /// Uses the same logic as sharpsell_web_view.dart to get accurate location
  static String getCurrentPageUrl(BuildContext context) {
    try {
      final GoRouter router = GoRouter.of(context);
      final RouteMatch lastMatch =
          router.routerDelegate.currentConfiguration.last;
      final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
          ? lastMatch.matches
          : router.routerDelegate.currentConfiguration;
      final String location = matchList.uri.toString();
      return location;
    } catch (e) {
      return '';
    }
  }

  /// Internal method for backward compatibility
  /// If storedPageUrl is provided, it MUST be used (never fall back to context)
  /// This ensures consistent analytics when overlay buttons are clicked
  static String _getCurrentPageUrl(BuildContext context,
      {String? storedPageUrl}) {
    // If stored page URL is provided (from FAB open), ALWAYS use it
    // This ensures all overlay button analytics use the same URL as FAB open
    if (storedPageUrl != null && storedPageUrl.isNotEmpty) {
      return storedPageUrl;
    }
    // Only use context-based calculation for FAB open/close events
    return getCurrentPageUrl(context);
  }

  /// Log event when FAB button opens
  /// Properties: on_page_url
  static void logFabOpen(BuildContext context) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] = _getCurrentPageUrl(context);
    _analytics.sendEvent(Analytics.eventNavFabOpen, props);
  }

  /// Log event when FAB button closes
  /// Properties: on_page_url
  static void logFabClose(BuildContext context) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] = _getCurrentPageUrl(context);
    _analytics.sendEvent(Analytics.eventNavFabClose, props);
  }

  /// Log event when back to parent button is clicked
  /// Properties: on_page_url, button_title, fwd_url
  static void logBackToParentClick({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    String? onPageUrl,
  }) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] =
        _getCurrentPageUrl(context, storedPageUrl: onPageUrl);
    props[Analytics.propertyButtonTitle] = buttonTitle;
    props[Analytics.propertyFwdUrl] = fwdUrl;
    _analytics.sendEvent(Analytics.eventNavBackToParent, props);
  }

  /// Log event when forward button 1 is clicked
  /// Properties: on_page_url, button_title, fwd_url
  static void logFwdButton1Click({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    String? onPageUrl,
  }) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] =
        _getCurrentPageUrl(context, storedPageUrl: onPageUrl);
    props[Analytics.propertyButtonTitle] = buttonTitle;
    props[Analytics.propertyFwdUrl] = fwdUrl;
    _analytics.sendEvent(Analytics.eventNavFwdButton1, props);
  }

  /// Log event when forward button 2 is clicked
  /// Properties: on_page_url, button_title, fwd_url
  static void logFwdButton2Click({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    String? onPageUrl,
  }) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] =
        _getCurrentPageUrl(context, storedPageUrl: onPageUrl);
    props[Analytics.propertyButtonTitle] = buttonTitle;
    props[Analytics.propertyFwdUrl] = fwdUrl;
    _analytics.sendEvent(Analytics.eventNavFwdButton2, props);
  }

  /// Log event when forward button 3 is clicked
  /// Properties: on_page_url, button_title, fwd_url
  static void logFwdButton3Click({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    String? onPageUrl,
  }) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] =
        _getCurrentPageUrl(context, storedPageUrl: onPageUrl);
    props[Analytics.propertyButtonTitle] = buttonTitle;
    props[Analytics.propertyFwdUrl] = fwdUrl;
    _analytics.sendEvent(Analytics.eventNavFwdButton3, props);
  }

  /// Log event when redirection fails
  /// Properties: on_page_url, button_title, fwd_url, failure_reason
  static void logFailedOrigin({
    required BuildContext context,
    required String buttonTitle,
    required String fwdUrl,
    required String failureReason,
    String? onPageUrl,
  }) {
    final HashMap<String, dynamic> props = HashMap();
    props[Analytics.propertyOnPageUrl] =
        _getCurrentPageUrl(context, storedPageUrl: onPageUrl);
    props[Analytics.propertyButtonTitle] = buttonTitle;
    props[Analytics.propertyFwdUrl] = fwdUrl;
    props[Analytics.propertyFailureReason] = failureReason;
    _analytics.sendEvent(Analytics.eventNavFailedOrigin, props);
  }
}
