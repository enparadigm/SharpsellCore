import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/navigator/app_route_observer.dart';

/// Subscribes a [State] to [AppRouteObserver] and invokes [onRouteRefresh]
/// when this route becomes visible again after a pushed child pops
/// ([RouteAware.didPopNext]).
///
/// Subscribe once in [didChangeDependencies] (when the route is a [PageRoute]),
/// unsubscribe in [dispose]. Refresh runs in a post-frame callback and is
/// skipped if the state is no longer [mounted].
///
/// Other [RouteAware] callbacks are no-ops; override them in the host state
/// if needed.
///
/// Example:
/// ```dart
/// class _MyScreenState extends State<MyScreen> with RefreshAwareMixin {
///   @override
///   void onRouteRefresh() {
///     model.reload(showLoading: false);
///   }
/// }
/// ```
mixin RefreshAwareMixin<T extends StatefulWidget> on State<T>
    implements RouteAware {
  bool _routeObserverSubscribed = false;

  /// Hook for the host screen: reload or re-init when returning from a child.
  void onRouteRefresh();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_routeObserverSubscribed) return;
    final ModalRoute<dynamic>? route = ModalRoute.of(context);
    if (route is PageRoute<dynamic>) {
      AppRouteObserver().subscribe(this, route);
      _routeObserverSubscribed = true;
    }
  }

  @override
  void dispose() {
    if (_routeObserverSubscribed) {
      AppRouteObserver().unsubscribe(this);
    }
    super.dispose();
  }

  @override
  void didPopNext() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      onRouteRefresh();
    });
  }

  @override
  void didPush() {}

  @override
  void didPop() {}

  @override
  void didPushNext() {}
}
