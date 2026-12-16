import 'dart:async';
import 'dart:convert';

import 'package:device_preview/device_preview.dart' as devicePreview;
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/toolbar_icon.dart';
import 'package:sharpsell/module/module_initialization.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/screens/common_home_screen.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/theme_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/admin_preview/home_screen/home_builder_models.dart';
import 'package:sharpsell/smartsell/features/admin_preview/home_screen/home_builder_mutations.dart';
import 'package:sharpsell/smartsell/features/admin_preview/home_screen/home_builder_property_sheet.dart';
import 'package:sharpsell/smartsell/features/admin_preview/home_screen/home_builder_tree_view.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/heading_with_search.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/home_floating_widget_overlay.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/new_home_screen_widget.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/company_with_plugins_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/app_bar.dart';

class AdminHomeScreenPreviewShell extends StatefulWidget {
  const AdminHomeScreenPreviewShell({
    this.child,
    Key? key,
  }) : super(key: key);

  final HomeScreenChild? child;

  @override
  AdminHomeScreenPreviewShellState createState() => AdminHomeScreenPreviewShellState();
}

class AdminHomeScreenPreviewShellState extends State<AdminHomeScreenPreviewShell> {
  static const String _methodHomeScreenLayout = "homeScreenLayout";
  static const String _methodCompanyBranding = "companyBranding";
  static const String _methodRequestHomeScreenLayout = "requestHomeScreenLayout";
  static const String _methodDiscardHomeScreenLayout = "discardHomeScreenLayout";
  static const String _methodHomeScreenLayoutUpdated = "homeScreenLayoutUpdated";

