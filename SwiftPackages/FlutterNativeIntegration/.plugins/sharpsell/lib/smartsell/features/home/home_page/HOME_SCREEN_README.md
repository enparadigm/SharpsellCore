# Home Screen Architecture

This document explains how the configurable home screen is modeled and rendered,
covering the data structure, defaults, and how the main widgets interpret layout
and background properties.

## High-level Flow

- The app receives a `NewHomeScreenLayout` (usually from login response).
- `HomeViewModel` holds the layout and triggers sync/update logic in
  `sharpsell/lib/smartsell/features/home/home_page`.
- `NewHomeScreenWidget` renders tabs and delegates each tab to `TabContentWidget`.
- `TabContentWidget` iterates grids and renders each one via `GridWidget`.
- Grid items dispatch navigation through `HomeViewModel.navigate`, which
  uses `HomeScreenNavigationHelper` to route or open URLs.

Runtime lifecycle (simplified):

```text
LoginResponseData.homeScreenLayout
        |
        v
SharpsellPreference().getLoginNewData()
        |
        v
HomeViewModel.homeLayout
        |
        v
ConfigurableHomeScreenV2 -> NewHomeScreenWidget -> TabContentWidget -> GridWidget
```

Key implementation files:

- `sharpsell/lib/smartsell/models/network/new_home_screen_layout.dart`
- `sharpsell/lib/smartsell/features/home/home_page/*`
- `sharpsell/lib/components/new_home_screen/*`
- `sharpsell/lib/standard_components/app_bar.dart`
- `sharpsell/lib/launchpad/components/large_screen_toolbar.dart`

## Data Model: Home Screen Structure

The layout is a hierarchy:

- Diagram (simplified):

```text
NewHomeScreenLayout
├─ appBar: HomeScreenAppBar
│  ├─ actions[]: Action
│  │  ├─ iconUrl
│  │  └─ plugin (WidgetName)
│  ├─ companyName
│  ├─ companyLogoUrl
│  ├─ isBackButtonVisible
│  ├─ isSyncButtonVisible
│  ├─ background (optional)
│  └─ fontColor (optional)
├─ theme: HomeScreenTheme (optional)
├─ tabs[]: HomeScreenTab
│  ├─ id, heading, icon
│  ├─ webBackground, mobileBackground, tabBackground, fontColor
│  └─ grids[]: HomeScreenGrid
│     ├─ heading, description, hint, iconUrl, name
│     ├─ numColumns
│     ├─ background, fontColor, headingAlignment
│     ├─ gridType
│     ├─ hasGridShadow, hasChildrenShadow
│     ├─ overrideCornerRadius, overrideChildCornerRadius
│     ├─ overrideMargin
│     └─ widgets[]: NewHomeScreenBody
│        ├─ background, heading, description, hint, fontColor
│        ├─ iconUrl, name, tags
│        ├─ appLink, appLinkId
│        └─ height, lineColor, lineThickness, flex (optional)
└─ floatingWidget: HomeScreenFloatingWidget (optional)
   ├─ pluginName
   ├─ title
   ├─ background
   ├─ fontColor
   └─ iconUrl
```

- `NewHomeScreenLayout`
  - `appBar`
  - `theme` (optional)
  - `tabs[]`
  - `floatingWidget` (optional)

- `HomeScreenTab`
  - `id`, `heading`, `icon`
  - `webBackground`, `mobileBackground`, `tabBackground`, `fontColor`
  - `grids[]`

- `HomeScreenGrid`
  - `heading`, `description`, `hint`, `iconUrl`, `name`
  - `numColumns`
  - `background`, `fontColor`, `headingAlignment`
  - `gridType`
  - `hasGridShadow`, `hasChildrenShadow`
  - `overrideCornerRadius`, `overrideChildCornerRadius`
  - `overrideMargin`
  - `widgets[]`

