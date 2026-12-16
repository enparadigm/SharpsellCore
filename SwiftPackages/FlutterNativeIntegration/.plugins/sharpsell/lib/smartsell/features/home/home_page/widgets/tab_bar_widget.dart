import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class TabBarWidget extends StatelessWidget {
  final List<HomeScreenTab> tabs;
  final int selectedIndex;
  final Function(int) onTabSelected;

  const TabBarWidget({
    Key? key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final HomeScreenTab selectedTab = tabs[selectedIndex];
    final String backgroundValue = selectedTab.tabBackground ?? "#ffffff";

    final BoxDecoration? baseDecoration = BackgroundHelper.getDecoration(
      backgroundValue,
      context,
    );

    final BoxDecoration decoration =
        (baseDecoration ?? BoxDecoration(color: context.theme.white)).copyWith(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: (context.getBreakPoint == BreakPoint.mobile ||
                  context.getBreakPoint == BreakPoint.tabletPortrait)
              ? const Offset(0, -2)
              : const Offset(0, 1),
        ),
      ],
    );

    return Container(
      decoration: decoration,
      child: SafeArea(
        top: false,
        child: (context.getBreakPoint == BreakPoint.mobile ||
                context.getBreakPoint == BreakPoint.tabletPortrait)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  tabs.length,
                  (index) => _buildTabItem(context, tabs[index], index),
                ),
              )
            : Container(
                padding:
                    EdgeInsets.only(top: SmartsellSpacingConstants.spacing12),
                width: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(
                    tabs.length,
                    (index) => _buildTabItem(context, tabs[index], index),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildTabItem(
    BuildContext context,
    HomeScreenTab tab,
    int index,
  ) {
    final bool isSelected = index == selectedIndex;
    final Color textColor =
        BackgroundHelper.getColor(tab.fontColor ?? 'dark', context);

    return (context.getBreakPoint == BreakPoint.mobile ||
            context.getBreakPoint == BreakPoint.tabletPortrait)
        ? Expanded(
            child: getTabItem(index, context, tab, isSelected, textColor),
          )
        : SizedBox(
            height: 80,
            child: getTabItem(index, context, tab, isSelected, textColor));
  }

  InkWell getTabItem(int index, BuildContext context, HomeScreenTab tab,
      bool isSelected, Color textColor) {
    return InkWell(
      onTap: () => onTabSelected(index),
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          vertical: SmartsellSpacingConstants.spacing8,
          horizontal: SmartsellSpacingConstants.spacing4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTabIcon(context, tab, isSelected),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Text(
              tab.heading,
              style: context.theme.textTheme.paragraph3Dark.copyWith(
                color: isSelected ? textColor : textColor.withOpacity(0.6),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabIcon(
    BuildContext context,
    HomeScreenTab tab,
    bool isSelected,
  ) {
    final Widget icon = ConfigurableImage(
      imageName: tab.icon,
      height: 24,
      width: 24,
    );

    if (isSelected) {
      return icon;
    } else {
      // Apply grayscale effect using ColorFiltered with luminosity blend
      return ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]),
        child: icon,
      );
    }
  }
}
