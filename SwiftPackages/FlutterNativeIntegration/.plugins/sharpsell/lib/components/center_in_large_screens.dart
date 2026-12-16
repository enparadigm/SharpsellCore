import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';

/// Wraps [child] in a centered layout on large screens by sandwiching
/// it between two expanded spacers. On small screens the child is
/// returned as-is.
class CenterInLargeScreen extends StatelessWidget {
  final Widget child;
  final int flex;

  const CenterInLargeScreen({required this.child, Key? key, this.flex = 30})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = context.isLargeScreen;
    if (!isLargeScreen) {
      return child;
    } else {
      return Row(
        children: [
          const Expanded(flex: 35, child: SizedBox()),
          Expanded(flex: flex, child: child),
          const Expanded(flex: 35, child: SizedBox()),
        ],
      );
    }
  }
}