- `NewHomeScreenBody`
  - `background`, `heading`, `description`, `hint`, `fontColor`
  - `iconUrl`, `name`, `tags`
  - `appLink`, `appLinkId`
  - optional: `height`, `lineColor`, `lineThickness`, `flex`

- `HomeScreenTheme`
  - `bodyHorizontalPadding`, `bodyVerticalPadding`
  - `gridCornerRadius`, `gridShadow`, `childrenShadow`
  - `defaultTabId`

- `HomeScreenAppBar` (defined in `login_response_new.dart`)
  - `actions[]`: list of `Action`
    - `iconUrl`: icon URL string
    - `plugin`: `WidgetName` enum for navigation intent
  - `companyName`: string
  - `companyLogoUrl`: image URL
  - `isBackButtonVisible`: bool
  - `isSyncButtonVisible`: bool
  - `background`: string (optional, same background formats as grids)
  - `fontColor`: string (optional, same color formats as grids)

- `HomeScreenFloatingWidget`
  - `pluginName`: string (plugin key)
  - `title`: string
  - `background`: string
  - `fontColor`: string
  - `iconUrl`: string

## Default Values (JSON and Runtime)

Defaults from JSON annotations in `new_home_screen_layout.dart`:

- `NewHomeScreenLayout.tabs`: `[]`
- `HomeScreenAppBar`: no JSON defaults; all fields are required except
  `background` and `fontColor`, which are optional.
- `HomeScreenTheme`:
  - `body_horizontal_padding`: `12`
  - `body_vertical_padding`: `12`
  - `grid_corner_radius`: `medium`
  - `grid_shadow`: `dark`
  - `children_shadow`: `dark`
- `HomeScreenGrid`:
  - `font_color`: `"dark"`
  - `heading_alignment`: `"left"`
  - `num_columns`: `1`
  - `background`: `"white"`
  - `has_grid_shadow`: `true`
  - `has_children_shadow`: `false`
  - `grid_type`: `grid`
  - `override_corner_radius`: `false`
- `NewHomeScreenBody`:
  - `background`: `"transparent"`
  - `font_color`: `"dark"`
  - `name`: `""`
  - `tags`: `""`
- `HomeScreenFloatingWidget.fontColor`: `"dark"`

Runtime theme defaults used when `theme` is null:

- `bodyHorizontalPadding`: `12`
- `bodyVerticalPadding`: `12`
- `gridCornerRadius`: `none`
- `gridShadow`: `none`
- `childrenShadow`: `none`
- `defaultTabId`: `null`

Corner/shadow overrides (grid-level):

- `overrideCornerRadius == true` => grid radius forced to `0`
- `overrideChildCornerRadius == true` => child radius forced to `0`
- `hasGridShadow` / `hasChildrenShadow` enable theme shadows when true

## How Rendering Works

### Tabs

`NewHomeScreenWidget` selects the default tab using
`themeOrDefault.defaultTabId`. If not found, it uses the first tab. Tab
backgrounds and fonts are applied using `BackgroundHelper`.

### App Bar

`HomeScreenAppBar` is part of the layout payload but rendered outside of
`GridWidget` and `TabContentWidget`. Its actions map to `WidgetName` plugins.
Background and font color accept the same formats as grid backgrounds.

Where it renders:

- `standard_components/app_bar.dart` (mobile and web app bar)
- `launchpad/components/large_screen_toolbar.dart` (large screens / toolbars)

Action behavior notes:

- `actions[].plugin == WidgetName.profile` controls showing the profile icon.
- `isBackButtonVisible` controls SDK back button on supported devices.
- `isSyncButtonVisible` controls the sync action on home for large screens.

### Tab Content

`TabContentWidget` renders each `HomeScreenGrid` in a scroll view and applies
theme paddings. On tab change, it scrolls to top.

### Grid Rendering

`GridWidget` handles both layout and special widget behavior:

- If `gridType` is one of:
  `banners`, `highlights`, `launchpad`, `mf_sales_bundle`,
  `product_bundle`, `welcome_text`
  it renders specialized widgets (e.g., `HomeBanners`, `Highlights`,
  `LaunchpadHomeWidget`, search widgets, `WelcomeText`).

