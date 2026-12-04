import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/app_bar.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/left_nav.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';

class StandardLayout extends StatefulWidget {
  final Widget child;
  final bool isSectionHeaderAdded;
  final bool isTopPaddingNotNeeded;
  final PageHeaderSettings? settings;
  final String currentRoute;
  final SectionHeaderSettings? sectionSettings;
  final Widget? sectionHeader;
  final Widget? pageHeader;
  final bool disableOtherScreensNavigation;
  final List<Breadcrum> breadcrumbs;

  const StandardLayout({
    Key? key,
    required this.currentRoute,
    required this.child,
    this.isSectionHeaderAdded = false,
    this.isTopPaddingNotNeeded = false,
    this.disableOtherScreensNavigation = false,
    this.settings,
    this.sectionSettings,
    required this.breadcrumbs,
    this.pageHeader,
    this.sectionHeader,
  }) : super(key: key);

  @override
  _StandardLayoutState createState() => _StandardLayoutState();
}

class _StandardLayoutState extends State<StandardLayout> with SingleTickerProviderStateMixin {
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
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 0,
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: context.theme.white,
        title: StandardAppBar(
          navOpen: navOpen,
          currentRoute: widget.currentRoute,
          function: toggleAnimation,
          breadCrumbsList: widget.breadcrumbs,
          disableOtherScreensNavigation: widget.disableOtherScreensNavigation,
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: context.theme.lightGrey,
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (![BreakPoint.tabletPortrait, BreakPoint.tabletLandscape].contains(context.getBreakPoint))
                          LeftNav(
                            key: UniqueKey(),
                            currRoute: widget.currentRoute ?? "",
                            disableOtherScreensNavigation: widget.disableOtherScreensNavigation,
                          ),
                        if (![BreakPoint.tabletPortrait, BreakPoint.tabletLandscape].contains(context.getBreakPoint))
                          Container(
                            width: SmartsellSpacingConstants.spacing12,
                          ),
                        Expanded(
                          child: Column(
                            children: [
                              widget.pageHeader ?? PageHeader(settings: widget.settings!),
                              Container(
                                height: SmartsellSpacingConstants.spacing12,
                              ),
                              widget.sectionHeader ?? Container(),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: context.theme.white,
                                    borderRadius: widget.isSectionHeaderAdded
                                        ? const BorderRadius.only(
                                            bottomLeft: Radius.circular(12),
                                            bottomRight: Radius.circular(12),
                                          )
                                        : const BorderRadius.all(Radius.circular(12)),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: widget.isTopPaddingNotNeeded ? 0 : SmartsellSpacingConstants.spacing16,
                                  ),
                                  child: LayoutBuilder(
                                    builder: (context, constraint) {
                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              height: constraint.maxHeight,
                                              width: constraint.maxWidth,
                                              child: widget.child,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              // Container(
                              //   height: 12,
                              // ),
                            ],
                          ),
                        ),
                      ],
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
                              child: LeftNav(
                                key: UniqueKey(),
                                currRoute: widget.currentRoute ?? "",
                                overlay: true,
                                disableOtherScreensNavigation: widget.disableOtherScreensNavigation,
                              ),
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
