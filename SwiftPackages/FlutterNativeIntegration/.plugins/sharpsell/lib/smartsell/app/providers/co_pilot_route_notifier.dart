import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/router/app_router.dart';

class CoPilotRouteNotifier extends ChangeNotifier {
  GoRouter? _router;
  bool _isVoiceBotInStack = false;
  bool _isCurrentRouteVoiceBot = false;
  bool _isCurrentRouteHome = false;
  String? _coPilotId;

  CoPilotRouteNotifier() {
    // Listen to route changes via router delegate
    // Wait for router to be initialized
    Future.delayed(const Duration(seconds: 1), () {
      _router = AppRouter().router;
      _checkVoiceBotState();
      _router?.routerDelegate.addListener(_onRouteChanged);
    });
  }

  /// Returns true when:
  /// Co-pilot is in backstack AND current route is NOT co-pilot
  /// (Button is NOT shown on home screen, only when co-pilot is in navigation stack)
  bool get shouldShowButton => _isVoiceBotInStack && !_isCurrentRouteVoiceBot;

  bool get isVoiceBotInStack => _isVoiceBotInStack;
  bool get isCurrentRouteHome => _isCurrentRouteHome;
  String? get coPilotId => _coPilotId;

  void _onRouteChanged() {
    _checkVoiceBotState();
  }

  void _checkVoiceBotState() {
    if (_router != null) {
      try {
        final coPilotPath = '/${AppRouter.coPilot}';
        final homePath = '/${AppRouter.home}';
        final isInStack = _router!.isRouteInStack(coPilotPath);
        // Get current route
        final currentRoute = _router!
            .routerDelegate.currentConfiguration.matches.last.matchedLocation;
        // Check if current route is co-pilot (handles dynamic co_pilot_id parameter)
        final isCurrentRouteVoiceBot = currentRoute == coPilotPath ||
            currentRoute!.startsWith('$coPilotPath/');
        final isCurrentRouteHome =
            currentRoute == homePath || currentRoute!.endsWith(homePath);

        // Extract co-pilot ID from route if it's in the stack
        String? extractedCoPilotId;
        if (isInStack || isCurrentRouteVoiceBot) {
          // Try to find co-pilot route in the stack and extract ID
          final matches = _router!.routerDelegate.currentConfiguration.matches;
          for (final match in matches) {
            final route = match.matchedLocation;
            if (route.startsWith('$coPilotPath/')) {
              final parts = route.split('/');
              if (parts.length >= 3) {
                extractedCoPilotId = parts[2];
                break;
              }
            }
          }
        }

        bool shouldNotify = false;

        if (_isVoiceBotInStack != isInStack) {
          _isVoiceBotInStack = isInStack;
          shouldNotify = true;
        }

        if (_isCurrentRouteVoiceBot != isCurrentRouteVoiceBot) {
          _isCurrentRouteVoiceBot = isCurrentRouteVoiceBot;
          shouldNotify = true;
        }

        if (_isCurrentRouteHome != isCurrentRouteHome) {
          _isCurrentRouteHome = isCurrentRouteHome;
          shouldNotify = true;
        }

        if (_coPilotId != extractedCoPilotId) {
          _coPilotId = extractedCoPilotId;
          shouldNotify = true;
        }

        if (shouldNotify) {
          notifyListeners();
        }
      } catch (e, stacktrace) {
        // If error, assume not in stack and not current route
        if (_isVoiceBotInStack ||
            _isCurrentRouteVoiceBot ||
            _isCurrentRouteHome) {
          _isVoiceBotInStack = false;
          _isCurrentRouteVoiceBot = false;
          _isCurrentRouteHome = false;
          notifyListeners();
        }
      }
    }
  }

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }
}
