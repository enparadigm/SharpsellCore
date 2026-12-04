import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

part 'new_home_screen_layout.g.dart';

@JsonSerializable()
class NewHomeScreenLayout {
  NewHomeScreenLayout({
    required this.appBar,
    this.theme,
    required this.tabs,
    this.floatingWidget,
  });

  @JsonKey(name: "app_bar")
  HomeScreenAppBar appBar;
  HomeScreenTheme? theme;
  @JsonKey(name: "tabs", defaultValue: <HomeScreenTab>[])
  List<HomeScreenTab> tabs;
  @JsonKey(name: "floating_widget")
  HomeScreenFloatingWidget? floatingWidget;

  /// Returns the theme, or a default theme if null
  HomeScreenTheme get themeOrDefault =>
      theme ??
      HomeScreenTheme(
        bodyHorizontalPadding: 12.0,
        bodyVerticalPadding: 12.0,
        gridCornerRadius: ChildrenCornerRadius.none,
        gridShadow: GridShadowType.none,
        childrenShadow: GridShadowType.none,
        defaultTabId: null,
      );

  NewHomeScreenLayout copyWith({
    HomeScreenAppBar? appBar,
    HomeScreenTheme? theme,
    List<HomeScreenTab>? tabs,
    HomeScreenFloatingWidget? floatingWidget,
  }) =>
      NewHomeScreenLayout(
        appBar: appBar ?? this.appBar,
        theme: theme ?? this.theme,
        tabs: tabs ?? this.tabs,
        floatingWidget: floatingWidget ?? this.floatingWidget,
      );

  factory NewHomeScreenLayout.fromJson(Map<String, dynamic> json) =>
      _$NewHomeScreenLayoutFromJson(json);

  Map<String, dynamic> toJson() => _$NewHomeScreenLayoutToJson(this);
}

@JsonSerializable()
class HomeScreenTheme {
  HomeScreenTheme({
    required this.bodyHorizontalPadding,
    required this.bodyVerticalPadding,
    required this.gridCornerRadius,
    required this.gridShadow,
    required this.childrenShadow,
    this.defaultTabId,
  });

  @JsonKey(name: "body_horizontal_padding", defaultValue: 12.0)
  double bodyHorizontalPadding;
  @JsonKey(name: "body_vertical_padding", defaultValue: 12.0)
  double bodyVerticalPadding;
  @JsonKey(
    name: "grid_corner_radius",
    defaultValue: ChildrenCornerRadius.medium,
    unknownEnumValue: ChildrenCornerRadius.medium,
  )
  ChildrenCornerRadius gridCornerRadius; // default medium
  @JsonKey(
    name: "grid_shadow",
    defaultValue: GridShadowType.dark,
    unknownEnumValue: GridShadowType.dark,
  )
  GridShadowType gridShadow; //default to medium
  @JsonKey(
    name: "children_shadow",
    defaultValue: GridShadowType.dark,
    unknownEnumValue: GridShadowType.dark,
  )
  GridShadowType childrenShadow;
  @JsonKey(name: "default_tab_id")
  String? defaultTabId;

  HomeScreenTheme copyWith({
    double? bodyHorizontalPadding,
    double? bodyVerticalPadding,
    ChildrenCornerRadius? gridCornerRadius,
    GridShadowType? gridShadow,
    GridShadowType? childrenShadow,
    String? defaultTabId,
  }) =>
      HomeScreenTheme(
        bodyHorizontalPadding: bodyHorizontalPadding ?? this.bodyHorizontalPadding,
        bodyVerticalPadding: bodyVerticalPadding ?? this.bodyVerticalPadding,
        gridCornerRadius: gridCornerRadius ?? this.gridCornerRadius,
        gridShadow: gridShadow ?? this.gridShadow,
        childrenShadow: childrenShadow ?? this.childrenShadow,
        defaultTabId: defaultTabId ?? this.defaultTabId,
      );

  factory HomeScreenTheme.fromJson(Map<String, dynamic> json) => _$HomeScreenThemeFromJson(json);

  Map<String, dynamic> toJson() => _$HomeScreenThemeToJson(this);
}

/// Controls grid and child corner radii.
///
/// Mapping:
/// - none  => Grid: 0px,  Children: 0px
/// - small => Grid: 8px,  Children: 8px
/// - medium=> Grid: 16px, Children: 8px
/// - large => Grid: 24px, Children: 16px
enum ChildrenCornerRadius {
  @JsonValue('none')
  none,
  @JsonValue('small')
  small,
  @JsonValue('medium')
  medium,
  @JsonValue('large')
  large,
}

/// Controls default shadows for grid and child cards.
///
/// - none  => No shadow
/// - dark  => X0, Y2, Blur 8,  Opacity 16%, #000000
/// - light => X0, Y2, Blur 24, Opacity 12%, #000000
enum GridShadowType {
  @JsonValue('none')
  none,
  @JsonValue('dark')
  dark,
  @JsonValue('light')
  light,
}