- Standard grid types:
  - `horizontalList`: renders a horizontal table with pagination dots.
  - `grid`: renders a table grid with spacing columns and row alignment.
  - `staggered`: renders a single-row table using `flex` widths.

Special widget mapping (how it is chosen):

- By `gridType`:

  - `banners` -> `HomeBanners`
  - `highlights` -> `Highlights`
  - `launchpad` -> `LaunchpadHomeWidget`
  - `mf_sales_bundle` -> `MfHeadingWithSearch`
  - `product_bundle` -> `HeadingWithSearch` / provided `searchBar`
  - `welcome_text` -> `WelcomeText`

- By `widget.name` (for non-special grids):

  - `divider` -> rendered by `_buildDivider`
  - `product_bundle`, `mf_sales_bundle`, `launchpad`, `banners`, `highlights`,
    `welcome_text` are treated specially when a grid contains a single widget.

Card visuals:

- Grid containers can receive background, corner radius, and shadow.
- Child items can also receive background, corner radius, and shadow.
- Backgrounds are computed via `BackgroundHelper`.

User interaction:

- Each grid item (non-divider) is wrapped with `InkWell`.
- Taps call `HomeViewModel.navigate` (debounced) and route based on widget data.

## Background Property

`BackgroundHelper` supports multiple background formats:

- **Network image**: `http://...` or `https://...`
- **Hex color**: `#RRGGBB` or `#AARRGGBB`
- **Gradient**: `G-color1-color2-direction`
  - Colors can be hex or enum names
  - Directions: `LR`, `RL`, `TB`, `BT`, `TLBR`, `TRBL`, `BLTR`, `BRTL`
- **Enum names**: `black`, `white`, `primary_light`, `accent_dark`, etc.
  - Special aliases: `dark` and `light` map to font colors

Enum names supported by `BackgroundHelper` / `BackgroundColor`:

- `black`
- `white`
- `dark_grey`
- `light_grey`
- `primary_light`
- `primary_dark`
- `accent_light`
- `accent_dark`
- `secondary_light`
- `secondary_dark`
- `font_color_light`
- `font_color_dark`
- `transparent`
- `dark` (alias for font_color_dark)
- `light` (alias for font_color_light)

When a background is used on a container, `BackgroundHelper.getDecoration()`
returns a `BoxDecoration` with image/gradient/color as appropriate.

App bar and floating widget backgrounds:

- `StandardAppBar` uses `BackgroundHelper.getDecoration()` when on home.
- `HomeScreenFloatingWidget` also uses the same background formats.

## Responsive Rules (Text and Layout Density)

`resolveGridLayoutRule()` in `grid_widget.dart` decides orientation and text
styles based on `numColumns` and breakpoints:

- `1` column: horizontal layout, large heading and description.
- `2` columns:
  - mobile/tablet portrait: vertical layout.
  - tablet landscape/web: horizontal layout.
- `3+` columns: quick actions (icon + heading only), layout depends on device.

This is why the same grid can render differently across breakpoints.

## Navigation Behavior

`HomeViewModel.navigate()` debounces taps and calls
`HomeScreenNavigationHelper.openViaRouteLocation()`. Routing logic:

- Special widget names route internally (marketing collateral, timer challenge,
  manager dashboards, mf sales bundle, launchpad, product bundle, etc.).
- If an `appLink` URL exists, it handles web vs native URLs and internal
  redirection before opening a webview.
- If no URL exists, it falls back to `openViaRouteName()` which maps widget
  names to RouterCommands.

## Notes on Home Screen Updates

`HomeViewModel.checkForHomeScreenLayoutUpdates()`:

- Fetches updated layout and active plugins.
- Removes grids/widgets whose plugins are not enabled.
- Updates login response and persists updated layout.

This keeps the home screen consistent with server-side plugin enablement.
