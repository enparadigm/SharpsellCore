import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_widgets/go_back_button.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/filter_chips_section_header.dart';
import 'package:sharpsell_design_library/app/app.dart';

class SearchBarSettings {
  String? searchString;
  double? iconSize;
  Function(String)? searchChanged;
  TextEditingController? searchController;

  SearchBarSettings({
    this.searchString,
    this.searchController,
    this.searchChanged,
  });
}

class TabBarSettings {
  List<String>? tabItems;
  TabController? tabController;
  Function(int)? tabClicked;
  bool isScrollable;

  TabBarSettings({
    this.tabItems,
    this.tabController,
    this.tabClicked,
    this.isScrollable = false,
  });
}

class ChipBarSettings {
  List<String>? listItems;
  String? selected;
  String? listHeading;
  Function(int)? sectionClicked;

  ChipBarSettings({
    this.listItems,
    this.selected,
    this.sectionClicked,
    this.listHeading,
  });
}

class ProgressBarSettings {
  int passedCount;
  int totalCount;

  ProgressBarSettings({
    required this.passedCount,
    required this.totalCount,
  });
}

class CustomBottomWidgetSettings {
  Widget widget;
  double widgetHeight;

  CustomBottomWidgetSettings({
    required this.widget,
    required this.widgetHeight,
  });
}

class StandardMobileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? description;
  final List<Widget>? actions;
  final VoidCallback? onPressBack;
  final bool disableBackButton;
  final Widget? customWidget;
  final SearchBarSettings? searchBarSettings;
  final TabBarSettings? tabBarSettings;
  final ChipBarSettings? chipBarSettings;
  final ProgressBarSettings? progressBarSettings;
  final CustomBottomWidgetSettings? customBottomWidgetSettings;
  final bool showBackButton;

  const StandardMobileAppBar({
    super.key,
    required this.title,
    this.description,
    this.actions,
    this.onPressBack,
    this.disableBackButton = false,
    this.searchBarSettings,
    this.tabBarSettings,
    this.chipBarSettings,
    this.progressBarSettings,
    this.customBottomWidgetSettings,
    this.customWidget,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: (showBackButton)
          ? (onPressBack != null
              ? GoBackButton(
                  onPressed: () => onPressBack!(),
                  disableBackButton: disableBackButton,
                )
              : GoBackButton(
                  disableBackButton: disableBackButton,
                ))
          : null,
      backgroundColor: context.theme.white,
      elevation: 6,
      shadowColor: context.theme.smallShadow.color,
      titleSpacing: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: context.theme.fullBlack),
      title: customWidget ?? _buildTitle(context),
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  PreferredSize _buildBottom(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(_calculateBottomHeight(context)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (description != null)
            Padding(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing24,
                right: SmartsellSpacingConstants.spacing24,
                bottom: SmartsellSpacingConstants.spacing4,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  description!,
                  style: context.theme.textTheme.paragraph1Dark,
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          if (searchBarSettings != null)
            Padding(
              padding: EdgeInsets.symmetric(
                  vertical: SmartsellSpacingConstants.spacing4,
                  horizontal: SmartsellSpacingConstants.spacing24),
              child: AppSearchBar(
                  hintText: searchBarSettings!.searchString,
                  controller: searchBarSettings!.searchController,
                  onTextChanged: searchBarSettings!.searchChanged,
                ),
            ),
          if (tabBarSettings != null) ...[
            TabBar(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing24,
                right: tabBarSettings!.isScrollable ? 0 : SmartsellSpacingConstants.spacing24,
              ),
              controller: tabBarSettings!.tabController,
              tabs: tabBarSettings!.tabItems?.map((item) => Tab(text: item)).toList() ?? [],
              onTap: tabBarSettings!.tabClicked,
              isScrollable: tabBarSettings!.isScrollable,
              indicatorColor: context.theme.brandSecondaryLight,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: context.theme.brandSecondaryLight,
              labelStyle: context.theme.textTheme.heading3Dark
                  .copyWith(color: context.theme.brandSecondaryLight),
              unselectedLabelColor: context.theme.black,
              unselectedLabelStyle:
                  context.theme.textTheme.heading4Dark.copyWith(color: context.theme.black),
            ),
            Container(height: 1, color: context.theme.grey2)
          ],
          if (chipBarSettings != null)
            StandardFilterChips(
              listItems: chipBarSettings!.listItems,
              selected: chipBarSettings!.selected,
              listHeading: chipBarSettings!.listHeading,
              sectionClicked: chipBarSettings!.sectionClicked,
              shouldAddLeftPadding: true,
            ),
          if (progressBarSettings != null) buildProgressBar(context),
          if (customBottomWidgetSettings != null) customBottomWidgetSettings!.widget,
        ],
      ),
    );
  }

  Widget buildProgressBar(BuildContext context) {
    if (progressBarSettings!.totalCount <= 0) {
      return const SizedBox.shrink();
    }

    final int total = progressBarSettings!.totalCount;
    final int passed = _getClampedPassedCount();
    final double percent = passed / total;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
      margin: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildProgressText(context, passed, total),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          _buildProgressBar(context, percent),
          SizedBox(height: SmartsellSpacingConstants.spacing12),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: SmartsellSpacingConstants.spacing12),
      child: Text(
        title,
        maxLines: 2,
        style: context.theme.textTheme.heading3Dark,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildProgressText(BuildContext context, int passed, int total) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.topLeft,
            child: Text('Your progress', style: context.theme.textTheme.heading4Dark),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.topRight,
            child: Text(
              '$passed/$total',
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar(BuildContext context, double percent) {
    return LinearPercentIndicator(
      lineHeight: 8,
      backgroundColor: context.theme.grey2,
      progressColor: context.theme.brandSecondaryLight,
      barRadius: const Radius.circular(100),
      percent: percent.clamp(0.0, 1.0),
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing4),
    );
  }

  double _calculateDescriptionHeight([BuildContext? context]) {
    if (description == null || description!.isEmpty) return 0.0;

    // Use context if provided, otherwise get screen width from platform dispatcher
    final double screenWidth = context != null
        ? MediaQuery.of(context).size.width
        : MediaQueryData.fromView(WidgetsBinding.instance.platformDispatcher.views.first)
            .size
            .width;
    const double horizontalPadding = 48.0;
    final double availableWidth = screenWidth - horizontalPadding;

    final TextStyle textStyle = context != null
        ? context.theme.textTheme.paragraph1Dark
        : SmartsellAppTheme().textTheme.paragraph1Dark.copyWith(
            fontSize:
                SharpsellPreference().getCompanyInfo()?.branding?.fonts.p1FontSize.toDouble());

    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: description, style: textStyle),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: availableWidth);

    return textPainter.height;
  }

  double _calculateBottomHeight([BuildContext? context]) {
    context = context ?? globalNavigationKey.currentContext;
    double calculatedHeight = 0.0;
    const double descriptionSpacingHeight = 4.0;
    const double searchBarComponentHeight = 48.0;
    const double searchBarSpacingHeight = 8.0;
    const double tabBarComponentHeight = 48.0;
    const double chipBarHeightWithHeading = 72.0;
    const double chipBarHeightWithoutHeading = 48.0;
    const double progressIndicatorHeight = 26.0;
    const double progressIndicatorTopSpacing = 8.0;
    const double progressIndicatorBottomSpacing = 8.0;
    const double progressIndicatorBottomPadding = 12.0;

    if (description != null) {
      calculatedHeight += _calculateDescriptionHeight(context);
      calculatedHeight += descriptionSpacingHeight;
    }

    if (searchBarSettings != null) {
      calculatedHeight += searchBarComponentHeight;
      calculatedHeight += searchBarSpacingHeight;
    }

    if (tabBarSettings != null) {
      calculatedHeight += tabBarComponentHeight;
    }

    if (chipBarSettings != null) {
      double chipHeight = 0.0;

      if (chipBarSettings!.listItems != null && chipBarSettings!.listItems!.isNotEmpty) {
        final bool hasChipHeading = (chipBarSettings!.listHeading ?? "").isNotEmpty;
        chipHeight += hasChipHeading ? chipBarHeightWithHeading : chipBarHeightWithoutHeading;
      }

      calculatedHeight += chipHeight;
    }

    if (progressBarSettings != null) {
      calculatedHeight += progressIndicatorHeight;
      calculatedHeight += progressIndicatorTopSpacing;
      calculatedHeight += progressIndicatorBottomSpacing;
      calculatedHeight += progressIndicatorBottomPadding;
    }

    if (customBottomWidgetSettings != null) {
      calculatedHeight += customBottomWidgetSettings!.widgetHeight;
    }

    return calculatedHeight;
  }

  @override
  Size get preferredSize {
    return Size.fromHeight(kToolbarHeight + _calculateBottomHeight());
  }

  int _getClampedPassedCount() {
    final int passed = progressBarSettings!.passedCount;
    final int total = progressBarSettings!.totalCount;

    if (passed < 0) {
      return 0;
    }
    if (passed > total) {
      return total;
    }
    return passed;
  }
}
