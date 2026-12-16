import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

part 'login_response_new.g.dart';

@JsonSerializable()
class LoginResponseNew {
  LoginResponseNew({
    required this.success,
    required this.message,
    required this.data,
  });

  bool success;
  String message;
  @JsonKey(name: "data")
  LoginResponseData? data;

  LoginResponseNew copyWith({
    bool? success,
    String? message,
    LoginResponseData? data,
  }) =>
      LoginResponseNew(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory LoginResponseNew.fromJson(Map<String, dynamic> json) => _$LoginResponseNewFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseNewToJson(this);
}

@JsonSerializable()
class LoginResponseData {
  LoginResponseData({
    required this.accessToken,
    required this.homeScreenLayout,
    required this.refreshToken,
    required this.user,
    required this.metaRules,
    required this.activePlugins,
    this.clientMetaData,
  });

  @JsonKey(name: "access_token")
  String accessToken;
  @JsonKey(name: "home_screen_layout_v2")
  NewHomeScreenLayout homeScreenLayout;
  @JsonKey(name: "refresh_token")
  String refreshToken;
  User user;
  @JsonKey(name: "meta_rules")
  List<MetaRule> metaRules;
  @JsonKey(name: "active_plugins")
  List<ActivePlugin?> activePlugins;
  @JsonKey(name: "client_metadata")
  Map<String, dynamic>? clientMetaData;

  LoginResponseData copyWith({
    String? accessToken,
    NewHomeScreenLayout? homeScreenLayout,
    String? refreshToken,
    User? user,
    List<MetaRule>? metaRules,
    List<ActivePlugin?>? activePlugins,
    Map<String, dynamic>? clientMetaData,
  }) =>
      LoginResponseData(
        accessToken: accessToken ?? this.accessToken,
        homeScreenLayout: homeScreenLayout ?? this.homeScreenLayout,
        refreshToken: refreshToken ?? this.refreshToken,
        user: user ?? this.user,
        metaRules: metaRules ?? this.metaRules,
        activePlugins: activePlugins ?? this.activePlugins,
        clientMetaData: clientMetaData ?? this.clientMetaData,
      );

  factory LoginResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseDataToJson(this);
}

@JsonSerializable()
class HomeScreenAppBar {
  HomeScreenAppBar({
    required this.actions,
    required this.companyName,
    required this.companyLogoUrl,
    required this.isBackButtonVisible,
    required this.isSyncButtonVisible,
    this.background,
    this.fontColor,
  });

  List<Action> actions;
  @JsonKey(name: "company_name")
  String companyName;
  @JsonKey(name: "company_logo_url")
  String companyLogoUrl;
  @JsonKey(name: "is_back_button_visible")
  bool isBackButtonVisible;
  @JsonKey(name: "is_sync_button_visible")
  bool isSyncButtonVisible;
  @JsonKey(name: "background")
  String? background;
  @JsonKey(name: "font_color")
  String? fontColor;

  HomeScreenAppBar copyWith({
    List<Action>? actions,
    String? companyName,
    String? companyLogoUrl,
    bool? isBackButtonVisible,
    bool? isSyncButtonVisible,
    String? background,
    String? fontColor,
  }) =>
      HomeScreenAppBar(
        actions: actions ?? this.actions,
        companyName: companyName ?? this.companyName,
        companyLogoUrl: companyLogoUrl ?? this.companyLogoUrl,
        isBackButtonVisible: isBackButtonVisible ?? this.isBackButtonVisible,
        isSyncButtonVisible: isSyncButtonVisible ?? this.isSyncButtonVisible,
        background: background ?? this.background,
        fontColor: fontColor ?? this.fontColor,
      );

  factory HomeScreenAppBar.fromJson(Map<String, dynamic> json) => _$HomeScreenAppBarFromJson(json);

  Map<String, dynamic> toJson() => _$HomeScreenAppBarToJson(this);
}

@JsonSerializable()
class Action {
  Action({
    required this.iconUrl,
    required this.plugin,
  });

  @JsonKey(name: "icon_url")
  String iconUrl;
  @JsonKey(name: 'plugin', unknownEnumValue: WidgetName.unknown)
  WidgetName plugin;

