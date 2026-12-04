import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

enum HomeBuilderDragType {
  addNewGrid,
  addNewWidget,
  moveGrid,
  moveWidget,
}

enum HomeBuilderActiveDragType {
  none,
  gridBlock,
  widget,
}

enum HomeScreenEditorActionType {
  edit,
  copy,
  delete,
}

class HomeBuilderDragData {
  HomeBuilderDragData({
    required this.type,
    this.gridTemplateType,
    this.widgetTemplate,
    this.sourceTabIndex,
    this.sourceGridIndex,
    this.sourceWidgetIndex,
  });

  final HomeBuilderDragType type;
  final GridType? gridTemplateType;
  final NewHomeScreenBody? widgetTemplate;
  final int? sourceTabIndex;
  final int? sourceGridIndex;
  final int? sourceWidgetIndex;

  HomeBuilderActiveDragType get activeDragType {
    switch (type) {
      case HomeBuilderDragType.addNewGrid:
      case HomeBuilderDragType.moveGrid:
        return HomeBuilderActiveDragType.gridBlock;
      case HomeBuilderDragType.addNewWidget:
      case HomeBuilderDragType.moveWidget:
        return HomeBuilderActiveDragType.widget;
    }
  }
}

typedef OnGridAction = void Function(
  int tabIndex,
  int gridIndex,
  HomeScreenEditorActionType action,
);

typedef OnWidgetAction = void Function(
  int tabIndex,
  int gridIndex,
  int widgetIndex,
  HomeScreenEditorActionType action,
);

typedef OnGridDropped = void Function(
  int tabIndex,
  int insertGridIndex,
  HomeBuilderDragData data,
);

typedef OnWidgetDropped = void Function(
  int tabIndex,
  int gridIndex,
  int insertWidgetIndex,
  HomeBuilderDragData data,
);

class HomeScreenEditorConfig {
  const HomeScreenEditorConfig({
    required this.isEditMode,
    required this.activeDragType,
    required this.onDragStateChanged,
    required this.onGridAction,
    required this.onWidgetAction,
    required this.onGridDropped,
    required this.onWidgetDropped,
  });

  final bool isEditMode;
  final HomeBuilderActiveDragType activeDragType;
  final void Function(HomeBuilderActiveDragType activeDragType)
      onDragStateChanged;
  final OnGridAction onGridAction;
  final OnWidgetAction onWidgetAction;
  final OnGridDropped onGridDropped;
  final OnWidgetDropped onWidgetDropped;
}