/// Controls the layout type of the grid.
///
/// - horizontalList => Horizontal scrolling list (single row, scrollable)
/// - grid          => Standard grid layout with num_columns
/// - staggered     => Single row with flex-based widths
/// Special widget types:
/// - banners => Banners widget
/// - highlights => Highlights widget
/// - launchpad => LaunchpadHomeWidget
/// - mf_heading_with_search => MfHeadingWithSearch widget
/// - heading_with_search => HeadingWithSearch widget
enum GridType {
  @JsonValue('horizontal_list')
  horizontalList,
  @JsonValue('grid')
  grid,
  @JsonValue('staggered')
  staggered,
  @JsonValue('banners')
  banners,
  @JsonValue('highlights')
  highlights,
  @JsonValue('launchpad')
  launchpad,
  @JsonValue('mf_sales_bundle')
  mfSalesBundle,
  @JsonValue('product_bundle')
  productBundle,
  @JsonValue('welcome_text')
  welcomeText,
}

@JsonSerializable()
class HomeScreenTab {
  HomeScreenTab({
    required this.id,
    required this.heading,
    required this.icon,
    required this.grids,
    this.webBackground,
    this.mobileBackground,
    this.tabBackground,
    this.fontColor,
  });

  String id;
  String heading;
  String icon;
  @JsonKey(name: "web_background")
  String? webBackground;
  @JsonKey(name: "mobile_background")
  String? mobileBackground;
  @JsonKey(name: "tab_background")
  String? tabBackground;
  @JsonKey(name: "font_color")
  String? fontColor;
  List<HomeScreenGrid> grids;

  HomeScreenTab copyWith({
    String? id,
    String? heading,
    String? icon,
    String? webBackground,
    String? mobileBackground,
    String? tabBackground,
    String? fontColor,
    List<HomeScreenGrid>? grids,
  }) =>
      HomeScreenTab(
        id: id ?? this.id,
        heading: heading ?? this.heading,
        icon: icon ?? this.icon,
        webBackground: webBackground ?? this.webBackground,
        mobileBackground: mobileBackground ?? this.mobileBackground,
        tabBackground: tabBackground ?? this.tabBackground,
        fontColor: fontColor ?? this.fontColor,
        grids: grids ?? this.grids,
      );

  factory HomeScreenTab.fromJson(Map<String, dynamic> json) => _$HomeScreenTabFromJson(json);

  Map<String, dynamic> toJson() => _$HomeScreenTabToJson(this);
}

@JsonSerializable()
class HomeScreenGrid {
  HomeScreenGrid({
    required this.numColumns,
    required this.background,
    required this.hasGridShadow,
    required this.hasChildrenShadow,
    required this.gridType,
    required this.widgets,
    this.heading,
    this.fontColor,
    this.headingAlignment,
    this.description,
    this.hint,
    this.iconUrl,
    this.name,
    this.overrideCornerRadius,
    this.overrideChildCornerRadius,
    this.overrideMargin,
  });

  String? heading;
  @JsonKey(name: "font_color", defaultValue: "dark")
  String? fontColor;
  @JsonKey(name: "heading_alignment", defaultValue: "left")
  String? headingAlignment;
  String? description;
  String? hint;
  @JsonKey(name: "icon_url")
  String? iconUrl;
  String? name;

  @JsonKey(name: "num_columns", defaultValue: 1)
  int numColumns;
  @JsonKey(name: "background", defaultValue: "white")
  String background;
  @JsonKey(name: "has_grid_shadow", defaultValue: true)
  bool hasGridShadow;
  @JsonKey(name: "has_children_shadow", defaultValue: false)
  bool hasChildrenShadow;
  @JsonKey(
    name: "grid_type",
    defaultValue: GridType.grid,
    unknownEnumValue: GridType.grid,
  )
  GridType gridType;
  @JsonKey(name: "override_corner_radius", defaultValue: false)
  bool? overrideCornerRadius;
  @JsonKey(name: "override_child_corner_radius")
  bool? overrideChildCornerRadius;
  @JsonKey(name: "override_margin")
  GridMargin? overrideMargin;
  List<NewHomeScreenBody> widgets;

  HomeScreenGrid copyWith({
    String? heading,
    String? fontColor,
    String? headingAlignment,
    String? description,
    String? hint,
    String? iconUrl,
    String? name,
    int? numColumns,
    String? background,
    bool? hasGridShadow,
    bool? hasChildrenShadow,
    GridType? gridType,
    bool? overrideCornerRadius,
    bool? overrideChildCornerRadius,
    GridMargin? overrideMargin,
    List<NewHomeScreenBody>? widgets,
  }) =>
      HomeScreenGrid(
        heading: heading ?? this.heading,
        fontColor: fontColor ?? this.fontColor,
        headingAlignment: headingAlignment ?? this.headingAlignment,
        description: description ?? this.description,
        hint: hint ?? this.hint,
        iconUrl: iconUrl ?? this.iconUrl,
        name: name ?? this.name,
        numColumns: numColumns ?? this.numColumns,
        background: background ?? this.background,
        hasGridShadow: hasGridShadow ?? this.hasGridShadow,
        hasChildrenShadow: hasChildrenShadow ?? this.hasChildrenShadow,
        gridType: gridType ?? this.gridType,
        overrideCornerRadius: overrideCornerRadius ?? this.overrideCornerRadius,
        overrideChildCornerRadius: overrideChildCornerRadius ?? this.overrideChildCornerRadius,
        overrideMargin: overrideMargin ?? this.overrideMargin,
        widgets: widgets ?? this.widgets,
      );