  Action copyWith({
    String? iconUrl,
    WidgetName? plugin,
  }) =>
      Action(
        iconUrl: iconUrl ?? this.iconUrl,
        plugin: plugin ?? this.plugin,
      );

  factory Action.fromJson(Map<String, dynamic> json) => _$ActionFromJson(json);

  Map<String, dynamic> toJson() => _$ActionToJson(this);
}

@JsonSerializable()
class WelcomeConfig {
  WelcomeConfig({
    required this.description,
    required this.heading,
    this.backgroundColor,
    this.fontColor,
  });

  @JsonKey(name: "background_color")
  String? backgroundColor;
  String description;
  @JsonKey(name: 'font_color')
  String? fontColor;
  String heading;

  WelcomeConfig copyWith({
    String? backgroundColor,
    String? description,
    String? fontColor,
    String? heading,
  }) =>
      WelcomeConfig(
        backgroundColor: backgroundColor ?? this.backgroundColor,
        description: description ?? this.description,
        fontColor: fontColor ?? this.fontColor,
        heading: heading ?? this.heading,
      );

  factory WelcomeConfig.fromJson(Map<String, dynamic> json) => _$WelcomeConfigFromJson(json);

  Map<String, dynamic> toJson() => _$WelcomeConfigToJson(this);
}

@JsonSerializable()
class FloatingWidget {
  FloatingWidget({
    required this.background,
    required this.fontColor,
    this.deeplink,
    this.title,
    this.iconUrl,
  });

  @JsonKey(name: "deeplink")
  String? deeplink;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(
      name: "background",
      defaultValue: BackgroundColor.black,
      unknownEnumValue: BackgroundColor.black)
  BackgroundColor background;
  @JsonKey(name: "font_color", defaultValue: FontColor.dark, unknownEnumValue: FontColor.dark)
  FontColor fontColor;
  @JsonKey(name: "icon_url")
  String? iconUrl;

  factory FloatingWidget.fromJson(Map<String, dynamic> json) => _$FloatingWidgetFromJson(json);

  Map<String, dynamic> toJson() => _$FloatingWidgetToJson(this);
}

@JsonSerializable()
class MetaRule {
  MetaRule({
    required this.id,
    required this.metaName,
    required this.displayName,
    required this.roleCode,
    required this.metaType,
    required this.isMandatory,
    required this.isVisible,
    required this.isActive,
    required this.isEditable,
    required this.defaultValue,
    required this.order,
  });

  int id;
  @JsonKey(name: "meta_name")
  String metaName;
  @JsonKey(name: "role_code")
  String roleCode;
  @JsonKey(name: "display_name")
  String displayName;
  @JsonKey(name: "meta_type")
  String metaType;
  @JsonKey(name: "is_mandatory")
  bool isMandatory;
  @JsonKey(name: "is_visible")
  bool isVisible;
  @JsonKey(name: "is_active")
  bool isActive;
  @JsonKey(name: "is_editable")
  bool isEditable;
  @JsonKey(name: "default_value")
  String? defaultValue;
  int order;

  MetaRule copyWith({
    int? id,
    String? roleCode,
    String? metaName,
    String? displayName,
    String? metaType,
    bool? isMandatory,
    bool? isVisible,
    bool? isActive,
    bool? isEditable,
    String? defaultValue,
    int? order,
  }) =>
      MetaRule(
        id: id ?? this.id,
        metaName: metaName ?? this.metaName,
        displayName: displayName ?? this.displayName,
        metaType: metaType ?? this.metaType,
        roleCode: roleCode ?? this.roleCode,
        isMandatory: isMandatory ?? this.isMandatory,
        isVisible: isVisible ?? this.isVisible,
        isActive: isActive ?? this.isActive,
        isEditable: isEditable ?? this.isEditable,
        defaultValue: defaultValue ?? this.defaultValue,
        order: order ?? this.order,
      );

  factory MetaRule.fromJson(Map<String, dynamic> json) => _$MetaRuleFromJson(json);

  Map<String, dynamic> toJson() => _$MetaRuleToJson(this);
}

@JsonSerializable()
class ActivePlugin {
  ActivePlugin({
    required this.id,
    required this.name,
    required this.heading,
    required this.description,
    required this.hint,
    required this.iconUrl,
    required this.adminUrl,
    required this.appUrl,
    required this.isEnabled,
    this.appLinkId,
    this.appLink,
  });

