import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/providers/co_pilot_route_notifier.dart';

class CoPilotFloatingButton extends StatefulWidget {
  const CoPilotFloatingButton({super.key});

  @override
  State<CoPilotFloatingButton> createState() => _CoPilotFloatingButtonState();
}

class _CoPilotFloatingButtonState extends State<CoPilotFloatingButton> {
  double _left = 20.0;
  double _top = 100.0;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final size = MediaQuery.of(context).size;
      // Position initially at bottom right
      _left = size.width - 80;
      _top = size.height - 150;
      _isInitialized = true;
    }
  }

  void _navigateToCoPilot(GoRouter router, BuildContext context,
      bool isCurrentRouteHome, String? coPilotId) {
    try {
      if (router.isCoPilotInStack()) {
        // Pop until co-pilot route
        router.popUntil('/${AppRouter.coPilot}');
      } else {
        // If not in stack, navigate to co-pilot
        // Use the coPilotId from the route notifier, or fallback to '1' if not available
        final id = coPilotId ?? '1';
        if (isCurrentRouteHome) {
          RouterCommands.pushCoPilot(context, coPilotId: id);
        } else {
          RouterCommands.goToCoPilot(context, coPilotId: id);
        }
      }
    } catch (e) {
      // Fallback navigation
      final id = coPilotId ?? '1';
      if (isCurrentRouteHome) {
        RouterCommands.pushCoPilot(context, coPilotId: id);
      } else {
        RouterCommands.goToCoPilot(context, coPilotId: id);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CoPilotRouteNotifier>(
      builder: (context2, notifier, _) {
        // Only show if voice bot is in backstack AND current route is NOT voice bot
        if (!notifier.shouldShowButton) {
          return const SizedBox.shrink();
        }

        final router = GoRouter.of(globalNavigationKey.currentContext!);

        final screenSize = MediaQuery.of(context).size;
        final safeArea = MediaQuery.of(context).padding;

        // Clamp position to stay within screen bounds (accounting for safe area)
        final minLeft = 0.0;
        final maxLeft = screenSize.width - 60; // Button width
        final minTop = safeArea.top;
        final maxTop =
            screenSize.height - safeArea.bottom - 60; // Button height

        final clampedLeft = _left.clamp(minLeft, maxLeft);
        final clampedTop = _top.clamp(minTop, maxTop);

        return Positioned(
          left: clampedLeft,
          top: clampedTop,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _left += details.delta.dx;
                _top += details.delta.dy;
              });
            },
            child: SizedBox(
              height: 60,
              width: 60,
              child: Material(
                elevation: 0,
                borderRadius: BorderRadius.circular(30),
                color: context.theme.white,
                child: PointerInterceptor(
                  child: InkWell(
                    onTap: () => _navigateToCoPilot(
                      router,
                      globalNavigationKey.currentContext!,
                      notifier.isCurrentRouteHome,
                      notifier.coPilotId,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFEF6F9),
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(12),
                      child: SvgPicture.asset(
                        getSharpyIcon(),
                        package: 'sharpsell',
                        color: context.theme.brandSecondaryLight,
                        fit: BoxFit.contain,
                      ),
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

  String getSharpyIcon() {
    return 'assets/images/sharpy.svg';
  }
}