  HomeViewModel? homeViewModel;
  StreamSubscription? _hsLayoutEventStreamSub;
  NewHomeScreenLayout? _draftLayout;
  bool _isEditMode = true;
  HomeBuilderSelection _selection = HomeBuilderSelection();
  _InspectorPanelType _inspectorPanelType = _InspectorPanelType.theme;
  DateTime? _lastPublishedAt;
  HomeBuilderTreeSelection _treeSelection =
      const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.theme);
  final Set<String> _collapsedTabKeys = <String>{};
  final Set<String> _collapsedGridKeys = <String>{};
  int _inspectorRefreshToken = 0;
  static const int _maxHistoryStates = 30;
  final List<NewHomeScreenLayout> _undoStack = <NewHomeScreenLayout>[];
  final List<NewHomeScreenLayout> _redoStack = <NewHomeScreenLayout>[];

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    unawaited(ModuleInitialization.ensureOnce(logContext: 'Admin home preview'));
    Future.delayed(Duration.zero, () {
      Log.i("Sharpsell - Loading Home screen preview");

      final preference = SharpsellPreference();
      preference.setIsDummyHome(true);
      _seedDefaultLayoutIfMissing(preference);

      _hsLayoutEventStreamSub = WebMessageEventStream().listen(
        onMessageEvent: (data) {
          Future.delayed(Duration.zero, () async {
            final String homeScreenEventString = data;
            Log.i("Sharpsell - LoginEventString from admin - $homeScreenEventString");
            try {
              final Map<String, dynamic> dataSentFromAdminPanelCode =
                  jsonDecode(homeScreenEventString) as Map<String, dynamic>;
              final String methodName = dataSentFromAdminPanelCode["methodName"]?.toString() ?? "";

              if (methodName == _methodRequestHomeScreenLayout) {
                await _publishLayout(validate: false, showFeedback: false);
                return;
              }

              if (methodName == _methodDiscardHomeScreenLayout) {
                await _discardLocalHomeScreenChanges(preference);
                return;
              }

              if (methodName == _methodHomeScreenLayout) {
                final dynamic rawLayout = dataSentFromAdminPanelCode["data"];
                final Map<String, dynamic>? layoutJson = rawLayout is Map<String, dynamic>
                    ? rawLayout
                    : (rawLayout is Map ? Map<String, dynamic>.from(rawLayout) : null);
                if (layoutJson == null || layoutJson.isEmpty) {
                  await _seedDefaultLayoutIfMissing(preference);
                  _showMessage("Current JSON is empty. Default layout loaded.");
                  return;
                }
                final NewHomeScreenLayout homeScreenJson =
                    _normalizeLayoutForEditor(NewHomeScreenLayout.fromJson(layoutJson));
                _draftLayout = HomeBuilderMutations.cloneLayout(homeScreenJson);
                _resetHistory();
                _inspectorRefreshToken++;
                _resetSelectionToTheme();
                preference.setLoginNewResponse(
                  LoginResponseData(
                    accessToken: "",
                    refreshToken: "",
                    metaRules: [],
                    homeScreenLayout: homeScreenJson,
                    activePlugins: [],
                    user: User(id: "", firstName: "", lastName: ''),
                  ),
                );
                context.homeScreenWidgetInfo.init(homeScreenJson);
                //Update the branding
                CircularLoader.show(context: context);
                callCompanyAPI(methodName, dataSentFromAdminPanelCode)
                    .then((value) => setState(() {}));
                return;
              }

              if (methodName == _methodCompanyBranding &&
                  dataSentFromAdminPanelCode["data"] != null) {
                //update the home screen layout
                final NewHomeScreenLayout homeScreenJson = _normalizeLayoutForEditor(
                  NewHomeScreenLayout.fromJson(
                    dataSentFromAdminPanelCode["homeScreenLayout"] as Map<String, dynamic>,
                  ),
                );
                _draftLayout = HomeBuilderMutations.cloneLayout(homeScreenJson);
                _resetHistory();
                _inspectorRefreshToken++;
                _resetSelectionToTheme();
                preference.setLoginNewResponse(
                  LoginResponseData(
                    accessToken: "",
                    refreshToken: "",
                    metaRules: [],
                    homeScreenLayout: homeScreenJson,
                    activePlugins: [],
                    user: User(id: "", firstName: "", lastName: ''),
                  ),
                );
                context.homeScreenWidgetInfo.init(homeScreenJson);

                //Update the branding
                CircularLoader.show(context: context);
                callCompanyAPI(methodName, dataSentFromAdminPanelCode)
                    .then((value) => setState(() {}));
                return;
              }

              Log.e("Sharpsell - Error in Home screen data for Login Layout");
            } catch (e) {
              Log.e("Sharpsell - Error while handling message from admin - $e");
            }
          });
        },
      );
    });
  }

  Future<void> _seedDefaultLayoutIfMissing(SharpsellPreference preference) async {
    try {
      final NewHomeScreenLayout? existingLayout = preference.getLoginNewData()?.homeScreenLayout;
      if (existingLayout != null || _draftLayout != null) {
        return;
      }
      final String rawJson =
          await rootBundle.loadString('packages/sharpsell/assets/demo/new_homescreen_ui_v2.json');
      final Map<String, dynamic> json = jsonDecode(rawJson) as Map<String, dynamic>;
      final NewHomeScreenLayout defaultLayout =
          _normalizeLayoutForEditor(NewHomeScreenLayout.fromJson(json));
      _draftLayout = HomeBuilderMutations.cloneLayout(defaultLayout);
      _resetHistory();
      _resetSelectionToTheme();
      preference.setLoginNewResponse(
        LoginResponseData(
          accessToken: "",
          refreshToken: "",
          metaRules: [],
          homeScreenLayout: defaultLayout,
          activePlugins: [],
          user: User(id: "", firstName: "", lastName: ''),
        ),
      );
      if (mounted) {
        context.homeScreenWidgetInfo.init(defaultLayout);
        setState(() {});
      }
    } catch (e) {
      Log.e("Sharpsell - Error while seeding default dummy home layout - $e");
    }
  }

  Future<void> _discardLocalHomeScreenChanges(SharpsellPreference preference) async {
    await preference.remove(keyName: SharpsellPreference.loginNewResponse);
    _draftLayout = null;
    _resetHistory();
    _collapsedTabKeys.clear();
    _collapsedGridKeys.clear();
    _selection = HomeBuilderSelection();
    _treeSelection = const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.theme);
    _inspectorPanelType = _InspectorPanelType.theme;
    _lastPublishedAt = null;
    _inspectorRefreshToken++;
    context.homeScreenWidgetInfo.init(null);
    setState(() {});
  }

  @override
  void dispose() {
    _hsLayoutEventStreamSub?.cancel();
    super.dispose();
  }

  Future<void> callCompanyAPI(
      String methodName, Map<String, dynamic> dataSentFromAdminPanelCode) async {
    try {
      final CompanyWithPluginsResponseAdminPreview response =
          await SharpsellApiService().restClient.getCompanyWithPlugins();
      CircularLoader.hide();
      if (!response.success) {
        Log.e("Sharpsell app - Company API not successful - ${response.message}");
        _applyFallbackBranding(methodName, dataSentFromAdminPanelCode);
        return;
      }
      context.preferences.setCompanyInfo(response.data);
      _updateActivePlugins(response.plugins);
      setState(() {});
      ThemeHelper.setCompanyBranding(context);
      if (response.data.branding != null) {
        final Branding companyBranding = methodName == _methodCompanyBranding
            ? Branding.fromJson(dataSentFromAdminPanelCode["data"] as Map<String, dynamic>)
            : response.data.branding!;
        final CompanyInfo info = response.data;
        info.branding = companyBranding;
        context.preferences.setCompanyInfo(info);
        await GetCompanyDetails.verifyAndDownloadFonts(companyBranding);
        context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
        setState(() {});
      }
    } catch (error, stackTrace) {
      CircularLoader.hide();
      Log.e("Sharpsell app - Error in company api - $error\n$stackTrace");
      _applyFallbackBranding(methodName, dataSentFromAdminPanelCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final NewHomeScreenLayout? initialLayout =
        context.preferences.getLoginNewData()?.homeScreenLayout;
    _ensureDraftLayout(initialLayout);
    final NewHomeScreenLayout? homeLayout = _draftLayout ?? initialLayout;
    if (homeLayout == null) {
      return Scaffold(
        body: Center(
          child: CircularLoader(),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: _isEditMode ? _buildEditMode(homeLayout) : _buildPreviewMode(homeLayout),
    );
  }

  IconConfig? getCompanyIconConfig(BuildContext context) {
    return context.preferences.getCompanyInfo()?.branding?.iconConfig;
  }

  Widget _buildPreviewMode(NewHomeScreenLayout layout) {
    return _buildRightPreviewPane(
      layout: layout,
      child: HomeFloatingWidgetOverlay(
        layout: layout,
        child: NewHomeScreenWidget(
          key: ValueKey<String>(
            "preview-${layout.themeOrDefault.defaultTabId ?? 'none'}-${layout.tabs.length}",
          ),
          layout: layout,
          isInitState: false,
          searchBar: HeadingWithSearch(isSearching: false, key: UniqueKey()),
        ),
      ),
    );
  }

  Widget _buildEditMode(NewHomeScreenLayout layout) {
    final Widget treeView = HomeBuilderTreeView(
      layout: layout,
      selection: _treeSelection,
      collapsedTabKeys: _collapsedTabKeys,
      collapsedGridKeys: _collapsedGridKeys,
      onSelectTheme: () => _focusThemeNode(),
      onSelectFloatingWidget: () => _focusFloatingWidgetNode(),
      onSelectAppBar: () => _focusAppBarNode(),
      onSelectTab: (int tabIndex) => _focusTabNode(tabIndex),
      onSelectGrid: (int tabIndex, int gridIndex) => _focusGridNode(tabIndex, gridIndex),
      onSelectWidget: (int tabIndex, int gridIndex, int widgetIndex) =>
          _focusWidgetNode(tabIndex, gridIndex, widgetIndex),
      onToggleTab: (int tabIndex) => _toggleTabCollapse(tabIndex),
      onToggleGrid: (int tabIndex, int gridIndex) => _toggleGridCollapse(tabIndex, gridIndex),
      onAddTab: _addTab,
      onDuplicateTab: (int tabIndex) => _duplicateTab(tabIndex),
      onDeleteTab: (int tabIndex) => _deleteTab(tabIndex),
      onMoveTabUp: (int tabIndex) => _moveTab(tabIndex, -1),
      onMoveTabDown: (int tabIndex) => _moveTab(tabIndex, 1),
      onAddGrid: (int tabIndex) => _addGridToTab(tabIndex),
      onDuplicateGrid: (int tabIndex, int gridIndex) => _duplicateGrid(tabIndex, gridIndex),
      onDeleteGrid: (int tabIndex, int gridIndex) => _deleteGrid(tabIndex, gridIndex),
      onMoveGridUp: (int tabIndex, int gridIndex) => _moveGridWithinTab(tabIndex, gridIndex, -1),
      onMoveGridDown: (int tabIndex, int gridIndex) => _moveGridWithinTab(tabIndex, gridIndex, 1),
      onAddWidget: (int tabIndex, int gridIndex) => _addWidgetToGrid(tabIndex, gridIndex),
      onDuplicateWidget: (int tabIndex, int gridIndex, int widgetIndex) =>
          _duplicateWidget(tabIndex, gridIndex, widgetIndex),
      onDeleteWidget: (int tabIndex, int gridIndex, int widgetIndex) =>
          _deleteWidget(tabIndex, gridIndex, widgetIndex),
      onMoveWidgetUp: (int tabIndex, int gridIndex, int widgetIndex) =>
          _moveWidgetWithinGrid(tabIndex, gridIndex, widgetIndex, -1),
      onMoveWidgetDown: (int tabIndex, int gridIndex, int widgetIndex) =>
          _moveWidgetWithinGrid(tabIndex, gridIndex, widgetIndex, 1),
    );

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Row(
          children: <Widget>[
            SizedBox(
              width: 300,
              child: treeView,
            ),
            Expanded(
              child: _buildRightPreviewPane(
                layout: layout,
                child: _buildPreviewCanvas(layout),
              ),
            ),
            SizedBox(
              width: 300,
              child: _buildInspectorPanel(layout),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInspectorPanel(NewHomeScreenLayout layout) {
    final Widget child;
    switch (_inspectorPanelType) {
      case _InspectorPanelType.appBar:
        child = HomeBuilderPropertySheet.buildAppBarEditorPanel(
          context: context,
          appBar: layout.appBar,
          onChanged: (HomeScreenAppBar appBar) {
            _updateDraft(_draftLayout!.copyWith(appBar: appBar));
          },
        );
        break;
      case _InspectorPanelType.floatingWidget:
        child = HomeBuilderPropertySheet.buildFloatingWidgetEditorPanel(
          context: context,
          floatingWidget: layout.floatingWidget,
          plugins: _activePlugins(),
          onChanged: (HomeScreenFloatingWidget? floatingWidget) {
            _updateFloatingWidget(floatingWidget);
          },
        );
        break;
      case _InspectorPanelType.theme:
        child = HomeBuilderPropertySheet.buildThemeEditorPanel(
          context: context,
          theme: layout.themeOrDefault,
          tabs: layout.tabs,
          onChanged: (HomeScreenTheme theme) {
            _updateDraft(HomeBuilderMutations.updateTheme(layout: _draftLayout!, theme: theme));
          },
        );
        break;
      case _InspectorPanelType.tab:
        if (_selection.tabIndex == null || _selection.tabIndex! >= layout.tabs.length) {
          child = _emptyInspector();
        } else {
          final int tabIndex = _selection.tabIndex!;
          child = HomeBuilderPropertySheet.buildTabEditorPanel(
            context: context,
            tab: layout.tabs[tabIndex],
            onChanged: (HomeScreenTab tab) {
              _updateDraft(_syncTabIdWithName(
                layout: _draftLayout!,
                tabIndex: tabIndex,
                updatedTab: tab,
              ));
            },
          );
        }
        break;
      case _InspectorPanelType.grid:
        if (_selection.tabIndex == null ||
            _selection.gridIndex == null ||
            _selection.tabIndex! >= layout.tabs.length ||
            _selection.gridIndex! >= layout.tabs[_selection.tabIndex!].grids.length) {
          child = _emptyInspector();
        } else {
          final int tabIndex = _selection.tabIndex!;
          final int gridIndex = _selection.gridIndex!;
          final HomeScreenTab tab = layout.tabs[tabIndex];
          final HomeScreenGrid selectedGrid = tab.grids[gridIndex];
          child = HomeBuilderPropertySheet.buildGridEditorPanel(
            context: context,
            grid: selectedGrid,
            panelTitle: _gridPanelDisplayTitle(
              tab: tab,
              grid: selectedGrid,
              gridIndex: gridIndex,
            ),
            onChanged: (HomeScreenGrid grid) {
              _updateDraft(
                HomeBuilderMutations.updateGrid(
                  layout: _draftLayout!,
                  tabIndex: tabIndex,
                  gridIndex: gridIndex,
                  grid: grid,
                ),
              );
            },
          );
        }
        break;
      case _InspectorPanelType.widget:
        if (_selection.tabIndex == null ||
            _selection.gridIndex == null ||
            _selection.widgetIndex == null ||
            _selection.tabIndex! >= layout.tabs.length ||
            _selection.gridIndex! >= layout.tabs[_selection.tabIndex!].grids.length ||
            _selection.widgetIndex! >=
                layout.tabs[_selection.tabIndex!].grids[_selection.gridIndex!].widgets.length) {
          child = _emptyInspector();
        } else {
          final int tabIndex = _selection.tabIndex!;
          final int gridIndex = _selection.gridIndex!;
          final int widgetIndex = _selection.widgetIndex!;
          child = HomeBuilderPropertySheet.buildWidgetEditorPanel(
            context: context,
            widget: layout.tabs[tabIndex].grids[gridIndex].widgets[widgetIndex],
            parentGridType: layout.tabs[tabIndex].grids[gridIndex].gridType,
            plugins: _activePlugins(),
            onChanged: (NewHomeScreenBody body) {
              _updateDraft(
                HomeBuilderMutations.updateWidget(
                  layout: _draftLayout!,
                  tabIndex: tabIndex,
                  gridIndex: gridIndex,
                  widgetIndex: widgetIndex,
                  widget: body,
                ),
              );
            },
          );
        }
        break;
      case _InspectorPanelType.none:
        child = _emptyInspector();
        break;
    }
    final String inspectorKey = switch (_inspectorPanelType) {
      _InspectorPanelType.appBar => "inspector-appbar-${_inspectorRefreshToken}",
      _InspectorPanelType.floatingWidget =>
        "inspector-floating-widget-${_inspectorRefreshToken}",
      _InspectorPanelType.theme => "inspector-theme-${_inspectorRefreshToken}",
      _InspectorPanelType.tab => "inspector-tab-${_selection.tabIndex ?? -1}",
      _InspectorPanelType.grid =>
        "inspector-grid-${_selection.tabIndex ?? -1}-${_selection.gridIndex ?? -1}-${_inspectorRefreshToken}",
      _InspectorPanelType.widget =>
        "inspector-widget-${_selection.tabIndex ?? -1}-${_selection.gridIndex ?? -1}-${_selection.widgetIndex ?? -1}-${_inspectorRefreshToken}",
      _InspectorPanelType.none => "inspector-none",
    };
    return Container(
      color: Colors.white,
      child: SafeArea(
        left: false,
        child: KeyedSubtree(
          key: ValueKey<String>(inspectorKey),
          child: child,
        ),
      ),
    );
  }

  Widget _emptyInspector() {
    return Center(
      child: Text(
        "Select Theme, Floating widget, App Bar, Tab, Grid or Widget to edit.",
        style: context.theme.textTheme.paragraph2Dark,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildRightPreviewPane({
    required NewHomeScreenLayout layout,
    required Widget child,
  }) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: _wrapPreviewInFrame(
                  Column(
                    children: <Widget>[
                      _buildPreviewPaneAppBar(layout),
                      Expanded(child: child),
                    ],
                  ),
                ),
              ),
              if (_isEditMode)
                Positioned(
                  top: 10,
                  right: 12,
                  child: Material(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(10),
                    elevation: 2,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Tooltip(
                          message: "Undo",
                          child: IconButton(
                            onPressed: _undoStack.isNotEmpty ? _undo : null,
                            icon: const Icon(Icons.undo),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                        Tooltip(
                          message: "Redo",
                          child: IconButton(
                            onPressed: _redoStack.isNotEmpty ? _redo : null,
                            icon: const Icon(Icons.redo),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewPaneAppBar(NewHomeScreenLayout layout) {
    return AppBar(
      backgroundColor: layout.appBar.background != null
          ? BackgroundHelper.getColor(layout.appBar.background ?? 'white', context)
          : context.theme.white,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      leadingWidth: 0,
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      title: StandardAppBar(
        disableOtherScreensNavigation: true,
        syncVisible: true,
        currentRoute: AppRouter.home,
        syncWidget: Material(
          color: context.theme.transparent,
          child: ToolbarIcon(
            imageName: getCompanyIconConfig(context)?.syncIconUrl ?? 'assets/images/ic_sync.svg',
            height: 24,
            width: 24,
            onClick: () {},
          ),
        ),
      ),
    );
  }

  Widget _buildPreviewCanvas(NewHomeScreenLayout layout) {
    final Widget preview = HomeFloatingWidgetOverlay(
      layout: layout,
      child: NewHomeScreenWidget(
        key: ValueKey<String>(
          "edit-${layout.themeOrDefault.defaultTabId ?? 'none'}-${layout.tabs.length}",
        ),
        layout: layout,
        isInitState: false,
        searchBar: HeadingWithSearch(isSearching: false, key: UniqueKey()),
      ),
    );
    return preview;
  }

  Widget _wrapPreviewInFrame(Widget child) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double scrollCanvasHeight = 692;
        return SingleChildScrollView(
          child: SizedBox(
            height: scrollCanvasHeight,
            child: ClipRect(
              child: Center(
                child: DevicePreview(
                  enabled: true,
                  defaultDevice: devicePreview.Devices.android.samsungGalaxyS20,
                  isToolbarVisible: false,
                  backgroundColor: Colors.grey.shade100,
                  builder: (BuildContext deviceContext) {
                    return Align(
                      alignment: Alignment.topCenter,
                      child: MediaQuery(
                        data: MediaQuery.of(deviceContext).copyWith(size: const Size(600, 800)),
                        child: child,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _updateDraft(
    NewHomeScreenLayout layout, {
    bool addToHistory = true,
  }) {
    if (addToHistory && _draftLayout != null) {
      _undoStack.add(HomeBuilderMutations.cloneLayout(_draftLayout!));
      if (_undoStack.length > _maxHistoryStates) {
        _undoStack.removeAt(0);
      }
      _redoStack.clear();
    }
    setState(() {
      _draftLayout = layout;
    });
    final LoginResponseData? existing = context.preferences.getLoginNewData();
    if (existing != null) {
      context.preferences.setLoginNewResponse(
        existing.copyWith(homeScreenLayout: layout),
      );
    }
    context.homeScreenWidgetInfo.init(layout);
  }

  void _updateFloatingWidget(HomeScreenFloatingWidget? floatingWidget) {
    if (_draftLayout == null) {
      return;
    }
    final NewHomeScreenLayout current = _draftLayout!;
    _updateDraft(
      NewHomeScreenLayout(
        appBar: current.appBar,
        theme: current.theme,
        tabs: current.tabs,
        floatingWidget: floatingWidget,
      ),
    );
  }

  void _undo() {
    if (_undoStack.isEmpty || _draftLayout == null) {
      return;
    }
    _redoStack.add(HomeBuilderMutations.cloneLayout(_draftLayout!));
    final NewHomeScreenLayout previous = _undoStack.removeLast();
    _updateDraft(previous, addToHistory: false);
  }

  void _redo() {
    if (_redoStack.isEmpty || _draftLayout == null) {
      return;
    }
    _undoStack.add(HomeBuilderMutations.cloneLayout(_draftLayout!));
    if (_undoStack.length > _maxHistoryStates) {
      _undoStack.removeAt(0);
    }
    final NewHomeScreenLayout next = _redoStack.removeLast();
    _updateDraft(next, addToHistory: false);
  }

  void _resetHistory() {
    _undoStack.clear();
    _redoStack.clear();
  }

  void _addTab() {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    if (_draftLayout!.tabs.length >= 5) {
      _showMessage("You can add a maximum of 5 tabs");
      return;
    }
    final int tabNumber = _draftLayout!.tabs.length + 1;
    final HomeScreenTab tabTemplate = HomeBuilderMutations.createTabTemplate(index: tabNumber);
    final Set<String> usedIds = _draftLayout!.tabs.map((HomeScreenTab tab) => tab.id).toSet();
    final HomeScreenTab tab =
        tabTemplate.copyWith(id: _makeUniqueTabId(tabTemplate.id, usedIds));
    final NewHomeScreenLayout draft = HomeBuilderMutations.addTab(
      layout: _draftLayout!,
      tab: tab,
    );
    _selection = HomeBuilderSelection(tabIndex: draft.tabs.length - 1);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.tab,
      tabIndex: draft.tabs.length - 1,
    );
    _inspectorPanelType = _InspectorPanelType.tab;
    _updateDraft(draft);
  }

  void _deleteTab(int tabIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    if (_draftLayout!.tabs.length <= 1) {
      _showMessage("At least one tab is required.");
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.deleteTab(
      layout: _draftLayout!,
      tabIndex: tabIndex,
    );
    final int nextTabIndex = tabIndex >= draft.tabs.length ? draft.tabs.length - 1 : tabIndex;
    _selection = HomeBuilderSelection(tabIndex: nextTabIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.tab,
      tabIndex: nextTabIndex,
    );
    _inspectorPanelType = _InspectorPanelType.tab;
    _updateDraft(draft);
  }

  void _focusTabNode(int tabIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    _selection = HomeBuilderSelection(tabIndex: tabIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.tab,
      tabIndex: tabIndex,
    );
    _inspectorPanelType = _InspectorPanelType.tab;
    setState(() {});
  }

  void _focusThemeNode() {
    _treeSelection = const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.theme);
    setState(() {
      _inspectorPanelType = _InspectorPanelType.theme;
    });
  }

  void _focusFloatingWidgetNode() {
    _treeSelection = const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.floatingWidget);
    setState(() {
      _inspectorPanelType = _InspectorPanelType.floatingWidget;
    });
  }

  void _focusAppBarNode() {
    _treeSelection = const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.appBar);
    setState(() {
      _inspectorPanelType = _InspectorPanelType.appBar;
    });
  }

  void _focusGridNode(int tabIndex, int gridIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    _selection = HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.grid,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
    );
    setState(() {
      _inspectorPanelType = _InspectorPanelType.grid;
    });
  }

  void _focusWidgetNode(int tabIndex, int gridIndex, int widgetIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    _selection = HomeBuilderSelection(
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex,
    );
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.widget,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex,
    );
    setState(() {
      _inspectorPanelType = _InspectorPanelType.widget;
    });
  }

  void _deleteGrid(int tabIndex, int gridIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.deleteGrid(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
    );
    _selection = HomeBuilderSelection(tabIndex: tabIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.tab,
      tabIndex: tabIndex,
    );
    _inspectorPanelType = _InspectorPanelType.tab;
    _updateDraft(draft);
  }

  void _duplicateGrid(int tabIndex, int gridIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.duplicateGrid(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
    );
    _selection = HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex + 1);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.grid,
      tabIndex: tabIndex,
      gridIndex: gridIndex + 1,
    );
    _inspectorPanelType = _InspectorPanelType.grid;
    _updateDraft(draft);
  }

  void _deleteWidget(int tabIndex, int gridIndex, int widgetIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.deleteWidget(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex,
    );
    _selection = HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.grid,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
    );
    _inspectorPanelType = _InspectorPanelType.grid;
    _updateDraft(draft);
  }

  void _duplicateWidget(int tabIndex, int gridIndex, int widgetIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.duplicateWidget(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex,
    );
    _selection = HomeBuilderSelection(
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex + 1,
    );
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.widget,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex + 1,
    );
    _inspectorPanelType = _InspectorPanelType.widget;
    _updateDraft(draft);
  }

  void _duplicateTab(int tabIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    if (_draftLayout!.tabs.length >= 5) {
      _showMessage("You can add a maximum of 5 tabs");
      return;
    }
    final NewHomeScreenLayout draft =
        HomeBuilderMutations.duplicateTab(layout: _draftLayout!, tabIndex: tabIndex);
    _selection = HomeBuilderSelection(tabIndex: tabIndex + 1);
    _treeSelection =
        HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.tab, tabIndex: tabIndex + 1);
    _inspectorPanelType = _InspectorPanelType.tab;
    _updateDraft(draft);
  }

  void _moveTab(int tabIndex, int direction) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final int targetIndex = tabIndex + direction;
    if (targetIndex < 0 || targetIndex >= _draftLayout!.tabs.length) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.moveTab(
      layout: _draftLayout!,
      fromTabIndex: tabIndex,
      toTabIndex: targetIndex,
    );
    _selection = HomeBuilderSelection(tabIndex: targetIndex);
    _treeSelection =
        HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.tab, tabIndex: targetIndex);
    _inspectorPanelType = _InspectorPanelType.tab;
    _updateDraft(draft);
  }

  void _addGridToTab(int tabIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final HomeScreenGrid grid = HomeBuilderMutations.createGridTemplate(GridType.grid);
    final NewHomeScreenLayout draft = HomeBuilderMutations.addGrid(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      grid: grid,
    );
    final int gridIndex = draft.tabs[tabIndex].grids.length - 1;
    _selection = HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.grid,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
    );
    _inspectorPanelType = _InspectorPanelType.grid;
    _updateDraft(draft);
  }

  void _moveGridWithinTab(int tabIndex, int gridIndex, int direction) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final int targetIndex = gridIndex + direction;
    final int count = _draftLayout!.tabs[tabIndex].grids.length;
    if (targetIndex < 0 || targetIndex >= count) {
      _showMessage(direction < 0 ? "Grid is already at top." : "Grid is already at bottom.");
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.moveGrid(
      layout: _draftLayout!,
      fromTabIndex: tabIndex,
      fromGridIndex: gridIndex,
      toTabIndex: tabIndex,
      toGridIndex: targetIndex,
    );
    _selection = HomeBuilderSelection(tabIndex: tabIndex, gridIndex: targetIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.grid,
      tabIndex: tabIndex,
      gridIndex: targetIndex,
    );
    _inspectorPanelType = _InspectorPanelType.grid;
    _updateDraft(draft);
  }

  void _addWidgetToGrid(int tabIndex, int gridIndex) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final NewHomeScreenBody body = HomeBuilderMutations.createWidgetTemplate();
    final NewHomeScreenLayout draft = HomeBuilderMutations.addWidget(
      layout: _draftLayout!,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widget: body,
    );
    final int widgetIndex = draft.tabs[tabIndex].grids[gridIndex].widgets.length - 1;
    _selection =
        HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex, widgetIndex: widgetIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.widget,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: widgetIndex,
    );
    _inspectorPanelType = _InspectorPanelType.widget;
    _updateDraft(draft);
  }

  void _moveWidgetWithinGrid(int tabIndex, int gridIndex, int widgetIndex, int direction) {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      return;
    }
    final int targetIndex = widgetIndex + direction;
    final int count = _draftLayout!.tabs[tabIndex].grids[gridIndex].widgets.length;
    if (targetIndex < 0 || targetIndex >= count) {
      return;
    }
    final NewHomeScreenLayout draft = HomeBuilderMutations.moveWidget(
      layout: _draftLayout!,
      fromTabIndex: tabIndex,
      fromGridIndex: gridIndex,
      fromWidgetIndex: widgetIndex,
      toTabIndex: tabIndex,
      toGridIndex: gridIndex,
      toWidgetIndex: targetIndex,
    );
    _selection =
        HomeBuilderSelection(tabIndex: tabIndex, gridIndex: gridIndex, widgetIndex: targetIndex);
    _treeSelection = HomeBuilderTreeSelection(
      type: HomeBuilderTreeNodeType.widget,
      tabIndex: tabIndex,
      gridIndex: gridIndex,
      widgetIndex: targetIndex,
    );
    _inspectorPanelType = _InspectorPanelType.widget;
    _updateDraft(draft);
  }

  void _toggleTabCollapse(int tabIndex) {
    final String key = "tab:$tabIndex";
    setState(() {
      if (_collapsedTabKeys.contains(key)) {
        _collapsedTabKeys.remove(key);
      } else {
        _collapsedTabKeys.add(key);
      }
    });
  }

  void _toggleGridCollapse(int tabIndex, int gridIndex) {
    final String key = "grid:$tabIndex:$gridIndex";
    setState(() {
      if (_collapsedGridKeys.contains(key)) {
        _collapsedGridKeys.remove(key);
      } else {
        _collapsedGridKeys.add(key);
      }
    });
  }

  Future<void> _publishLayout({
    bool validate = true,
    bool showFeedback = true,
  }) async {
    if (!_ensureDraftLayout(context.preferences.getLoginNewData()?.homeScreenLayout)) {
      if (showFeedback) {
        _showMessage("No layout available for publish.");
      }
      return;
    }
    if (validate) {
      final String? validationError = _validateLayout(_draftLayout!);
      if (validationError != null) {
        if (showFeedback) {
          _showMessage(validationError);
        }
        return;
      }
    }
    final Map<String, dynamic> payload = <String, dynamic>{
      "methodName": _methodHomeScreenLayoutUpdated,
      "data": _draftLayout!.toJson(),
    };
    if (context.mounted) {
      WebMessageEventStream().postToParent(jsonEncode(payload));
    }
    if (showFeedback) {
      setState(() {
        _lastPublishedAt = DateTime.now();
      });
      _showMessage(
        "Layout published${_lastPublishedAt == null ? '' : ' at ${_lastPublishedAt!.toLocal()}'}",
      );
    }
  }

  String? _validateLayout(NewHomeScreenLayout layout) {
    if (layout.tabs.isEmpty) {
      return "At least one tab is required.";
    }
    for (int tabIndex = 0; tabIndex < layout.tabs.length; tabIndex++) {
      final HomeScreenTab tab = layout.tabs[tabIndex];
      if (tab.id.trim().isEmpty || tab.heading.trim().isEmpty) {
        return "Tab ${tabIndex + 1} requires non-empty id and heading.";
      }
      for (int gridIndex = 0; gridIndex < tab.grids.length; gridIndex++) {
        final HomeScreenGrid grid = tab.grids[gridIndex];
        final bool needsWidgets = grid.gridType == GridType.grid ||
            grid.gridType == GridType.horizontalList ||
            grid.gridType == GridType.staggered;
        if (needsWidgets && grid.widgets.isEmpty) {
          return "Grid ${gridIndex + 1} in tab ${tabIndex + 1} must have at least one widget.";
        }
        for (int widgetIndex = 0; widgetIndex < grid.widgets.length; widgetIndex++) {
          final NewHomeScreenBody body = grid.widgets[widgetIndex];
          if (body.name.trim().isEmpty) {
            return "Widget ${widgetIndex + 1} in grid ${gridIndex + 1} requires a name.";
          }
        }
      }
    }
    return null;
  }

  void _showMessage(String text) {

    ToastNew.show(context: context, title: text, type: ToastType.warning);
  }

  void _resetSelectionToTheme() {
    _selection = HomeBuilderSelection();
    _treeSelection = const HomeBuilderTreeSelection(type: HomeBuilderTreeNodeType.theme);
    _inspectorPanelType = _InspectorPanelType.theme;
  }

  bool _ensureDraftLayout(NewHomeScreenLayout? fallbackLayout) {
    if (_draftLayout != null) {
      return true;
    }
    if (fallbackLayout == null) {
      return false;
    }
    _draftLayout = HomeBuilderMutations.cloneLayout(fallbackLayout);
    return true;
  }

  String _gridPanelDisplayTitle({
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

  NewHomeScreenLayout _syncTabIdWithName({
    required NewHomeScreenLayout layout,
    required int tabIndex,
    required HomeScreenTab updatedTab,
  }) {
    final NewHomeScreenLayout draft = HomeBuilderMutations.cloneLayout(layout);
    final HomeScreenTab oldTab = draft.tabs[tabIndex];
    final String baseId = updatedTab.heading.trim().isEmpty
        ? oldTab.id
        : updatedTab.heading.trim();
    final Set<String> usedIds = <String>{
      for (int i = 0; i < draft.tabs.length; i++)
        if (i != tabIndex) draft.tabs[i].id,
    };
    final String resolvedId = _makeUniqueTabId(baseId, usedIds);
    draft.tabs[tabIndex] = updatedTab.copyWith(id: resolvedId);
    if (draft.themeOrDefault.defaultTabId == oldTab.id) {
      draft.theme = draft.themeOrDefault.copyWith(defaultTabId: resolvedId);
    }
    return draft;
  }

  String _makeUniqueTabId(String baseId, Set<String> usedIds) {
    if (!usedIds.contains(baseId)) {
      return baseId;
    }
    int suffix = 2;
    while (usedIds.contains("$baseId-$suffix")) {
      suffix++;
    }
    return "$baseId-$suffix";
  }

  NewHomeScreenLayout _normalizeLayoutForEditor(NewHomeScreenLayout layout) {
    final NewHomeScreenLayout draft = HomeBuilderMutations.cloneLayout(layout);
    final Set<String> usedIds = <String>{};
    int nextIndexSeed = draft.tabs.length + 1;
    String generateUniqueId() {
      String candidate = "tab_$nextIndexSeed";
      while (usedIds.contains(candidate)) {
        nextIndexSeed++;
        candidate = "tab_$nextIndexSeed";
      }
      nextIndexSeed++;
      return candidate;
    }

    for (int index = 0; index < draft.tabs.length; index++) {
      final HomeScreenTab tab = draft.tabs[index];
      String normalizedId = tab.id.trim();
      if (normalizedId.isEmpty || usedIds.contains(normalizedId)) {
        normalizedId = generateUniqueId();
      }
      usedIds.add(normalizedId);
      if (normalizedId != tab.id) {
        draft.tabs[index] = tab.copyWith(id: normalizedId);
      }
    }

    final String? currentDefaultTabId = draft.themeOrDefault.defaultTabId;
    if (draft.tabs.isNotEmpty &&
        currentDefaultTabId != null &&
        !usedIds.contains(currentDefaultTabId)) {
      draft.theme = draft.themeOrDefault.copyWith(defaultTabId: draft.tabs.first.id);
    }
    return draft;
  }

  List<ActivePlugin> _activePlugins() {
    return context.preferences
            .getLoginNewData()
            ?.activePlugins
            .whereType<ActivePlugin>()
            .toList() ??
        <ActivePlugin>[];
  }

  void _updateActivePlugins(List<ActivePlugin> plugins) {
    final LoginResponseData? existing = context.preferences.getLoginNewData();
    if (existing == null) {
      return;
    }
    context.preferences.setLoginNewResponse(
      existing.copyWith(activePlugins: plugins),
    );
  }

  void _applyFallbackBranding(
    String methodName,
    Map<String, dynamic> dataSentFromAdminPanelCode,
  ) {
    if (methodName != _methodCompanyBranding || dataSentFromAdminPanelCode["data"] == null) {
      return;
    }
    final Branding companyBranding = Branding.fromJson(
      dataSentFromAdminPanelCode["data"] as Map<String, dynamic>,
    );
    GetCompanyDetails.verifyAndDownloadFonts(companyBranding).then((_) {
      context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
      setState(() {});
    });
    context.theme.setBrandingValuesFromServer(companyBranding: companyBranding);
  }
}

enum _InspectorPanelType {
  none,
  appBar,
  floatingWidget,
  theme,
  tab,
  grid,
  widget,
}
