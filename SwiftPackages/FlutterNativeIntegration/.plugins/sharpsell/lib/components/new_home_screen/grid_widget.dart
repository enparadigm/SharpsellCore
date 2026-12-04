import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/new_home_screen/home_screen_editor_models.dart';
import 'package:sharpsell/components/welcome_text.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/banners/home_banners.dart';
import 'package:sharpsell/smartsell/features/highlights/highlights.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/heading_with_search.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/mf_heading_with_search.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class GridWidget extends StatelessWidget {
  final HomeScreenGrid grid;
  final int? tabIndex;
  final int? gridIndex;
  final bool isInitState;
  final HomeScreenTheme? theme;
  final Widget? searchBar; // For product_bundle widget
  final HomeScreenEditorConfig? editorConfig;

  const GridWidget({
    required this.grid,
    Key? key,
    this.tabIndex,
    this.gridIndex,
    this.isInitState = false,
    this.theme,
    this.searchBar,
    this.editorConfig,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if this is a special widget type
    if (grid.numColumns == 0) {
      grid.numColumns = grid.widgets.length;
    }
    if (_isSpecialWidgetType(grid.gridType)) {
      return _buildSpecialWidgetFromGridType(context);
    }

    final EdgeInsets margin = _getMargin(context);
    final double gridCornerRadius = _getGridCornerRadius(context);
    final BoxShadow? themeShadow = _getThemeShadow(isParent: true);

    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (grid.heading != null && grid.heading!.isNotEmpty)
          _buildHeading(context),
        if (grid.heading != null && grid.heading!.isNotEmpty)
          SizedBox(height: SmartsellSpacingConstants.spacing8),
        _buildGridContent(context),
      ],
    );

    // Determine if grid needs a visual "card" (background, radius, or shadow)
    final List<BoxShadow>? gridBoxShadow =
        (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;
    final bool hasGridBackground =
        grid.background.toLowerCase() != 'transparent' &&
            grid.background.toLowerCase() != 'transperent';
    final bool hasGridRadius = gridCornerRadius > 0;
    final bool hasGridVisual =
        hasGridBackground || hasGridRadius || gridBoxShadow != null;

    if (hasGridVisual) {
      final BoxDecoration? backgroundDecoration =
          BackgroundHelper.getDecoration(grid.background, context,
                  fit: BoxFit.cover, repeat: ImageRepeat.noRepeat)
              ?.copyWith(
        borderRadius: BorderRadius.circular(gridCornerRadius),
        boxShadow: gridBoxShadow,
      );

      content = Container(
        padding: grid.background == 'transparent'
            ? EdgeInsets.zero
            : EdgeInsets.all(SmartsellSpacingConstants.spacing12),
        decoration: backgroundDecoration,
        child: content,
      );
    }

    Widget card = Container(
      margin: margin,
      child: content,
    );
    if (_isEditMode && tabIndex != null && gridIndex != null) {
      card = _buildGridEditorShell(card);
    }
    return card;
  }

  Widget _buildHeading(BuildContext context) {
    final Color fontColor =
        BackgroundHelper.getColor(grid.fontColor ?? 'dark', context);

    // Parse heading alignment
    final String? alignmentStr = grid.headingAlignment?.toLowerCase();
    TextAlign textAlign = TextAlign.left; // Default to left
    if (alignmentStr != null) {
      switch (alignmentStr) {
        case 'left':
          textAlign = TextAlign.left;
          break;
        case 'center':
          textAlign = TextAlign.center;
          break;
        case 'right':
          textAlign = TextAlign.right;
          break;
        case 'justify':
          textAlign = TextAlign.justify;
          break;
        default:
          textAlign = TextAlign.left;
      }
    }

    return SizedBox(
      width: double.infinity,
      child: Text(
        grid.heading!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        style: context.theme.textTheme.heading3Dark.copyWith(color: fontColor),
      ),
    );
  }

  Widget _buildGridContent(BuildContext context) {
    // Check if any widget is a special widget that needs full width
    final bool hasSpecialWidget =
        grid.widgets.any((widget) => _isSpecialWidget(widget.name));

    if (hasSpecialWidget && grid.widgets.length == 1 && grid.numColumns == 1) {
      // Special widgets should be rendered separately, taking full width
      return _buildSpecialWidgets(context);
    }

    switch (grid.gridType) {
      case GridType.horizontalList:
        return _buildHorizontalList(context);
      case GridType.staggered:
        return _buildStaggeredLayout(context);
      case GridType.grid:
        return _buildGridLayout(context);
      case GridType.banners:
      case GridType.highlights:
      case GridType.launchpad:
      case GridType.mfSalesBundle:
      case GridType.productBundle:
      case GridType.welcomeText:
        // These should be handled in build() method, not here
        return const SizedBox.shrink();
    }
  }

  bool _isSpecialWidget(String widgetName) {
    return widgetName == WidgetName.banners.name ||
        widgetName == WidgetName.highlights.name ||
        widgetName == WidgetName.launchpad.name ||
        widgetName == WidgetName.manager_dashboards.name ||
        widgetName == WidgetName.product_bundle.name ||
        widgetName == WidgetName.mf_sales_bundle.name ||
        widgetName == WidgetType.welcomeText.name;
  }

  bool _isSpecialWidgetType(GridType gridType) {
    return gridType == GridType.banners ||
        gridType == GridType.highlights ||
        gridType == GridType.launchpad ||
        gridType == GridType.mfSalesBundle ||
        gridType == GridType.welcomeText ||
        gridType == GridType.productBundle;
  }

  Widget _buildSpecialWidgetFromGridType(BuildContext context) {
    final EdgeInsets margin = _getMargin(context);
    final double gridCornerRadius = _getGridCornerRadius(context);
    final double gridChildCornerRadius = _getChildCornerRadius(context);
    final BoxShadow? themeShadow = _getThemeShadow();
    final List<BoxShadow>? gridBoxShadow =
        (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

    Widget widgetFromType;
    switch (grid.gridType) {
      case GridType.banners:
        if (grid.widgets.isEmpty) return const SizedBox.shrink();
        final widget = grid.widgets.first;
        final NewHomeScreenBody homeScreenBody = widget;
        widgetFromType = Container(
          margin: margin,
          child: HomeBanners(
            selectedWidgetDetails: homeScreenBody,
            isInitState: isInitState,
            cornerRadius: gridCornerRadius,
            shadow: gridBoxShadow,
          ),
        );

      case GridType.highlights:
        if (grid.widgets.isEmpty) return const SizedBox.shrink();
        final widget = grid.widgets.first;
        final NewHomeScreenBody homeScreenBody = widget;
        widgetFromType = Container(
          margin: margin,
          child: Highlights(
            selectedWidgetDetails: homeScreenBody,
            isInitState: isInitState,
            cornerRadius: gridCornerRadius,
            childCornerRadius: gridChildCornerRadius,
            shadow: gridBoxShadow,
          ),
        );

      case GridType.launchpad:
        if (grid.widgets.isEmpty) return const SizedBox.shrink();
        final widget = grid.widgets.first;
        final NewHomeScreenBody homeScreenBody = widget;
        if ((Config.isPluginEnabled(pluginName: WidgetName.launchpad.name) &&
                ModuleRegistry.isAvailable(SharpsellModuleName.launchpad)) ||
            SharpsellPreference().getIsDummyHome) {
          final homeViewModel = context.read<HomeViewModel>();
          widgetFromType = Container(
            margin: margin,
            child: ModuleRegistry.getModule(SharpsellModuleName.launchpad)
                    ?.getPluginBasedWidget(
                      pluginName: SharpsellModuleName.launchpad.value,
                      context: context,
                      params: {
                        'homeViewModel': homeViewModel,
                        'data': homeScreenBody,
                        'gridCornerRadius': gridCornerRadius,
                        'gridBoxShadow': gridBoxShadow,
                        'isInitState': isInitState,
                      },
                    ) ??
                const SizedBox.shrink(),
          );
          return _wrapSpecialWithEditorShell(widgetFromType);
        }
        return const SizedBox.shrink();

      case GridType.mfSalesBundle:
        widgetFromType = Container(
          margin: margin,
          child: MfHeadingWithSearch(
            isSearching: false,
            isInitState: isInitState,
          ),
        );

      case GridType.productBundle:
        widgetFromType = Container(
          margin: margin,
          child: searchBar ?? const HeadingWithSearch(isSearching: false),
        );

      case GridType.welcomeText:
        final double gridCornerRadius = _getGridCornerRadius(context);
        final BoxShadow? themeShadow = _getThemeShadow(isParent: true);
        final List<BoxShadow>? gridBoxShadow =
            (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

        // Welcome text widget - create WelcomeConfig from NewHomeScreenBody
        final WelcomeConfig welcomeConfig = WelcomeConfig(
          backgroundColor: grid.background,
          description: grid.description ?? '',
          fontColor: grid.fontColor,
          heading: grid.heading ?? '',
        );

        widgetFromType = Container(
          margin: margin,
          child: WelcomeText(
            data: welcomeConfig,
            isInitState: isInitState,
            cornerRadius: gridCornerRadius,
            shadow: gridBoxShadow,
          ),
        );

      default:
        return const SizedBox.shrink();
    }
    return _wrapSpecialWithEditorShell(widgetFromType);
  }

  Widget _buildSpecialWidgets(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: grid.widgets.map((widget) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: grid.widgets.last == widget
                ? 0
                : SmartsellSpacingConstants.spacing12,
          ),
          child: _buildSpecialWidget(context, widget),
        );
      }).toList(),
    );
  }

  Widget _buildSpecialWidget(BuildContext context, NewHomeScreenBody widget) {
    final String widgetName = widget.name;

    if (widgetName == WidgetName.product_bundle.name) {
      // Product bundle shows search bar
      return searchBar ?? const SizedBox.shrink();
    } else if (widgetName == WidgetName.mf_sales_bundle.name) {
      // MF sales bundle shows MF search bar
      return MfHeadingWithSearch(
        isSearching: false,
        isInitState: isInitState,
      );
    } else if (widgetName == WidgetName.launchpad.name) {
      final double gridCornerRadius = _getGridCornerRadius(context);
      final BoxShadow? themeShadow = _getThemeShadow();
      final List<BoxShadow>? gridBoxShadow =
          (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

      if ((Config.isPluginEnabled(pluginName: WidgetName.launchpad.name) &&
              ModuleRegistry.isAvailable(SharpsellModuleName.launchpad)) ||
          SharpsellPreference().getIsDummyHome) {
        final homeViewModel = context.read<HomeViewModel>();
        return ModuleRegistry.getModule(SharpsellModuleName.launchpad)
                ?.getPluginBasedWidget(
                  pluginName: SharpsellModuleName.launchpad.value,
                  context: context,
                  params: {
                    'homeViewModel': homeViewModel,
                    'data': widget,
                    'gridCornerRadius': gridCornerRadius,
                    'gridBoxShadow': gridBoxShadow,
                    'isInitState': isInitState,
                  },
                ) ??
            const SizedBox.shrink();
      }
      return const SizedBox.shrink();
    } else if (widgetName == WidgetName.banners.name) {
      final double gridCornerRadius = _getGridCornerRadius(context);
      final BoxShadow? themeShadow = _getThemeShadow();
      final List<BoxShadow>? gridBoxShadow =
          (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

      // Banners widget
      return HomeBanners(
        selectedWidgetDetails: widget,
        isInitState: isInitState,
        cornerRadius: gridCornerRadius,
        shadow: gridBoxShadow,
      );
    } else if (widgetName == WidgetName.highlights.name) {
      final double gridCornerRadius = _getGridCornerRadius(context);
      final double gridChildCornerRadius = _getChildCornerRadius(context);
      final BoxShadow? themeShadow = _getThemeShadow();
      final List<BoxShadow>? gridBoxShadow =
          (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

      // Highlights widget
      return Highlights(
        selectedWidgetDetails: widget,
        isInitState: isInitState,
        cornerRadius: gridCornerRadius,
        childCornerRadius: gridChildCornerRadius,
        shadow: gridBoxShadow,
      );
    } else if (widgetName == WidgetType.welcomeText.name) {
      final double gridCornerRadius = _getGridCornerRadius(context);
      final BoxShadow? themeShadow = _getThemeShadow();
      final List<BoxShadow>? gridBoxShadow =
          (themeShadow != null && grid.hasGridShadow) ? [themeShadow] : null;

      // Welcome text widget - create WelcomeConfig from NewHomeScreenBody
      final WelcomeConfig welcomeConfig = WelcomeConfig(
        backgroundColor: widget.background,
        description: widget.description,
        fontColor: widget.fontColor,
        heading: widget.heading,
      );

      return WelcomeText(
        data: welcomeConfig,
        isInitState: isInitState,
        cornerRadius: gridCornerRadius,
        shadow: gridBoxShadow,
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildHorizontalList(BuildContext context) {
    final int itemCount = grid.widgets.length;
    if (itemCount == 0) {
      return Container();
    }
    double spacing = SmartsellSpacingConstants.spacing8;
    // Prepare full row
    final rowWidgets = grid.widgets;

    // Find the index of max height widget (by characters)
    final int maxIndex = isMaxCharacterWidget(widgets: rowWidgets);

    final bool boxShadow =
        (_getThemeShadow() != null && grid.hasChildrenShadow) ? true : false;

    return LayoutBuilder(
      builder: (context, constraints) {
        return _HorizontalListWithDots(
          grid: grid,
          itemCount: itemCount,
          spacing: spacing,
          maxIndex: maxIndex,
          constraints: constraints,
          boxShadow: boxShadow,
          buildWidgetItem: (context, widget) => Container(
              padding: EdgeInsets.symmetric(vertical: boxShadow ? 4 : 0),
              child: _buildWidgetItem(
                context,
                widget,
                grid.widgets.indexOf(widget),
              )),
        );
      },
    );
  }

  Widget _buildGridLayout(BuildContext context) {
    if (grid.widgets.isEmpty) return Container();

    final int numColumns = grid.numColumns;
    double spacing = SmartsellSpacingConstants.spacing8;
    final int rowCount = (grid.widgets.length / numColumns).ceil();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate: total columns = numColumns (items) + (numColumns - 1) (spacing columns)
        final int totalTableColumns = numColumns + (numColumns - 1);
        // Calculate available width for items (accounting for spacing columns)
        final double totalSpacingWidth = (numColumns - 1) * spacing;
        final double availableWidth = constraints.maxWidth - totalSpacingWidth;
        final double columnWidth = availableWidth / numColumns;

        return Table(
          columnWidths: {
            for (int i = 0; i < totalTableColumns; i++)
              i: i.isEven
                  ? FixedColumnWidth(
                      columnWidth) // Item columns (even indices: 0, 2, 4, ...)
                  : FixedColumnWidth(
                      spacing), // Spacing columns (odd indices: 1, 3, 5, ...)
          },
          children: List.generate(rowCount, (rowIndex) {
            final rowStart = rowIndex * numColumns;
            final rowEnd = math.min(rowStart + numColumns, grid.widgets.length);
            final rowWidgets = grid.widgets.sublist(rowStart, rowEnd);

            // Find which column is max
            final int maxIndexInRow = isMaxCharacterWidget(widgets: rowWidgets);

            return TableRow(
              children: List.generate(totalTableColumns, (tableColIndex) {
                // Determine if this is an item column or spacing column
                if (tableColIndex.isOdd) {
                  // Spacing column
                  return TableCell(
                    child: SizedBox(width: spacing),
                  );
                }

                // Item column - calculate which item index this corresponds to
                final int itemIndexInRow = tableColIndex ~/ 2;
                final int itemIndex = rowStart + itemIndexInRow;

                if (itemIndex >= grid.widgets.length) {
                  return TableCell(child: SizedBox(width: columnWidth));
                }

                return TableCell(
                  verticalAlignment: (itemIndexInRow == maxIndexInRow)
                      ? TableCellVerticalAlignment.top // NOT fill
                      : TableCellVerticalAlignment.fill,
                  child: Container(
                    margin: EdgeInsets.only(
                      bottom: rowIndex < rowCount - 1 ? spacing : 0,
                    ),
                    child: _buildWidgetItem(
                      context,
                      grid.widgets[itemIndex],
                      itemIndex,
                    ),
                  ),
                );
              }),
            );
          }),
        );
      },
    );
  }

  int isMaxCharacterWidget({
    required List<NewHomeScreenBody> widgets,
  }) {
    // Compute character counts for all widgets
    final List<int> counts = widgets
        .map((w) => w.heading.length + w.description.length)
        .toList();

    // Find the max character count
    final int maxCount = counts.reduce((a, b) => a > b ? a : b);

    // Find the first index that has max count
    final int firstMaxIndex = counts.indexOf(maxCount);

    // Return true ONLY if:
    // - current widget has max count
    // - and it's the first widget with max count
    return firstMaxIndex;
  }

  Widget _buildStaggeredLayout(BuildContext context) {
    final double spacing = SmartsellSpacingConstants.spacing8;
    final widgets = grid.widgets;

    // Row widgets for staggered layout (single row)
    final int count = widgets.length;

    if (count == 0) return Container();

    // Find max widget in this row by heading + description
    final int maxIndex = isMaxCharacterWidget(widgets: widgets);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate total flex value
        final double totalFlex = widgets.fold<double>(
          0.0,
          (sum, widget) =>
              sum +
              (((widget.flex != null && widget.flex != 0) ? widget.flex : 1) ??
                      1)
                  .toDouble(),
        );

        // Calculate: total columns = count (items) + (count - 1) (spacing columns)
        final int totalTableColumns = count + (count - 1);
        // Calculate available width for items (accounting for spacing columns)
        final double totalSpacingWidth = (count - 1) * spacing;
        final double availableWidth = constraints.maxWidth - totalSpacingWidth;

        return Table(
          columnWidths: {
            for (int i = 0; i < totalTableColumns; i++)
              i: i.isEven
                  ? FixedColumnWidth(
                      // Item columns (even indices) - width based on flex proportion
                      (availableWidth *
                              (((widgets[i ~/ 2].flex != null &&
                                              widgets[i ~/ 2].flex != 0)
                                          ? widgets[i ~/ 2].flex
                                          : 1) ??
                                      1)
                                  .toDouble()) /
                          totalFlex,
                    )
                  : FixedColumnWidth(spacing), // Spacing columns (odd indices)
          },
          children: [
            TableRow(
              children: List.generate(totalTableColumns, (tableColIndex) {
                // Determine if this is an item column or spacing column
                if (tableColIndex.isOdd) {
                  // Spacing column
                  return TableCell(
                    child: SizedBox(width: spacing),
                  );
                }

                // Item column - calculate which item index this corresponds to
                final int itemIndex = tableColIndex ~/ 2;

                return TableCell(
                  verticalAlignment: itemIndex == maxIndex
                      ? TableCellVerticalAlignment.top // tallest natural widget
                      : TableCellVerticalAlignment
                          .fill, // expand to match height
                  child: _buildWidgetItem(
                    context,
                    widgets[itemIndex],
                    itemIndex,
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWidgetItem(
    BuildContext context,
    NewHomeScreenBody widget,
    int widgetIndex,
  ) {
    final bool isDivider = widget.name == 'divider';
    final double childCornerRadius = _getChildCornerRadius(context);
    final BoxShadow? themeShadow = _getThemeShadow();
    final viewModel = context.select((HomeViewModel model) => model);

    Widget widgetContent =
        _buildWidgetContent(context, widget, childCornerRadius);

    // Divider widgets don't need tap handling or cards
    if (isDivider) {
      return widgetContent;
    }

    // Wrap in InkWell for tap handling
    widgetContent = InkWell(
      onTap: () {
        if (!isInitState) {
          viewModel.navigate(
            context: context,
            selectedWidget: widget,
          );
        }
      },
      child: widgetContent,
    );

    // Apply children card styling if needed (background, radius, or shadow)
    final List<BoxShadow>? boxShadow =
        (themeShadow != null && grid.hasChildrenShadow) ? [themeShadow] : null;
    final bool hasChildBackground =
        widget.background.toLowerCase() != 'transparent' &&
            widget.background.toLowerCase() != 'transperent';
    final bool hasChildRadius = childCornerRadius > 0;
    final bool hasChildVisual =
        hasChildBackground || hasChildRadius || boxShadow != null;

    if (hasChildVisual) {
      final BoxDecoration? backgroundDecoration =
          BackgroundHelper.getDecoration(
        widget.background,
        context,
        fit: BoxFit.cover,
      )?.copyWith(
        borderRadius: BorderRadius.circular(childCornerRadius),
        boxShadow: boxShadow,
      );

      widgetContent = Container(
        decoration: backgroundDecoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(childCornerRadius),
          child: widgetContent,
        ),
      );
    } else {
      // Add padding even without card
      widgetContent = widgetContent;
    }

    if (_isEditMode && tabIndex != null && gridIndex != null && widgetIndex >= 0) {
      widgetContent = _buildWidgetEditorShell(
        widgetContent: widgetContent,
        widgetIndex: widgetIndex,
      );
    }
    return widgetContent;
  }

  Widget _buildWidgetContent(BuildContext context, NewHomeScreenBody widget,
      double childCornerRadius) {
    // Check if it's a divider widget
    if (widget.name == 'divider') {
      return _buildDivider(context, widget);
    }

    // Use centralised layout rule for breakpoint + columns + grid type
    final GridLayoutRule rule = resolveGridLayoutRule(
      context: context,
      grid: grid,
      widget: widget,
    );

    // Build text column based on rule
    final List<Widget> textChildren = <Widget>[];

    if (rule.showHeading) {
      textChildren.add(
        Text(
          widget.heading,
          style: rule.headingStyle,
          maxLines: rule.headingMaxLines,
          overflow: TextOverflow.ellipsis,
          textAlign: rule.headingTextAlign,
        ),
      );
    }

    if (rule.showDescription &&
        widget.description.isNotEmpty &&
        rule.descriptionMaxLines > 0) {
      textChildren.add(
        SizedBox(height: SmartsellSpacingConstants.spacing4),
      );
      textChildren.add(
        Text(
          widget.description,
          style: rule.descriptionStyle,
          maxLines: rule.descriptionMaxLines,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }

    if (rule.orientation == GridOrientation.horizontal) {
      // Icon left, text right
      return Container(
        padding: EdgeInsets.all(
            childCornerRadius < SmartsellSpacingConstants.spacing12
                ? SmartsellSpacingConstants.spacing12
                : childCornerRadius),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildIcon(context, widget, rule.iconSize),
            SizedBox(width: rule.spacingBetweenIconAndText),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: textChildren,
              ),
            ),
          ],
        ),
      );
    } else {
      // Icon top, text bottom
      return Container(
        padding: EdgeInsets.all(
            childCornerRadius < SmartsellSpacingConstants.spacing12
                ? SmartsellSpacingConstants.spacing12
                : childCornerRadius),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: rule.verticalCrossAxisAlignment,
          children: [
            _buildIcon(context, widget, rule.iconSize),
            SizedBox(height: rule.spacingBetweenIconAndText),
            ...textChildren,
          ],
        ),
      );
    }
  }

  Widget _buildDivider(BuildContext context, NewHomeScreenBody widget) {
    final double height = widget.height ?? 40.0;
    final double lineThickness = widget.lineThickness ?? 1.0;
    final String? lineColor = widget.lineColor ?? 'grey';
    final bool showLine = lineThickness > 0;
    final double childCornerRadius = _getChildCornerRadius(context);
    return Container(
      height: height,
      decoration: BackgroundHelper.getDecoration(
        widget.background,
        context,
        fit: BoxFit.cover,
      )?.copyWith(
        borderRadius: BorderRadius.circular(childCornerRadius),
      ),
      child: Row(
        children: [
          Text(
            widget.heading,
            style: context.theme.textTheme.heading3Dark.copyWith(
              color: BackgroundHelper.getColor(widget.fontColor, context),
            ),
          ),
          if (showLine) ...[
            if (widget.heading.isNotEmpty)
              SizedBox(width: SmartsellSpacingConstants.spacing12),
            Expanded(
              child: Container(
                height: lineThickness,
                decoration: BackgroundHelper.getDecoration(
                    lineColor ?? 'black', context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIcon(
      BuildContext context, NewHomeScreenBody widget, double size) {
    return ConfigurableImage(
        imageName: widget.iconUrl,
        height: size,
        width: size,
        placeHolder: SvgPicture.asset(
          'assets/images/ss_content_placeholder.svg',
          height: size,
          width: size,
          package: 'sharpsell',
        ));
  }

  EdgeInsets _getMargin(BuildContext context) {
    if (grid.overrideMargin != null) {
      return EdgeInsets.only(
        top: grid.overrideMargin!.top,
        bottom: grid.overrideMargin!.bottom,
        left: grid.overrideMargin!.left,
        right: grid.overrideMargin!.right,
      );
    }
    return const EdgeInsets.only(
      top: 6,
      bottom: 6,
    );
  }

  double _getGridCornerRadius(BuildContext context) {
    // If explicitly disabled, no corner radius
    if (grid.overrideCornerRadius == true) {
      return 0.0;
    }
    final ChildrenCornerRadius type =
        theme?.gridCornerRadius ?? ChildrenCornerRadius.none;

    switch (type) {
      case ChildrenCornerRadius.small:
        return 8.0;
      case ChildrenCornerRadius.medium:
        return 16.0;
      case ChildrenCornerRadius.large:
        return 24.0;
      case ChildrenCornerRadius.none:
        return 0.0;
    }
  }

  double _getChildCornerRadius(BuildContext context) {
    // If explicitly disabled, no child corner radius
    if (grid.overrideChildCornerRadius == true) {
      return 0.0;
    }
    final ChildrenCornerRadius type =
        theme?.gridCornerRadius ?? ChildrenCornerRadius.none;
    switch (type) {
      case ChildrenCornerRadius.small:
        return 8.0;
      case ChildrenCornerRadius.medium:
        return 8.0;
      case ChildrenCornerRadius.large:
        return 16.0;
      case ChildrenCornerRadius.none:
        return 0.0;
    }
  }

  BoxShadow? _getThemeShadow({bool isParent = false}) {
    final GridShadowType type =
        (isParent ? theme?.gridShadow : theme?.childrenShadow) ??
            GridShadowType.none;

    switch (type) {
      case GridShadowType.dark:
        return BoxShadow(
          color: Colors.black.withOpacity(0.16),
          offset: const Offset(0, 2),
          blurRadius: 8,
          blurStyle: BlurStyle.normal,
        );
      case GridShadowType.light:
        return BoxShadow(
          color: Colors.black.withOpacity(0.12),
          // color: Colors.black,
          offset: const Offset(0, 2),
          blurRadius: 12,
          blurStyle: BlurStyle.normal,
        );
      case GridShadowType.none:
        return null;
    }
  }

  bool get _isEditMode => editorConfig?.isEditMode ?? false;

  Widget _wrapSpecialWithEditorShell(Widget child) {
    if (!_isEditMode || tabIndex == null || gridIndex == null) {
      return child;
    }
    return _buildGridEditorShell(child);
  }

  Widget _buildGridEditorShell(Widget content) {
    final HomeBuilderDragData dragData = HomeBuilderDragData(
      type: HomeBuilderDragType.moveGrid,
      sourceTabIndex: tabIndex,
      sourceGridIndex: gridIndex,
    );
    bool isHovered = false;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        final bool showActions = isHovered;
        final bool hasGridHeading = (grid.heading ?? '').trim().isNotEmpty;
        final bool reserveTopForGridActions = !hasGridHeading && showActions;
        return MouseRegion(
          onEnter: (_) {
            setState(() {
              isHovered = true;
            });
          },
          onExit: (_) {
            setState(() {
              isHovered = false;
            });
          },
          child: Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: reserveTopForGridActions ? 34 : 0),
                child: content,
              ),
              if (showActions)
                Positioned(
                  top: 4,
                  right: 4,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.94),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        LongPressDraggable<HomeBuilderDragData>(
                          data: dragData,
                          delay: const Duration(milliseconds: 50),
                          onDragStarted: () => editorConfig?.onDragStateChanged(
                            HomeBuilderActiveDragType.gridBlock,
                          ),
                          onDragEnd: (_) => editorConfig?.onDragStateChanged(
                            HomeBuilderActiveDragType.none,
                          ),
                          onDraggableCanceled: (_, __) => editorConfig?.onDragStateChanged(
                            HomeBuilderActiveDragType.none,
                          ),
                          feedback: Material(
                            color: Colors.transparent,
                            child: _dragChip(label: "Move grid"),
                          ),
                          child: _overlayIcon(
                            icon: Icons.drag_indicator,
                            onTap: () {},
                          ),
                        ),
                        _overlayIcon(
                          icon: Icons.edit_outlined,
                          onTap: () {
                            editorConfig?.onGridAction(
                              tabIndex!,
                              gridIndex!,
                              HomeScreenEditorActionType.edit,
                            );
                          },
                        ),
                        _overlayIcon(
                          icon: Icons.copy_outlined,
                          onTap: () {
                            editorConfig?.onGridAction(
                              tabIndex!,
                              gridIndex!,
                              HomeScreenEditorActionType.copy,
                            );
                          },
                        ),
                        _overlayIcon(
                          icon: Icons.delete_outline,
                          onTap: () {
                            editorConfig?.onGridAction(
                              tabIndex!,
                              gridIndex!,
                              HomeScreenEditorActionType.delete,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWidgetEditorShell({
    required Widget widgetContent,
    required int widgetIndex,
  }) {
    final HomeBuilderDragData dragData = HomeBuilderDragData(
      type: HomeBuilderDragType.moveWidget,
      sourceTabIndex: tabIndex,
      sourceGridIndex: gridIndex,
      sourceWidgetIndex: widgetIndex,
    );
    return DragTarget<HomeBuilderDragData>(
      onWillAcceptWithDetails: (DragTargetDetails<HomeBuilderDragData> details) {
        return details.data.type == HomeBuilderDragType.addNewWidget ||
            details.data.type == HomeBuilderDragType.moveWidget;
      },
      onAcceptWithDetails: (DragTargetDetails<HomeBuilderDragData> details) {
        int insertIndex = widgetIndex + 1;
        if (details.data.type == HomeBuilderDragType.moveWidget &&
            details.data.sourceWidgetIndex != null) {
          final int sourceIndex = details.data.sourceWidgetIndex!;
          insertIndex = sourceIndex > widgetIndex ? widgetIndex : widgetIndex + 1;
        }
        editorConfig?.onWidgetDropped(
          tabIndex!,
          gridIndex!,
          insertIndex,
          details.data,
        );
      },
      builder: (
        BuildContext context,
        List<HomeBuilderDragData?> candidateData,
        List<dynamic> rejectedData,
      ) {
        final bool isActive = candidateData.isNotEmpty;
        final bool showGhost = editorConfig?.activeDragType == HomeBuilderActiveDragType.widget;
        bool isHovered = false;
        return StatefulBuilder(
          builder: (BuildContext context, void Function(void Function()) setState) {
            final bool showActions = isHovered;
            return MouseRegion(
              onEnter: (_) {
                setState(() {
                  isHovered = true;
                });
              },
              onExit: (_) {
                setState(() {
                  isHovered = false;
                });
              },
              child: Container(
                margin: EdgeInsets.only(
                  bottom: (showGhost || isActive) ? SmartsellSpacingConstants.spacing8 : 0,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isActive
                        ? Colors.green
                        : (showGhost ? Colors.green.shade100 : Colors.transparent),
                  ),
                ),
                child: Stack(
                  children: <Widget>[
                    widgetContent,
                    if (showActions)
                      Positioned(
                        top: 2,
                        right: 2,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.92),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  LongPressDraggable<HomeBuilderDragData>(
                                    data: dragData,
                                    delay: const Duration(milliseconds: 150),
                                    onDragStarted: () => editorConfig?.onDragStateChanged(
                                      HomeBuilderActiveDragType.widget,
                                    ),
                                    onDragEnd: (_) => editorConfig?.onDragStateChanged(
                                      HomeBuilderActiveDragType.none,
                                    ),
                                    onDraggableCanceled: (_, __) =>
                                        editorConfig?.onDragStateChanged(
                                      HomeBuilderActiveDragType.none,
                                    ),
                                    feedback: Material(
                                      color: Colors.transparent,
                                      child: _dragChip(label: "Move widget"),
                                    ),
                                    child: _overlayIcon(
                                      icon: Icons.drag_indicator,
                                      onTap: () {},
                                    ),
                                  ),
                                  _overlayIcon(
                                    icon: Icons.edit_outlined,
                                    onTap: () {
                                      editorConfig?.onWidgetAction(
                                        tabIndex!,
                                        gridIndex!,
                                        widgetIndex,
                                        HomeScreenEditorActionType.edit,
                                      );
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  _overlayIcon(
                                    icon: Icons.copy_outlined,
                                    onTap: () {
                                      editorConfig?.onWidgetAction(
                                        tabIndex!,
                                        gridIndex!,
                                        widgetIndex,
                                        HomeScreenEditorActionType.copy,
                                      );
                                    },
                                  ),
                                  _overlayIcon(
                                    icon: Icons.delete_outline,
                                    onTap: () {
                                      editorConfig?.onWidgetAction(
                                        tabIndex!,
                                        gridIndex!,
                                        widgetIndex,
                                        HomeScreenEditorActionType.delete,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _overlayIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        child: Icon(icon, size: 14),
      ),
    );
  }

  Widget _dragChip({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Text(label),
    );
  }
}

/// Horizontal list with pagination dots
class _HorizontalListWithDots extends StatefulWidget {
  final HomeScreenGrid grid;
  final int itemCount;
  final double spacing;
  final int maxIndex;
  final BoxConstraints constraints;
  final bool boxShadow;
  final Widget Function(BuildContext, NewHomeScreenBody) buildWidgetItem;

  const _HorizontalListWithDots({
    required this.grid,
    required this.itemCount,
    required this.spacing,
    required this.maxIndex,
    required this.constraints,
    required this.boxShadow,
    required this.buildWidgetItem,
  });

  @override
  State<_HorizontalListWithDots> createState() =>
      _HorizontalListWithDotsState();
}

class _HorizontalListWithDotsState extends State<_HorizontalListWithDots> {
  late ScrollController _scrollController;
  int _currentPage = 0;

  // Calculate number of pages based on numColumns
  int get _pageCount => (widget.itemCount / widget.grid.numColumns).ceil();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    // Calculate page width (width of one page = numColumns items + spacing between them)
    final double totalSpacingWidth =
        (widget.grid.numColumns - 1) * widget.spacing;
    final double availableWidth =
        widget.constraints.maxWidth - totalSpacingWidth;
    final double itemWidth = availableWidth / widget.grid.numColumns;
    final double pageWidth =
        (itemWidth * widget.grid.numColumns) + totalSpacingWidth;

    // Get max scroll offset
    final double maxScrollExtent = _scrollController.position.maxScrollExtent;
    final double currentOffset = _scrollController.offset;

    // Calculate which page we're currently on
    int newPage;

    // If we're at or near the end, we're on the last page
    if (currentOffset >= maxScrollExtent - 10) {
      newPage = _pageCount - 1;
    } else {
      // Otherwise calculate based on scroll offset
      newPage = (currentOffset / pageWidth).floor();
    }

    if (newPage != _currentPage && mounted) {
      setState(() {
        _currentPage = newPage.clamp(0, _pageCount - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calculate: total columns = itemCount (items) + (itemCount - 1) (spacing columns)
    final int totalTableColumns = widget.itemCount + (widget.itemCount - 1);
    // Calculate available width for items (accounting for spacing columns)
    final double totalSpacingWidth = (widget.itemCount - 1) * widget.spacing;
    final double availableWidth =
        widget.constraints.maxWidth - totalSpacingWidth;
    final double columnWidth = availableWidth / widget.grid.numColumns;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: widget.boxShadow ? 4 : 0),
            child: Table(
              columnWidths: {
                for (int i = 0; i < totalTableColumns; i++)
                  i: i.isEven
                      ? FixedColumnWidth(
                          columnWidth) // Item columns (even indices)
                      : FixedColumnWidth(
                          widget.spacing), // Spacing columns (odd indices)
              },
              children: [
                TableRow(
                  children: List.generate(totalTableColumns, (tableColIndex) {
                    // Determine if this is an item column or spacing column
                    if (tableColIndex.isOdd) {
                      // Spacing column
                      return TableCell(
                        child: SizedBox(width: widget.spacing),
                      );
                    }
                    // Item column - calculate which item index this corresponds to
                    final int itemIndex = tableColIndex ~/ 2;

                    return TableCell(
                      verticalAlignment: (itemIndex == widget.maxIndex)
                          ? TableCellVerticalAlignment.top
                          : TableCellVerticalAlignment.fill,
                      child: SizedBox(
                        width: columnWidth,
                        child: widget.buildWidgetItem(
                            context, widget.grid.widgets[itemIndex]),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
        // Pagination dots - one dot per page
        if (_pageCount > 1)
          Padding(
            padding: EdgeInsets.only(
              top: SmartsellSpacingConstants.spacing8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pageCount, (index) {
                return Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: SmartsellSpacingConstants.spacing2,
                  ),
                  width: index == _currentPage ? 8 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == _currentPage
                        ? context.theme.brandSecondaryLight
                        : context.theme.grey2,
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}

/// Controls basic layout decisions for a grid item at a given breakpoint
/// and column count. This keeps all responsive rules in one place.
enum GridOrientation { vertical, horizontal }

class GridLayoutRule {
  final GridOrientation orientation;
  final bool showHeading;
  final bool showDescription;
  final int headingMaxLines;
  final int descriptionMaxLines;
  final TextStyle headingStyle;
  final TextStyle descriptionStyle;
  final double iconSize;
  final double spacingBetweenIconAndText;
  final CrossAxisAlignment verticalCrossAxisAlignment;
  final TextAlign headingTextAlign;

  GridLayoutRule({
    required this.orientation,
    required this.showHeading,
    required this.showDescription,
    required this.headingMaxLines,
    required this.descriptionMaxLines,
    required this.headingStyle,
    required this.descriptionStyle,
    required this.iconSize,
    required this.spacingBetweenIconAndText,
    required this.verticalCrossAxisAlignment,
    required this.headingTextAlign,
  });
}

GridLayoutRule resolveGridLayoutRule({
  required BuildContext context,
  required HomeScreenGrid grid,
  required NewHomeScreenBody widget,
}) {
  final breakPoint = context.getBreakPoint;
  final theme = context.theme;
  final int numColumns = grid.numColumns;
  final Color fontColor = BackgroundHelper.getColor(widget.fontColor, context);

  final TextStyle h2Font =
      theme.textTheme.heading2Dark.copyWith(color: fontColor);
  final TextStyle p2Font =
      theme.textTheme.paragraph2Dark.copyWith(color: fontColor);
  final TextStyle p3Font =
      theme.textTheme.paragraph3Dark.copyWith(color: fontColor);

  // 1‑column: big card, full info, horizontal layout
  if (numColumns == 1) {
    return GridLayoutRule(
      orientation: GridOrientation.horizontal,
      showHeading: true,
      showDescription: widget.description.isNotEmpty,
      headingMaxLines: 2,
      descriptionMaxLines: 2,
      headingStyle: h2Font,
      descriptionStyle: p3Font,
      iconSize: 56,
      spacingBetweenIconAndText: SmartsellSpacingConstants.spacing8,
      verticalCrossAxisAlignment: CrossAxisAlignment.start,
      headingTextAlign: TextAlign.start,
    );
  }

  // 2‑column: depends on breakpoint
  if (numColumns == 2) {
    final bool isMobile = breakPoint == BreakPoint.mobile ||
        breakPoint == BreakPoint.tabletPortrait;

    if (isMobile) {
      // Mobile / tablet portrait: vertical layout
      return GridLayoutRule(
        orientation: GridOrientation.vertical,
        showHeading: true,
        showDescription: widget.description.isNotEmpty,
        headingMaxLines: 2,
        descriptionMaxLines: 2,
        headingStyle: p2Font,
        descriptionStyle: p3Font,
        iconSize: 40,
        spacingBetweenIconAndText: SmartsellSpacingConstants.spacing8,
        verticalCrossAxisAlignment: CrossAxisAlignment.start,
        headingTextAlign: TextAlign.left,
      );
    } else {
      // Tablet landscape / web: horizontal layout, smaller text
      return GridLayoutRule(
        orientation: GridOrientation.horizontal,
        showHeading: true,
        showDescription: widget.description.isNotEmpty,
        headingMaxLines: 2,
        descriptionMaxLines: 2,
        headingStyle: p2Font,
        descriptionStyle: p3Font,
        iconSize: 40,
        spacingBetweenIconAndText: SmartsellSpacingConstants.spacing12,
        verticalCrossAxisAlignment: CrossAxisAlignment.start,
        headingTextAlign: TextAlign.start,
      );
    }
  }
  final bool isMobile = breakPoint == BreakPoint.mobile ||
      breakPoint == BreakPoint.tabletPortrait;
  // 3+ columns: quick actions – icon + short heading only
  if (isMobile) {
    return GridLayoutRule(
      orientation: GridOrientation.vertical,
      showHeading: true,
      showDescription: false,
      headingMaxLines: 2,
      descriptionMaxLines: 0,
      headingStyle: p3Font,
      descriptionStyle: p3Font,
      iconSize: 40,
      spacingBetweenIconAndText: SmartsellSpacingConstants.spacing12,
      verticalCrossAxisAlignment: CrossAxisAlignment.center,
      headingTextAlign: TextAlign.center,
    );
  } else {
    return GridLayoutRule(
      orientation: GridOrientation.horizontal,
      showHeading: true,
      showDescription: false,
      headingMaxLines: 2,
      descriptionMaxLines: 0,
      headingStyle: p3Font,
      descriptionStyle: p3Font,
      iconSize: 40,
      spacingBetweenIconAndText: SmartsellSpacingConstants.spacing12,
      verticalCrossAxisAlignment: CrossAxisAlignment.start,
      headingTextAlign: TextAlign.start,
    );
  }
}
