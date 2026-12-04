import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

/// Observer that notifies about route changes for draggable button visibility
/// Uses both NavigatorObserver and GoRouter's routerDelegate for maximum reliability
class DraggableButtonRouteObserver extends NavigatorObserver {
  // Singleton instance to ensure we use the same observer everywhere
  static DraggableButtonRouteObserver? _instance;

  factory DraggableButtonRouteObserver() {
    _instance ??= DraggableButtonRouteObserver._internal();
    return _instance!;
  }

  DraggableButtonRouteObserver._internal();

  // Stream controller for route changes
  final _routeChangeController = StreamController<String?>.broadcast();
  VoidCallback? _routerDelegateListener;
  bool _routerListenerAttached = false;
  GoRouter? _attachedRouter;

  /// Stream of route changes - emits new route path when navigation occurs
  Stream<String?> get routeChanges => _routeChangeController.stream;

  /// Initialize the observer - should be called after GoRouter is initialized
  void initialize() {
    if (_routerListenerAttached) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final GoRouter router = AppRouter().router;
        _routerDelegateListener = () {
          _notifyRouteChangeFromRouter();
        };
        _attachedRouter = router;
        router.routerDelegate.addListener(_routerDelegateListener!);
        _routerListenerAttached = true;
      } catch (e) {
        print(
            'DraggableButtonRouteObserver: error attaching router listener: $e');
      }
    });
  }

  void _notifyRouteChangeFromRouter() {
    try {
      final GoRouter router = _attachedRouter ?? AppRouter().router;
      final RouteMatch lastMatch =
          router.routerDelegate.currentConfiguration.last;
      final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
          ? lastMatch.matches
          : router.routerDelegate.currentConfiguration;
      final String? currentRoute = matchList.uri.toString();

      if (!_routeChangeController.isClosed && currentRoute != null) {
        _routeChangeController.add(currentRoute);
      }
    } catch (e) {
      print(
          'DraggableButtonRouteObserver: error getting route: $e');
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    // Use a post-frame callback to ensure route is fully updated
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyRouteChange(previousRoute, 'didPop');
    });
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyRouteChange(route, 'didPush');
    });
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyRouteChange(newRoute, 'didReplace');
    });
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyRouteChange(previousRoute, 'didRemove');
    });
  }

  void _notifyRouteChange(Route<dynamic>? route, String eventType) {

    if (route == null) {
      return;
    }

    // Get current route from GoRouter if available
    try {
      final GoRouter router = _attachedRouter ?? AppRouter().router;
      final RouteMatch lastMatch =
          router.routerDelegate.currentConfiguration.last;
      final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
          ? lastMatch.matches
          : router.routerDelegate.currentConfiguration;
      final String? currentRoute = matchList.uri.toString();

      // Notify listeners about route change
      if (!_routeChangeController.isClosed) {
        _routeChangeController.add(currentRoute);
      }
    } catch (e) {
      // If GoRouter is not available, try to get route from route settings
      if (route.settings.name != null) {
        if (!_routeChangeController.isClosed) {
          _routeChangeController.add(route.settings.name);
        }
      }
    }
  }

  void dispose() {
    if (_routerListenerAttached && _routerDelegateListener != null) {
      try {
        (_attachedRouter ?? AppRouter().router)
            .routerDelegate
            .removeListener(_routerDelegateListener!);
      } catch (e, stackTrace) {
        SentryService().captureException(e, stackTrace: stackTrace, tag: FeatureTag.draggableActionButton);
      }
      _attachedRouter = null;
      _routerListenerAttached = false;
    }
    _routeChangeController.close();
  }
}