  factory HomeScreenGrid.fromJson(Map<String, dynamic> json) => _$HomeScreenGridFromJson(json);

  Map<String, dynamic> toJson() => _$HomeScreenGridToJson(this);
}

@JsonSerializable()
class GridMargin {
  GridMargin({
    required this.top,
    required this.bottom,
    required this.left,
    required this.right,
  });

  double top;
  double bottom;
  double left;
  double right;

  GridMargin copyWith({
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) =>
      GridMargin(
        top: top ?? this.top,
        bottom: bottom ?? this.bottom,
        left: left ?? this.left,
        right: right ?? this.right,
      );

  factory GridMargin.fromJson(Map<String, dynamic> json) => _$GridMarginFromJson(json);

  Map<String, dynamic> toJson() => _$GridMarginToJson(this);
}

@JsonSerializable()
class NewHomeScreenBody {
  NewHomeScreenBody({
    required this.background,
    required this.description,
    required this.fontColor,
    required this.heading,
    required this.hint,
    required this.iconUrl,
    required this.name,
    this.tags = "",
    this.appLink,
    this.appLinkId,
    this.height,
    this.lineColor,
    this.lineThickness,
    this.flex,
  });

  @JsonKey(name: "background", defaultValue: "transparent")
  String background;
  String description;
  @JsonKey(name: "font_color", defaultValue: "dark")
  String fontColor;
  String heading;
  String hint;
  @JsonKey(name: 'icon_url')
  String iconUrl;
  @JsonKey(name: 'name', defaultValue: "")
  String name;
  @JsonKey(name: 'tags', defaultValue: "")
  String tags;
  @JsonKey(name: "app_link_id")
  int? appLinkId;
  @JsonKey(name: "app_link")
  AppLinkResponse? appLink;
  @JsonKey(name: "height")
  double? height;
  @JsonKey(name: "line_color")
  String? lineColor;
  @JsonKey(name: "line_thickness")
  double? lineThickness;
  @JsonKey(name: "flex")
  double? flex; // For staggered layout: determines relative width

  NewHomeScreenBody copyWith({
    String? background,
    String? description,
    String? fontColor,
    String? heading,
    String? hint,
    String? iconUrl,
    String? name,
    String? tags,
    int? appLinkId,
    AppLinkResponse? appLink,
    double? height,
    String? lineColor,
    double? lineThickness,
    double? flex,
  }) =>
      NewHomeScreenBody(
        background: background ?? this.background,
        description: description ?? this.description,
        fontColor: fontColor ?? this.fontColor,
        heading: heading ?? this.heading,
        hint: hint ?? this.hint,
        iconUrl: iconUrl ?? this.iconUrl,
        name: name ?? this.name,
        tags: tags ?? this.tags,
        appLinkId: appLinkId ?? this.appLinkId,
        appLink: appLink ?? this.appLink,
        height: height ?? this.height,
        lineColor: lineColor ?? this.lineColor,
        lineThickness: lineThickness ?? this.lineThickness,
        flex: flex ?? this.flex,
      );

  factory NewHomeScreenBody.fromJson(Map<String, dynamic> json) =>
      _$NewHomeScreenBodyFromJson(json);

  Map<String, dynamic> toJson() => _$NewHomeScreenBodyToJson(this);
}

@JsonSerializable()
class HomeScreenFloatingWidget {
  HomeScreenFloatingWidget({
    required this.fontColor,
    this.pluginName,
    this.title,
    this.background,
    this.iconUrl,
  });

  @JsonKey(name: "plugin_name")
  String? pluginName;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "background")
  String? background;
  @JsonKey(name: "font_color", defaultValue: "dark")
  String fontColor;
  @JsonKey(name: "icon_url")
  String? iconUrl;

  HomeScreenFloatingWidget copyWith({
    String? pluginName,
    String? title,
    String? background,
    String? fontColor,
    String? iconUrl,
  }) =>
      HomeScreenFloatingWidget(
        pluginName: pluginName ?? this.pluginName,
        title: title ?? this.title,
        background: background ?? this.background,
        fontColor: fontColor ?? this.fontColor,
        iconUrl: iconUrl ?? this.iconUrl,
      );

  factory HomeScreenFloatingWidget.fromJson(Map<String, dynamic> json) =>
      _$HomeScreenFloatingWidgetFromJson(json);

  Map<String, dynamic> toJson() => _$HomeScreenFloatingWidgetToJson(this);
}
