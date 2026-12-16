import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/grid_widget.dart';
import 'package:sharpsell/components/new_home_screen/home_screen_editor_models.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class TabContentWidget extends StatefulWidget {
  final HomeScreenTab tab;
  final int tabIndex;
  final bool isInitState;
  final HomeScreenTheme? theme;
  final Widget? searchBar; // For product_bundle widget
  final HomeScreenEditorConfig? editorConfig;

  const TabContentWidget({
    Key? key,
    required this.tab,
    required this.tabIndex,
    this.isInitState = false,
    this.theme,
    this.searchBar,
    this.editorConfig,
  }) : super(key: key);

  @override
  State<TabContentWidget> createState() => _TabContentWidgetState();
}

class _TabContentWidgetState extends State<TabContentWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Scroll to top when widget is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
    });
  }

  @override
  void didUpdateWidget(TabContentWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Scroll to top when tab changes
    if (oldWidget.tab.id != widget.tab.id) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isEditMode = widget.editorConfig?.isEditMode ?? false;
    final bool isGridDragActive =
        widget.editorConfig?.activeDragType == HomeBuilderActiveDragType.gridBlock;
    return SingleChildScrollView(
      controller: _scrollController,
      padding: EdgeInsets.only(
        left: widget.theme?.bodyHorizontalPadding ?? 0,
        right: widget.theme?.bodyHorizontalPadding ?? 0,
        top: widget.theme?.bodyVerticalPadding ?? 0,
        bottom: (context.getBreakPoint == BreakPoint.mobile ||
                context.getBreakPoint == BreakPoint.tabletPortrait)
            ? 80
            : widget.theme?.bodyVerticalPadding ?? 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < widget.tab.grids.length; i++) ...[
            if (isEditMode)
              _buildGridDropZone(
                tabIndex: widget.tabIndex,
                insertGridIndex: i,
                isVisible: isGridDragActive,
              ),
            GridWidget(
              grid: widget.tab.grids[i],
              tabIndex: widget.tabIndex,
              gridIndex: i,
              isInitState: widget.isInitState,
              theme: widget.theme,
              searchBar: widget.searchBar,
              editorConfig: widget.editorConfig,
            ),
          ],
          if (isEditMode)
            _buildGridDropZone(
              tabIndex: widget.tabIndex,
              insertGridIndex: widget.tab.grids.length,
              isVisible: isGridDragActive,
            ),
        ],
      ),
    );
  }

  Widget _buildGridDropZone({
    required int tabIndex,
    required int insertGridIndex,
    required bool isVisible,
  }) {
    return DragTarget<HomeBuilderDragData>(
      onWillAcceptWithDetails: (DragTargetDetails<HomeBuilderDragData> details) {
        return details.data.type == HomeBuilderDragType.addNewGrid ||
            details.data.type == HomeBuilderDragType.moveGrid;
      },
      onAcceptWithDetails: (DragTargetDetails<HomeBuilderDragData> details) {
        widget.editorConfig?.onGridDropped(
          tabIndex,
          insertGridIndex,
          details.data,
        );
      },
      builder: (
        BuildContext context,
        List<HomeBuilderDragData?> candidateData,
        List<dynamic> rejectedData,
      ) {
        final bool isActive = candidateData.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          margin: const EdgeInsets.symmetric(vertical: 4),
          height: (isVisible || isActive) ? 22 : 0,
          decoration: BoxDecoration(
            color: isActive ? Colors.blue.shade50 : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isActive
                  ? Colors.blue
                  : (isVisible ? Colors.blue.shade100 : Colors.transparent),
            ),
          ),
          alignment: Alignment.center,
          child: (isVisible || isActive)
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      Icons.add,
                      size: 11,
                      color: isActive ? Colors.blue : Colors.blueGrey.shade300,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Insert grid here",
                      style: TextStyle(
                        fontSize: 10,
                        color: isActive ? Colors.blue : Colors.blueGrey.shade300,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }
}