  int id;
  String name;
  String heading;
  String? description;
  String? hint;
  @JsonKey(name: "icon_url")
  String? iconUrl;
  @JsonKey(name: "admin_url")
  String? adminUrl;
  @JsonKey(name: "app_url")
  String? appUrl;
  @JsonKey(name: "is_enabled", defaultValue: false)
  bool isEnabled;
  @JsonKey(name: "app_link_id")
  int? appLinkId;
  @JsonKey(name: "app_link")
  AppLinkResponse? appLink;

  ActivePlugin copyWith({
    required bool isEnabled,
    int? id,
    int? appLinkId,
    AppLinkResponse? appLink,
    String? name,
    String? heading,
    String? description,
    String? hint,
    String? iconUrl,
    String? adminUrl,
    String? appUrl,
  }) =>
      ActivePlugin(
        id: id ?? this.id,
        name: name ?? this.name,
        heading: heading ?? this.heading,
        description: description ?? this.description,
        hint: hint ?? this.hint,
        iconUrl: iconUrl ?? this.iconUrl,
        adminUrl: adminUrl ?? this.adminUrl,
        appUrl: appUrl ?? this.appUrl,
        appLinkId: appLinkId ?? this.appLinkId,
        appLink: appLink ?? this.appLink,
        isEnabled: isEnabled,
      );

  factory ActivePlugin.fromJson(Map<String, dynamic> json) => _$ActivePluginFromJson(json);

  Map<String, dynamic> toJson() => _$ActivePluginToJson(this);
}

@JsonSerializable()
class User {
  User({
    required this.id,
    required this.firstName,
    this.lastName,
    this.profileImageUrl,
    this.countryCode,
    this.designation,
    this.reportingTo,
    this.externalUniqueId,
    this.email,
    this.teamName,
    this.userMetaData,
    this.phone,
    this.roles,
    this.isManager,
    this.isSignupRequired,
    this.previousLoginAt,
    this.adminPreviousLoginAt,
    this.createdViaSignup,
    this.isRegistered,
  });

  String id;
  @JsonKey(name: "first_name")
  String firstName;
  @JsonKey(name: "last_name", defaultValue: "")
  String? lastName;
  @JsonKey(name: "profile_image_url")
  String? profileImageUrl;
  @JsonKey(name: "country_code")
  String? countryCode;
  String? designation;
  @JsonKey(name: "reporting_to")
  String? reportingTo;
  @JsonKey(name: "external_unique_id")
  String? externalUniqueId;
  String? email;
  @JsonKey(name: "team_name")
  String? teamName;
  @JsonKey(name: "previous_login_at")
  List<String>? previousLoginAt;
  @JsonKey(name: "admin_previous_login_at")
  List<String>? adminPreviousLoginAt;
  @JsonKey(name: "user_meta_data")
  Map<String, dynamic>? userMetaData;
  @JsonKey(name: "is_signup_required")
  bool? isSignupRequired;
  String? phone;
  List<String>? roles;
  @JsonKey(name: "is_manager")
  bool? isManager;
  @JsonKey(name: "created_via_signup")
  bool? createdViaSignup;
  @JsonKey(name: "is_registered")
  bool? isRegistered;

  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? profileImageUrl,
    String? countryCode,
    String? designation,
    String? reportingTo,
    String? externalUniqueId,
    String? email,
    String? teamName,
    List<String>? previousLoginAt,
    List<String>? adminPreviousLoginAt,
    Map<String, String>? userMetaData,
    String? phone,
    List<String>? roles,
    bool? isManager,
    bool? isSignupRequired,
    bool? createdViaSignup,
    bool? isRegistered,
  }) =>
      User(
        id: id ?? this.id,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        profileImageUrl: profileImageUrl ?? this.profileImageUrl,
        countryCode: countryCode ?? this.countryCode,
        designation: designation ?? this.designation,
        reportingTo: reportingTo ?? this.reportingTo,
        externalUniqueId: externalUniqueId ?? this.externalUniqueId,
        email: email ?? this.email,
        teamName: teamName ?? this.teamName,
        previousLoginAt: previousLoginAt ?? this.previousLoginAt,
        adminPreviousLoginAt: adminPreviousLoginAt ?? this.adminPreviousLoginAt,
        userMetaData: userMetaData ?? this.userMetaData,
        phone: phone ?? this.phone,
        roles: roles ?? this.roles,
        isManager: isManager ?? this.isManager,
        isSignupRequired: isSignupRequired ?? this.isSignupRequired,
        createdViaSignup: createdViaSignup ?? this.createdViaSignup,
        isRegistered: isRegistered ?? this.isRegistered,
      );

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class SmartSellIcon {
  final String icon;
  final String text;

  SmartSellIcon({
    required this.icon,
    required this.text,
  });

  SmartSellIcon copyWithFileName({required String fileName}) {
    return SmartSellIcon(text: text, icon: fileName);
  }

  factory SmartSellIcon.fromJson(Map<String, dynamic> json) => _$SmartSellIconFromJson(json);

  Map<String, dynamic> toJson() => _$SmartSellIconToJson(this);
}

