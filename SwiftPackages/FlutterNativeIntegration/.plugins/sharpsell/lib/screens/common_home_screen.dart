import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';

typedef HomeScreenChild = Widget Function({Widget? searchBar});

class CommonHomeScreen extends StatelessWidget {

  const CommonHomeScreen({
    this.child,
    Key? key,
  }) : super(key: key);

  final HomeScreenChild? child;

  @override
  Widget build(BuildContext context) {
    return HomeScreenShell(child: child);
  }
}
