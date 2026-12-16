// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_home_screen_layout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewHomeScreenLayout _$NewHomeScreenLayoutFromJson(Map<String, dynamic> json) =>
    NewHomeScreenLayout(
      appBar: HomeScreenAppBar.fromJson(
        json['app_bar'] as Map<String, dynamic>,
      ),
      theme: json['theme'] == null
          ? null
          : HomeScreenTheme.fromJson(json['theme'] as Map<String, dynamic>),
      tabs: json['tabs'] == null
          ? <HomeScreenTab>[]
          : (json['tabs'] as List<dynamic>)
                .map((e) => HomeScreenTab.fromJson(e as Map<String, dynamic>))
                .toList(),
      floatingWidget: json['floating_widget'] == null
          ? null
          : HomeScreenFloatingWidget.fromJson(
              json['floating_widget'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$NewHomeScreenLayoutToJson(
  NewHomeScreenLayout instance,
) => <String, dynamic>{
  'app_bar': instance.appBar.toJson(),
  if (instance.theme case final value?) 'theme': value.toJson(),
  'tabs': instance.tabs.map((e) => e.toJson()).toList(),
  if (instance.floatingWidget case final value?)
    'floating_widget': value.toJson(),
};

HomeScreenTheme _$HomeScreenThemeFromJson(Map<String, dynamic> json) =>
    HomeScreenTheme(
      bodyHorizontalPadding:
          (json['body_horizontal_padding'] as num?)?.toDouble() ?? 12.0,
      bodyVerticalPadding:
          (json['body_vertical_padding'] as num?)?.toDouble() ?? 12.0,
      gridCornerRadius:
          $enumDecodeNullable(
            _$ChildrenCornerRadiusEnumMap,
            json['grid_corner_radius'],
            unknownValue: ChildrenCornerRadius.medium,
          ) ??
          ChildrenCornerRadius.medium,
      gridShadow:
          $enumDecodeNullable(
            _$GridShadowTypeEnumMap,
            json['grid_shadow'],
            unknownValue: GridShadowType.dark,
          ) ??
          GridShadowType.dark,
      childrenShadow:
          $enumDecodeNullable(
            _$GridShadowTypeEnumMap,
            json['children_shadow'],
            unknownValue: GridShadowType.dark,
          ) ??
          GridShadowType.dark,
      defaultTabId: json['default_tab_id'] as String?,
    );

Map<String, dynamic> _$HomeScreenThemeToJson(HomeScreenTheme instance) =>
    <String, dynamic>{
      'body_horizontal_padding': instance.bodyHorizontalPadding,
      'body_vertical_padding': instance.bodyVerticalPadding,
      'grid_corner_radius':
          _$ChildrenCornerRadiusEnumMap[instance.gridCornerRadius]!,
      'grid_shadow': _$GridShadowTypeEnumMap[instance.gridShadow]!,
      'children_shadow': _$GridShadowTypeEnumMap[instance.childrenShadow]!,
      if (instance.defaultTabId case final value?) 'default_tab_id': value,
    };

const _$ChildrenCornerRadiusEnumMap = {
  ChildrenCornerRadius.none: 'none',
  ChildrenCornerRadius.small: 'small',
  ChildrenCornerRadius.medium: 'medium',
  ChildrenCornerRadius.large: 'large',
};

const _$GridShadowTypeEnumMap = {
  GridShadowType.none: 'none',
  GridShadowType.dark: 'dark',
  GridShadowType.light: 'light',
};

HomeScreenTab _$HomeScreenTabFromJson(Map<String, dynamic> json) =>
    HomeScreenTab(
      id: json['id'] as String,
      heading: json['heading'] as String,
      icon: json['icon'] as String,
      webBackground: json['web_background'] as String?,
      mobileBackground: json['mobile_background'] as String?,
      tabBackground: json['tab_background'] as String?,
      fontColor: json['font_color'] as String?,
      grids: (json['grids'] as List<dynamic>)
          .map((e) => HomeScreenGrid.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HomeScreenTabToJson(HomeScreenTab instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'heading': instance.heading,
    'icon': instance.icon,
    'grids': instance.grids.map((e) => e.toJson()).toList(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('web_background', instance.webBackground);
  writeNotNull('mobile_background', instance.mobileBackground);
  writeNotNull('tab_background', instance.tabBackground);
  writeNotNull('font_color', instance.fontColor);
  return val;
}

HomeScreenGrid _$HomeScreenGridFromJson(Map<String, dynamic> json) =>
    HomeScreenGrid(
      heading: json['heading'] as String?,
      fontColor: json['font_color'] as String? ?? 'dark',
      headingAlignment: json['heading_alignment'] as String? ?? 'left',
      description: json['description'] as String?,
      hint: json['hint'] as String?,
      iconUrl: json['icon_url'] as String?,
      name: json['name'] as String?,
      numColumns: (json['num_columns'] as num?)?.toInt() ?? 1,
      background: json['background'] as String? ?? 'white',
      hasGridShadow: json['has_grid_shadow'] as bool? ?? true,
      hasChildrenShadow: json['has_children_shadow'] as bool? ?? false,
      gridType:
          $enumDecodeNullable(
            _$GridTypeEnumMap,
            json['grid_type'],
            unknownValue: GridType.grid,
          ) ??
          GridType.grid,
      overrideCornerRadius: json['override_corner_radius'] as bool? ?? false,
      overrideChildCornerRadius: json['override_child_corner_radius'] as bool?,
      overrideMargin: json['override_margin'] == null
          ? null
          : GridMargin.fromJson(
              json['override_margin'] as Map<String, dynamic>,
            ),
      widgets: (json['widgets'] as List<dynamic>)
          .map((e) => NewHomeScreenBody.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HomeScreenGridToJson(
  HomeScreenGrid instance,
) => <String, dynamic>{
  if (instance.heading case final value?) 'heading': value,
  if (instance.fontColor case final value?) 'font_color': value,
  if (instance.headingAlignment case final value?) 'heading_alignment': value,
  if (instance.description case final value?) 'description': value,
  if (instance.hint case final value?) 'hint': value,
  if (instance.iconUrl case final value?) 'icon_url': value,
  if (instance.name case final value?) 'name': value,
  'num_columns': instance.numColumns,
  'background': instance.background,
  'has_grid_shadow': instance.hasGridShadow,
  'has_children_shadow': instance.hasChildrenShadow,
  'grid_type': _$GridTypeEnumMap[instance.gridType]!,
  if (instance.overrideCornerRadius case final value?)
    'override_corner_radius': value,
  if (instance.overrideChildCornerRadius case final value?)
    'override_child_corner_radius': value,
  if (instance.overrideMargin?.toJson() case final value?)
    'override_margin': value,
  'widgets': instance.widgets.map((e) => e.toJson()).toList(),
};

const _$GridTypeEnumMap = {
  GridType.horizontalList: 'horizontal_list',
  GridType.grid: 'grid',
  GridType.staggered: 'staggered',
  GridType.banners: 'banners',
  GridType.highlights: 'highlights',
  GridType.launchpad: 'launchpad',
  GridType.mfSalesBundle: 'mf_sales_bundle',
  GridType.productBundle: 'product_bundle',
  GridType.welcomeText: 'welcome_text',
};

GridMargin _$GridMarginFromJson(Map<String, dynamic> json) => GridMargin(
  top: (json['top'] as num).toDouble(),
  bottom: (json['bottom'] as num).toDouble(),
  left: (json['left'] as num).toDouble(),
  right: (json['right'] as num).toDouble(),
);

Map<String, dynamic> _$GridMarginToJson(GridMargin instance) =>
    <String, dynamic>{
      'top': instance.top,
      'bottom': instance.bottom,
      'left': instance.left,
      'right': instance.right,
    };

NewHomeScreenBody _$NewHomeScreenBodyFromJson(Map<String, dynamic> json) =>
    NewHomeScreenBody(
      background: json['background'] as String? ?? 'transparent',
      description: json['description'] as String,
      fontColor: json['font_color'] as String? ?? 'dark',
      heading: json['heading'] as String,
      hint: json['hint'] as String,
      iconUrl: json['icon_url'] as String,
      name: json['name'] as String? ?? '',
      tags: json['tags'] as String? ?? '',
      appLink: json['app_link'] == null
          ? null
          : AppLinkResponse.fromJson(json['app_link'] as Map<String, dynamic>),
      appLinkId: (json['app_link_id'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toDouble(),
      lineColor: json['line_color'] as String?,
      lineThickness: (json['line_thickness'] as num?)?.toDouble(),
      flex: (json['flex'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$NewHomeScreenBodyToJson(NewHomeScreenBody instance) =>
    <String, dynamic>{
      'background': instance.background,
      'description': instance.description,
      'font_color': instance.fontColor,
      'heading': instance.heading,
      'hint': instance.hint,
      'icon_url': instance.iconUrl,
      'name': instance.name,
      'tags': instance.tags,
      if (instance.appLinkId case final value?) 'app_link_id': value,
      if (instance.appLink?.toJson() case final value?) 'app_link': value,
      if (instance.height case final value?) 'height': value,
      if (instance.lineColor case final value?) 'line_color': value,
      if (instance.lineThickness case final value?) 'line_thickness': value,
      if (instance.flex case final value?) 'flex': value,
    };

HomeScreenFloatingWidget _$HomeScreenFloatingWidgetFromJson(
  Map<String, dynamic> json,
) => HomeScreenFloatingWidget(
  pluginName: json['plugin_name'] as String?,
  title: json['title'] as String?,
  background: json['background'] as String?,
  fontColor: json['font_color'] as String? ?? 'dark',
  iconUrl: json['icon_url'] as String?,
);

Map<String, dynamic> _$HomeScreenFloatingWidgetToJson(
  HomeScreenFloatingWidget instance,
) {
  final val = <String, dynamic>{'font_color': instance.fontColor};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('plugin_name', instance.pluginName);
  writeNotNull('title', instance.title);
  writeNotNull('background', instance.background);
  writeNotNull('icon_url', instance.iconUrl);
  return val;
}

const _$BackgroundColorEnumMap = {
  BackgroundColor.black: 'black',
  BackgroundColor.white: 'white',
  BackgroundColor.darkGrey: 'dark_grey',
  BackgroundColor.lightGrey: 'light_grey',
  BackgroundColor.primaryLight: 'primary_light',
  BackgroundColor.primaryDark: 'primary_dark',
  BackgroundColor.accentLight: 'accent_light',
  BackgroundColor.accentDark: 'accent_dark',
  BackgroundColor.secondaryLight: 'secondary_light',
  BackgroundColor.secondaryDark: 'secondary_dark',
  BackgroundColor.brandPrimaryLight: 'brand_primary_light',
  BackgroundColor.brandPrimaryDark: 'brand_primary_dark',
  BackgroundColor.brandSecondaryLight: 'brand_secondary_light',
  BackgroundColor.brandSecondaryDark: 'brand_secondary_dark',
  BackgroundColor.brandTertiaryLight: 'brand_tertiary_light',
  BackgroundColor.brandTertiaryDark: 'brand_tertiary_dark',
  BackgroundColor.fontColorLight: 'font_color_light',
  BackgroundColor.fontColorDark: 'font_color_dark',
  BackgroundColor.transparent: 'transparent',
};
