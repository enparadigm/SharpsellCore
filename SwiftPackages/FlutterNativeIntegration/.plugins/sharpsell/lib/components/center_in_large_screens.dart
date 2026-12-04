import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';

/// Wraps [child] in a centered layout on large screens by sandwiching
/// it between two expanded spacers. On small screens the child is
/// returned as-is.
class CenterInLargeScreen extends StatelessWidget {
  final Widget child;
  final int flex;

  const CenterInLargeScreen({Key? key, required this.child, this.flex = 30})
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

/// [PreferredSizeWidget] that centers its [child] on large screens,
/// suitable for use as an [AppBar]'s `bottom` or `flexibleSpace`.
class CenterToolbarInLargeScreen extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget child;
  @override
  final Size preferredSize;

  const CenterToolbarInLargeScreen({
    Key? key,
    required this.child,
    this.preferredSize = const Size(double.infinity, kToolbarHeight),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: CenterInLargeScreen(child: child),
    );
  }
}
