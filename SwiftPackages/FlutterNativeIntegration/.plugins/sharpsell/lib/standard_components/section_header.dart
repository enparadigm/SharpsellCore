import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/filter_chips_section_header.dart';
import 'package:sharpsell/standard_components/sharpsell_icon_button.dart';
import 'package:sharpsell/standard_components/tab_bar.dart';

class SectionHeaderSettings {
  List<String>? tabItems;

  TabController? tabController;

  List<String>? listItems;

  String? selected;

  String? listHeading;

  Function(int)? sectionClicked;

  Function(int)? tabClicked;

  SectionHeaderSettings({
    this.listItems,
    this.selected,
    this.sectionClicked,
    this.tabItems,
    this.tabController,
    this.tabClicked,
    this.listHeading,
  });
}

class SectionHeader extends StatefulWidget {
  SectionHeaderSettings settings;

  SectionHeader({Key? key, required this.settings}) : super(key: key);

  @override
  _SectionHeaderState createState() => _SectionHeaderState();
}

class _SectionHeaderState extends State<SectionHeader> {
  ScrollController controller = ScrollController();
  ScrollController tabScrollController = ScrollController();

  bool isStart = true;
  bool isEnd = true;
  bool isStartForTab = true;
  bool isEndForTab = true;

  void _scrollListener() {
    try {
      if (controller.hasClients) {
        if (controller.offset >= controller.position.maxScrollExtent && !controller.position.outOfRange) {
          setState(() {
            isEnd = true;
          });
        } else {
          setState(() {
            isEnd = false;
          });
        }
      }
      if (controller.hasClients) {
        if (controller.offset <= controller.position.minScrollExtent && !controller.position.outOfRange) {
          setState(() {
            isStart = true;
          });
        } else {
          setState(() {
            isStart = false;
          });
        }
      }
    } catch (e) {
      print("controller not attached $e");
    }
  }

  void _tabScrollListener() {
    try {
      if (tabScrollController.offset >= tabScrollController.position.maxScrollExtent && !tabScrollController.position.outOfRange) {
        setState(() {
          isEndForTab = true;
        });
      } else {
        setState(() {
          isEndForTab = false;
        });
      }
      if (tabScrollController.offset <= tabScrollController.position.minScrollExtent && !tabScrollController.position.outOfRange) {
        setState(() {
          isStartForTab = true;
        });
      } else {
        setState(() {
          isStartForTab = false;
        });
      }
    } catch (e) {
      print("controller not attached");
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration.zero, () {
      if ((widget.settings.listItems ?? []).isNotEmpty) {
        _scrollListener();
      }
      if ((widget.settings.tabItems ?? []).isNotEmpty) {
        _tabScrollListener();
      }
    });
    return Container(
      // padding: EdgeInsets.only(bottom: SmartsellSpacingConstants.spacing8),
      decoration: ShapeDecoration(
        color: context.theme.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((widget.settings.tabItems ?? []).isNotEmpty) getTabs(),
          if ((widget.settings.tabItems ?? []).isNotEmpty)
            Container(
              height: 1,
              color: context.theme.darkGrey2,
            ),
          if ((widget.settings.listItems ?? []).isNotEmpty)
            StandardFilterChips(
              selected: widget.settings.selected,
              sectionClicked: widget.settings.sectionClicked,
              listItems: widget.settings.listItems,
              listHeading: widget.settings.listHeading,
            ),
        ],
      ),
    );
  }

  Widget getTabs() {
    final List<Widget> tabs = [];
    if (widget.settings.tabItems != null && widget.settings.tabItems!.isNotEmpty) {
      for (final element in widget.settings.tabItems!) {
        tabs.add(Text(element));
      }
      return Stack(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            controller: tabScrollController,
            child: SizedBox(
              height: 48,
              child: StandardTabBar(
                tabs: tabs,
                tabController: widget.settings.tabController,
                padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants.spacing16,
                ),
                onTabClick: (index) {
                  widget.settings.tabClicked!(index);
                },
              ),
            ),
          ),
          if (!isStartForTab && context.getBreakPoint != BreakPoint.mobile)
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                alignment: Alignment.centerLeft,
                height: 48,
                width: 154,
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    colors: [context.theme.white, context.theme.white.withOpacity(0)],
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                    ),
                  ),
                ),
                // padding: const EdgeInsets.only(left: 12),
                child: SharpsellIconButton(
                  onButtonPressed: () => tabScrollController.animateTo(
                    tabScrollController.offset - 200,
                    duration: const Duration(
                      milliseconds: 500,
                    ),
                    curve: Curves.easeInOut,
                  ),
                  icon: Icons.arrow_back_ios_rounded,
                ),
              ),
            ),
          if (!isEndForTab && context.getBreakPoint != BreakPoint.mobile)
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                alignment: Alignment.centerRight,
                height: 48,
                width: 154,
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    colors: [context.theme.white, context.theme.white.withOpacity(0)],
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12),
                    ),
                  ),
                ),
                // padding: const EdgeInsets.only(right: 12),
                child: SharpsellIconButton(
                  onButtonPressed: () => tabScrollController.animateTo(
                    tabScrollController.offset + 200,
                    duration: const Duration(
                      milliseconds: 500,
                    ),
                    curve: Curves.easeInOut,
                  ),
                  icon: Icons.arrow_forward_ios_rounded,
                ),
              ),
            ),
        ],
      );
    } else {
      return Container();
    }
  }
}
