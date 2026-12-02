import 'package:flutter/material.dart';

/// Shared route observer for feature route-lifecycle callbacks.
///
/// Implemented as singleton so callers subscribe/unsubscribe using the same
/// observer instance across router registration and RouteAware screens.
class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  static AppRouteObserver? _instance;

  factory AppRouteObserver() {
    _instance ??= AppRouteObserver._internal();
    return _instance!;
  }

  AppRouteObserver._internal();
}
