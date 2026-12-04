// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_new.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseNew _$LoginResponseNewFromJson(Map<String, dynamic> json) =>
    LoginResponseNew(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : LoginResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseNewToJson(LoginResponseNew instance) {
  final val = <String, dynamic>{
    'success': instance.success,
    'message': instance.message,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('data', instance.data?.toJson());
  return val;
}

LoginResponseData _$LoginResponseDataFromJson(Map<String, dynamic> json) =>
    LoginResponseData(
        accessToken: json['access_token'] as String,
        homeScreenLayout: NewHomeScreenLayout.fromJson(
            json['home_screen_layout_v2'] as Map<String, dynamic>),
        refreshToken: json['refresh_token'] as String,
        user: User.fromJson(json['user'] as Map<String, dynamic>),
        metaRules: (json['meta_rules'] as List<dynamic>)
            .map((e) => MetaRule.fromJson(e as Map<String, dynamic>))
            .toList(),
        activePlugins: (json['active_plugins'] as List<dynamic>)
            .map((e) => e == null
                ? null
                : ActivePlugin.fromJson(e as Map<String, dynamic>))
            .toList(),
        clientMetaData: (json['client_metadata'] as Map<String, dynamic>?));

Map<String, dynamic> _$LoginResponseDataToJson(LoginResponseData instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'home_screen_layout_v2': instance.homeScreenLayout.toJson(),
      'refresh_token': instance.refreshToken,
      'user': instance.user.toJson(),
      'meta_rules': instance.metaRules.map((e) => e.toJson()).toList(),
      'active_plugins': instance.activePlugins.map((e) => e?.toJson()).toList(),
      'client_metadata': instance.clientMetaData,
    };

HomeScreenAppBar _$HomeScreenAppBarFromJson(Map<String, dynamic> json) =>
    HomeScreenAppBar(
      actions: (json['actions'] as List<dynamic>)
          .map((e) => Action.fromJson(e as Map<String, dynamic>))
          .toList(),
      companyName: json['company_name'] as String,
      companyLogoUrl: json['company_logo_url'] as String,
      isBackButtonVisible: json['is_back_button_visible'] as bool,
      isSyncButtonVisible: json['is_sync_button_visible'] as bool,
      background: json['background'] as String?,
      fontColor: json['font_color'] as String?,
    );

Map<String, dynamic> _$HomeScreenAppBarToJson(HomeScreenAppBar instance) {
  final val = <String, dynamic>{
    'actions': instance.actions.map((e) => e.toJson()).toList(),
    'company_name': instance.companyName,
    'company_logo_url': instance.companyLogoUrl,
    'is_back_button_visible': instance.isBackButtonVisible,
    'is_sync_button_visible': instance.isSyncButtonVisible,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('background', instance.background);
  writeNotNull('font_color', instance.fontColor);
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

const _$FontColorEnumMap = {
  FontColor.light: 'light',
  FontColor.dark: 'dark',
};

Action _$ActionFromJson(Map<String, dynamic> json) => Action(
      iconUrl: json['icon_url'] as String,
      plugin: $enumDecode(_$WidgetNameEnumMap, json['plugin'],
          unknownValue: WidgetName.unknown),
    );

Map<String, dynamic> _$ActionToJson(Action instance) => <String, dynamic>{
      'icon_url': instance.iconUrl,
      'plugin': _$WidgetNameEnumMap[instance.plugin]!,
    };

const _$WidgetNameEnumMap = {
  WidgetName.profile: 'profile',
  WidgetName.marketing_collateral: 'marketing_collateral',
  WidgetName.customer_presentation: 'customer_presentation',
  WidgetName.poster_of_the_day: 'poster_of_the_day',
  WidgetName.digital_visiting_card: 'digital_visiting_card',
  WidgetName.agenda: 'agenda',
  WidgetName.quick_links: 'quick_links',
  WidgetName.your_progress: 'your_progress',
  WidgetName.timer_challenge: 'timer_challenge',
  WidgetName.launchpad: 'launchpad',
  WidgetName.roleplay: 'roleplay',
  WidgetName.pitchwiz: 'pitchwiz',
  WidgetName.pitchwiz_reviewer_dashboard: 'pitchwiz_reviewer_dashboard',
  WidgetName.product_bundle: 'product_bundle',
  WidgetName.mf_sales_bundle: 'mf_sales_bundle',
  WidgetName.home_page_background: 'home_page_background',
  WidgetName.home: 'home',
  WidgetName.manager_dashboards: 'manager_dashboards',
  WidgetName.banners: 'banners',
  WidgetName.highlights: 'highlights',
  WidgetName.bi_automation: 'bi_automation',
  WidgetName.insight_viewer: 'insight_viewer',
  WidgetName.insight_creator: 'insight_creator',
  WidgetName.insight_approver: 'insight_approver',
  WidgetName.unknown: 'unknown',
};

WelcomeConfig _$WelcomeConfigFromJson(Map<String, dynamic> json) =>
    WelcomeConfig(
      backgroundColor: json['background_color'] as String?,
      description: json['description'] as String,
      fontColor: json['font_color'] as String?,
      heading: json['heading'] as String,
    );

Map<String, dynamic> _$WelcomeConfigToJson(WelcomeConfig instance) {
  final val = <String, dynamic>{
    'description': instance.description,
    'heading': instance.heading,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('background_color', instance.backgroundColor);
  writeNotNull('font_color', instance.fontColor);
  return val;
}

FloatingWidget _$FloatingWidgetFromJson(Map<String, dynamic> json) =>
    FloatingWidget(
      deeplink: json['deeplink'] as String?,
      title: json['title'] as String?,
      background: $enumDecodeNullable(
              _$BackgroundColorEnumMap, json['background'],
              unknownValue: BackgroundColor.black) ??
          BackgroundColor.black,
      fontColor: $enumDecodeNullable(_$FontColorEnumMap, json['font_color'],
              unknownValue: FontColor.dark) ??
          FontColor.dark,
      iconUrl: json['icon_url'] as String?,
    );

Map<String, dynamic> _$FloatingWidgetToJson(FloatingWidget instance) =>
    <String, dynamic>{
      'deeplink': instance.deeplink,
      'title': instance.title,
      'background': _$BackgroundColorEnumMap[instance.background]!,
      'font_color': _$FontColorEnumMap[instance.fontColor]!,
      'icon_url': instance.iconUrl,
    };

MetaRule _$MetaRuleFromJson(Map<String, dynamic> json) => MetaRule(
      id: json['id'] as int,
      metaName: json['meta_name'] as String,
      displayName: json['display_name'] as String,
      roleCode: json['role_code'] as String,
      metaType: json['meta_type'] as String,
      isMandatory: json['is_mandatory'] as bool,
      isVisible: json['is_visible'] as bool,
      isActive: json['is_active'] as bool,
      isEditable: json['is_editable'] as bool,
      defaultValue: json['default_value'] as String?,
      order: json['order'] as int,
    );

Map<String, dynamic> _$MetaRuleToJson(MetaRule instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'meta_name': instance.metaName,
    'role_code': instance.roleCode,
    'display_name': instance.displayName,
    'meta_type': instance.metaType,
    'is_mandatory': instance.isMandatory,
    'is_visible': instance.isVisible,
    'is_active': instance.isActive,
    'is_editable': instance.isEditable,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('default_value', instance.defaultValue);
  val['order'] = instance.order;
  return val;
}

ActivePlugin _$ActivePluginFromJson(Map<String, dynamic> json) => ActivePlugin(
      id: json['id'] as int,
      name: json['name'] as String,
      heading: json['heading'] as String,
      description: json['description'] as String?,
      hint: json['hint'] as String?,
      iconUrl: json['icon_url'] as String?,
      adminUrl: json['admin_url'] as String?,
      appUrl: json['app_url'] as String?,
      isEnabled: json['is_enabled'] as bool? ?? false,
      appLinkId: json['app_link_id'] as int?,
      appLink: json['app_link'] == null
          ? null
          : AppLinkResponse.fromJson(json['app_link'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActivePluginToJson(ActivePlugin instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
    'heading': instance.heading,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('description', instance.description);
  writeNotNull('hint', instance.hint);
  writeNotNull('icon_url', instance.iconUrl);
  writeNotNull('admin_url', instance.adminUrl);
  writeNotNull('app_url', instance.appUrl);
  val['is_enabled'] = instance.isEnabled;
  writeNotNull('app_link_id', instance.appLinkId);
  writeNotNull('app_link', instance.appLink?.toJson());
  return val;
}

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String? ?? '',
      profileImageUrl: json['profile_image_url'] as String?,
      countryCode: json['country_code'] as String?,
      designation: json['designation'] as String?,
      reportingTo: json['reporting_to'] as String?,
      externalUniqueId: json['external_unique_id'] as String?,
      email: json['email'] as String?,
      teamName: json['team_name'] as String?,
      previousLoginAt: (json['previous_login_at'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      adminPreviousLoginAt: (json['admin_previous_login_at'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      userMetaData: json['user_meta_data'] as Map<String, dynamic>?,
      phone: json['phone'] as String?,
      roles:
          (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isManager: json['is_manager'] as bool?,
      isSignupRequired: json['is_signup_required'] as bool?,
      createdViaSignup: json['created_via_signup'] as bool?,
      isRegistered: json['is_registered'] as bool?,
    );

Map<String, dynamic> _$UserToJson(User instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'first_name': instance.firstName,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('last_name', instance.lastName);
  writeNotNull('profile_image_url', instance.profileImageUrl);
  writeNotNull('country_code', instance.countryCode);
  writeNotNull('designation', instance.designation);
  writeNotNull('reporting_to', instance.reportingTo);
  writeNotNull('external_unique_id', instance.externalUniqueId);
  writeNotNull('email', instance.email);
  writeNotNull('team_name', instance.teamName);
  writeNotNull('previous_login_at', instance.previousLoginAt);
  writeNotNull('admin_previous_login_at', instance.adminPreviousLoginAt);
  writeNotNull('user_meta_data', instance.userMetaData);
  writeNotNull('is_signup_required', instance.isSignupRequired);
  writeNotNull('phone', instance.phone);
  writeNotNull('roles', instance.roles);
  writeNotNull('is_manager', instance.isManager);
  writeNotNull('created_via_signup', instance.createdViaSignup);
  writeNotNull('is_registered', instance.isRegistered);
  return val;
}

SmartSellIcon _$SmartSellIconFromJson(Map<String, dynamic> json) =>
    SmartSellIcon(
      icon: json['icon'] as String,
      text: json['text'] as String,
    );

Map<String, dynamic> _$SmartSellIconToJson(SmartSellIcon instance) =>
    <String, dynamic>{
      'icon': instance.icon,
      'text': instance.text,
    };
