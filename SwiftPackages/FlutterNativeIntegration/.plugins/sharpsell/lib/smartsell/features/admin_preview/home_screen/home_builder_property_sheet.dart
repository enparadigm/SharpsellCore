import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide Action;
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/common_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum _GridFieldKey {
  heading,
  headingAlignment,
  tags,
  description,
  hint,
  name,
  iconUrl,
  fontColor,
  background,
  numColumns,
  gridShadow,
  gridCornerRadius,
  childrenShadow,
  childrenCornerRadius,
  margins,
}

class HomeBuilderPropertySheet {
  static final TextInputFormatter _strictNumericFormatter =
      TextInputFormatter.withFunction((TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    final RegExp numericPattern = RegExp(r'^\d*\.?\d*$');
    return numericPattern.hasMatch(newValue.text) ? newValue : oldValue;
  });
  static Set<_GridFieldKey> _fieldsForGridType(GridType type) {
    switch (type) {
      case GridType.grid:
      case GridType.horizontalList:
      case GridType.staggered:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.headingAlignment,
          _GridFieldKey.fontColor,
          _GridFieldKey.background,
          _GridFieldKey.numColumns,
          _GridFieldKey.gridShadow,
          _GridFieldKey.gridCornerRadius,
          _GridFieldKey.childrenShadow,
          _GridFieldKey.childrenCornerRadius,
          _GridFieldKey.margins,
        };
      case GridType.productBundle:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.description,
          _GridFieldKey.hint,
          _GridFieldKey.margins,
        };
      case GridType.mfSalesBundle:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.description,
          _GridFieldKey.hint,
          _GridFieldKey.margins,
        };
      case GridType.banners:
        return <_GridFieldKey>{
          _GridFieldKey.tags,
          _GridFieldKey.gridCornerRadius,
          _GridFieldKey.margins,
        };
      case GridType.highlights:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.tags,
          _GridFieldKey.fontColor,
          _GridFieldKey.background,
          _GridFieldKey.gridCornerRadius,
          _GridFieldKey.margins,
        };
      case GridType.welcomeText:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.description,
          _GridFieldKey.fontColor,
          _GridFieldKey.background,
          _GridFieldKey.gridShadow,
          _GridFieldKey.gridCornerRadius,
          _GridFieldKey.margins,
        };
      case GridType.launchpad:
        return <_GridFieldKey>{
          _GridFieldKey.heading,
          _GridFieldKey.iconUrl,
          _GridFieldKey.fontColor,
          _GridFieldKey.background,
          _GridFieldKey.gridShadow,
          _GridFieldKey.gridCornerRadius,
          _GridFieldKey.margins,
        };
    }
  }

  static Widget buildAppBarEditorPanel({
    required BuildContext context,
    required HomeScreenAppBar appBar,
    required ValueChanged<HomeScreenAppBar> onChanged,
  }) {
    String companyName = appBar.companyName;
    String companyLogoUrl = appBar.companyLogoUrl;
    String profileIconUrl = _extractProfileIconUrl(appBar.actions);
    String background = appBar.background ?? "";
    String fontColor = appBar.fontColor ?? "";
    bool isBackButtonVisible = appBar.isBackButtonVisible;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        HomeScreenAppBar buildAppBar() => appBar.copyWith(
              companyName: companyName.trim(),
              companyLogoUrl: companyLogoUrl.trim(),
              background: background.trim().isEmpty ? "transparent" : background.trim(),
              fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
              isBackButtonVisible: isBackButtonVisible,
              actions: _upsertProfileIconAction(
                appBar.actions,
                profileIconUrl.trim(),
              ),
            );
        return _appBarPanelScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _appBarCompactTextField(
                label: "Company name",
                hint: "Enter company name",
                value: companyName,
                onChanged: (String value) {
                  companyName = value;
                  onChanged(buildAppBar());
                },
              ),
              const SizedBox(height: 8),
              _appBarCompactUrlField(
                label: "Company logo",
                value: companyLogoUrl,
                showInfoIcon: true,
                infoTooltip: "Accepted formats: PNG, JPG",
                onChanged: (String value) {
                  setState(() {
                    companyLogoUrl = value;
                  });
                  onChanged(buildAppBar());
                },
              ),
              const SizedBox(height: 8),
              _appBarCompactUrlField(
                label: "Profile icon",
                value: profileIconUrl,
                showInfoIcon: true,
                infoTooltip: "Accepted formats: PNG, JPG, SVG",
                onChanged: (String value) {
                  setState(() {
                    profileIconUrl = value;
                  });
                  onChanged(buildAppBar());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Font colour",
                context: context,
                value: fontColor,
                onEditTap: () async {
                  final String? picked = await _showFontColorPicker(
                    context,
                    initialFontColor: fontColor.trim().isEmpty ? "dark" : fontColor,
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    fontColor = picked;
                  });
                  onChanged(buildAppBar());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Background",
                context: context,
                value: background,
                onEditTap: () async {
                  final String? picked = await _showBackgroundPicker(
                    context,
                    initialBackground: background.trim().isEmpty ? "transparent" : background,
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    background = picked;
                  });
                  onChanged(buildAppBar());
                },
              ),
              const SizedBox(height: 8),
              _appBarBackButtonToggle(
                value: isBackButtonVisible,
                onChanged: (bool value) {
                  setState(() {
                    isBackButtonVisible = value;
                  });
                  onChanged(buildAppBar());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget buildThemeEditorPanel({
    required BuildContext context,
    required HomeScreenTheme theme,
    required List<HomeScreenTab> tabs,
    required ValueChanged<HomeScreenTheme> onChanged,
  }) {
    double horizontalPadding = theme.bodyHorizontalPadding;
    double verticalPadding = theme.bodyVerticalPadding;
    ChildrenCornerRadius cornerRadius = theme.gridCornerRadius;
    GridShadowType gridShadow = theme.gridShadow;
    GridShadowType childrenShadow = theme.childrenShadow;
    String? defaultTabId = theme.defaultTabId;
    bool didNormalizeDefaultTabId = false;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        final Set<String> seenTabIds = <String>{};
        final List<String> tabIds = tabs
            .map((HomeScreenTab tab) => tab.id)
            .where((String tabId) => seenTabIds.add(tabId))
            .toList();
        final bool hasMatchingDefaultTabId = defaultTabId != null && tabIds.contains(defaultTabId);
        final String? resolvedDefaultTabId = defaultTabId == null
            ? null
            : (hasMatchingDefaultTabId ? defaultTabId : (tabIds.isNotEmpty ? tabIds.first : null));
        HomeScreenTheme buildTheme() => HomeScreenTheme(
              bodyHorizontalPadding: horizontalPadding < 0 ? 0 : horizontalPadding,
              bodyVerticalPadding: verticalPadding < 0 ? 0 : verticalPadding,
              gridCornerRadius: cornerRadius,
              gridShadow: gridShadow,
              childrenShadow: childrenShadow,
              defaultTabId: defaultTabId,
            );
        if (defaultTabId != null &&
            resolvedDefaultTabId != defaultTabId &&
            !didNormalizeDefaultTabId) {
          didNormalizeDefaultTabId = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {
              defaultTabId = resolvedDefaultTabId;
            });
            onChanged(buildTheme());
          });
        }
        return _themePanelScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _themeSectionLabel(
                "Paddings",
                infoTooltip: "Global spacing between the screen edges and all content",
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _themeCompactNumberInput(
                      icon: Icons.swap_horiz,
                      value: horizontalPadding.toStringAsFixed(horizontalPadding % 1 == 0 ? 0 : 1),
                      onChanged: (String value) {
                        horizontalPadding = double.tryParse(value) ?? horizontalPadding;
                        onChanged(buildTheme());
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _themeCompactNumberInput(
                      icon: Icons.swap_vert,
                      value: verticalPadding.toStringAsFixed(verticalPadding % 1 == 0 ? 0 : 1),
                      onChanged: (String value) {
                        verticalPadding = double.tryParse(value) ?? verticalPadding;
                        onChanged(buildTheme());
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _themeDropdownField<ChildrenCornerRadius>(
                label: "Corner radius",
                infoTooltip: "Controls how rounded the corners are for grids and widgets.",
                value: cornerRadius,
                items: <ChildrenCornerRadius?>[...ChildrenCornerRadius.values],
                toLabel: (ChildrenCornerRadius? value) => _titleCase(value?.name ?? ""),
                onChanged: (ChildrenCornerRadius? value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    cornerRadius = value;
                  });
                  onChanged(buildTheme());
                },
              ),
              const SizedBox(height: 8),
              _themeDropdownField<GridShadowType>(
                label: "Grid shadow",
                infoTooltip:
                    "Default shadow style for all grid containers. Individual grids can override this to be 'None'",
                value: gridShadow,
                items: <GridShadowType?>[...GridShadowType.values],
                toLabel: (GridShadowType? value) => _titleCase(value?.name ?? ""),
                onChanged: (GridShadowType? value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    gridShadow = value;
                  });
                  onChanged(buildTheme());
                },
              ),
              const SizedBox(height: 8),
              _themeDropdownField<GridShadowType>(
                label: "Children shadow",
                infoTooltip: "Default shadow style for widgets inside grids",
                value: childrenShadow,
                items: <GridShadowType?>[...GridShadowType.values],
                toLabel: (GridShadowType? value) => _titleCase(value?.name ?? ""),
                onChanged: (GridShadowType? value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    childrenShadow = value;
                  });
                  onChanged(buildTheme());
                },
              ),
              const SizedBox(height: 8),
              _themeDropdownField<String?>(
                label: "Default tab",
                infoTooltip: "The tab displayed first when a user lands on the home screen",
                value: resolvedDefaultTabId,
                items: <String?>[
                  null,
                  ...tabIds,
                ],
                toLabel: (String? tabId) {
                  if (tabId == null) {
                    return "None";
                  }
                  final HomeScreenTab? selectedTab = tabs.cast<HomeScreenTab?>().firstWhere(
                        (HomeScreenTab? tab) => tab?.id == tabId,
                        orElse: () => null,
                      );
                  return selectedTab?.heading ?? tabId;
                },
                onChanged: (String? value) {
                  setState(() {
                    defaultTabId = value;
                  });
                  onChanged(buildTheme());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget buildFloatingWidgetEditorPanel({
    required BuildContext context,
    required HomeScreenFloatingWidget? floatingWidget,
    required List<ActivePlugin> plugins,
    required ValueChanged<HomeScreenFloatingWidget?> onChanged,
  }) {
    bool isEnabled = floatingWidget != null;
    String fontColor =
        floatingWidget?.fontColor.trim().isEmpty ?? true ? "dark" : floatingWidget!.fontColor;
    String pluginName = floatingWidget?.pluginName ?? "";
    String background = floatingWidget?.background ?? "";
    String iconUrl = floatingWidget?.iconUrl ?? "";
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        final List<String> pluginOptions = plugins
            .map((ActivePlugin plugin) => plugin.name.trim())
            .where((String nameValue) => nameValue.isNotEmpty)
            .toSet()
            .toList()
          ..sort((String a, String b) => a.toLowerCase().compareTo(b.toLowerCase()));
        final List<String> pluginDropdownValues = <String>["", ...pluginOptions];
        final bool hasValidPluginName =
            pluginName.trim().isEmpty || pluginOptions.contains(pluginName.trim());
        HomeScreenFloatingWidget buildFloatingWidget() => HomeScreenFloatingWidget(
              fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
              pluginName: pluginName.trim().isEmpty ? null : pluginName.trim(),
              background: background.trim().isEmpty ? "transparent" : background.trim(),
              iconUrl: iconUrl.trim().isEmpty ? null : iconUrl.trim(),
            );
        return _floatingWidgetPanelScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _floatingWidgetEnableToggle(
                value: isEnabled,
                onChanged: (bool value) {
                  setState(() {
                    isEnabled = value;
                  });
                  if (!value) {
                    onChanged(null);
                    return;
                  }
                  onChanged(buildFloatingWidget());
                },
              ),
              if (isEnabled) const SizedBox(height: 8),
              if (isEnabled) ...<Widget>[
                _themeDropdownField<String>(
                  label: "Plugin name",
                  value: hasValidPluginName ? pluginName.trim() : "",
                  items: pluginDropdownValues,
                  toLabel: (String? value) {
                    final String normalized = value?.trim() ?? "";
                    if (normalized.isEmpty) {
                      return "None";
                    }
                    return _sentenceCaseFromSnake(normalized);
                  },
                  onChanged: (String? value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      pluginName = value.trim();
                    });
                    onChanged(buildFloatingWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Background",
                  context: context,
                  value: background,
                  onEditTap: () async {
                    final String? picked = await _showBackgroundPicker(
                      context,
                      initialBackground: background.trim().isEmpty ? "transparent" : background,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      background = picked;
                    });
                    onChanged(buildFloatingWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarCompactUrlField(
                  label: "Icon URL",
                  value: iconUrl,
                  showMandatoryAsterisk: true,
                  onChanged: (String value) {
                    setState(() {
                      iconUrl = value;
                    });
                    onChanged(buildFloatingWidget());
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  static Widget buildTabEditorPanel({
    required BuildContext context,
    required HomeScreenTab tab,
    required ValueChanged<HomeScreenTab> onChanged,
  }) {
    String heading = tab.heading;
    String icon = tab.icon;
    String? webBackground = tab.webBackground;
    String? mobileBackground = tab.mobileBackground;
    String? tabBackground = tab.tabBackground;
    String? fontColor = tab.fontColor;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        HomeScreenTab buildTab() => tab.copyWith(
              heading: heading.trim().isEmpty ? tab.heading : heading.trim(),
              icon: icon.trim(),
              webBackground:
                  webBackground?.trim().isEmpty ?? true ? tab.webBackground : webBackground?.trim(),
              mobileBackground: mobileBackground?.trim().isEmpty ?? true
                  ? tab.mobileBackground
                  : mobileBackground?.trim(),
              tabBackground:
                  tabBackground?.trim().isEmpty ?? true ? tab.tabBackground : tabBackground?.trim(),
              fontColor: fontColor?.trim().isEmpty ?? true ? tab.fontColor : fontColor?.trim(),
            );
        return _tabPanelScaffold(
          title: heading.trim().isEmpty ? "Tab" : heading.trim(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _appBarCompactTextField(
                label: "Tab name",
                hint: "Enter tab name",
                value: heading,
                onChanged: (String value) {
                  setState(() {
                    heading = value;
                  });
                  onChanged(buildTab());
                },
              ),
              const SizedBox(height: 8),
              _appBarCompactUrlField(
                label: "Tab icon",
                value: icon,
                showInfoIcon: true,
                infoTooltip: "PNG, JPG, SVG",
                onChanged: (String value) {
                  setState(() {
                    icon = value;
                  });
                  onChanged(buildTab());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Font colour",
                context: context,
                value: fontColor ?? "dark",
                onEditTap: () async {
                  final String? picked = await _showFontColorPicker(
                    context,
                    initialFontColor:
                        (fontColor ?? "dark").trim().isEmpty ? "dark" : (fontColor ?? "dark"),
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    fontColor = picked;
                  });
                  onChanged(buildTab());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Tab background",
                context: context,
                value: tabBackground ?? "transparent",
                showInfoIcon: true,
                infoTooltip: "Background for the bottom navigation bar.",
                backgroundUrlLabel: "Image",
                onEditTap: () async {
                  final String? picked = await _showBackgroundPicker(
                    context,
                    initialBackground: (tabBackground ?? "transparent").trim().isEmpty
                        ? "transparent"
                        : (tabBackground ?? "transparent"),
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    tabBackground = picked;
                  });
                  onChanged(buildTab());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Mobile background",
                context: context,
                value: mobileBackground ?? "transparent",
                showInfoIcon: true,
                infoTooltip:
                    "Background for this tab’s page on mobile. Supports repeating JPG/PNG patterns.",
                backgroundUrlLabel: "Image",
                onEditTap: () async {
                  final String? picked = await _showBackgroundPicker(
                    context,
                    initialBackground: (mobileBackground ?? "transparent").trim().isEmpty
                        ? "transparent"
                        : (mobileBackground ?? "transparent"),
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    mobileBackground = picked;
                  });
                  onChanged(buildTab());
                },
              ),
              const SizedBox(height: 8),
              _appBarColorPickerRow(
                label: "Web background",
                context: context,
                value: webBackground ?? "transparent",
                showInfoIcon: true,
                infoTooltip:
                    "Background for this tab’s page on web. Supports repeating JPG/PNG patterns.",
                backgroundUrlLabel: "Image",
                leadingPreview: _backgroundPreviewDot(
                  context,
                  webBackground ?? "transparent",
                ),
                onEditTap: () async {
                  final String? picked = await _showBackgroundPicker(
                    context,
                    initialBackground: (webBackground ?? "transparent").trim().isEmpty
                        ? "transparent"
                        : (webBackground ?? "transparent"),
                  );
                  if (picked == null) {
                    return;
                  }
                  setState(() {
                    webBackground = picked;
                  });
                  onChanged(buildTab());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget buildGridEditorPanel({
    required BuildContext context,
    required HomeScreenGrid grid,
    required ValueChanged<HomeScreenGrid> onChanged,
    String? panelTitle,
  }) {
    String heading = grid.heading ?? "";
    String headingAlignment = _normalizeHeadingAlignmentValue(grid.headingAlignment ?? "left");
    String description = grid.description ?? "";
    String hint = grid.hint ?? "";
    String iconUrl = grid.iconUrl ?? "";
    String gridName = grid.name ?? "";
    String tags = _initialGridTagsValue(grid);
    String background = grid.background;
    String fontColor = grid.fontColor ?? "dark";
    int numColumns = grid.numColumns < 1 ? 1 : (grid.numColumns > 5 ? 5 : grid.numColumns);
    GridType selectedType = grid.gridType;
    bool hasGridShadow = grid.hasGridShadow;
    bool hasChildrenShadow = grid.hasChildrenShadow;
    bool hasOverrideCornerRadius = grid.overrideCornerRadius ?? false;
    bool hasOverrideChildCornerRadius = grid.overrideChildCornerRadius ?? false;
    bool hasOverrideMargin = grid.overrideMargin != null;
    String marginTop = (grid.overrideMargin?.top ?? 0).toString();
    String marginBottom = (grid.overrideMargin?.bottom ?? 0).toString();
    String marginLeft = (grid.overrideMargin?.left ?? 0).toString();
    String marginRight = (grid.overrideMargin?.right ?? 0).toString();
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        HomeScreenGrid buildGrid() {
          final double topValue = double.tryParse(marginTop.trim()) ?? 0;
          final double bottomValue = double.tryParse(marginBottom.trim()) ?? 0;
          final double leftValue = double.tryParse(marginLeft.trim()) ?? 0;
          final double rightValue = double.tryParse(marginRight.trim()) ?? 0;
          final bool hasAnyMargin =
              topValue != 0 || bottomValue != 0 || leftValue != 0 || rightValue != 0;
          return grid.copyWith(
            widgets: selectedType == GridType.highlights
                ? _normalizeHighlightsWidgets(
                    grid.widgets,
                    heading: heading.trim(),
                    tags: tags.trim(),
                    fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
                    background: background.trim().isEmpty ? "transparent" : background.trim(),
                  )
                : (selectedType == GridType.banners
                    ? _normalizeBannersWidgets(
                        grid.widgets,
                        heading: heading.trim(),
                        tags: tags.trim(),
                        background: background.trim().isEmpty ? "transparent" : background.trim(),
                      )
                    : (selectedType == GridType.launchpad
                        ? _normalizeLaunchpadWidgets(
                            grid.widgets,
                            heading: heading.trim(),
                            iconUrl: iconUrl.trim(),
                            fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
                            background:
                                background.trim().isEmpty ? "transparent" : background.trim(),
                          )
                        : grid.widgets)),
            overrideMargin: (hasOverrideMargin || hasAnyMargin)
                ? GridMargin(
                    top: topValue,
                    bottom: bottomValue,
                    left: leftValue,
                    right: rightValue,
                  )
                : null,
            heading: heading.trim(),
            headingAlignment: headingAlignment,
            description: description.trim(),
            hint: hint.trim().isEmpty ? null : hint.trim(),
            iconUrl: iconUrl.trim(),
            name: gridName.trim().isEmpty ? null : gridName.trim(),
            background: background.trim().isEmpty ? "transparent" : background.trim(),
            fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
            numColumns: numColumns <= 0 ? 1 : numColumns,
            gridType: selectedType,
            hasGridShadow: hasGridShadow,
            hasChildrenShadow: hasChildrenShadow,
            overrideCornerRadius: hasOverrideCornerRadius,
            overrideChildCornerRadius: hasOverrideChildCornerRadius,
          );
        }

        final bool isBanners = selectedType == GridType.banners;
        final bool isHighlights = selectedType == GridType.highlights;
        final Set<_GridFieldKey> fields = _fieldsForGridType(selectedType);
        bool hasField(_GridFieldKey key) => fields.contains(key);
        final bool hasToggleSection = hasField(_GridFieldKey.gridShadow) ||
            hasField(_GridFieldKey.gridCornerRadius) ||
            hasField(_GridFieldKey.childrenShadow) ||
            hasField(_GridFieldKey.childrenCornerRadius) ||
            hasField(_GridFieldKey.margins);
        return _gridPanelScaffold(
          title: panelTitle ??
              (heading.trim().isEmpty ? _titleCase(selectedType.name) : heading.trim()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _gridTypeCompactField(
                context: context,
                value: selectedType,
                onChanged: (String value) {
                  final GridType nextType = GridType.values.firstWhere(
                    (GridType type) => type.name == value,
                    orElse: () => selectedType,
                  );
                  setState(() {
                    selectedType = nextType;
                    if (nextType == GridType.productBundle || nextType == GridType.mfSalesBundle) {
                      numColumns = 1;
                    }
                  });
                  onChanged(buildGrid());
                },
              ),
              if (hasField(_GridFieldKey.heading)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("grid-heading-field"),
                  label: "Heading",
                  hint: "Enter heading",
                  value: heading,
                  showInfoIcon: selectedType == GridType.welcomeText,
                  infoTooltip: selectedType == GridType.welcomeText
                      ? "Use variables like #first_name# and #last_name# to personalize the heading."
                      : null,
                  onChanged: (String value) {
                    setState(() {
                      heading = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.headingAlignment)) ...<Widget>[
                const SizedBox(height: 8),
                _themeDropdownField<String>(
                  label: "Heading alignment",
                  value: headingAlignment,
                  items: <String?>[
                    ..._headingAlignmentValues,
                  ],
                  toLabel: (String? value) => _titleCase(value ?? "left"),
                  onChanged: (String? value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      headingAlignment = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.tags) && isBanners)
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("grid-tags-field-banners"),
                  label: "Tags",
                  showInfoIcon: true,
                  infoTooltip: "Add tags as comma separated values with no space between them",
                  hint: "Enter tags",
                  value: tags,
                  onChanged: (String value) {
                    setState(() {
                      tags = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              if (hasField(_GridFieldKey.tags) && isHighlights) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("grid-tags-field-highlights"),
                  label: "Tags",
                  showInfoIcon: true,
                  infoTooltip: "Add tags as comma separated values with no space between them",
                  hint: "Enter tags",
                  value: tags,
                  onChanged: (String value) {
                    setState(() {
                      tags = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.description)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  label: "Description",
                  hint: "Enter description",
                  value: description,
                  onChanged: (String value) {
                    setState(() {
                      description = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.hint)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("grid-hint-field-bundle"),
                  label: "Hint",
                  hint: "Enter hint",
                  value: hint,
                  showInfoIcon: true,
                  infoTooltip: "Placeholder text for search field of the widget",
                  onChanged: (String value) {
                    setState(() {
                      hint = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
                if (hasField(_GridFieldKey.name)) ...<Widget>[
                  const SizedBox(height: 8),
                  _appBarCompactTextField(
                    fieldKey: const ValueKey<String>("grid-name-field-bundle"),
                    label: "Name",
                    hint: "Enter name",
                    value: gridName,
                    onChanged: (String value) {
                      setState(() {
                        gridName = value;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                ],
              ],
              if (hasField(_GridFieldKey.iconUrl)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactUrlField(
                  label: "Icon URL",
                  value: iconUrl,
                  onChanged: (String value) {
                    setState(() {
                      iconUrl = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.fontColor)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Font color",
                  context: context,
                  value: fontColor,
                  onEditTap: () async {
                    final String? picked = await _showFontColorPicker(
                      context,
                      initialFontColor: fontColor.trim().isEmpty ? "dark" : fontColor,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      fontColor = picked;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.background)) ...<Widget>[
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Background",
                  context: context,
                  value: background,
                  onEditTap: () async {
                    final String? picked = await _showBackgroundPicker(
                      context,
                      initialBackground: background.trim().isEmpty ? "transparent" : background,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      background = picked;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasField(_GridFieldKey.numColumns)) ...<Widget>[
                const SizedBox(height: 8),
                _themeDropdownField<int>(
                  label: "Number of Columns",
                  value: numColumns,
                  items: const <int?>[1, 2, 3, 4, 5],
                  toLabel: (int? value) => (value ?? 1).toString(),
                  onChanged: (int? value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      numColumns = value;
                    });
                    onChanged(buildGrid());
                  },
                ),
              ],
              if (hasToggleSection) ...<Widget>[
                const SizedBox(height: 8),
                if (hasField(_GridFieldKey.gridShadow))
                  _compactToggleRow(
                    label: "Grid shadow",
                    value: hasGridShadow,
                    onChanged: (bool value) {
                      setState(() {
                        hasGridShadow = value;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                if (hasField(_GridFieldKey.gridShadow) &&
                    (hasField(_GridFieldKey.gridCornerRadius) ||
                        hasField(_GridFieldKey.childrenShadow) ||
                        hasField(_GridFieldKey.childrenCornerRadius) ||
                        hasField(_GridFieldKey.margins)))
                  const SizedBox(height: 8),
                if (hasField(_GridFieldKey.gridCornerRadius))
                  _compactToggleRow(
                    label: "Grid corner radius",
                    value: !hasOverrideCornerRadius,
                    onChanged: (bool value) {
                      setState(() {
                        hasOverrideCornerRadius = !value;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                if (hasField(_GridFieldKey.childrenShadow) ||
                    hasField(_GridFieldKey.childrenCornerRadius)) ...<Widget>[
                  const SizedBox(height: 8),
                ],
                if (hasField(_GridFieldKey.childrenShadow))
                  _compactToggleRow(
                    label: "Children shadow",
                    value: hasChildrenShadow,
                    onChanged: (bool value) {
                      setState(() {
                        hasChildrenShadow = value;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                if (hasField(_GridFieldKey.childrenShadow) &&
                    hasField(_GridFieldKey.childrenCornerRadius))
                  const SizedBox(height: 8),
                if (hasField(_GridFieldKey.childrenCornerRadius))
                  _compactToggleRow(
                    label: "Children corner radius",
                    value: !hasOverrideChildCornerRadius,
                    onChanged: (bool value) {
                      setState(() {
                        hasOverrideChildCornerRadius = !value;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                if (hasField(_GridFieldKey.margins)) ...<Widget>[
                  const SizedBox(height: 8),
                  _compactMarginEditor(
                    top: marginTop,
                    bottom: marginBottom,
                    left: marginLeft,
                    right: marginRight,
                    onTopChanged: (String value) {
                      setState(() {
                        marginTop = value;
                        hasOverrideMargin = true;
                      });
                      onChanged(buildGrid());
                    },
                    onBottomChanged: (String value) {
                      setState(() {
                        marginBottom = value;
                        hasOverrideMargin = true;
                      });
                      onChanged(buildGrid());
                    },
                    onLeftChanged: (String value) {
                      setState(() {
                        marginLeft = value;
                        hasOverrideMargin = true;
                      });
                      onChanged(buildGrid());
                    },
                    onRightChanged: (String value) {
                      setState(() {
                        marginRight = value;
                        hasOverrideMargin = true;
                      });
                      onChanged(buildGrid());
                    },
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }

  static Widget buildWidgetEditorPanel({
    required BuildContext context,
    required NewHomeScreenBody widget,
    required GridType parentGridType,
    required List<ActivePlugin> plugins,
    required ValueChanged<NewHomeScreenBody> onChanged,
  }) {
    String widgetType = widget.name == WidgetName.divider.name ? "divider" : "widget";
    String name = widget.name;
    String heading = widget.heading;
    String description = widget.description;
    String iconUrl = widget.iconUrl;
    String background = widget.background;
    String fontColor = widget.fontColor;
    String height = (widget.height ?? 40).toString();
    String lineColor = widget.lineColor ?? "dark_grey";
    String lineThickness = (widget.lineThickness ?? 1).toString();
    String flex = (widget.flex ?? 1).toString();
    int iconUrlFieldRefreshToken = 0;
    bool didNormalizePluginName = false;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        final List<String> pluginNamesFromApi = plugins
            .map((ActivePlugin plugin) => plugin.name.trim())
            .where((String nameValue) => nameValue.isNotEmpty)
            .toSet()
            .toList()
          ..sort((String a, String b) => a.toLowerCase().compareTo(b.toLowerCase()));
        final List<String> pluginOptions = <String>["", ...pluginNamesFromApi];
        final bool hasValidPluginName =
            name.trim().isEmpty || pluginNamesFromApi.contains(name.trim());
        NewHomeScreenBody buildWidget({String? forcedWidgetType}) {
          final String activeType = forcedWidgetType ?? widgetType;
          final bool isDivider = activeType == "divider";
          final bool isStaggeredParent = parentGridType == GridType.staggered;
          final double parsedFlex = double.tryParse(flex.trim()) ?? (widget.flex ?? 1);
          final double normalizedFlex = parsedFlex > 0 ? parsedFlex : 1;
          return widget.copyWith(
            name: isDivider ? WidgetName.divider.name : name.trim(),
            heading: heading.trim(),
            description: isDivider ? "" : description.trim(),
            hint: isDivider ? "" : widget.hint,
            iconUrl: isDivider ? "" : iconUrl.trim(),
            background: background.trim().isEmpty ? "transparent" : background.trim(),
            fontColor: fontColor.trim().isEmpty ? "dark" : fontColor.trim(),
            height: isDivider ? (double.tryParse(height.trim()) ?? 40) : null,
            lineColor:
                isDivider ? (lineColor.trim().isEmpty ? "dark_grey" : lineColor.trim()) : null,
            lineThickness: isDivider ? (double.tryParse(lineThickness.trim()) ?? 1) : null,
            flex: isStaggeredParent ? normalizedFlex : null,
          );
        }

        if (!hasValidPluginName && !didNormalizePluginName) {
          didNormalizePluginName = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {
              name = "";
            });
            onChanged(buildWidget());
          });
        }

        final bool isDivider = widgetType == "divider";
        final bool showFlexField = parentGridType == GridType.staggered;
        return _widgetPanelScaffold(
          title: heading.trim().isEmpty ? "Widget" : heading.trim(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _themeDropdownField<String>(
                label: "Widget type",
                value: widgetType,
                items: const <String?>["widget", "divider"],
                toLabel: (String? value) => value == "divider" ? "Divider" : "Widget",
                onChanged: (String? value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    widgetType = value;
                    if (value == "divider") {
                      name = WidgetName.divider.name;
                    } else if (name.trim().isEmpty || name == WidgetName.divider.name) {
                      name = WidgetName.quick_links.name;
                    }
                  });
                  onChanged(buildWidget(forcedWidgetType: value));
                },
              ),
              if (!isDivider) ...<Widget>[
                const SizedBox(height: 8),
                if (pluginOptions.isNotEmpty)
                  _themeDropdownField<String>(
                    label: "Plugin name",
                    value: hasValidPluginName ? name.trim() : "",
                    items: pluginOptions,
                    toLabel: (String? value) {
                      final String normalized = value?.trim() ?? "";
                      if (normalized.isEmpty) {
                        return "None";
                      }
                      return _sentenceCaseFromSnake(normalized);
                    },
                    onChanged: (String? value) {
                      if (value == null) {
                        return;
                      }
                      setState(() {
                        name = value.trim();
                      });
                      onChanged(buildWidget());
                    },
                  )
                else
                  _appBarCompactTextField(
                    fieldKey: const ValueKey<String>("widget-plugin-name"),
                    label: "Plugin name",
                    hint: "Enter plugin name",
                    value: name,
                    onChanged: (String value) {
                      setState(() {
                        name = value;
                      });
                      onChanged(buildWidget());
                    },
                  ),
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("widget-heading"),
                  label: "Heading",
                  hint: "Enter heading",
                  value: heading,
                  onChanged: (String value) {
                    setState(() {
                      heading = value;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                _compactMultilineField(
                  fieldKey: const ValueKey<String>("widget-description"),
                  label: "Description",
                  value: description,
                  hint: "Enter description",
                  onChanged: (String value) {
                    setState(() {
                      description = value;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarCompactUrlField(
                  fieldKey: ValueKey<String>(
                    "widget-icon-url-field-$iconUrlFieldRefreshToken",
                  ),
                  label: "Icon URL",
                  value: iconUrl,
                  onChanged: (String value) {
                    setState(() {
                      iconUrl = value;
                    });
                    onChanged(buildWidget());
                  },
                  onUploadCompleted: (_) {
                    setState(() {
                      iconUrlFieldRefreshToken++;
                    });
                  },
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Font color",
                  context: context,
                  value: fontColor,
                  onEditTap: () async {
                    final String? picked = await _showFontColorPicker(
                      context,
                      initialFontColor: fontColor.trim().isEmpty ? "dark" : fontColor,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      fontColor = picked;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Background",
                  context: context,
                  value: background,
                  onEditTap: () async {
                    final String? picked = await _showBackgroundPicker(
                      context,
                      initialBackground: background.trim().isEmpty ? "transparent" : background,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      background = picked;
                    });
                    onChanged(buildWidget());
                  },
                ),
                if (showFlexField) ...<Widget>[
                  const SizedBox(height: 8),
                  _appBarCompactTextField(
                    fieldKey: const ValueKey<String>("widget-flex"),
                    label: "Flex",
                    hint: "Enter flex",
                    value: flex,
                    inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
                    onChanged: (String value) {
                      setState(() {
                        flex = value;
                      });
                      onChanged(buildWidget());
                    },
                  ),
                ],
              ],
              if (isDivider) ...<Widget>[
                const SizedBox(height: 8),
                _appBarCompactTextField(
                  fieldKey: const ValueKey<String>("divider-heading"),
                  label: "Heading",
                  hint: "Enter heading",
                  value: heading,
                  onChanged: (String value) {
                    setState(() {
                      heading = value;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Font color",
                  context: context,
                  value: fontColor,
                  onEditTap: () async {
                    final String? picked = await _showFontColorPicker(
                      context,
                      initialFontColor: fontColor.trim().isEmpty ? "dark" : fontColor,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      fontColor = picked;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Background",
                  context: context,
                  value: background,
                  onEditTap: () async {
                    final String? picked = await _showBackgroundPicker(
                      context,
                      initialBackground: background.trim().isEmpty ? "transparent" : background,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      background = picked;
                    });
                    onChanged(buildWidget());
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _appBarCompactTextField(
                        fieldKey: const ValueKey<String>("divider-height"),
                        label: "Height",
                        hint: "Enter height",
                        value: height,
                        inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
                        onChanged: (String value) {
                          setState(() {
                            height = value;
                          });
                          onChanged(buildWidget());
                        },
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: _appBarCompactTextField(
                        fieldKey: const ValueKey<String>("divider-line-thickness"),
                        label: "Line thickness",
                        hint: "Enter line thickness",
                        value: lineThickness,
                        inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
                        onChanged: (String value) {
                          setState(() {
                            lineThickness = value;
                          });
                          onChanged(buildWidget());
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _appBarColorPickerRow(
                  label: "Line colour",
                  context: context,
                  value: lineColor,
                  onEditTap: () async {
                    final String? picked = await _showBackgroundPicker(
                      context,
                      initialBackground: lineColor.trim().isEmpty ? "dark_grey" : lineColor,
                      allowImageOption: false,
                    );
                    if (picked == null) {
                      return;
                    }
                    setState(() {
                      lineColor = picked;
                    });
                    onChanged(buildWidget());
                  },
                ),
                if (showFlexField) ...<Widget>[
                  const SizedBox(height: 8),
                  _appBarCompactTextField(
                    fieldKey: const ValueKey<String>("divider-flex"),
                    label: "Flex",
                    hint: "Enter flex",
                    value: flex,
                    inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
                    onChanged: (String value) {
                      setState(() {
                        flex = value;
                      });
                      onChanged(buildWidget());
                    },
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }

  static Widget _themePanelScaffold({required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          margin: const EdgeInsets.all(0),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F7),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Row(
            children: <Widget>[
              Icon(Icons.space_dashboard_outlined, size: 16, color: Color(0xFF667085)),
              SizedBox(width: 4),
              Text(
                "Theme",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 20 / 14,
                  color: Color(0xFF101828),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: child,
          ),
        ),
      ],
    );
  }

  static Widget _appBarPanelScaffold({required Widget child}) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                children: <Widget>[
                  Icon(Icons.menu, size: 16, color: Color(0xFF667085)),
                  SizedBox(width: 4),
                  Text(
                    "App bar",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 20 / 14,
                      color: Color(0xFF101828),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _floatingWidgetPanelScaffold({required Widget child}) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                children: <Widget>[
                  Icon(Icons.smart_button_outlined, size: 16, color: Color(0xFF667085)),
                  SizedBox(width: 4),
                  Text(
                    "Floating widget",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 20 / 14,
                      color: Color(0xFF101828),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _miniToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: 36,
        height: 20,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? const Color(0xFFAE1E57) : const Color(0xFFD0D5DD),
          borderRadius: BorderRadius.circular(12),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: Color(0x1A101828),
                  offset: Offset(0, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _appBarCompactTextField({
    required String label,
    required String hint,
    required String value,
    required ValueChanged<String> onChanged,
    Key? fieldKey,
    bool showInfoIcon = false,
    bool showMandatoryAsterisk = false,
    List<TextInputFormatter>? inputFormatters,
    TextEditingController? controller,
    String? infoTooltip,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 18 / 12,
                color: Color(0xFF344054),
              ),
            ),
            if (showMandatoryAsterisk)
              const Text(
                " *",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 18 / 12,
                  color: Color(0xFFD92D20),
                ),
              ),
            if (showInfoIcon) ...<Widget>[
              const SizedBox(width: 2),
              if (infoTooltip != null && infoTooltip.trim().isNotEmpty)
                Tooltip(
                  message: infoTooltip,
                  child: const Icon(Icons.info_outline, size: 14, color: Color(0xFF667085)),
                )
              else
                const Icon(Icons.info_outline, size: 14, color: Color(0xFF667085)),
            ],
          ],
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 28,
          child: TextFormField(
            key: fieldKey,
            controller: controller,
            initialValue: controller == null ? value : null,
            onChanged: onChanged,
            inputFormatters: inputFormatters,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 18 / 12,
              color: Color(0xFF101828),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 18 / 12,
                color: Color(0xFF667085),
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              fillColor: Colors.white,
              filled: true,
            ),
          ),
        ),
      ],
    );
  }

  static Widget _appBarCompactUrlField({
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    bool showInfoIcon = false,
    bool showMandatoryAsterisk = false,
    String? infoTooltip,
    Key? fieldKey,
    ValueChanged<String>? onUploadCompleted,
  }) {
    return _HomeBuilderCompactUrlField(
      label: label,
      value: value,
      onChanged: onChanged,
      showInfoIcon: showInfoIcon,
      showMandatoryAsterisk: showMandatoryAsterisk,
      infoTooltip: infoTooltip,
      fieldKey: fieldKey,
      onUploadCompleted: onUploadCompleted,
      uploadAction: _pickAndUploadIconUrl,
    );
  }

  static Future<String?> _pickAndUploadIconUrl() async {
    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: <String>["png", "jpg", "jpeg", "svg"],
      );
      if (file == null) {
        return null;
      }
      final String fileName = file.name.trim();
      final int dotIndex = fileName.lastIndexOf(".");
      final String extension = dotIndex == -1 ? "" : fileName.substring(dotIndex + 1).toLowerCase();
      const Set<String> supportedExtensions = <String>{"png", "jpg", "jpeg", "svg"};
      if (!supportedExtensions.contains(extension)) {
        return null;
      }
      final Uint8List bytes = await file.readAsBytes();
      if (bytes.isEmpty) {
        return null;
      }
      final String baseUrl = SharpsellPreference().getConfig()?.baseUrl ?? "";
      if (baseUrl.isEmpty) {
        return null;
      }
      final String fallbackName = "icon_${DateTime.now().millisecondsSinceEpoch}.png";
      final String resolvedFileName = fileName.isEmpty ? fallbackName : fileName;
      final Uri uri = Uri.parse("$baseUrl${RestClient.s3}");
      final http.Response response = await http.post(
        uri,
        headers: <String, String>{
          'Accept': "*/*",
          'Connection': 'keep-alive',
          'X-File-Name': resolvedFileName,
        },
        body: bytes,
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
      }
      final dynamic decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }
      final CommonResponse uploadResponse = CommonResponse.fromJson(decoded);
      final String? url = uploadResponse.data;
      if (uploadResponse.success != true || url == null || url.isEmpty) {
        return null;
      }
      return url;
    } catch (_) {
      return null;
    }
  }

  static Widget _appBarColorPickerRow({
    required String label,
    required BuildContext context,
    required String value,
    required VoidCallback onEditTap,
    bool showInfoIcon = false,
    String? infoTooltip,
    String backgroundUrlLabel = "Image URL",
    Widget? leadingPreview,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 18 / 12,
                      color: Color(0xFF344054),
                    ),
                  ),
                  if (showInfoIcon) ...<Widget>[
                    const SizedBox(width: 2),
                    if (infoTooltip != null && infoTooltip.trim().isNotEmpty)
                      Tooltip(
                        message: infoTooltip,
                        child: const Icon(Icons.info_outline, size: 14, color: Color(0xFF667085)),
                      )
                    else
                      const Icon(Icons.info_outline, size: 14, color: Color(0xFF667085)),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFFD0D5DD)),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x0D101828),
                      offset: Offset(0, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  children: <Widget>[
                    leadingPreview ??
                        _backgroundPreviewDot(
                          context,
                          value,
                        ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _appBarColorSummary(
                          value,
                          isFontColor: label.toLowerCase().contains("font"),
                          backgroundUrlLabel: backgroundUrlLabel,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 18 / 12,
                          color: Color(0xFF667085),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        _appBarTrailingIconButton(icon: Icons.edit_outlined, onTap: onEditTap),
      ],
    );
  }

  static Widget _backgroundPreviewDot(BuildContext context, String value) {
    final String trimmed = value.trim();
    final String type = _detectBackgroundType(trimmed);
    if (type == "url") {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFD0D5DD)),
          ),
          child: ConfigurableImage(
            imageName: trimmed,
            boxFit: BoxFit.cover,
          ),
        ),
      );
    }
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: BackgroundHelper.getColor(
          trimmed.isEmpty ? "transparent" : trimmed,
          context,
        ),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD0D5DD)),
      ),
    );
  }

  static Widget _appBarBackButtonToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _miniToggle(value: value, onChanged: onChanged),
        const SizedBox(width: 8),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "Show back button",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 18 / 12,
                  color: Color(0xFF344054),
                ),
              ),
              Text(
                "Applicable for SDKs. Shows a back button to return to the parent app",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 18 / 12,
                  color: Color(0xFF475467),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Widget _floatingWidgetEnableToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: <Widget>[
        _miniToggle(value: value, onChanged: onChanged),
        const SizedBox(width: 8),
        const Text(
          "Enable floating widget",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 18 / 12,
            color: Color(0xFF344054),
          ),
        ),
      ],
    );
  }

  static Widget _appBarTrailingIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFD0D5DD)),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x0D101828),
              offset: Offset(0, 1),
              blurRadius: 2,
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF667085)),
      ),
    );
  }

  static String _extractProfileIconUrl(List<Action> actions) {
    for (final Action action in actions) {
      if (action.plugin == WidgetName.profile) {
        return action.iconUrl;
      }
    }
    return "";
  }

  static List<Action> _upsertProfileIconAction(
    List<Action> actions,
    String profileIconUrl,
  ) {
    final List<Action> updated = actions.map((Action action) => action.copyWith()).toList();
    final int index = updated.indexWhere((Action action) => action.plugin == WidgetName.profile);
    if (index >= 0) {
      updated[index] = updated[index].copyWith(iconUrl: profileIconUrl);
      return updated;
    }
    if (profileIconUrl.isEmpty) {
      return updated;
    }
    updated.add(Action(iconUrl: profileIconUrl, plugin: WidgetName.profile));
    return updated;
  }

  static String _appBarColorSummary(
    String value, {
    required bool isFontColor,
    String backgroundUrlLabel = "Image URL",
  }) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return isFontColor ? "Dark" : "Transparent";
    }
    if (isFontColor) {
      final String type = _detectFontColorType(trimmed);
      if (type == "theme") {
        return _titleCase(_normalizeThemeFontColorValue(trimmed));
      }
      if (type == "gradient" && trimmed.startsWith("g-")) {
        return "G-${trimmed.substring(2)}";
      }
      return trimmed;
    }
    final String type = _detectBackgroundType(trimmed);
    if (type == "theme") {
      return _titleCase(_normalizeThemeBackgroundValue(trimmed));
    }
    if (type == "gradient" && trimmed.startsWith("g-")) {
      return "G-${trimmed.substring(2)}";
    }
    if (type == "url") {
      return backgroundUrlLabel;
    }
    return trimmed;
  }

  static Widget _tabPanelScaffold({
    required String title,
    required Widget child,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.tab_unselected_outlined, size: 16, color: Color(0xFF667085)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 20 / 14,
                        color: Color(0xFF101828),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _gridPanelScaffold({
    required String title,
    required Widget child,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.grid_4x4, size: 16, color: Color(0xFF667085)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 20 / 14,
                        color: Color(0xFF101828),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _widgetPanelScaffold({
    required String title,
    required Widget child,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.widgets_outlined, size: 16, color: Color(0xFF667085)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 20 / 14,
                        color: Color(0xFF101828),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _compactMultilineField({
    required String label,
    required String value,
    required String hint,
    required ValueChanged<String> onChanged,
    Key? fieldKey,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 18 / 12,
            color: Color(0xFF344054),
          ),
        ),
        const SizedBox(height: 2),
        TextFormField(
          key: fieldKey,
          initialValue: value,
          onChanged: onChanged,
          maxLines: 2,
          minLines: 2,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 18 / 12,
            color: Color(0xFF101828),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 18 / 12,
              color: Color(0xFF667085),
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            fillColor: Colors.white,
            filled: true,
          ),
        ),
      ],
    );
  }

  static Widget _gridTypeCompactField({
    required BuildContext context,
    required GridType value,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          "Grid type",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 18 / 12,
            color: Color(0xFF344054),
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 28,
          child: DropdownButtonFormField<String>(
            initialValue: value.name,
            isDense: true,
            icon: const Icon(Icons.keyboard_arrow_down, size: 20, color: Color(0xFF667085)),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              fillColor: Colors.white,
              filled: true,
            ),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 18 / 12,
              color: Color(0xFF101828),
            ),
            items: GridType.values
                .map(
                  (GridType type) => DropdownMenuItem<String>(
                    value: type.name,
                    child: Text(_titleCase(type.name)),
                  ),
                )
                .toList(),
            onChanged: (String? selected) {
              if (selected == null) {
                return;
              }
              onChanged(selected);
            },
          ),
        ),
      ],
    );
  }

  static Widget _compactToggleRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: <Widget>[
        _miniToggle(value: value, onChanged: onChanged),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 18 / 12,
              color: Color(0xFF344054),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _compactMarginEditor({
    required String top,
    required String bottom,
    required String left,
    required String right,
    required ValueChanged<String> onTopChanged,
    required ValueChanged<String> onBottomChanged,
    required ValueChanged<String> onLeftChanged,
    required ValueChanged<String> onRightChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              "Grid Margins",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 18 / 12,
                color: Color(0xFF344054),
              ),
            ),
            SizedBox(width: 2),
            Tooltip(
              message: "External spacing around this grid. Avoid using negative spacing",
              child: Icon(
                Icons.info_outline,
                size: 14,
                color: Color(0xFF667085),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              child: _compactIconNumberField(
                icon: Icons.chevron_left,
                value: left,
                onChanged: onLeftChanged,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _compactIconNumberField(
                icon: Icons.expand_less,
                value: top,
                onChanged: onTopChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              child: _compactIconNumberField(
                icon: Icons.chevron_right,
                value: right,
                onChanged: onRightChanged,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _compactIconNumberField(
                icon: Icons.expand_more,
                value: bottom,
                onChanged: onBottomChanged,
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Widget _compactIconNumberField({
    required IconData icon,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return TextFormField(
      initialValue: value,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 18 / 12,
        color: Color(0xFF101828),
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        prefixIcon: Icon(icon, size: 20, color: const Color(0xFF667085)),
        prefixIconConstraints: const BoxConstraints(minWidth: 30, minHeight: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
        ),
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }

  static List<NewHomeScreenBody> _normalizeHighlightsWidgets(
    List<NewHomeScreenBody> widgets, {
    required String heading,
    required String tags,
    required String fontColor,
    required String background,
  }) {
    NewHomeScreenBody? highlightsWidget;
    for (final NewHomeScreenBody body in widgets) {
      if (body.name == WidgetName.highlights.name) {
        highlightsWidget = NewHomeScreenBody.fromJson(body.toJson());
        break;
      }
    }
    if (highlightsWidget == null) {
      highlightsWidget = NewHomeScreenBody(
        background: "white",
        description: "",
        fontColor: "dark",
        heading: "New updates",
        hint: "",
        iconUrl: "",
        name: WidgetName.highlights.name,
      );
    }
    highlightsWidget = highlightsWidget.copyWith(
      heading: heading,
      tags: tags,
      fontColor: fontColor,
      background: background,
    );
    return <NewHomeScreenBody>[highlightsWidget];
  }

  static String _initialGridTagsValue(HomeScreenGrid grid) {
    if (grid.gridType != GridType.banners && grid.gridType != GridType.highlights) {
      return grid.name ?? "";
    }
    final String targetName =
        grid.gridType == GridType.banners ? WidgetName.banners.name : WidgetName.highlights.name;
    for (final NewHomeScreenBody body in grid.widgets) {
      if (body.name == targetName) {
        return body.tags;
      }
    }
    if (grid.widgets.isNotEmpty) {
      return grid.widgets.first.tags;
    }
    return grid.name ?? "";
  }

  static List<NewHomeScreenBody> _normalizeBannersWidgets(
    List<NewHomeScreenBody> widgets, {
    required String heading,
    required String tags,
    required String background,
  }) {
    NewHomeScreenBody? bannersWidget;
    for (final NewHomeScreenBody body in widgets) {
      if (body.name == WidgetName.banners.name) {
        bannersWidget = NewHomeScreenBody.fromJson(body.toJson());
        break;
      }
    }
    if (bannersWidget == null) {
      bannersWidget = NewHomeScreenBody(
        background: "",
        description: "",
        fontColor: "",
        heading: "",
        hint: "",
        iconUrl: "",
        name: WidgetName.banners.name,
        tags: "",
      );
    }
    bannersWidget = bannersWidget.copyWith(
      heading: heading,
      tags: tags,
      background: background,
    );
    return <NewHomeScreenBody>[bannersWidget];
  }

  static List<NewHomeScreenBody> _normalizeLaunchpadWidgets(
    List<NewHomeScreenBody> widgets, {
    required String heading,
    required String iconUrl,
    required String fontColor,
    required String background,
  }) {
    NewHomeScreenBody? launchpadWidget;
    for (final NewHomeScreenBody body in widgets) {
      if (body.name == WidgetName.launchpad.name) {
        launchpadWidget = NewHomeScreenBody.fromJson(body.toJson());
        break;
      }
    }
    if (launchpadWidget == null) {
      launchpadWidget = NewHomeScreenBody(
        background: "primary_light",
        description: "",
        fontColor: "light",
        heading: "My learning",
        hint: "",
        iconUrl:
            "https://cdn-sharpsell-design-dev.enparadigmtech.com/smartsell/s3_utility/cndrsvabLearning.png",
        name: WidgetName.launchpad.name,
        tags: "",
      );
    }
    launchpadWidget = launchpadWidget.copyWith(
      heading: heading,
      iconUrl: iconUrl,
      fontColor: fontColor,
      background: background,
    );
    return <NewHomeScreenBody>[launchpadWidget];
  }

  static Widget _themeSectionLabel(String value, {String? infoTooltip}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 18 / 12,
            color: Color(0xFF344054),
          ),
        ),
        if (infoTooltip != null && infoTooltip.trim().isNotEmpty) ...<Widget>[
          const SizedBox(width: 2),
          Tooltip(
            message: infoTooltip,
            child: const Icon(
              Icons.info_outline,
              size: 14,
              color: Color(0xFF667085),
            ),
          ),
        ],
      ],
    );
  }

  static Widget _themeCompactNumberInput({
    required IconData icon,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return SizedBox(
      height: 28,
      child: TextFormField(
        initialValue: value,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: <TextInputFormatter>[_strictNumericFormatter],
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 18 / 12,
          color: Color(0xFF101828),
        ),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          prefixIcon: Icon(icon, size: 20, color: const Color(0xFF667085)),
          prefixIconConstraints: const BoxConstraints(minWidth: 28, minHeight: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
          ),
          fillColor: Colors.white,
          filled: true,
        ),
      ),
    );
  }

  static Widget _themeDropdownField<T>({
    required String label,
    required T? value,
    required List<T?> items,
    required String Function(T? value) toLabel,
    required ValueChanged<T?> onChanged,
    String? infoTooltip,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 18 / 12,
                color: Color(0xFF344054),
              ),
            ),
            if (infoTooltip != null && infoTooltip.trim().isNotEmpty) ...<Widget>[
              const SizedBox(width: 2),
              Tooltip(
                message: infoTooltip,
                child: const Icon(
                  Icons.info_outline,
                  size: 14,
                  color: Color(0xFF667085),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 2),
        DropdownButtonFormField<T>(
          initialValue: value,
          isDense: true,
          icon: const Icon(Icons.keyboard_arrow_down, size: 20, color: Color(0xFF667085)),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
            ),
            fillColor: Colors.white,
            filled: true,
          ),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 18 / 12,
            color: Color(0xFF101828),
          ),
          items: items
              .map(
                (T? item) => DropdownMenuItem<T>(
                  value: item,
                  child: Text(toLabel(item)),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  static String _titleCase(String value) {
    if (value.isEmpty) {
      return value;
    }
    final List<String> words = value.split('_');
    return words
        .map(
          (String word) => word.isEmpty ? word : "${word[0].toUpperCase()}${word.substring(1)}",
        )
        .join(' ');
  }

  static String _sentenceCaseFromSnake(String value) {
    final String normalized = value.trim().replaceAll('_', ' ').toLowerCase();
    if (normalized.isEmpty) {
      return normalized;
    }
    return "${normalized[0].toUpperCase()}${normalized.substring(1)}";
  }

  static Widget _field({
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    Key? fieldKey,
    Widget? trailing,
  }) {
    final Widget textField = Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SharpsellTextField(
        key: fieldKey ?? ValueKey('home-builder-$label'),
        headerInfo: HeaderInfo(headingText: label),
        hintText: "Enter $label",
        initialValue: value,
        enableDebounce: true,
        onTextChanged: (String text, bool _) => onChanged(text),
      ),
    );
    if (trailing == null) {
      return textField;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(child: textField),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(top: 26),
            child: trailing,
          ),
        ],
      ),
    );
  }

  static const List<String> _backgroundThemeValues = <String>[
    "transparent",
    "white",
    "black",
    "dark_grey",
    "light_grey",
    "primary_light",
    "primary_dark",
    "accent_light",
    "accent_dark",
    "secondary_light",
    "secondary_dark",
    "brand_primary_light",
    "brand_primary_dark",
    "brand_secondary_light",
    "brand_secondary_dark",
    "brand_tertiary_light",
    "brand_tertiary_dark",
    "font_color_light",
    "font_color_dark",
    "light",
    "dark",
  ];

  static const List<String> _fontColorThemeValues = <String>[
    "white",
    "black",
    "dark_grey",
    "light_grey",
    "primary_light",
    "primary_dark",
    "accent_light",
    "accent_dark",
    "secondary_light",
    "secondary_dark",
    "brand_primary_light",
    "brand_primary_dark",
    "brand_secondary_light",
    "brand_secondary_dark",
    "brand_tertiary_light",
    "brand_tertiary_dark",
    "font_color_light",
    "font_color_dark",
    "light",
    "dark",
  ];

  static const List<String> _gradientDirections = <String>[
    "LR",
    "RL",
    "TB",
    "BT",
    "TLBR",
    "TRBL",
    "BLTR",
    "BRTL",
  ];

  static const List<String> _headingAlignmentValues = <String>["left", "center", "right"];

  static String _detectBackgroundType(String background) {
    final String value = background.trim();
    if (value.startsWith("http://") || value.startsWith("https://")) {
      return "url";
    }
    if (value.startsWith("#")) {
      return "hex";
    }
    if (value.startsWith("G-")) {
      return "gradient";
    }
    return "theme";
  }

  static String _normalizeHeadingAlignmentValue(String value) {
    final String normalized = value.trim().toLowerCase();
    if (_headingAlignmentValues.contains(normalized)) {
      return normalized;
    }
    return "left";
  }

  static Map<String, String> _parseBackgroundInput(String background) {
    final String type = _detectBackgroundType(background);
    final Map<String, String> parsed = <String, String>{"type": type};
    if (type == "theme") {
      parsed["theme"] = _normalizeThemeBackgroundValue(background);
      return parsed;
    }
    if (type == "hex") {
      parsed["hex"] = background.trim();
      return parsed;
    }
    if (type == "url") {
      parsed["url"] = background.trim();
      return parsed;
    }
    final String raw = background.length > 2 ? background.substring(2) : "";
    final List<String> parts = raw.split("-");
    parsed["g1"] = parts.isNotEmpty && parts[0].isNotEmpty ? parts[0] : "white";
    parsed["g2"] = parts.length > 1 && parts[1].isNotEmpty ? parts[1] : "black";
    parsed["gd"] = parts.length > 2 && parts[2].isNotEmpty ? parts[2].toUpperCase() : "LR";
    return parsed;
  }

  static String _normalizeThemeBackgroundValue(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return "transparent";
    }
    final String normalized = trimmed.toLowerCase().replaceAll("_", "");
    for (final String allowed in _backgroundThemeValues) {
      if (allowed.toLowerCase().replaceAll("_", "") == normalized) {
        return allowed;
      }
    }
    return "transparent";
  }

  static String _normalizeThemeFontColorValue(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return "dark";
    }
    final String normalized = trimmed.toLowerCase().replaceAll("_", "");
    for (final String allowed in _fontColorThemeValues) {
      if (allowed.toLowerCase().replaceAll("_", "") == normalized) {
        return allowed;
      }
    }
    return "dark";
  }

  static String _detectFontColorType(String fontColor) {
    final String value = fontColor.trim();
    if (value.startsWith("#")) {
      return "hex";
    }
    if (value.startsWith("G-")) {
      return "gradient";
    }
    return "theme";
  }

  static Map<String, String> _parseFontColorInput(String fontColor) {
    final String type = _detectFontColorType(fontColor);
    final Map<String, String> parsed = <String, String>{"type": type};
    if (type == "theme") {
      parsed["theme"] = _normalizeThemeFontColorValue(fontColor);
      return parsed;
    }
    if (type == "hex") {
      parsed["hex"] = fontColor.trim();
      return parsed;
    }
    final String raw = fontColor.length > 2 ? fontColor.substring(2) : "";
    final List<String> parts = raw.split("-");
    parsed["g1"] = parts.isNotEmpty && parts[0].isNotEmpty ? parts[0] : "white";
    parsed["g2"] = parts.length > 1 && parts[1].isNotEmpty ? parts[1] : "black";
    parsed["gd"] = parts.length > 2 && parts[2].isNotEmpty ? parts[2].toUpperCase() : "LR";
    return parsed;
  }

  static String _composeFontColor({
    required String type,
    required String themeColor,
    required String hexColor,
    required String gradientColor1,
    required String gradientColor2,
    required String gradientDirection,
  }) {
    switch (type) {
      case "hex":
        return hexColor.trim().isEmpty ? "#000000" : hexColor.trim();
      case "gradient":
        final String c1 = gradientColor1.trim().isEmpty ? "white" : gradientColor1.trim();
        final String c2 = gradientColor2.trim().isEmpty ? "black" : gradientColor2.trim();
        final String direction =
            gradientDirection.trim().isEmpty ? "LR" : gradientDirection.trim().toUpperCase();
        return "G-$c1-$c2-$direction";
      case "theme":
      default:
        return _normalizeThemeFontColorValue(themeColor);
    }
  }

  static String _composeBackground({
    required String type,
    required String themeBackground,
    required String hexBackground,
    required String gradientColor1,
    required String gradientColor2,
    required String gradientDirection,
    required String imageBackground,
  }) {
    switch (type) {
      case "hex":
        return hexBackground.trim().isEmpty ? "#FFFFFF" : hexBackground.trim();
      case "gradient":
        final String c1 = gradientColor1.trim().isEmpty ? "white" : gradientColor1.trim();
        final String c2 = gradientColor2.trim().isEmpty ? "black" : gradientColor2.trim();
        final String direction =
            gradientDirection.trim().isEmpty ? "LR" : gradientDirection.trim().toUpperCase();
        return "G-$c1-$c2-$direction";
      case "url":
        return imageBackground.trim();
      case "theme":
      default:
        return themeBackground.trim().isEmpty ? "transparent" : themeBackground.trim();
    }
  }

  static Future<String?> _showBackgroundPicker(
    BuildContext context, {
    required String initialBackground,
    bool allowImageOption = true,
  }) async {
    String selectedBackground =
        initialBackground.trim().isEmpty ? "transparent" : initialBackground;
    String selectedType = _detectBackgroundType(selectedBackground);
    if (!allowImageOption && selectedType == "url") {
      selectedType = "theme";
    }
    final Map<String, String> parsed = _parseBackgroundInput(selectedBackground);
    String themeBackground = _normalizeThemeBackgroundValue(parsed["theme"] ?? "transparent");
    String hexBackground = parsed["hex"] ?? "#FFFFFF";
    Color hexBackgroundColor = _safeHexToColor(hexBackground, fallback: Colors.white);
    String gradientColor1 = parsed["g1"] ?? "white";
    String gradientColor2 = parsed["g2"] ?? "black";
    String gradientDirection = parsed["gd"] ?? "LR";
    String imageBackground = parsed["url"] ?? "";

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, void Function(void Function()) setState) {
            void syncBackground() {
              selectedBackground = _composeBackground(
                type: selectedType,
                themeBackground: themeBackground,
                hexBackground: hexBackground,
                gradientColor1: gradientColor1,
                gradientColor2: gradientColor2,
                gradientDirection: gradientDirection,
                imageBackground: imageBackground,
              );
            }

            return AlertDialog(
              title: const Text("Background Picker"),
              content: SizedBox(
                width: 520,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          _typeChip(
                            label: "Theme",
                            selected: selectedType == "theme",
                            onTap: () {
                              setState(() {
                                selectedType = "theme";
                                syncBackground();
                              });
                            },
                          ),
                          _typeChip(
                            label: "Hex",
                            selected: selectedType == "hex",
                            onTap: () {
                              setState(() {
                                selectedType = "hex";
                                syncBackground();
                              });
                            },
                          ),
                          _typeChip(
                            label: "Gradient",
                            selected: selectedType == "gradient",
                            onTap: () {
                              setState(() {
                                selectedType = "gradient";
                                syncBackground();
                              });
                            },
                          ),
                          if (allowImageOption)
                            _typeChip(
                              label: "Image",
                              selected: selectedType == "url",
                              onTap: () {
                                setState(() {
                                  selectedType = "url";
                                  syncBackground();
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (selectedType == "theme")
                        DropdownButtonFormField<String>(
                          initialValue: themeBackground,
                          items: _backgroundThemeValues.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(_sentenceCaseFromSnake(value)),
                            );
                          }).toList(),
                          onChanged: (String? value) {
                            if (value == null) return;
                            setState(() {
                              themeBackground = value;
                              syncBackground();
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Theme Color",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      if (selectedType == "hex")
                        _hexColorEditor(
                          label: "Hex Color",
                          hexValue: hexBackground,
                          colorValue: hexBackgroundColor,
                          onHexChanged: (String value) {
                            setState(() {
                              hexBackground = value;
                              hexBackgroundColor =
                                  _safeHexToColor(value, fallback: hexBackgroundColor);
                              syncBackground();
                            });
                          },
                          onColorChanged: (Color value) {
                            setState(() {
                              hexBackgroundColor = value;
                              hexBackground = _colorToHex(value);
                              syncBackground();
                            });
                          },
                        ),
                      if (selectedType == "gradient") ...<Widget>[
                        _field(
                          fieldKey: const ValueKey<String>("gradient-color-1"),
                          label: "Gradient Color 1",
                          value: gradientColor1,
                          onChanged: (String value) {
                            setState(() {
                              gradientColor1 = value;
                              syncBackground();
                            });
                          },
                        ),
                        _field(
                          fieldKey: const ValueKey<String>("gradient-color-2"),
                          label: "Gradient Color 2",
                          value: gradientColor2,
                          onChanged: (String value) {
                            setState(() {
                              gradientColor2 = value;
                              syncBackground();
                            });
                          },
                        ),
                        DropdownButtonFormField<String>(
                          initialValue: gradientDirection,
                          items: _gradientDirections.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? value) {
                            if (value == null) return;
                            setState(() {
                              gradientDirection = value;
                              syncBackground();
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Direction",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                      if (selectedType == "url")
                        _field(
                          fieldKey: const ValueKey<String>("image-url"),
                          label: "Image URL",
                          value: imageBackground,
                          onChanged: (String value) {
                            setState(() {
                              imageBackground = value;
                              syncBackground();
                            });
                          },
                        ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Preview",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration:
                              (BackgroundHelper.getDecoration(selectedBackground, context) ??
                                      BoxDecoration(color: Colors.transparent))
                                  .copyWith(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: <Widget>[
                SharpsellButton(
                  label: 'Cancel',
                  hierarchy: ButtonHierarchy.grey,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                SharpsellButton(
                  label: 'Apply',
                  hierarchy: ButtonHierarchy.filled,
                  onPressed: () => Navigator.of(context).pop(selectedBackground),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static Future<String?> _showFontColorPicker(
    BuildContext context, {
    required String initialFontColor,
  }) async {
    String selectedFontColor = initialFontColor.trim().isEmpty ? "dark" : initialFontColor;
    String selectedType = _detectFontColorType(selectedFontColor);
    final Map<String, String> parsed = _parseFontColorInput(selectedFontColor);
    if (selectedType == "gradient") {
      // Font color picker does not support gradient selection.
      selectedType = "theme";
    }
    String themeColor = _normalizeThemeFontColorValue(parsed["theme"] ?? "dark");
    String hexColor = parsed["hex"] ?? "#000000";
    Color hexColorValue = _safeHexToColor(hexColor, fallback: Colors.black);
    String gradientColor1 = parsed["g1"] ?? "white";
    String gradientColor2 = parsed["g2"] ?? "black";
    String gradientDirection = parsed["gd"] ?? "LR";

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, void Function(void Function()) setState) {
            void syncColor() {
              selectedFontColor = _composeFontColor(
                type: selectedType,
                themeColor: themeColor,
                hexColor: hexColor,
                gradientColor1: gradientColor1,
                gradientColor2: gradientColor2,
                gradientDirection: gradientDirection,
              );
            }

            return AlertDialog(
              title: const Text("Font Color Picker"),
              content: SizedBox(
                width: 520,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          _typeChip(
                            label: "Theme",
                            selected: selectedType == "theme",
                            onTap: () {
                              setState(() {
                                selectedType = "theme";
                                syncColor();
                              });
                            },
                          ),
                          _typeChip(
                            label: "Hex",
                            selected: selectedType == "hex",
                            onTap: () {
                              setState(() {
                                selectedType = "hex";
                                syncColor();
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (selectedType == "theme")
                        DropdownButtonFormField<String>(
                          initialValue: themeColor,
                          items: _fontColorThemeValues.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(_sentenceCaseFromSnake(value)),
                            );
                          }).toList(),
                          onChanged: (String? value) {
                            if (value == null) return;
                            setState(() {
                              themeColor = value;
                              syncColor();
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Theme Color",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      if (selectedType == "hex")
                        _hexColorEditor(
                          label: "Hex Color",
                          hexValue: hexColor,
                          colorValue: hexColorValue,
                          onHexChanged: (String value) {
                            setState(() {
                              hexColor = value;
                              hexColorValue = _safeHexToColor(value, fallback: hexColorValue);
                              syncColor();
                            });
                          },
                          onColorChanged: (Color value) {
                            setState(() {
                              hexColorValue = value;
                              hexColor = _colorToHex(value);
                              syncColor();
                            });
                          },
                        ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Preview",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 140,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            "Sample Text",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: BackgroundHelper.getColor(selectedFontColor, context),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: <Widget>[
                SharpsellButton(
                  label: 'Cancel',
                  hierarchy: ButtonHierarchy.grey,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                SharpsellButton(
                  label: 'Apply',
                  hierarchy: ButtonHierarchy.filled,
                  onPressed: () => Navigator.of(context).pop(selectedFontColor),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static Widget _typeChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }

  static Widget _hexColorEditor({
    required String label,
    required String hexValue,
    required Color colorValue,
    required ValueChanged<String> onHexChanged,
    required ValueChanged<Color> onColorChanged,
  }) {
    final HSVColor hsv = HSVColor.fromColor(colorValue);
    final double saturation = hsv.saturation.clamp(0.0, 1.0);
    final double value = hsv.value.clamp(0.0, 1.0);
    final double alpha = (colorValue.a).clamp(0.0, 1.0);
    final int rgbR = (colorValue.r * 255).round().clamp(0, 255);
    final int rgbG = (colorValue.g * 255).round().clamp(0, 255);
    final int rgbB = (colorValue.b * 255).round().clamp(0, 255);
    const double pickerSize = 300;

    Color colorFromSV(double nextSaturation, double nextValue) {
      return HSVColor.fromAHSV(
        alpha,
        hsv.hue,
        nextSaturation.clamp(0.0, 1.0),
        nextValue.clamp(0.0, 1.0),
      ).toColor();
    }

    Color colorFromHue(double nextHue) {
      final double effectiveSaturation = saturation == 0 ? 1.0 : saturation;
      return HSVColor.fromAHSV(
        alpha,
        nextHue.clamp(0.0, 360.0),
        effectiveSaturation,
        value,
      ).toColor();
    }

    Color colorFromAlpha(double nextAlpha) {
      return HSVColor.fromAHSV(
        nextAlpha.clamp(0.0, 1.0),
        hsv.hue,
        saturation,
        value,
      ).toColor();
    }

    Widget sliderTrack({
      required List<Color> colors,
      required double progress,
      required ValueChanged<double> onChanged,
    }) {
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          final double thumbX = (progress.clamp(0.0, 1.0) * width).clamp(0.0, width);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanDown: (DragDownDetails details) {
              final double p = (details.localPosition.dx / width).clamp(0.0, 1.0);
              onChanged(p);
            },
            onPanUpdate: (DragUpdateDetails details) {
              final double p = (details.localPosition.dx / width).clamp(0.0, 1.0);
              onChanged(p);
            },
            child: SizedBox(
              height: 18,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Container(
                    height: 14,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: const Color(0xFFD0D5DD)),
                      gradient: LinearGradient(colors: colors),
                    ),
                  ),
                  Positioned(
                    left: thumbX - 7,
                    top: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: const Color(0xFF98A2B3)),
                        boxShadow: const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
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
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFEAECF0)),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Text(
                    "Solid",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101828),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.expand_more, size: 18, color: Color(0xFF667085)),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (TapDownDetails details) {
                  final double s = (details.localPosition.dx / pickerSize).clamp(0.0, 1.0);
                  final double v = (1 - (details.localPosition.dy / pickerSize)).clamp(0.0, 1.0);
                  onColorChanged(colorFromSV(s, v));
                },
                onPanDown: (DragDownDetails details) {
                  final double s = (details.localPosition.dx / pickerSize).clamp(0.0, 1.0);
                  final double v = (1 - (details.localPosition.dy / pickerSize)).clamp(0.0, 1.0);
                  onColorChanged(colorFromSV(s, v));
                },
                onPanUpdate: (DragUpdateDetails details) {
                  final double s = (details.localPosition.dx / pickerSize).clamp(0.0, 1.0);
                  final double v = (1 - (details.localPosition.dy / pickerSize)).clamp(0.0, 1.0);
                  onColorChanged(colorFromSV(s, v));
                },
                child: SizedBox(
                  width: pickerSize,
                  height: pickerSize,
                  child: Stack(
                    children: <Widget>[
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE4E7EC)),
                          color: HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor(),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            colors: <Color>[Colors.white, Colors.transparent],
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: <Color>[Colors.transparent, Colors.black],
                          ),
                        ),
                      ),
                      Positioned(
                        left: (saturation * pickerSize).clamp(0.0, pickerSize) - 7,
                        top: ((1 - value) * pickerSize).clamp(0.0, pickerSize) - 7,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x66000000),
                                blurRadius: 2,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: colorValue,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: const Color(0xFFD0D5DD)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: sliderTrack(
                      colors: const <Color>[
                        Color(0xFFFF0000),
                        Color(0xFFFFFF00),
                        Color(0xFF00FF00),
                        Color(0xFF00FFFF),
                        Color(0xFF0000FF),
                        Color(0xFFFF00FF),
                        Color(0xFFFF0000),
                      ],
                      progress: hsv.hue / 360.0,
                      onChanged: (double progress) {
                        onColorChanged(colorFromHue(progress * 360.0));
                      },
                    ),
                  ),
                ],
              ),
              Row(
                children: <Widget>[
                  const Icon(Icons.opacity, size: 20, color: Color(0xFF667085)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Stack(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          height: 14,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: const Color(0xFFD0D5DD)),
                            color: Colors.white,
                          ),
                        ),
                        sliderTrack(
                          colors: <Color>[
                            Color.fromARGB(0, rgbR, rgbG, rgbB),
                            Color.fromARGB(255, rgbR, rgbG, rgbB),
                          ],
                          progress: alpha,
                          onChanged: (double progress) {
                            onColorChanged(colorFromAlpha(progress));
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _field(
                      fieldKey: const ValueKey<String>("hex-field"),
                      label: "HEX",
                      value: hexValue,
                      onChanged: onHexChanged,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 88,
                    child: _field(
                      fieldKey: const ValueKey<String>("opacity-field"),
                      label: "%",
                      value: "${(alpha * 100).round()}",
                      onChanged: (String value) {
                        final int? parsed = int.tryParse(value);
                        if (parsed == null) return;
                        final double next = (parsed.clamp(0, 100)) / 100.0;
                        onColorChanged(colorFromAlpha(next));
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Color _safeHexToColor(String value, {required Color fallback}) {
    String hex = value.trim().replaceAll('#', '');
    if (hex.length != 6 && hex.length != 8) {
      return fallback;
    }
    if (hex.length == 6) {
      hex = "FF$hex";
    }
    final int? parsed = int.tryParse(hex, radix: 16);
    if (parsed == null) {
      return fallback;
    }
    return Color(parsed);
  }

  static String _colorToHex(Color color) {
    final int aInt = (color.a * 255.0).round().clamp(0, 255);
    final int rInt = (color.r * 255.0).round().clamp(0, 255);
    final int gInt = (color.g * 255.0).round().clamp(0, 255);
    final int bInt = (color.b * 255.0).round().clamp(0, 255);
    final String a = aInt.toRadixString(16).padLeft(2, '0').toUpperCase();
    final String r = rInt.toRadixString(16).padLeft(2, '0').toUpperCase();
    final String g = gInt.toRadixString(16).padLeft(2, '0').toUpperCase();
    final String b = bInt.toRadixString(16).padLeft(2, '0').toUpperCase();
    if (aInt == 255) {
      return "#$r$g$b";
    }
    return "#$a$r$g$b";
  }

}

class _HomeBuilderCompactUrlField extends StatefulWidget {
  const _HomeBuilderCompactUrlField({
    required this.label,
    required this.value,
    required this.onChanged,
    required this.uploadAction,
    this.showInfoIcon = false,
    this.showMandatoryAsterisk = false,
    this.infoTooltip,
    this.fieldKey,
    this.onUploadCompleted,
  });
  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool showInfoIcon;
  final bool showMandatoryAsterisk;
  final String? infoTooltip;
  final Key? fieldKey;
  final ValueChanged<String>? onUploadCompleted;
  final Future<String?> Function() uploadAction;

  @override
  State<_HomeBuilderCompactUrlField> createState() => _HomeBuilderCompactUrlFieldState();
}

class _HomeBuilderCompactUrlFieldState extends State<_HomeBuilderCompactUrlField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant _HomeBuilderCompactUrlField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: HomeBuilderPropertySheet._appBarCompactTextField(
            fieldKey: widget.fieldKey,
            label: widget.label,
            hint: "Enter ${widget.label}",
            value: widget.value,
            controller: _controller,
            onChanged: widget.onChanged,
            showInfoIcon: widget.showInfoIcon,
            showMandatoryAsterisk: widget.showMandatoryAsterisk,
            infoTooltip: widget.infoTooltip,
          ),
        ),
        const SizedBox(width: 4),
        HomeBuilderPropertySheet._appBarTrailingIconButton(
          icon: Icons.upload_outlined,
          onTap: () async {
            final String? uploadedUrl = await widget.uploadAction();
            if (uploadedUrl == null || uploadedUrl.isEmpty) {
              return;
            }
            _controller.value = TextEditingValue(
              text: uploadedUrl,
              selection: TextSelection.collapsed(offset: uploadedUrl.length),
            );
            widget.onChanged(uploadedUrl);
            widget.onUploadCompleted?.call(uploadedUrl);
          },
        ),
      ],
    );
  }
}
