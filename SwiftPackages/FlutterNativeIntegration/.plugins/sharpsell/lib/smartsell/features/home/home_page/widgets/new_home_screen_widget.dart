import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/new_home_screen/home_screen_editor_models.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/tab_bar_widget.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/tab_content_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class NewHomeScreenWidget extends StatefulWidget {
  final NewHomeScreenLayout layout;
  final bool isInitState;
  final Widget? searchBar; // For product_bundle widget
  final HomeScreenEditorConfig? editorConfig;

  const NewHomeScreenWidget({
    Key? key,
    required this.layout,
    this.isInitState = false,
    this.searchBar,
    this.editorConfig,
  }) : super(key: key);

  @override
  State<NewHomeScreenWidget> createState() => _NewHomeScreenWidgetState();
}

class _NewHomeScreenWidgetState extends State<NewHomeScreenWidget> {
  late int _selectedTabIndex;

  @override
  void initState() {
    super.initState();
    _selectedTabIndex = _getDefaultTabIndex();
  }

  int _getDefaultTabIndex() {
    final String? defaultTabId = widget.layout.themeOrDefault.defaultTabId;
    if (defaultTabId != null) {
      final int index = widget.layout.tabs.indexWhere(
        (tab) => tab.id == defaultTabId,
      );
      if (index != -1) {
        return index;
      }
    }
    // Default to first tab if no default specified or not found
    return 0;
  }

  void _onTabSelected(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.layout.tabs.isEmpty) {
      return const SizedBox.shrink();
    }
    final HomeScreenTab selectedTab = widget.layout.tabs[_selectedTabIndex];
    final String backgroundValue =
        (context.getBreakPoint == BreakPoint.mobile ||
                context.getBreakPoint == BreakPoint.tabletPortrait)
            ? (selectedTab.mobileBackground ?? "#ffffff")
            : (selectedTab.webBackground ?? "#ffffff");

    return Container(
      decoration: BackgroundHelper.getDecoration(
        backgroundValue,
        context,
        fit: BoxFit.contain,
        repeat: ImageRepeat.repeat,
      ),
      child: (context.getBreakPoint == BreakPoint.mobile ||
              context.getBreakPoint == BreakPoint.tabletPortrait)
          ? getCenterWidget(selectedTab, context)
          : Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (widget.layout.tabs.length > 1)
                  TabBarWidget(
                    tabs: widget.layout.tabs,
                    selectedIndex: _selectedTabIndex,
                    onTabSelected: _onTabSelected,
                  ),
                Expanded(child: Container()),
                getCenterWidget(selectedTab, context),
                Expanded(child: Container()),
              ],
            ),
    );
  }

  Container getCenterWidget(HomeScreenTab selectedTab, BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: SmartsellSpacingConstants.maxWidthConstantHomeScreenMobile,
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: SmartsellSpacingConstants.maxWidthConstant,
              ),
              child: TabContentWidget(
                key: ValueKey(selectedTab.id),
                tab: selectedTab,
                tabIndex: _selectedTabIndex,
                isInitState: widget.isInitState,
                theme: widget.layout.themeOrDefault,
                searchBar: widget.searchBar,
                editorConfig: widget.editorConfig,
              ),
            ),
          ),
          if ((context.getBreakPoint == BreakPoint.mobile ||
                  context.getBreakPoint == BreakPoint.tabletPortrait) &&
              widget.layout.tabs.length > 1)
            TabBarWidget(
              tabs: widget.layout.tabs,
              selectedIndex: _selectedTabIndex,
              onTabSelected: _onTabSelected,
            ),
        ],
      ),
    );
  }
}
