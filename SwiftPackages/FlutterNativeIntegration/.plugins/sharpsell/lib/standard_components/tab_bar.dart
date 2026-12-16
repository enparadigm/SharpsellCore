import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class StandardTabBar extends StatefulWidget implements PreferredSizeWidget{
  EdgeInsetsGeometry? padding;
  EdgeInsetsGeometry? indicatorPadding;
  Function(int)? onTabClick;
  List<Widget> tabs;
  TabController? tabController;
  bool isScrollable;

  StandardTabBar({
    super.key,
    required this.tabs,
    this.tabController,
    this.onTabClick,
    this.padding,
    this.indicatorPadding,
    this.isScrollable = true,
  });

  @override
  State<StatefulWidget> createState() {
    return StandardTabBarState();
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class StandardTabBarState extends State<StandardTabBar> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabBar(
      isScrollable: ![BreakPoint.mobile].contains(context.getBreakPoint),
      physics: ![BreakPoint.mobile].contains(context.getBreakPoint) ? const NeverScrollableScrollPhysics() : null,
      padding: widget.padding,
      indicatorPadding: widget.indicatorPadding ?? EdgeInsets.zero,
      controller: widget.tabController,
      indicatorColor: context.theme.brandSecondaryLight,
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: context.theme.brandSecondaryLight,
      labelStyle: context.theme.textTheme.heading3Dark.copyWith(color: context.theme.brandSecondaryLight),
      unselectedLabelColor: context.theme.black,
      unselectedLabelStyle: context.theme.textTheme.heading4Dark.copyWith(color: context.theme.black),
      // overlayColor: MaterialStateProperty.resolveWith<Color?>(
      //   (Set<MaterialState> states) {
      //     if (states.contains(MaterialState.hovered)) {
      //       return AppColors.primary25;
      //     }
      //     return null;
      //   },
      // ),
      tabs: widget.tabs,
      onTap: widget.onTabClick,
    );
  }
}
