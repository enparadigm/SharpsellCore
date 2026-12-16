import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class HomeBuilderMutations {
  static NewHomeScreenLayout cloneLayout(NewHomeScreenLayout layout) {
    return NewHomeScreenLayout.fromJson(layout.toJson());
  }

  static NewHomeScreenLayout updateTab({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required HomeScreenTab tab,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs[tabIndex] = tab;
    return draft;
  }

  static NewHomeScreenLayout addTab({
    required NewHomeScreenLayout layout,
    required HomeScreenTab tab,
    int? insertIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final int safeIndex = insertIndex ?? draft.tabs.length;
    draft.tabs.insert(safeIndex.clamp(0, draft.tabs.length), tab);
    return draft;
  }

  static NewHomeScreenLayout deleteTab({
    required NewHomeScreenLayout layout,
    required int tabIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs.removeAt(tabIndex);
    return draft;
  }

  static NewHomeScreenLayout duplicateTab({
    required NewHomeScreenLayout layout,
    required int tabIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final HomeScreenTab sourceTab =
        HomeScreenTab.fromJson(draft.tabs[tabIndex].toJson());
    final HomeScreenTab copy =
        sourceTab.copyWith(id: _nextUniqueTabId(draft.tabs));
    draft.tabs.insert(tabIndex + 1, copy);
    return draft;
  }

  static String _nextUniqueTabId(List<HomeScreenTab> tabs) {
    final Set<String> usedIds = tabs.map((HomeScreenTab tab) => tab.id).toSet();
    int candidateIndex = tabs.length + 1;
    String candidateId = "tab_$candidateIndex";
    while (usedIds.contains(candidateId)) {
      candidateIndex++;
      candidateId = "tab_$candidateIndex";
    }
    return candidateId;
  }

  static NewHomeScreenLayout moveTab({
    required NewHomeScreenLayout layout,
    required int fromTabIndex,
    required int toTabIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final HomeScreenTab tab = draft.tabs.removeAt(fromTabIndex);
    draft.tabs.insert(toTabIndex.clamp(0, draft.tabs.length), tab);
    return draft;
  }

  static NewHomeScreenLayout updateTheme({
    required NewHomeScreenLayout layout,
    required HomeScreenTheme theme,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.theme = theme;
    return draft;
  }

  static NewHomeScreenLayout addGrid({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required HomeScreenGrid grid,
    int? insertIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final List<HomeScreenGrid> grids = draft.tabs[tabIndex].grids;
    final int safeIndex = insertIndex == null ? grids.length : insertIndex;
    grids.insert(safeIndex.clamp(0, grids.length), grid);
    return draft;
  }

  static NewHomeScreenLayout updateGrid({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
    required HomeScreenGrid grid,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs[tabIndex].grids[gridIndex] = grid;
    return draft;
  }

  static NewHomeScreenLayout deleteGrid({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs[tabIndex].grids.removeAt(gridIndex);
    return draft;
  }

  static NewHomeScreenLayout duplicateGrid({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final HomeScreenGrid copy =
        HomeScreenGrid.fromJson(draft.tabs[tabIndex].grids[gridIndex].toJson());
    draft.tabs[tabIndex].grids.insert(gridIndex + 1, copy);
    return draft;
  }

  static NewHomeScreenLayout moveGrid({
    required NewHomeScreenLayout layout,
    required int fromTabIndex,
    required int fromGridIndex,
    required int toTabIndex,
    required int toGridIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final HomeScreenGrid movingGrid =
        draft.tabs[fromTabIndex].grids.removeAt(fromGridIndex);
    final List<HomeScreenGrid> target = draft.tabs[toTabIndex].grids;
    target.insert(toGridIndex.clamp(0, target.length), movingGrid);
    return draft;
  }

  static NewHomeScreenLayout addWidget({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
    required NewHomeScreenBody widget,
    int? insertIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final List<NewHomeScreenBody> widgets = draft.tabs[tabIndex].grids[gridIndex].widgets;
    final int safeIndex = insertIndex == null ? widgets.length : insertIndex;
    widgets.insert(safeIndex.clamp(0, widgets.length), widget);
    return draft;
  }

  static NewHomeScreenLayout updateWidget({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
    required int widgetIndex,
    required NewHomeScreenBody widget,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs[tabIndex].grids[gridIndex].widgets[widgetIndex] = widget;
    return draft;
  }

  static NewHomeScreenLayout deleteWidget({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
    required int widgetIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    draft.tabs[tabIndex].grids[gridIndex].widgets.removeAt(widgetIndex);
    return draft;
  }

  static NewHomeScreenLayout duplicateWidget({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required int gridIndex,
    required int widgetIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final NewHomeScreenBody copy = NewHomeScreenBody.fromJson(
      draft.tabs[tabIndex].grids[gridIndex].widgets[widgetIndex].toJson(),
    );
    draft.tabs[tabIndex].grids[gridIndex].widgets.insert(widgetIndex + 1, copy);
    return draft;
  }

  static NewHomeScreenLayout moveWidget({
    required NewHomeScreenLayout layout,
    required int fromTabIndex,
    required int fromGridIndex,
    required int fromWidgetIndex,
    required int toTabIndex,
    required int toGridIndex,
    required int toWidgetIndex,
  }) {
    final NewHomeScreenLayout draft = cloneLayout(layout);
    final NewHomeScreenBody movingWidget = draft
        .tabs[fromTabIndex].grids[fromGridIndex].widgets
        .removeAt(fromWidgetIndex);
    final List<NewHomeScreenBody> target =
        draft.tabs[toTabIndex].grids[toGridIndex].widgets;
    target.insert(toWidgetIndex.clamp(0, target.length), movingWidget);
    return draft;
  }

  static HomeScreenGrid createGridTemplate(GridType type) {
    switch (type) {
      case GridType.banners:
        return _specialGrid(type: type, widgetName: WidgetName.banners.name);
      case GridType.highlights:
        return _specialGrid(type: type, widgetName: WidgetName.highlights.name);
      case GridType.launchpad:
        return _specialGrid(type: type, widgetName: WidgetName.launchpad.name);
      case GridType.productBundle:
        return HomeScreenGrid(
          heading: "Product Bundle",
          description: "Search products quickly",
          numColumns: 1,
          background: "transparent",
          hasGridShadow: false,
          hasChildrenShadow: false,
          gridType: type,
          widgets: <NewHomeScreenBody>[],
        );
      case GridType.mfSalesBundle:
        return HomeScreenGrid(
          heading: "MF Sales Bundle",
          description: "Search mutual fund bundles",
          numColumns: 1,
          background: "transparent",
          hasGridShadow: false,
          hasChildrenShadow: false,
          gridType: type,
          widgets: <NewHomeScreenBody>[],
        );
      case GridType.welcomeText:
        return HomeScreenGrid(
          heading: "Welcome",
          description: "Personalized description",
          numColumns: 1,
          background: "white",
          hasGridShadow: false,
          hasChildrenShadow: false,
          gridType: type,
          widgets: <NewHomeScreenBody>[],
        );
      case GridType.horizontalList:
        return _standardGrid(type: type, columns: 2);
      case GridType.staggered:
        return _standardGrid(type: type, columns: 2);
      case GridType.grid:
        return _standardGrid(type: type, columns: 2);
    }
  }

  static NewHomeScreenBody createWidgetTemplate({
    String name = "quick_links",
    String heading = "New Widget",
    String description = "Widget description",
  }) {
    return NewHomeScreenBody(
      background: "white",
      description: description,
      fontColor: "dark",
      heading: heading,
      hint: "",
      iconUrl: "",
      name: name,
      tags: "",
    );
  }

  static HomeScreenTab createTabTemplate({int index = 1}) {
    return HomeScreenTab(
      id: "tab_$index",
      heading: "Tab $index",
      icon: "assets/images/home.png",
      webBackground: "white",
      mobileBackground: "white",
      tabBackground: "white",
      fontColor: "dark",
      grids: <HomeScreenGrid>[
        createGridTemplate(GridType.grid),
      ],
    );
  }

  static HomeScreenGrid _standardGrid({
    required GridType type,
    required int columns,
  }) {
    return HomeScreenGrid(
      heading: "",
      description: "",
      numColumns: columns,
      background: "transparent",
      hasGridShadow: false,
      hasChildrenShadow: false,
      gridType: type,
      widgets: <NewHomeScreenBody>[
        createWidgetTemplate(),
      ],
    );
  }

  static HomeScreenGrid _specialGrid({
    required GridType type,
    required String widgetName,
  }) {
    return HomeScreenGrid(
      heading: "",
      description: "",
      numColumns: 1,
      background: "transparent",
      hasGridShadow: false,
      hasChildrenShadow: false,
      gridType: type,
      widgets: <NewHomeScreenBody>[
        createWidgetTemplate(
          name: widgetName,
          heading: widgetName,
          description: "",
        ),
      ],
    );
  }
}
