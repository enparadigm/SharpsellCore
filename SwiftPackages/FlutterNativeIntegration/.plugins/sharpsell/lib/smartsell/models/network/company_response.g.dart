// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompanyResponse _$CompanyResponseFromJson(Map<String, dynamic> json) => CompanyResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: CompanyInfo.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CompanyResponseToJson(CompanyResponse instance) => <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

CompanyInfo _$CompanyInfoFromJson(Map<String, dynamic> json) => CompanyInfo(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      global: Global.fromJson(json['global'] as Map<String, dynamic>),
      appLogin: (json['app_login'] as List<dynamic>)
          .map((e) => AppLogin.fromJson(e as Map<String, dynamic>))
          .toList(),
      branding: json['branding'] == null
          ? null
          : Branding.fromJson(json['branding'] as Map<String, dynamic>),
      templates: json['templates'] == null
          ? null
          : AppTemplateTexts.fromJson(json['templates'] as Map<String, dynamic>),
      versioning: json['versioning'] == null
          ? null
          : Versioning.fromJson(json['versioning'] as Map<String, dynamic>),
      welcomeMessage: json['welcome_message'] as String?,
      forcedLogoutSettings: json['forced_logout_settings'] == null
          ? null
          : ForcedLogoutSettings.fromJson(json['forced_logout_settings'] as Map<String, dynamic>),
      appDashboardConfig: json['app_dashboard_config'] == null
          ? null
          : AppDashboardConfig.fromJson(json['app_dashboard_config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CompanyInfoToJson(CompanyInfo instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'global': instance.global,
      'app_login': instance.appLogin,
      'branding': instance.branding,
      'templates': instance.templates,
      'versioning': instance.versioning,
      'welcome_message': instance.welcomeMessage,
      'forced_logout_settings': instance.forcedLogoutSettings,
      'app_dashboard_config': instance.appDashboardConfig,
    };

AppLogin _$AppLoginFromJson(Map<String, dynamic> json) => AppLogin(
      loginType: json['login_type'] as String,
      isDefault: json['is_default'] as bool,
      isEnable: json['is_enable'] as bool,
      order: (json['order'] as num).toInt(),
      openExternal: json['open_external'] as bool? ?? false,
      description: json['description'] as String?,
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      iconUrl: json['icon_url'] as String?,
      otpValidation: json['otp_validation'] as bool? ?? false,
      passwordValidation: json['password_validation'] as bool? ?? false,
      passwordMasked: json['password_masked'] as bool? ?? false,
      isDuplicate: json['is_duplicate'] as bool? ?? false,
      passwordLabel: json['password_label'] as String?,
      passwordVariable: json['password_variable'] as String?,
      supportIdentifier: json['support_identifier'] as String?,
      loginIdentifier: json['login_identifier'] as String?,
      loginIdentifierLabel: json['login_identifier_label'] as String?,
      isSelfSignupAllowed: json['is_self_signup_allowed'] as bool? ?? false,
      isUserRegistrationAllowed: json['is_user_registration_allowed'] as bool? ?? false,
    );

Map<String, dynamic> _$AppLoginToJson(AppLogin instance) => <String, dynamic>{
      'login_type': instance.loginType,
      'is_default': instance.isDefault,
      'is_enable': instance.isEnable,
      'order': instance.order,
      'open_external': instance.openExternal,
      'description': instance.description,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'icon_url': instance.iconUrl,
      'otp_validation': instance.otpValidation,
      'password_validation': instance.passwordValidation,
      'password_masked': instance.passwordMasked,
      'is_duplicate': instance.isDuplicate,
      'password_label': instance.passwordLabel,
      'password_variable': instance.passwordVariable,
      'support_identifier': instance.supportIdentifier,
      'login_identifier': instance.loginIdentifier,
      'login_identifier_label': instance.loginIdentifierLabel,
      'is_self_signup_allowed': instance.isSelfSignupAllowed,
      'is_user_registration_allowed': instance.isUserRegistrationAllowed,
    };

Branding _$BrandingFromJson(Map<String, dynamic> json) {
  final CompanyColors companyColors =
      CompanyColors.fromJson(json['company_colors'] as Map<String, dynamic>);
  return Branding(
    companyLogo: json['company_logo'] as String,
    companyColors: companyColors,
    companyColorsV2: json['company_colors_v2'] == null
        ? CompanyColorsV2.fromCompanyColors(companyColors)
        : CompanyColorsV2.fromJson(json['company_colors_v2'] as Map<String, dynamic>),
    fonts: Fonts.fromJson(json['fonts'] as Map<String, dynamic>),
    iconConfig: json['icon_config'] == null
        ? null
        : IconConfig.fromJson(json['icon_config'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$BrandingToJson(Branding instance) => <String, dynamic>{
      'company_logo': instance.companyLogo,
      'company_colors': instance.companyColors,
      'company_colors_v2': instance.companyColorsV2,
      'fonts': instance.fonts,
      'icon_config': instance.iconConfig,
    };

CompanyColors _$CompanyColorsFromJson(Map<String, dynamic> json) => CompanyColors(
      primaryLightColor: json['primary_light_color'] as String,
      primaryDarkColor: json['primary_dark_color'] as String,
      secondaryLightColor: json['secondary_light_color'] as String,
      secondaryDarkColor: json['secondary_dark_color'] as String,
      accentLightColor: json['accent_light_color'] as String,
      accentDarkColor: json['accent_dark_color'] as String,
      fontLightColor: json['font_light_color'] as String,
      fontDarkColor: json['font_dark_color'] as String,
      primaryFontFamily: json['primary_font_family_name'] as String,
      primaryFontFamilyUrl: json['primary_font_family_url'] as String,
      secondaryFontFamily: json['secondary_font_family_name'] as String,
      secondaryFontFamilyUrl: json['secondary_font_family_url'] as String,
    );

Map<String, dynamic> _$CompanyColorsToJson(CompanyColors instance) => <String, dynamic>{
      'primary_light_color': instance.primaryLightColor,
      'primary_dark_color': instance.primaryDarkColor,
      'secondary_light_color': instance.secondaryLightColor,
      'secondary_dark_color': instance.secondaryDarkColor,
      'accent_light_color': instance.accentLightColor,
      'accent_dark_color': instance.accentDarkColor,
      'font_light_color': instance.fontLightColor,
      'font_dark_color': instance.fontDarkColor,
      'primary_font_family_name': instance.primaryFontFamily,
      'primary_font_family_url': instance.primaryFontFamilyUrl,
      'secondary_font_family_name': instance.secondaryFontFamily,
      'secondary_font_family_url': instance.secondaryFontFamilyUrl,
    };

CompanyColorsV2 _$CompanyColorsV2FromJson(Map<String, dynamic> json) => CompanyColorsV2(
      brandPrimaryLightColor: json['brand_primary_light_color'] as String,
      brandPrimaryDarkColor: json['brand_primary_dark_color'] as String,
      brandSecondaryLightColor: json['brand_secondary_light_color'] as String,
      brandSecondaryDarkColor: json['brand_secondary_dark_color'] as String,
      brandTertiaryLightColor: json['brand_tertiary_light_color'] as String,
      brandTertiaryDarkColor: json['brand_tertiary_dark_color'] as String,
      fontLightColor: json['font_light_color'] as String,
      fontDarkColor: json['font_dark_color'] as String,
      primaryFontFamily: json['primary_font_family_name'] as String,
      primaryFontFamilyUrl: json['primary_font_family_url'] as String,
      secondaryFontFamily: json['secondary_font_family_name'] as String,
      secondaryFontFamilyUrl: json['secondary_font_family_url'] as String,
    );

Map<String, dynamic> _$CompanyColorsV2ToJson(CompanyColorsV2 instance) => <String, dynamic>{
      'brand_primary_light_color': instance.brandPrimaryLightColor,
      'brand_primary_dark_color': instance.brandPrimaryDarkColor,
      'brand_secondary_light_color': instance.brandSecondaryLightColor,
      'brand_secondary_dark_color': instance.brandSecondaryDarkColor,
      'brand_tertiary_light_color': instance.brandTertiaryLightColor,
      'brand_tertiary_dark_color': instance.brandTertiaryDarkColor,
      'font_light_color': instance.fontLightColor,
      'font_dark_color': instance.fontDarkColor,
      'primary_font_family_name': instance.primaryFontFamily,
      'primary_font_family_url': instance.primaryFontFamilyUrl,
      'secondary_font_family_name': instance.secondaryFontFamily,
      'secondary_font_family_url': instance.secondaryFontFamilyUrl,
    };

Fonts _$FontsFromJson(Map<String, dynamic> json) => Fonts(
      h1FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h1_font_family'], unknownValue: FontType.primary),
      h2FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h2_font_family'], unknownValue: FontType.primary),
      h3FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h3_font_family'], unknownValue: FontType.primary),
      h4FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h4_font_family'], unknownValue: FontType.primary),
      h5FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h5_font_family'], unknownValue: FontType.primary),
      h6FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['h6_font_family'], unknownValue: FontType.primary),
      p1FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['p1_font_family'], unknownValue: FontType.primary),
      p2FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['p2_font_family'], unknownValue: FontType.primary),
      p3FontFamily:
          $enumDecode(_$FontTypeEnumMap, json['p3_font_family'], unknownValue: FontType.primary),
      p4FontFamily: $enumDecodeNullable(_$FontTypeEnumMap, json['p4_font_family'],
          unknownValue: FontType.primary),
      p5FontFamily: $enumDecodeNullable(_$FontTypeEnumMap, json['p5_font_family'],
          unknownValue: FontType.primary),
      p6FontFamily: $enumDecodeNullable(_$FontTypeEnumMap, json['p6_font_family'],
          unknownValue: FontType.primary),
      h1FontWeight: json['h1_font_weight'] as String,
      h2FontWeight: json['h2_font_weight'] as String,
      h3FontWeight: json['h3_font_weight'] as String,
      h4FontWeight: json['h4_font_weight'] as String,
      h5FontWeight: json['h5_font_weight'] as String,
      h6FontWeight: json['h6_font_weight'] as String,
      p1FontWeight: json['p1_font_weight'] as String,
      p2FontWeight: json['p2_font_weight'] as String,
      p3FontWeight: json['p3_font_weight'] as String,
      p4FontWeight: json['p4_font_weight'] as String?,
      p5FontWeight: json['p5_font_weight'] as String?,
      p6FontWeight: json['p6_font_weight'] as String?,
      h1FontSize: (json['h1_font_size'] as num).toInt(),
      h2FontSize: (json['h2_font_size'] as num).toInt(),
      h3FontSize: (json['h3_font_size'] as num).toInt(),
      h4FontSize: (json['h4_font_size'] as num).toInt(),
      h5FontSize: (json['h5_font_size'] as num).toInt(),
      h6FontSize: (json['h6_font_size'] as num).toInt(),
      p1FontSize: (json['p1_font_size'] as num).toInt(),
      p2FontSize: (json['p2_font_size'] as num).toInt(),
      p3FontSize: (json['p3_font_size'] as num).toInt(),
      p4FontSize: (json['p4_font_size'] as num?)?.toInt(),
      p5FontSize: (json['p5_font_size'] as num?)?.toInt(),
      p6FontSize: (json['p6_font_size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FontsToJson(Fonts instance) => <String, dynamic>{
      'h1_font_family': _$FontTypeEnumMap[instance.h1FontFamily]!,
      'h2_font_family': _$FontTypeEnumMap[instance.h2FontFamily]!,
      'h3_font_family': _$FontTypeEnumMap[instance.h3FontFamily]!,
      'h4_font_family': _$FontTypeEnumMap[instance.h4FontFamily]!,
      'h5_font_family': _$FontTypeEnumMap[instance.h5FontFamily]!,
      'h6_font_family': _$FontTypeEnumMap[instance.h6FontFamily]!,
      'p1_font_family': _$FontTypeEnumMap[instance.p1FontFamily]!,
      'p2_font_family': _$FontTypeEnumMap[instance.p2FontFamily]!,
      'p3_font_family': _$FontTypeEnumMap[instance.p3FontFamily]!,
      'p4_font_family':
          (instance.p4FontFamily != null) ? _$FontTypeEnumMap[instance.p4FontFamily]! : null,
      'p5_font_family':
          (instance.p5FontFamily != null) ? _$FontTypeEnumMap[instance.p5FontFamily]! : null,
      'p6_font_family':
          (instance.p6FontFamily != null) ? _$FontTypeEnumMap[instance.p6FontFamily]! : null,
      'h1_font_weight': instance.h1FontWeight,
      'h2_font_weight': instance.h2FontWeight,
      'h3_font_weight': instance.h3FontWeight,
      'h4_font_weight': instance.h4FontWeight,
      'h5_font_weight': instance.h5FontWeight,
      'h6_font_weight': instance.h6FontWeight,
      'p1_font_weight': instance.p1FontWeight,
      'p2_font_weight': instance.p2FontWeight,
      'p3_font_weight': instance.p3FontWeight,
      'p4_font_weight': instance.p4FontWeight,
      'p5_font_weight': instance.p5FontWeight,
      'p6_font_weight': instance.p6FontWeight,
      'h1_font_size': instance.h1FontSize,
      'h2_font_size': instance.h2FontSize,
      'h3_font_size': instance.h3FontSize,
      'h4_font_size': instance.h4FontSize,
      'h5_font_size': instance.h5FontSize,
      'h6_font_size': instance.h6FontSize,
      'p1_font_size': instance.p1FontSize,
      'p2_font_size': instance.p2FontSize,
      'p3_font_size': instance.p3FontSize,
      'p4_font_size': instance.p4FontSize,
      'p5_font_size': instance.p5FontSize,
      'p6_font_size': instance.p6FontSize,
    };

const _$FontTypeEnumMap = {
  FontType.primary: 'primary',
  FontType.secondary: 'secondary',
};

IconConfig _$IconConfigFromJson(Map<String, dynamic> json) => IconConfig(
      backIconText: json['back_icon_text'] as String?,
      searchIconText: json['search_icon_text'] as String?,
      shareIconText: json['share_icon_text'] as String?,
      filterIconText: json['filter_icon_text'] as String?,
      profileIconText: json['profile_icon_text'] as String?,
      syncIconText: json['sync_icon_text'] as String?,
      backIconUrl: json['back_icon_url'] as String?,
      searchIconUrl: json['search_icon_url'] as String?,
      shareIconUrl: json['share_icon_url'] as String?,
      filterIconUrl: json['filter_icon_url'] as String?,
      profileIconUrl: json['profile_icon_url'] as String?,
      syncIconUrl: json['sync_icon_url'] as String?,
      scoreIconUrl: json['score_icon_url'] as String?,
      questionIconUrl: json['question_icon_url'] as String?,
      endTimeIconUrl: json['end_time_icon_url'] as String?,
      durationIconUrl: json['duration_icon_url'] as String?,
      downloadIconUrl: json['download_icon_url'] as String?,
    );

Map<String, dynamic> _$IconConfigToJson(IconConfig instance) => <String, dynamic>{
      'back_icon_text': instance.backIconText,
      'search_icon_text': instance.searchIconText,
      'share_icon_text': instance.shareIconText,
      'filter_icon_text': instance.filterIconText,
      'profile_icon_text': instance.profileIconText,
      'sync_icon_text': instance.syncIconText,
      'back_icon_url': instance.backIconUrl,
      'search_icon_url': instance.searchIconUrl,
      'share_icon_url': instance.shareIconUrl,
      'filter_icon_url': instance.filterIconUrl,
      'profile_icon_url': instance.profileIconUrl,
      'sync_icon_url': instance.syncIconUrl,
      'score_icon_url': instance.scoreIconUrl,
      'question_icon_url': instance.questionIconUrl,
      'end_time_icon_url': instance.endTimeIconUrl,
      'duration_icon_url': instance.durationIconUrl,
      'download_icon_url': instance.downloadIconUrl,
    };

Global _$GlobalFromJson(Map<String, dynamic> json) => Global(
      posterUrl: json['poster_url'] as String? ?? '',
      isProfileImageDisclaimerEnabled: json['is_profile_image_disclaimer_enabled'] as bool,
      isScreenshotEnabled: json['is_screenshot_enabled'] as bool,
      moEngageConfig: json['moengage_config'] == null
          ? null
          : MoEngageConfig.fromJson(json['moengage_config'] as Map<String, dynamic>),
      allowDownloadMarketingContent: json['allow_download_marketing_content'] as bool? ?? false,
      allowSupersetDownload: json['allow_superset_download'] as bool? ?? false,
      enableDailyPotdLandingOption: json['enable_daily_potd_landing_option'] as bool? ?? false,
      pitchwizUrl: json['pitchwiz_url'] as String? ?? '',
      globalNavConfig: json['global_nav_config'] == null
          ? null
          : GlobalNavConfig.fromJson(json['global_nav_config'] as Map<String, dynamic>),
      sentryKey: json['sentry_dsn_url'] as String? ?? '',
      watermark: json['watermark'] as String?,
      isGuestUserDeletionAllowed: json['is_guest_user_deletion_allowed'] as bool?,
    );

Map<String, dynamic> _$GlobalToJson(Global instance) => <String, dynamic>{
      'poster_url': instance.posterUrl,
      'pitchwiz_url': instance.pitchwizUrl,
      'is_profile_image_disclaimer_enabled': instance.isProfileImageDisclaimerEnabled,
      'is_screenshot_enabled': instance.isScreenshotEnabled,
      'moengage_config': instance.moEngageConfig,
      'allow_download_marketing_content': instance.allowDownloadMarketingContent,
      'allow_superset_download': instance.allowSupersetDownload,
      'enable_daily_potd_landing_option': instance.enableDailyPotdLandingOption,
      'global_nav_config': instance.globalNavConfig?.toJson(),
      'sentry_dsn_url': instance.sentryKey,
      'watermark': instance.watermark,
      'is_guest_user_deletion_allowed': instance.isGuestUserDeletionAllowed,
    };

GlobalNavConfig _$GlobalNavConfigFromJson(Map<String, dynamic> json) => GlobalNavConfig(
      floatingIconUrl: json['floating_icon_url'] as String? ?? '',
      backToParentNav: json['back_to_parent_nav'] == null
          ? null
          : BackToParentNav.fromJson(json['back_to_parent_nav'] as Map<String, dynamic>),
      genericNav1: json['generic_nav_1'] == null
          ? null
          : GenericNav.fromJson(json['generic_nav_1'] as Map<String, dynamic>),
      genericNav2: json['generic_nav_2'] == null
          ? null
          : GenericNav.fromJson(json['generic_nav_2'] as Map<String, dynamic>),
      genericNav3: json['generic_nav_3'] == null
          ? null
          : GenericNav.fromJson(json['generic_nav_3'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GlobalNavConfigToJson(GlobalNavConfig instance) => <String, dynamic>{
      'floating_icon_url': instance.floatingIconUrl,
      'back_to_parent_nav': instance.backToParentNav?.toJson(),
      'generic_nav_1': instance.genericNav1?.toJson(),
      'generic_nav_2': instance.genericNav2?.toJson(),
      'generic_nav_3': instance.genericNav3?.toJson(),
    };

BackToParentNav _$BackToParentNavFromJson(Map<String, dynamic> json) => BackToParentNav(
      order: (json['order'] as num).toInt(),
      enabled: json['enabled'] as bool,
      label: json['label'] as String,
      config: BackToParentConfig.fromJson(json['config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BackToParentNavToJson(BackToParentNav instance) => <String, dynamic>{
      'order': instance.order,
      'enabled': instance.enabled,
      'label': instance.label,
      'config': instance.config.toJson(),
    };

GenericNav _$GenericNavFromJson(Map<String, dynamic> json) => GenericNav(
      order: (json['order'] as num).toInt(),
      enabled: json['enabled'] as bool,
      label: json['label'] as String,
      config: GenericNavConfig.fromJson(json['config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GenericNavToJson(GenericNav instance) => <String, dynamic>{
      'order': instance.order,
      'enabled': instance.enabled,
      'label': instance.label,
      'config': instance.config.toJson(),
    };

BackToParentConfig _$BackToParentConfigFromJson(Map<String, dynamic> json) => BackToParentConfig(
      iconUrl: json['icon_url'] as String? ?? '',
      sdkConfig: json['sdk_config'] == null
          ? null
          : SdkApkConfig.fromJson(json['sdk_config'] as Map<String, dynamic>),
      apkConfig: json['apk_config'] == null
          ? null
          : SdkApkConfig.fromJson(json['apk_config'] as Map<String, dynamic>),
      mobileWebConfig: json['mobile_web_config'] == null
          ? null
          : MobileWebConfig.fromJson(json['mobile_web_config'] as Map<String, dynamic>),
      desktopWebConfig: json['desktop_web_config'] == null
          ? null
          : DesktopWebConfig.fromJson(json['desktop_web_config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BackToParentConfigToJson(BackToParentConfig instance) => <String, dynamic>{
      'icon_url': instance.iconUrl,
      'sdk_config': instance.sdkConfig?.toJson(),
      'apk_config': instance.apkConfig?.toJson(),
      'mobile_web_config': instance.mobileWebConfig?.toJson(),
      'desktop_web_config': instance.desktopWebConfig?.toJson(),
    };

SdkApkConfig _$SdkApkConfigFromJson(Map<String, dynamic> json) => SdkApkConfig(
      enabled: json['enabled'] as bool? ?? false,
      action: json['action'] as String?,
      iosDestination: json['ios_destination'] as String?,
      androidDestination: json['android_destination'] as String?,
    );

Map<String, dynamic> _$SdkApkConfigToJson(SdkApkConfig instance) => <String, dynamic>{
      'enabled': instance.enabled,
      'action': instance.action,
      'ios_destination': instance.iosDestination,
      'android_destination': instance.androidDestination,
    };

MobileWebConfig _$MobileWebConfigFromJson(Map<String, dynamic> json) => MobileWebConfig(
      enabled: json['enabled'] as bool? ?? false,
      iosDestination: json['ios_destination'] as String?,
      androidDestination: json['android_destination'] as String?,
    );

Map<String, dynamic> _$MobileWebConfigToJson(MobileWebConfig instance) => <String, dynamic>{
      'enabled': instance.enabled,
      'ios_destination': instance.iosDestination,
      'android_destination': instance.androidDestination,
    };

DesktopWebConfig _$DesktopWebConfigFromJson(Map<String, dynamic> json) => DesktopWebConfig(
      enabled: json['enabled'] as bool? ?? false,
      destination: json['destination'] as String?,
    );

Map<String, dynamic> _$DesktopWebConfigToJson(DesktopWebConfig instance) => <String, dynamic>{
      'enabled': instance.enabled,
      'destination': instance.destination,
    };

GenericNavConfig _$GenericNavConfigFromJson(Map<String, dynamic> json) => GenericNavConfig(
      iconUrl: json['icon_url'] as String? ?? '',
      appLink: json['app_link'] == null
          ? null
          : AppLinkResponse.fromJson(json['app_link'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GenericNavConfigToJson(GenericNavConfig instance) => <String, dynamic>{
      'icon_url': instance.iconUrl,
      'app_link': instance.appLink?.toJson(),
    };

AppTemplateTexts _$AppTemplateTextsFromJson(Map<String, dynamic> json) => AppTemplateTexts(
      profileDisclaimerText: json['profile_disclaimer_text'] as String? ?? '',
      invalidCategoryLoginResponse: json['invalid_category_login_response'] as String? ?? '',
      loginDisclaimerText: json['login_disclaimer_text'] as String? ?? '',
    )..consentMessage = json['consent_message'] as String? ?? '';

Map<String, dynamic> _$AppTemplateTextsToJson(AppTemplateTexts instance) => <String, dynamic>{
      'profile_disclaimer_text': instance.profileDisclaimerText,
      'login_disclaimer_text': instance.loginDisclaimerText,
      'invalid_category_login_response': instance.invalidCategoryLoginResponse,
      'consent_message': instance.consentMessage,
    };

MoEngageConfig _$MoEngageConfigFromJson(Map<String, dynamic> json) => MoEngageConfig(
      moEngageAndroidAppid: json['moengage_android_appid'] as String? ?? '',
      moEngageIosAppid: json['moengage_ios_appid'] as String? ?? '',
      moEngageWebAppid: json['moengage_web_appid'] as String? ?? '',
      moEngageEnabled: json['moengage_enabled'] as bool? ?? false,
    );

Map<String, dynamic> _$MoEngageConfigToJson(MoEngageConfig instance) => <String, dynamic>{
      'moengage_android_appid': instance.moEngageAndroidAppid,
      'moengage_ios_appid': instance.moEngageIosAppid,
      'moengage_web_appid': instance.moEngageWebAppid,
      'moengage_enabled': instance.moEngageEnabled,
    };

PlatformVersion _$PlatformVersionFromJson(Map<String, dynamic> json) => PlatformVersion(
      appVersion: json['app_version'] as String?,
      isWarnable: json['is_warnable'] as bool? ?? false,
      isKillable: json['is_killable'] as bool? ?? false,
      downloadUrl: json['download_url'] as String?,
    );

Map<String, dynamic> _$PlatformVersionToJson(PlatformVersion instance) => <String, dynamic>{
      'app_version': instance.appVersion,
      'is_killable': instance.isKillable,
      'is_warnable': instance.isWarnable,
      'download_url': instance.downloadUrl,
    };

Versioning _$VersioningFromJson(Map<String, dynamic> json) => Versioning(
      web: PlatformVersion.fromJson(json['web_app'] as Map<String, dynamic>),
      android: PlatformVersion.fromJson(json['android_app'] as Map<String, dynamic>),
      ios: PlatformVersion.fromJson(json['ios_app'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VersioningToJson(Versioning instance) => <String, dynamic>{
      'web_app': instance.web,
      'android_app': instance.android,
      'ios_app': instance.ios,
    };

ForcedLogoutSettings _$ForcedLogoutSettingsFromJson(Map<String, dynamic> json) =>
    ForcedLogoutSettings(
      isEnable: json['is_enable'] as bool? ?? false,
      forcedLogoutTimestamp: json['forced_logout_timestamp'] as String?,
      forcedLogoutMessage: json['forced_logout_message'] as String?,
    );

Map<String, dynamic> _$ForcedLogoutSettingsToJson(ForcedLogoutSettings instance) =>
    <String, dynamic>{
      'is_enable': instance.isEnable,
      'forced_logout_timestamp': instance.forcedLogoutTimestamp,
      'forced_logout_message': instance.forcedLogoutMessage,
    };

AppDashboardConfig _$AppDashboardConfigFromJson(Map<String, dynamic> json) =>
    AppDashboardConfig(
      isCsvDownload: json['is_csv_download'] as bool? ?? false,
      isPngDownload: json['is_png_download'] as bool? ?? false,
      isCsvMail: json['is_csv_mail'] as bool? ?? false,
    );

Map<String, dynamic> _$AppDashboardConfigToJson(AppDashboardConfig instance) =>
    <String, dynamic>{
      'is_csv_download': instance.isCsvDownload,
      'is_png_download': instance.isPngDownload,
      'is_csv_mail': instance.isCsvMail,
    };