enum WidgetType {
  @JsonValue('welcome_text')
  welcomeText,
  @JsonValue('full_width')
  fullWidth,
  @JsonValue('half_width')
  halfWidth,
  @JsonValue('one_third')
  oneThird,
  @JsonValue('special')
  special,
  @JsonValue('toolbar')
  toolbar,
  @JsonValue('home_page_background')
  homePageBackground,
  @JsonValue('unknown')
  unknown,
}

enum WidgetName {
  @JsonValue('profile')
  profile,
  @JsonValue('marketing_collateral')
  marketing_collateral,
  @JsonValue('customer_presentation')
  customer_presentation,
  @JsonValue('poster_of_the_day')
  poster_of_the_day,
  @JsonValue('digital_visiting_card')
  digital_visiting_card,
  @JsonValue('lms')
  lms,
  @JsonValue('agenda')
  agenda,
  @JsonValue('quick_links')
  quick_links,
  @JsonValue('your_progress')
  your_progress,
  @JsonValue('timer_challenge')
  timer_challenge,
  @JsonValue('launchpad')
  launchpad,
  @JsonValue('roleplay')
  roleplay,
  @JsonValue('pitchwiz')
  pitchwiz,
  @JsonValue('pitchwiz_reviewer_dashboard')
  pitchwiz_reviewer_dashboard,
  @JsonValue('product_bundle')
  product_bundle,
  @JsonValue('mf_sales_bundle')
  mf_sales_bundle,
  @JsonValue('home_page_background')
  home_page_background,
  // value of home is just used on the application side, server doesn't send this
  @JsonValue('home')
  home,
  @JsonValue('manager_dashboards')
  manager_dashboards,
  @JsonValue('banners')
  banners,
  @JsonValue('highlights')
  highlights,
  @JsonValue('bi_automation')
  bi_automation,
  @JsonValue('insight_viewer')
  insight_viewer,
  @JsonValue('insight_creator')
  insight_creator,
  @JsonValue('insight_approver')
  insight_approver,
  @JsonValue('divider')
  divider,
  @JsonValue('commwiz')
  commwiz,
  @JsonValue('unknown')
  unknown,
}

enum FontColor {
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
}

enum BackgroundColor {
  @JsonValue('black')
  black,
  @JsonValue('white')
  white,
  @JsonValue('dark_grey')
  darkGrey,
  @JsonValue('light_grey')
  lightGrey,
  @JsonValue('primary_light')
  primaryLight,
  @JsonValue('primary_dark')
  primaryDark,
  @JsonValue('accent_light')
  accentLight,
  @JsonValue('accent_dark')
  accentDark,
  @JsonValue('secondary_light')
  secondaryLight,
  @JsonValue('secondary_dark')
  secondaryDark,
  @JsonValue('brand_primary_light')
  brandPrimaryLight,
  @JsonValue('brand_primary_dark')
  brandPrimaryDark,
  @JsonValue('brand_secondary_light')
  brandSecondaryLight,
  @JsonValue('brand_secondary_dark')
  brandSecondaryDark,
  @JsonValue('brand_tertiary_light')
  brandTertiaryLight,
  @JsonValue('brand_tertiary_dark')
  brandTertiaryDark,
  @JsonValue('font_color_light')
  fontColorLight,
  @JsonValue('font_color_dark')
  fontColorDark,
  @JsonValue('transparent')
  transparent
}
