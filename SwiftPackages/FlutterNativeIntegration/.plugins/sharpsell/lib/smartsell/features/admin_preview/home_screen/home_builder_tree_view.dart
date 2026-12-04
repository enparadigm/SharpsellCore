import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

enum HomeBuilderTreeNodeType {
  theme,
  floatingWidget,
  appBar,
  tab,
  grid,
  widget,
}

class HomeBuilderTreeSelection {
  const HomeBuilderTreeSelection({
    required this.type,
    this.tabIndex,
    this.gridIndex,
    this.widgetIndex,
  });

  final HomeBuilderTreeNodeType type;
  final int? tabIndex;
  final int? gridIndex;
  final int? widgetIndex;

  bool matches({
    required HomeBuilderTreeNodeType type,
    int? tabIndex,
    int? gridIndex,
    int? widgetIndex,
  }) {
    return this.type == type &&
        this.tabIndex == tabIndex &&
        this.gridIndex == gridIndex &&
        this.widgetIndex == widgetIndex;
  }
}

class HomeBuilderTreeView extends StatelessWidget {
  const HomeBuilderTreeView({
    required this.layout,
    required this.selection,
    required this.collapsedTabKeys,
    required this.collapsedGridKeys,
    required this.onSelectTheme,
    required this.onSelectFloatingWidget,
    required this.onSelectAppBar,
    required this.onSelectTab,
    required this.onSelectGrid,
    required this.onSelectWidget,
    required this.onToggleTab,
    required this.onToggleGrid,
    required this.onAddTab,
    required this.onDuplicateTab,
    required this.onDeleteTab,
    required this.onMoveTabUp,
    required this.onMoveTabDown,
    required this.onAddGrid,
    required this.onDuplicateGrid,
    required this.onDeleteGrid,
    required this.onMoveGridUp,
    required this.onMoveGridDown,
    required this.onAddWidget,
    required this.onDuplicateWidget,
    required this.onDeleteWidget,
    required this.onMoveWidgetUp,
    required this.onMoveWidgetDown,
    super.key,
  });

  final NewHomeScreenLayout layout;
  final HomeBuilderTreeSelection selection;
  final Set<String> collapsedTabKeys;
  final Set<String> collapsedGridKeys;

  final VoidCallback onSelectTheme;
  final VoidCallback onSelectFloatingWidget;
  final VoidCallback onSelectAppBar;
  final ValueChanged<int> onSelectTab;
  final void Function(int tabIndex, int gridIndex) onSelectGrid;
  final void Function(int tabIndex, int gridIndex, int widgetIndex) onSelectWidget;

  final ValueChanged<int> onToggleTab;
  final void Function(int tabIndex, int gridIndex) onToggleGrid;

  final VoidCallback onAddTab;
  final ValueChanged<int> onDuplicateTab;
  final ValueChanged<int> onDeleteTab;
  final ValueChanged<int> onMoveTabUp;
  final ValueChanged<int> onMoveTabDown;

  final ValueChanged<int> onAddGrid;
  final void Function(int tabIndex, int gridIndex) onDuplicateGrid;
  final void Function(int tabIndex, int gridIndex) onDeleteGrid;
  final void Function(int tabIndex, int gridIndex) onMoveGridUp;
  final void Function(int tabIndex, int gridIndex) onMoveGridDown;

  final void Function(int tabIndex, int gridIndex) onAddWidget;
  final void Function(int tabIndex, int gridIndex, int widgetIndex) onDuplicateWidget;
  final void Function(int tabIndex, int gridIndex, int widgetIndex) onDeleteWidget;
  final void Function(int tabIndex, int gridIndex, int widgetIndex) onMoveWidgetUp;
  final void Function(int tabIndex, int gridIndex, int widgetIndex) onMoveWidgetDown;

