import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/standard_components/app_bar.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/left_nav.dart';

class PrimaryLayout extends StatefulWidget {
  final Widget child;
  final String currentRoute;
  final List<Breadcrum> breadcrumbs;
  final bool isProfileVisible;
  final bool showAppBar;


  const PrimaryLayout({
    Key? key,
    required this.currentRoute,
    required this.child,
    required this.breadcrumbs,
    this.isProfileVisible = true,
    this.showAppBar = true,
  }) : super(key: key);

  @override
  _PrimaryLayoutState createState() => _PrimaryLayoutState();
}

class _PrimaryLayoutState extends State<PrimaryLayout> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> offset;

  late Animation<double> opacity;

  bool navOpen = false;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    offset = Tween<Offset>(begin: const Offset(-1, 0.0), end: const Offset(0.0, 0.0)).animate(controller);
    opacity = Tween<double>(begin: 1, end: 0).animate(controller);
  }

  bool toggleAnimation() {
    switch (controller.status) {
      case AnimationStatus.completed:
        controller.reverse();
        navOpen = false;
        break;
      case AnimationStatus.dismissed:
        controller.forward();
        navOpen = true;
        break;
      default:
    }
    setState(() {});
    return navOpen;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: context.theme.lightGrey,
            child: Column(
              children: [
                if (widget.showAppBar)
                  StandardAppBar(
                    currentRoute: widget.currentRoute,
                    navOpen: navOpen,
                    function: toggleAnimation,
                    breadCrumbsList: widget.breadcrumbs,
                    isProfileVisible: widget.isProfileVisible,
                  ),
                Expanded(
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    color: context.theme.brandSecondaryDark,
                    child: LayoutBuilder(
                      builder: (context, constraint) {
                        return Align(
                          child: SizedBox(
                            height: constraint.maxHeight,
                            width: constraint.maxWidth,
                            child: widget.child,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          if ([BreakPoint.tabletPortrait, BreakPoint.tabletLandscape].contains(context.getBreakPoint))
            if (navOpen)
              GestureDetector(
                onTap: toggleAnimation,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.only(top: 56),
                  color: context.theme.black.withOpacity(0.3),
                  child: Row(
                    children: [
                      SlideTransition(
                        position: offset,
                        child: Row(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height - 56,
                              width: 280,
                              child: LeftNav(key: UniqueKey(), currRoute: widget.currentRoute ?? "", overlay: true),
                            ),
                            //AnimatedSwitcher(duration: Duration(milliseconds: 400),
                            //child: Container(width: MediaQuery.of(context).size.width-280,color:context.theme.black.withOpacity(0.3),))
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