  static const Color _textColor = Color(0xFF344054);
  static const Color _iconColor = Color(0xFF667085);
  static const Color _selectedBg = Color(0xFFF2F4F7);
  static const Color _hoverBg = Color(0xFFF2F4F7);
  static const Color _widgetSelectedBg = Color(0xFFFCE8F0);
  static const Color _widgetSelectedText = Color(0xFF831642);
  static const Color _addColor = Color(0xFFAE1E57);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 8),
        children: <Widget>[
          _headerRow("Structure"),
          const SizedBox(height: 4),
          _treeRow(
            selected: selection.matches(type: HomeBuilderTreeNodeType.theme),
            depth: 0,
            icon: Icons.palette_outlined,
            label: "Theme",
            onTap: onSelectTheme,
          ),
          _treeRow(
            selected: selection.matches(type: HomeBuilderTreeNodeType.floatingWidget),
            depth: 0,
            icon: Icons.smart_button_outlined,
            label: "Floating widget",
            onTap: onSelectFloatingWidget,
          ),
          _treeRow(
            selected: selection.matches(type: HomeBuilderTreeNodeType.appBar),
            depth: 0,
            icon: Icons.space_dashboard_outlined,
            label: "App bar",
            onTap: onSelectAppBar,
          ),
          const SizedBox(height: 4),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEAECF0)),
          const SizedBox(height: 6),
          _headerRow("Tabs"),
          const SizedBox(height: 4),
          ...List<Widget>.generate(layout.tabs.length, (int tabIndex) {
            final HomeScreenTab tab = layout.tabs[tabIndex];
            final String tabKey = "tab:$tabIndex";
            final bool tabCollapsed = collapsedTabKeys.contains(tabKey);
            final List<Widget> children = <Widget>[
              _treeRow(
                selected: selection.matches(
                  type: HomeBuilderTreeNodeType.tab,
                  tabIndex: tabIndex,
                ),
                depth: 0,
                icon: Icons.tab_unselected_outlined,
                label: tab.heading,
                expanded: !tabCollapsed,
                onExpandToggle: () => onToggleTab(tabIndex),
                onTap: () => onSelectTab(tabIndex),
                onDuplicate: () => onDuplicateTab(tabIndex),
                onDelete: () => onDeleteTab(tabIndex),
                onMoveUp: tabIndex > 0 ? () => onMoveTabUp(tabIndex) : null,
                onMoveDown: tabIndex < layout.tabs.length - 1
                    ? () => onMoveTabDown(tabIndex)
                    : null,
              ),
              if (!tabCollapsed)
                ...List<Widget>.generate(tab.grids.length, (int gridIndex) {
                  final HomeScreenGrid grid = tab.grids[gridIndex];
                  final String gridKey = "grid:$tabIndex:$gridIndex";
                  final bool gridCollapsed = collapsedGridKeys.contains(gridKey);
                  final bool showWidgets = _showWidgetsInTree(grid.gridType);
                  final String gridLabel = _gridDisplayLabel(
                    tab: tab,
                    grid: grid,
                    gridIndex: gridIndex,
                  );
                  return Column(
                    children: <Widget>[
                      _treeRow(
                        selected: selection.matches(
                          type: HomeBuilderTreeNodeType.grid,
                          tabIndex: tabIndex,
                          gridIndex: gridIndex,
                        ),
                        depth: 1,
                        icon: Icons.grid_4x4,
                        label: gridLabel,
                        expanded: showWidgets ? !gridCollapsed : null,
                        onExpandToggle:
                            showWidgets ? () => onToggleGrid(tabIndex, gridIndex) : null,
                        onTap: () => onSelectGrid(tabIndex, gridIndex),
                        onDuplicate: () => onDuplicateGrid(tabIndex, gridIndex),
                        onDelete: () => onDeleteGrid(tabIndex, gridIndex),
                        onMoveUp: gridIndex > 0
                            ? () => onMoveGridUp(tabIndex, gridIndex)
                            : null,
                        onMoveDown: gridIndex < tab.grids.length - 1
                            ? () => onMoveGridDown(tabIndex, gridIndex)
                            : null,
                      ),
                      if (!gridCollapsed && showWidgets)
                        ...List<Widget>.generate(grid.widgets.length, (int widgetIndex) {
                          final NewHomeScreenBody body = grid.widgets[widgetIndex];
                          final String label = body.heading.trim().isNotEmpty
                              ? body.heading
                              : "Widget ${widgetIndex + 1}";
                          return _treeRow(
                            selected: selection.matches(
                              type: HomeBuilderTreeNodeType.widget,
                              tabIndex: tabIndex,
                              gridIndex: gridIndex,
                              widgetIndex: widgetIndex,
                            ),
                            depth: 2,
                            icon: Icons.widgets_outlined,
                            label: label,
                            selectedColor: _widgetSelectedBg,
                            selectedTextColor: _widgetSelectedText,
                            onTap: () => onSelectWidget(tabIndex, gridIndex, widgetIndex),
                            onDuplicate: () =>
                                onDuplicateWidget(tabIndex, gridIndex, widgetIndex),
                            onDelete: () => onDeleteWidget(tabIndex, gridIndex, widgetIndex),
                            onMoveUp: widgetIndex > 0
                                ? () => onMoveWidgetUp(tabIndex, gridIndex, widgetIndex)
                                : null,
                            onMoveDown: widgetIndex < grid.widgets.length - 1
                                ? () =>
                                      onMoveWidgetDown(tabIndex, gridIndex, widgetIndex)
                                : null,
                          );
                        }),
                      if (!gridCollapsed && showWidgets)
                        _addRow(
                          indent: 56,
                          label: "Add Widget",
                          icon: Icons.add,
                          onTap: () => onAddWidget(tabIndex, gridIndex),
                        ),
                    ],
                  );
                }),
              if (!tabCollapsed)
                _addRow(
                  indent: 16,
                  label: "Add Grid",
                  icon: Icons.add,
                  onTap: () => onAddGrid(tabIndex),
                ),
            ];
            return Column(children: children);
          }),
          const SizedBox(height: 4),
          _addRow(
            indent: 4,
            label: "Add Tab",
            icon: Icons.add,
            onTap: onAddTab,
            enabled: layout.tabs.length < 5,
            disabledTooltip: "you can add a maximum of 5 tabs",
          ),
        ],
      ),
    );
  }

  String _gridDisplayLabel({
    required HomeScreenTab tab,
    required HomeScreenGrid grid,
    required int gridIndex,
  }) {
    if (grid.heading?.trim().isNotEmpty ?? false) {
      return grid.heading!.trim();
    }
    if (grid.gridType == GridType.banners) {
      int bannerOrder = 0;
      for (int i = 0; i <= gridIndex && i < tab.grids.length; i++) {
        if (tab.grids[i].gridType == GridType.banners) {
          bannerOrder++;
        }
      }
      return "Banners $bannerOrder";
    }
    return "Grid ${gridIndex + 1}";
  }

  bool _showWidgetsInTree(GridType type) {
    return type == GridType.grid ||
        type == GridType.staggered ||
        type == GridType.horizontalList;
  }

  Widget _headerRow(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _iconColor,
        ),
      ),
    );
  }

  Widget _addRow({
    required double indent,
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    bool enabled = true,
    String? disabledTooltip,
  }) {
    final Widget row = _treeRow(
      selected: false,
      depth: 0,
      icon: icon,
      label: label,
      onTap: enabled ? onTap : () {},
      customIndent: indent,
      iconColor: enabled ? _addColor : const Color(0xFF98A2B3),
      textColor: enabled ? _addColor : const Color(0xFF98A2B3),
      textWeight: FontWeight.w600,
    );
    if (enabled || disabledTooltip == null || disabledTooltip.isEmpty) {
      return row;
    }
    return Tooltip(
      message: disabledTooltip,
      child: row,
    );
  }

  Widget _treeRow({
    required bool selected,
    required int depth,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool? expanded,
    VoidCallback? onExpandToggle,
    VoidCallback? onDuplicate,
    VoidCallback? onDelete,
    VoidCallback? onMoveUp,
    VoidCallback? onMoveDown,
    double? customIndent,
    Color iconColor = _iconColor,
    Color textColor = _textColor,
    FontWeight textWeight = FontWeight.w400,
    Color? selectedColor,
    Color? selectedTextColor,
  }) {
    final double leftIndent =
        customIndent ?? (depth == 0 ? 4 : (depth == 1 ? 16 : 56));
    final Color bgColor = selected ? (selectedColor ?? _selectedBg) : Colors.white;
    final Color resolvedTextColor =
        selected ? (selectedTextColor ?? textColor) : textColor;
    bool isHovered = false;
    return StatefulBuilder(
      builder: (BuildContext context, void Function(void Function()) setState) {
        final bool showActions = selected || isHovered;
        return MouseRegion(
          onEnter: (_) {
            if (!isHovered) {
              setState(() => isHovered = true);
            }
          },
          onExit: (_) {
            if (isHovered) {
              setState(() => isHovered = false);
            }
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 4),
            child: Material(
              color: Colors.transparent,
              child: Ink(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(4),
                  hoverColor: _hoverBg,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 28),
                    child: Padding(
                      padding:
                          EdgeInsets.only(left: leftIndent, right: 4, top: 4, bottom: 4),
                      child: Row(
                        children: <Widget>[
              if (onExpandToggle != null) ...<Widget>[
                InkWell(
                  onTap: onExpandToggle,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      expanded == true ? Icons.expand_less : Icons.expand_more,
                      size: 16,
                      color: _iconColor,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                          ] else ...<Widget>[
                            Container(width: 20, height: 16),
                            const SizedBox(width: 4),
              ],
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: resolvedTextColor,
                    fontWeight: textWeight,
                    height: 20 / 14,
                  ),
                ),
              ),
              if (showActions && onDuplicate != null)
                _rowAction(icon: Icons.content_copy, onTap: onDuplicate),
              if (showActions && onDelete != null)
                _rowAction(icon: Icons.delete_outline, onTap: onDelete),
              if (showActions && onMoveUp != null)
                _rowAction(
                  icon: Icons.keyboard_arrow_up,
                  onTap: onMoveUp,
                  tooltip: "Move up",
                  iconSize: 14,
                ),
              if (showActions && onMoveDown != null)
                _rowAction(
                  icon: Icons.keyboard_arrow_down,
                  onTap: onMoveDown,
                  tooltip: "Move down",
                  iconSize: 14,
                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _rowAction({
    required IconData icon,
    required VoidCallback onTap,
    String? tooltip,
    double iconSize = 16,
  }) {
    final Widget action = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Icon(icon, size: iconSize, color: _iconColor),
      ),
    );
    if (tooltip == null || tooltip.isEmpty) {
      return action;
    }
    return Tooltip(message: tooltip, child: action);
  }
}
