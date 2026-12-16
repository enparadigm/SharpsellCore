import 'package:json_annotation/json_annotation.dart';
import 'app_link_response.dart';

part 'company_response.g.dart';

@JsonSerializable()
class CompanyResponse {
  CompanyResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  bool success;
  String message;
  @JsonKey(name: "data")
  CompanyInfo data;

  CompanyResponse copyWith({
    bool? success,
    String? message,
    CompanyInfo? data,
  }) =>
      CompanyResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory CompanyResponse.fromJson(Map<String, dynamic> json) =>
      _$CompanyResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyResponseToJson(this);
}

@JsonSerializable()
class CompanyInfo {
  CompanyInfo({
    required this.id,
    required this.name,
    required this.code,
    required this.global,
    required this.appLogin,
    required this.branding,
    required this.templates,
    required this.versioning,
    this.welcomeMessage,
    required this.forcedLogoutSettings,
    this.appDashboardConfig,
  });

  int id;
  String name;
  String code;
  Global global;
  @JsonKey(name: "app_login")
  List<AppLogin> appLogin;
  Branding? branding;
  AppTemplateTexts? templates;
  Versioning? versioning;
  @JsonKey(name: "welcome_message")
  String? welcomeMessage;
  @JsonKey(name: "forced_logout_settings")
  ForcedLogoutSettings? forcedLogoutSettings;

  /// Chart export flags. Absent on older payloads, which hides every export.
  @JsonKey(name: "app_dashboard_config")
  AppDashboardConfig? appDashboardConfig;

  CompanyInfo copyWith({
    int? id,
    String? name,
    String? code,
    Global? global,
    List<AppLogin>? appLogin,
    Branding? branding,
    AppTemplateTexts? templates,
    Versioning? versioning,
    String? welcomeMessage,
    ForcedLogoutSettings? forcedLogoutSettings,
    AppDashboardConfig? appDashboardConfig,
  }) =>
      CompanyInfo(
        id: id ?? this.id,
        name: name ?? this.name,
        code: code ?? this.code,
        global: global ?? this.global,
        appLogin: appLogin ?? this.appLogin,
        branding: branding ?? this.branding,
        templates: templates ?? this.templates,
        versioning: versioning ?? this.versioning,
        welcomeMessage: welcomeMessage ?? this.welcomeMessage,
        forcedLogoutSettings: forcedLogoutSettings ?? this.forcedLogoutSettings,
        appDashboardConfig: appDashboardConfig ?? this.appDashboardConfig,
      );

  factory CompanyInfo.fromJson(Map<String, dynamic> json) =>
      _$CompanyInfoFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyInfoToJson(this);
}

@JsonSerializable()
class AppLogin {
  AppLogin({
    required this.loginType,
    required this.isDefault,
    required this.isEnable,
    required this.order,
    this.openExternal = false,
    this.description,
    this.title,
    this.subtitle,
    this.iconUrl,
    this.otpValidation = false,
    this.passwordValidation = false,
    this.passwordMasked = false,
    this.passwordLabel,
    this.passwordVariable,
    this.loginIdentifier,
    this.loginIdentifierLabel,
    this.isSelfSignupAllowed = false,
    this.isUserRegistrationAllowed = false,
    this.isDuplicate = false,
    this.supportIdentifier,
  });

  @JsonKey(name: "login_type")
  String loginType;
  @JsonKey(name: "login_identifier")
  String? loginIdentifier;
  @JsonKey(name: "login_identifier_label")
  String? loginIdentifierLabel;
  @JsonKey(name: "is_self_signup_allowed", defaultValue: false)
  bool isSelfSignupAllowed;
  @JsonKey(name: "is_user_registration_allowed", defaultValue: false)
  bool isUserRegistrationAllowed;
  @JsonKey(name: "is_default")
  bool isDefault;
  @JsonKey(name: "is_enable")
  bool isEnable;
  @JsonKey(name: "order")
  int order;
  @JsonKey(name: "open_external", defaultValue: false)
  bool? openExternal;
  @JsonKey(name: "description")
  String? description;

 @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "subtitle")
  String? subtitle;
  @JsonKey(name: "icon_url")
  String? iconUrl;
  @JsonKey(name: "otp_validation", defaultValue: false)
  bool otpValidation;
  @JsonKey(name: "password_validation", defaultValue: false)
  bool passwordValidation;
  @JsonKey(name: "password_masked", defaultValue: false)
  bool passwordMasked;
  @JsonKey(name: "is_duplicate", defaultValue: false)
  bool isDuplicate;
  @JsonKey(name: "password_label")
  String? passwordLabel;
  @JsonKey(name: "password_variable")
  String? passwordVariable;
  @JsonKey(name: "support_identifier")
  String? supportIdentifier;




  AppLogin copyWith({
    String? loginType,
    bool? isDefault,
    bool? isEnable,
    int? order,
    bool? openExternal,
    String? description,
    String? title,
    String? subtitle,
    String? iconUrl,
    bool? otpValidation,
    bool? passwordValidation,
    bool? passwordMasked,
    bool? isDuplicate,
    String? supportIdentifier,
    String? passwordLabel,
    String? passwordVariable,
    bool? isSelfSignupAllowed,
    bool? isUserRegistrationAllowed,
  }) =>
      AppLogin(
        loginType: loginType ?? this.loginType,
        isDefault: isDefault ?? this.isDefault,
        isEnable: isEnable ?? this.isEnable,
        order: order ?? this.order,
        openExternal: openExternal ?? this.openExternal,
        description: description ?? this.description,
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
        iconUrl: iconUrl ?? this.iconUrl,
        otpValidation: otpValidation ?? this.otpValidation,
        passwordValidation: passwordValidation ?? this.passwordValidation,
        passwordMasked: passwordMasked ?? this.passwordMasked,
        isDuplicate: isDuplicate ?? this.isDuplicate,
        supportIdentifier: supportIdentifier ?? this.supportIdentifier,
        passwordLabel: passwordLabel ?? this.passwordLabel,
        passwordVariable: passwordVariable ?? this.passwordVariable,
        isSelfSignupAllowed: isSelfSignupAllowed ?? this.isSelfSignupAllowed,
        isUserRegistrationAllowed: isUserRegistrationAllowed ?? this.isUserRegistrationAllowed,
      );

  factory AppLogin.fromJson(Map<String, dynamic> json) =>
      _$AppLoginFromJson(json);

  Map<String, dynamic> toJson() => _$AppLoginToJson(this);
}

@JsonSerializable()
class Branding {
  Branding({
    required this.companyLogo,
    required this.companyColors,
    required this.companyColorsV2,
    required this.fonts,
    required this.iconConfig,
  });

  @JsonKey(name: "company_logo")
  String companyLogo;
  @JsonKey(name: "company_colors")
  CompanyColors companyColors;
  @JsonKey(name: "company_colors_v2")
  CompanyColorsV2 companyColorsV2;
  Fonts fonts;
  @JsonKey(name: "icon_config")
  IconConfig? iconConfig;

  Branding copyWith({
    String? companyLogo,
    CompanyColors? companyColors,
    CompanyColorsV2? companyColorsV2,
    Fonts? fonts,
    IconConfig? iconConfig,
  }) =>
      Branding(
        companyLogo: companyLogo ?? this.companyLogo,
        companyColors: companyColors ?? this.companyColors,
        companyColorsV2: companyColorsV2 ?? this.companyColorsV2,
        fonts: fonts ?? this.fonts,
        iconConfig: iconConfig ?? this.iconConfig,
      );

  /// Parses branding from backend or SharedPreferences JSON.
  ///
  /// When [company_colors_v2] is absent, synthesizes it from [company_colors]
  /// using the accent→primary / primary→secondary / secondary→tertiary mapping.
  factory Branding.fromJson(Map<String, dynamic> json) =>
      _$BrandingFromJson(json);

  Map<String, dynamic> toJson() => _$BrandingToJson(this);
}

@JsonSerializable()
class CompanyColors {
  CompanyColors({
    required this.primaryLightColor,
    required this.primaryDarkColor,
    required this.secondaryLightColor,
    required this.secondaryDarkColor,
    required this.accentLightColor,
    required this.accentDarkColor,
    required this.fontLightColor,
    required this.fontDarkColor,
    required this.primaryFontFamily,
    required this.primaryFontFamilyUrl,
    required this.secondaryFontFamily,
    required this.secondaryFontFamilyUrl,
  });

  @JsonKey(name: "primary_light_color")
  String primaryLightColor;
  @JsonKey(name: "primary_dark_color")
  String primaryDarkColor;
  @JsonKey(name: "secondary_light_color")
  String secondaryLightColor;
  @JsonKey(name: "secondary_dark_color")
  String secondaryDarkColor;
  @JsonKey(name: "accent_light_color")
  String accentLightColor;
  @JsonKey(name: "accent_dark_color")
  String accentDarkColor;
  @JsonKey(name: "font_light_color")
  String fontLightColor;
  @JsonKey(name: "font_dark_color")
  String fontDarkColor;
  @JsonKey(name: "primary_font_family_name")
  String primaryFontFamily;
  @JsonKey(name: "primary_font_family_url")
  String primaryFontFamilyUrl;
  @JsonKey(name: "secondary_font_family_name")
  String secondaryFontFamily;
  @JsonKey(name: "secondary_font_family_url")
  String secondaryFontFamilyUrl;

  CompanyColors copyWith({
    String? primaryLightColor,
    String? primaryDarkColor,
    String? secondaryLightColor,
    String? secondaryDarkColor,
    String? accentLightColor,
    String? accentDarkColor,
    String? fontLightColor,
    String? fontDarkColor,
    String? primaryFontFamily,
    String? primaryFontFamilyUrl,
    String? secondaryFontFamily,
    String? secondaryFontFamilyUrl,
  }) =>
      CompanyColors(
        primaryLightColor: primaryLightColor ?? this.primaryLightColor,
        primaryDarkColor: primaryDarkColor ?? this.primaryDarkColor,
        secondaryLightColor: secondaryLightColor ?? this.secondaryLightColor,
        secondaryDarkColor: secondaryDarkColor ?? this.secondaryDarkColor,
        accentLightColor: accentLightColor ?? this.accentLightColor,
        accentDarkColor: accentDarkColor ?? this.accentDarkColor,
        fontLightColor: fontLightColor ?? this.fontLightColor,
        fontDarkColor: fontDarkColor ?? this.fontDarkColor,
        primaryFontFamily: primaryFontFamily ?? this.primaryFontFamily,
        primaryFontFamilyUrl: primaryFontFamilyUrl ?? this.primaryFontFamilyUrl,
        secondaryFontFamily: secondaryFontFamily ?? this.secondaryFontFamily,
        secondaryFontFamilyUrl:
            secondaryFontFamilyUrl ?? this.secondaryFontFamilyUrl,
      );

  factory CompanyColors.fromJson(Map<String, dynamic> json) =>
      _$CompanyColorsFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyColorsToJson(this);
}

/// Brand colors with renamed primary/secondary/tertiary keys (`company_colors_v2`).
@JsonSerializable()
class CompanyColorsV2 {
  CompanyColorsV2({
    required this.brandPrimaryLightColor,
    required this.brandPrimaryDarkColor,
    required this.brandSecondaryLightColor,
    required this.brandSecondaryDarkColor,
    required this.brandTertiaryLightColor,
    required this.brandTertiaryDarkColor,
    required this.fontLightColor,
    required this.fontDarkColor,
    required this.primaryFontFamily,
    required this.primaryFontFamilyUrl,
    required this.secondaryFontFamily,
    required this.secondaryFontFamilyUrl,
  });

  @JsonKey(name: "brand_primary_light_color")
  String brandPrimaryLightColor;
  @JsonKey(name: "brand_primary_dark_color")
  String brandPrimaryDarkColor;
  @JsonKey(name: "brand_secondary_light_color")
  String brandSecondaryLightColor;
  @JsonKey(name: "brand_secondary_dark_color")
  String brandSecondaryDarkColor;
  @JsonKey(name: "brand_tertiary_light_color")
  String brandTertiaryLightColor;
  @JsonKey(name: "brand_tertiary_dark_color")
  String brandTertiaryDarkColor;
  @JsonKey(name: "font_light_color")
  String fontLightColor;
  @JsonKey(name: "font_dark_color")
  String fontDarkColor;
  @JsonKey(name: "primary_font_family_name")
  String primaryFontFamily;
  @JsonKey(name: "primary_font_family_url")
  String primaryFontFamilyUrl;
  @JsonKey(name: "secondary_font_family_name")
  String secondaryFontFamily;
  @JsonKey(name: "secondary_font_family_url")
  String secondaryFontFamilyUrl;

  /// Maps legacy [CompanyColors] keys onto the v2 brand_* naming.
  ///
  /// accent → brand_primary, primary → brand_secondary, secondary → brand_tertiary.
  factory CompanyColorsV2.fromCompanyColors(CompanyColors colors) =>
      CompanyColorsV2(
        brandPrimaryLightColor: colors.accentLightColor,
        brandPrimaryDarkColor: colors.accentDarkColor,
        brandSecondaryLightColor: colors.primaryLightColor,
        brandSecondaryDarkColor: colors.primaryDarkColor,
        brandTertiaryLightColor: colors.secondaryLightColor,
        brandTertiaryDarkColor: colors.secondaryDarkColor,
        fontLightColor: colors.fontLightColor,
        fontDarkColor: colors.fontDarkColor,
        primaryFontFamily: colors.primaryFontFamily,
        primaryFontFamilyUrl: colors.primaryFontFamilyUrl,
        secondaryFontFamily: colors.secondaryFontFamily,
        secondaryFontFamilyUrl: colors.secondaryFontFamilyUrl,
      );

  CompanyColorsV2 copyWith({
    String? brandPrimaryLightColor,
    String? brandPrimaryDarkColor,
    String? brandSecondaryLightColor,
    String? brandSecondaryDarkColor,
    String? brandTertiaryLightColor,
    String? brandTertiaryDarkColor,
    String? fontLightColor,
    String? fontDarkColor,
    String? primaryFontFamily,
    String? primaryFontFamilyUrl,
    String? secondaryFontFamily,
    String? secondaryFontFamilyUrl,
  }) =>
      CompanyColorsV2(
        brandPrimaryLightColor:
            brandPrimaryLightColor ?? this.brandPrimaryLightColor,
        brandPrimaryDarkColor:
            brandPrimaryDarkColor ?? this.brandPrimaryDarkColor,
        brandSecondaryLightColor:
            brandSecondaryLightColor ?? this.brandSecondaryLightColor,
        brandSecondaryDarkColor:
            brandSecondaryDarkColor ?? this.brandSecondaryDarkColor,
        brandTertiaryLightColor:
            brandTertiaryLightColor ?? this.brandTertiaryLightColor,
        brandTertiaryDarkColor:
            brandTertiaryDarkColor ?? this.brandTertiaryDarkColor,
        fontLightColor: fontLightColor ?? this.fontLightColor,
        fontDarkColor: fontDarkColor ?? this.fontDarkColor,
        primaryFontFamily: primaryFontFamily ?? this.primaryFontFamily,
        primaryFontFamilyUrl:
            primaryFontFamilyUrl ?? this.primaryFontFamilyUrl,
        secondaryFontFamily: secondaryFontFamily ?? this.secondaryFontFamily,
        secondaryFontFamilyUrl:
            secondaryFontFamilyUrl ?? this.secondaryFontFamilyUrl,
      );

  factory CompanyColorsV2.fromJson(Map<String, dynamic> json) =>
      _$CompanyColorsV2FromJson(json);

  Map<String, dynamic> toJson() => _$CompanyColorsV2ToJson(this);
}

@JsonSerializable()
class Fonts {
  Fonts({
    required this.h1FontFamily,
    required this.h2FontFamily,
    required this.h3FontFamily,
    required this.h4FontFamily,
    required this.h5FontFamily,
    required this.h6FontFamily,
    required this.p1FontFamily,
    required this.p2FontFamily,
    required this.p3FontFamily,
    required this.p4FontFamily,
    required this.p5FontFamily,
    required this.p6FontFamily,
    required this.h1FontWeight,
    required this.h2FontWeight,
    required this.h3FontWeight,
    required this.h4FontWeight,
    required this.h5FontWeight,
    required this.h6FontWeight,
    required this.p1FontWeight,
    required this.p2FontWeight,
    required this.p3FontWeight,
    this.p4FontWeight,
    this.p5FontWeight,
    this.p6FontWeight,
    required this.h1FontSize,
    required this.h2FontSize,
    required this.h3FontSize,
    required this.h4FontSize,
    required this.h5FontSize,
    required this.h6FontSize,
    required this.p1FontSize,
    required this.p2FontSize,
    required this.p3FontSize,
    this.p4FontSize,
    this.p5FontSize,
    this.p6FontSize,
  });

  @JsonKey(name: "h1_font_family", unknownEnumValue: FontType.primary)
  FontType h1FontFamily;
  @JsonKey(name: "h2_font_family", unknownEnumValue: FontType.primary)
  FontType h2FontFamily;
  @JsonKey(name: "h3_font_family", unknownEnumValue: FontType.primary)
  FontType h3FontFamily;
  @JsonKey(name: "h4_font_family", unknownEnumValue: FontType.primary)
  FontType h4FontFamily;
  @JsonKey(name: "h5_font_family", unknownEnumValue: FontType.primary)
  FontType h5FontFamily;
  @JsonKey(name: "h6_font_family", unknownEnumValue: FontType.primary)
  FontType h6FontFamily;
  @JsonKey(name: "p1_font_family", unknownEnumValue: FontType.primary)
  FontType p1FontFamily;
  @JsonKey(name: "p2_font_family", unknownEnumValue: FontType.primary)
  FontType p2FontFamily;
  @JsonKey(name: "p3_font_family", unknownEnumValue: FontType.primary)
  FontType p3FontFamily;
  @JsonKey(name: "p4_font_family", unknownEnumValue: FontType.primary)
  FontType? p4FontFamily;
  @JsonKey(name: "p5_font_family", unknownEnumValue: FontType.primary)
  FontType? p5FontFamily;
  @JsonKey(name: "p6_font_family", unknownEnumValue: FontType.primary)
  FontType? p6FontFamily;
  @JsonKey(name: "h1_font_weight")
  String h1FontWeight;
  @JsonKey(name: "h2_font_weight")
  String h2FontWeight;
  @JsonKey(name: "h3_font_weight")
  String h3FontWeight;
  @JsonKey(name: "h4_font_weight")
  String h4FontWeight;
  @JsonKey(name: "h5_font_weight")
  String h5FontWeight;
  @JsonKey(name: "h6_font_weight")
  String h6FontWeight;
  @JsonKey(name: "p1_font_weight")
  String p1FontWeight;
  @JsonKey(name: "p2_font_weight")
  String p2FontWeight;
  @JsonKey(name: "p3_font_weight")
  String p3FontWeight;
  @JsonKey(name: "p4_font_weight")
  String? p4FontWeight;
  @JsonKey(name: "p5_font_weight")
  String? p5FontWeight;
  @JsonKey(name: "p6_font_weight")
  String? p6FontWeight;
  @JsonKey(name: "h1_font_size")
  int h1FontSize;
  @JsonKey(name: "h2_font_size")
  int h2FontSize;
  @JsonKey(name: "h3_font_size")
  int h3FontSize;
  @JsonKey(name: "h4_font_size")
  int h4FontSize;
  @JsonKey(name: "h5_font_size")
  int h5FontSize;
  @JsonKey(name: "h6_font_size")
  int h6FontSize;
  @JsonKey(name: "p1_font_size")
  int p1FontSize;
  @JsonKey(name: "p2_font_size")
  int p2FontSize;
  @JsonKey(name: "p3_font_size")
  int p3FontSize;
  @JsonKey(name: "p4_font_size")
  int? p4FontSize;
  @JsonKey(name: "p5_font_size")
  int? p5FontSize;
  @JsonKey(name: "p6_font_size")
  int? p6FontSize;

  Fonts copyWith({
    FontType? h1FontFamily,
    FontType? h2FontFamily,
    FontType? h3FontFamily,
    FontType? h4FontFamily,
    FontType? h5FontFamily,
    FontType? h6FontFamily,
    FontType? p1FontFamily,
    FontType? p2FontFamily,
    FontType? p3FontFamily,
    FontType? p4FontFamily,
    FontType? p5FontFamily,
    FontType? p6FontFamily,
    String? h1FontWeight,
    String? h2FontWeight,
    String? h3FontWeight,
    String? h4FontWeight,
    String? h5FontWeight,
    String? h6FontWeight,
    String? p1FontWeight,
    String? p2FontWeight,
    String? p3FontWeight,
    String? p4FontWeight,
    String? p5FontWeight,
    String? p6FontWeight,
    int? h1FontSize,
    int? h2FontSize,
    int? h3FontSize,
    int? h4FontSize,
    int? h5FontSize,
    int? h6FontSize,
    int? p1FontSize,
    int? p2FontSize,
    int? p3FontSize,
    int? p4FontSize,
    int? p5FontSize,
    int? p6FontSize,
  }) =>
      Fonts(
        h1FontFamily: h1FontFamily ?? this.h1FontFamily,
        h2FontFamily: h2FontFamily ?? this.h2FontFamily,
        h3FontFamily: h3FontFamily ?? this.h3FontFamily,
        h4FontFamily: h4FontFamily ?? this.h4FontFamily,
        h5FontFamily: h5FontFamily ?? this.h5FontFamily,
        h6FontFamily: h6FontFamily ?? this.h6FontFamily,
        p1FontFamily: p1FontFamily ?? this.p1FontFamily,
        p2FontFamily: p2FontFamily ?? this.p2FontFamily,
        p3FontFamily: p3FontFamily ?? this.p3FontFamily,
        p4FontFamily: p4FontFamily ?? this.p4FontFamily,
        p5FontFamily: p5FontFamily ?? this.p5FontFamily,
        p6FontFamily: p6FontFamily ?? this.p6FontFamily,
        h1FontWeight: h1FontWeight ?? this.h1FontWeight,
        h2FontWeight: h2FontWeight ?? this.h2FontWeight,
        h3FontWeight: h3FontWeight ?? this.h3FontWeight,
        h4FontWeight: h4FontWeight ?? this.h4FontWeight,
        h5FontWeight: h5FontWeight ?? this.h5FontWeight,
        h6FontWeight: h6FontWeight ?? this.h6FontWeight,
        p1FontWeight: p1FontWeight ?? this.p1FontWeight,
        p2FontWeight: p2FontWeight ?? this.p2FontWeight,
        p3FontWeight: p3FontWeight ?? this.p3FontWeight,
        p4FontWeight: p4FontWeight ?? this.p4FontWeight,
        p5FontWeight: p5FontWeight ?? this.p5FontWeight,
        p6FontWeight: p6FontWeight ?? this.p6FontWeight,
        h1FontSize: h1FontSize ?? this.h1FontSize,
        h2FontSize: h2FontSize ?? this.h2FontSize,
        h3FontSize: h3FontSize ?? this.h3FontSize,
        h4FontSize: h4FontSize ?? this.h4FontSize,
        h5FontSize: h5FontSize ?? this.h5FontSize,
        h6FontSize: h6FontSize ?? this.h6FontSize,
        p1FontSize: p1FontSize ?? this.p1FontSize,
        p2FontSize: p2FontSize ?? this.p2FontSize,
        p3FontSize: p3FontSize ?? this.p3FontSize,
        p4FontSize: p4FontSize ?? this.p4FontSize,
        p5FontSize: p5FontSize ?? this.p5FontSize,
        p6FontSize: p6FontSize ?? this.p6FontSize,
      );

  factory Fonts.fromJson(Map<String, dynamic> json) => _$FontsFromJson(json);

  Map<String, dynamic> toJson() => _$FontsToJson(this);
}

@JsonSerializable()
class IconConfig {
  IconConfig({
    required this.backIconText,
    required this.searchIconText,
    required this.shareIconText,
    required this.filterIconText,
    required this.profileIconText,
    required this.syncIconText,
    required this.backIconUrl,
    required this.searchIconUrl,
    required this.shareIconUrl,
    required this.filterIconUrl,
    required this.profileIconUrl,
    required this.syncIconUrl,
    required this.scoreIconUrl,
    required this.questionIconUrl,
    required this.endTimeIconUrl,
    required this.durationIconUrl,
    required this.downloadIconUrl,
  });

  @JsonKey(name: "back_icon_text")
  String? backIconText;
  @JsonKey(name: "search_icon_text")
  String? searchIconText;
  @JsonKey(name: "share_icon_text")
  String? shareIconText;
  @JsonKey(name: "filter_icon_text")
  String? filterIconText;
  @JsonKey(name: "profile_icon_text")
  String? profileIconText;
  @JsonKey(name: "sync_icon_text")
  String? syncIconText;
  @JsonKey(name: "back_icon_url")
  String? backIconUrl;
  @JsonKey(name: "search_icon_url")
  String? searchIconUrl;
  @JsonKey(name: "share_icon_url")
  String? shareIconUrl;
  @JsonKey(name: "filter_icon_url")
  String? filterIconUrl;
  @JsonKey(name: "profile_icon_url")
  String? profileIconUrl;
  @JsonKey(name: "sync_icon_url")
  String? syncIconUrl;
  @JsonKey(name: "score_icon_url")
  String? scoreIconUrl;
  @JsonKey(name: "question_icon_url")
  String? questionIconUrl;
  @JsonKey(name: "end_time_icon_url")
  String? endTimeIconUrl;
  @JsonKey(name: "duration_icon_url")
  String? durationIconUrl;
  @JsonKey(name: "download_icon_url")
  String? downloadIconUrl;

  IconConfig copyWith({
    String? backIconText,
    String? searchIconText,
    String? shareIconText,
    String? filterIconText,
    String? profileIconText,
    String? syncIconText,
    String? backIconUrl,
    String? searchIconUrl,
    String? shareIconUrl,
    String? filterIconUrl,
    String? profileIconUrl,
    String? syncIconUrl,
    String? scoreIconUrl,
    String? questionIconUrl,
    String? endTimeIconUrl,
    String? durationIconUrl,
    String? downloadIconUrl,
  }) =>
      IconConfig(
        backIconText: backIconText ?? this.backIconText,
        searchIconText: searchIconText ?? this.searchIconText,
        shareIconText: shareIconText ?? this.shareIconText,
        filterIconText: filterIconText ?? this.filterIconText,
        profileIconText: profileIconText ?? this.profileIconText,
        syncIconText: syncIconText ?? this.syncIconText,
        backIconUrl: backIconUrl ?? this.backIconUrl,
        searchIconUrl: searchIconUrl ?? this.searchIconUrl,
        shareIconUrl: shareIconUrl ?? this.shareIconUrl,
        filterIconUrl: filterIconUrl ?? this.filterIconUrl,
        profileIconUrl: profileIconUrl ?? this.profileIconUrl,
        syncIconUrl: syncIconUrl ?? this.syncIconUrl,
        scoreIconUrl: scoreIconUrl ?? this.scoreIconUrl,
        questionIconUrl: questionIconUrl ?? this.questionIconUrl,
        endTimeIconUrl: endTimeIconUrl ?? this.endTimeIconUrl,
        durationIconUrl: durationIconUrl ?? this.durationIconUrl,
        downloadIconUrl: downloadIconUrl ?? this.downloadIconUrl,
      );

  factory IconConfig.fromJson(Map<String, dynamic> json) =>
      _$IconConfigFromJson(json);

  Map<String, dynamic> toJson() => _$IconConfigToJson(this);
}

@JsonSerializable()
class Global {
  Global({
    required this.posterUrl,
    required this.isProfileImageDisclaimerEnabled,
    required this.allowDownloadMarketingContent,
    this.allowSupersetDownload = false,
    required this.enableDailyPotdLandingOption,
    required this.isScreenshotEnabled,
    required this.moEngageConfig,
    required this.pitchwizUrl,
    this.globalNavConfig,
    this.sentryKey,
    this.watermark,
    this.isGuestUserDeletionAllowed,
  });

  @JsonKey(name: "poster_url", defaultValue: "")
  String posterUrl;
  @JsonKey(name: "pitchwiz_url", defaultValue: "")
  String pitchwizUrl;
  @JsonKey(name: "is_profile_image_disclaimer_enabled")
  bool isProfileImageDisclaimerEnabled;
  @JsonKey(name: "is_screenshot_enabled")
  bool isScreenshotEnabled;
  @JsonKey(name: "moengage_config")
  MoEngageConfig? moEngageConfig;
  @JsonKey(name: "allow_download_marketing_content", defaultValue: false)
  bool allowDownloadMarketingContent;

  /// Whether the analytics dashboards offer CSV / Excel / image export.
  ///
  /// Off unless the company says otherwise, so a backend that does not send the
  /// key yet hides the option rather than exposing it. Kept separate from
  /// [allowDownloadMarketingContent] because a Superset export is lead and
  /// performance data, not marketing collateral, and a company may reasonably
  /// permit one and not the other.
  ///
  /// This only hides the affordance. Whether the export would actually succeed
  /// is decided by the Superset guest role (`GUEST_ROLE_NAME`), so the two
  /// should be configured to agree.
  @JsonKey(name: "allow_superset_download", defaultValue: false)
  bool allowSupersetDownload;
  @JsonKey(name: "enable_daily_potd_landing_option", defaultValue: false)
  bool enableDailyPotdLandingOption;
  @JsonKey(name: "global_nav_config")
  GlobalNavConfig? globalNavConfig;
  @JsonKey(name: "sentry_dsn_url", defaultValue: "")
  String? sentryKey;
  @JsonKey(name: "watermark")
  String? watermark;
  @JsonKey(name: "is_guest_user_deletion_allowed")
  bool? isGuestUserDeletionAllowed;

  Global copyWith({
    String? posterUrl,
    String? pitchwizUrl,
    bool? isProfileImageDisclaimerEnabled,
    bool? isScreenshotEnabled,
    MoEngageConfig? moEngageConfig,
    bool? allowDownloadMarketingContent,
    bool? allowSupersetDownload,
    bool? enableDailyPotdLandingOption,
    GlobalNavConfig? globalNavConfig,
    String? sentryKey,
    String? watermark,
    bool? isGuestUserDeletionAllowed,
  }) =>
      Global(
        posterUrl: posterUrl ?? this.posterUrl,
        pitchwizUrl: pitchwizUrl ?? this.pitchwizUrl,
        isProfileImageDisclaimerEnabled: isProfileImageDisclaimerEnabled ??
            this.isProfileImageDisclaimerEnabled,
        isScreenshotEnabled: isScreenshotEnabled ?? this.isScreenshotEnabled,
        moEngageConfig: moEngageConfig ?? this.moEngageConfig,
        allowDownloadMarketingContent:
            allowDownloadMarketingContent ?? this.allowDownloadMarketingContent,
        allowSupersetDownload:
            allowSupersetDownload ?? this.allowSupersetDownload,
        enableDailyPotdLandingOption:
            enableDailyPotdLandingOption ?? this.enableDailyPotdLandingOption,
        globalNavConfig: globalNavConfig ?? this.globalNavConfig,
        sentryKey: sentryKey ?? this.sentryKey,
        watermark: watermark ?? this.watermark,
        isGuestUserDeletionAllowed:
            isGuestUserDeletionAllowed ?? this.isGuestUserDeletionAllowed,
      );

  factory Global.fromJson(Map<String, dynamic> json) => _$GlobalFromJson(json);

  Map<String, dynamic> toJson() => _$GlobalToJson(this);
}

@JsonSerializable()
class GlobalNavConfig {
  GlobalNavConfig({
    required this.floatingIconUrl,
    this.backToParentNav,
    this.genericNav1,
    this.genericNav2,
    this.genericNav3,
  });

  @JsonKey(name: "floating_icon_url", defaultValue: "")
  String floatingIconUrl;
  @JsonKey(name: "back_to_parent_nav")
  BackToParentNav? backToParentNav;
  @JsonKey(name: "generic_nav_1")
  GenericNav? genericNav1;
  @JsonKey(name: "generic_nav_2")
  GenericNav? genericNav2;
  @JsonKey(name: "generic_nav_3")
  GenericNav? genericNav3;

  factory GlobalNavConfig.fromJson(Map<String, dynamic> json) =>
      _$GlobalNavConfigFromJson(json);

  Map<String, dynamic> toJson() => _$GlobalNavConfigToJson(this);
}

@JsonSerializable()
class BackToParentNav {
  BackToParentNav({
    required this.order,
    required this.enabled,
    required this.label,
    required this.config,
  });

  int order;
  bool enabled;
  String label;
  BackToParentConfig config;

  factory BackToParentNav.fromJson(Map<String, dynamic> json) =>
      _$BackToParentNavFromJson(json);

  Map<String, dynamic> toJson() => _$BackToParentNavToJson(this);
}

@JsonSerializable()
class GenericNav {
  GenericNav({
    required this.order,
    required this.enabled,
    required this.label,
    required this.config,
  });

  int order;
  bool enabled;
  String label;
  GenericNavConfig config;

  factory GenericNav.fromJson(Map<String, dynamic> json) =>
      _$GenericNavFromJson(json);

  Map<String, dynamic> toJson() => _$GenericNavToJson(this);
}

@JsonSerializable()
class BackToParentConfig {
  BackToParentConfig({
    this.iconUrl = "",
    this.sdkConfig,
    this.apkConfig,
    this.mobileWebConfig,
    this.desktopWebConfig,
  });

  @JsonKey(name: "icon_url", defaultValue: "")
  String iconUrl;
  @JsonKey(name: "sdk_config")
  SdkApkConfig? sdkConfig;
  @JsonKey(name: "apk_config")
  SdkApkConfig? apkConfig;
  @JsonKey(name: "mobile_web_config")
  MobileWebConfig? mobileWebConfig;
  @JsonKey(name: "desktop_web_config")
  DesktopWebConfig? desktopWebConfig;

  factory BackToParentConfig.fromJson(Map<String, dynamic> json) =>
      _$BackToParentConfigFromJson(json);

  Map<String, dynamic> toJson() => _$BackToParentConfigToJson(this);
}

@JsonSerializable()
class SdkApkConfig {
  SdkApkConfig({
    this.enabled = false,
    this.action,
    this.iosDestination,
    this.androidDestination,
  });

  @JsonKey(name: "enabled", defaultValue: false)
  bool enabled;
  @JsonKey(name: "action")
  String? action; // "return_from_stack" | "go_to_url"
  @JsonKey(name: "ios_destination")
  String? iosDestination;
  @JsonKey(name: "android_destination")
  String? androidDestination;

  factory SdkApkConfig.fromJson(Map<String, dynamic> json) =>
      _$SdkApkConfigFromJson(json);

  Map<String, dynamic> toJson() => _$SdkApkConfigToJson(this);
}

@JsonSerializable()
class MobileWebConfig {
  MobileWebConfig({
    this.enabled = false,
    this.iosDestination,
    this.androidDestination,
  });

  @JsonKey(name: "enabled", defaultValue: false)
  bool enabled;
  @JsonKey(name: "ios_destination")
  String? iosDestination;
  @JsonKey(name: "android_destination")
  String? androidDestination;

  factory MobileWebConfig.fromJson(Map<String, dynamic> json) =>
      _$MobileWebConfigFromJson(json);

  Map<String, dynamic> toJson() => _$MobileWebConfigToJson(this);
}

@JsonSerializable()
class DesktopWebConfig {
  DesktopWebConfig({
    this.enabled = false,
    this.destination,
  });

  @JsonKey(name: "enabled", defaultValue: false)
  bool enabled;
  @JsonKey(name: "destination")
  String? destination;

  factory DesktopWebConfig.fromJson(Map<String, dynamic> json) =>
      _$DesktopWebConfigFromJson(json);

  Map<String, dynamic> toJson() => _$DesktopWebConfigToJson(this);
}

@JsonSerializable()
class GenericNavConfig {
  GenericNavConfig({
    this.iconUrl = "",
    this.appLink,
  });

  @JsonKey(name: "icon_url", defaultValue: "")
  String iconUrl;
  @JsonKey(name: "app_link")
  AppLinkResponse? appLink;

  factory GenericNavConfig.fromJson(Map<String, dynamic> json) =>
      _$GenericNavConfigFromJson(json);

  Map<String, dynamic> toJson() => _$GenericNavConfigToJson(this);
}

@JsonSerializable()
class AppTemplateTexts {
  AppTemplateTexts({
    this.profileDisclaimerText,
    this.invalidCategoryLoginResponse,
    this.loginDisclaimerText,
  });

  @JsonKey(name: "profile_disclaimer_text", defaultValue: "")
  String? profileDisclaimerText;
  @JsonKey(name: "login_disclaimer_text", defaultValue: "")
  String? loginDisclaimerText;
  @JsonKey(name: "invalid_category_login_response", defaultValue: "")
  String? invalidCategoryLoginResponse;
  @JsonKey(name: "consent_message", defaultValue: "")
  String? consentMessage;

  AppTemplateTexts copyWith({
    String? profileDisclaimerText,
    String? invalidCategoryLoginResponse,
    String? loginDisclaimerText,
  }) =>
      AppTemplateTexts(
        profileDisclaimerText:
            profileDisclaimerText ?? this.profileDisclaimerText,
        invalidCategoryLoginResponse:
            invalidCategoryLoginResponse ?? this.invalidCategoryLoginResponse,
        loginDisclaimerText: loginDisclaimerText ?? this.loginDisclaimerText,
      );

  factory AppTemplateTexts.fromJson(Map<String, dynamic> json) =>
      _$AppTemplateTextsFromJson(json);

  Map<String, dynamic> toJson() => _$AppTemplateTextsToJson(this);
}

//region enum declaration
enum FontType {
  @JsonValue('primary')
  primary,
  @JsonValue('secondary')
  secondary,
}
//endregion enum declaration

@JsonSerializable()
class MoEngageConfig {
  MoEngageConfig({
    this.moEngageAndroidAppid,
    this.moEngageIosAppid,
    this.moEngageWebAppid,
    this.moEngageEnabled,
  });

  @JsonKey(name: "moengage_android_appid", defaultValue: "")
  String? moEngageAndroidAppid;
  @JsonKey(name: "moengage_ios_appid", defaultValue: "")
  String? moEngageIosAppid;
  @JsonKey(name: "moengage_web_appid", defaultValue: "")
  String? moEngageWebAppid;
  @JsonKey(name: "moengage_enabled", defaultValue: false)
  bool? moEngageEnabled;

  MoEngageConfig copyWith({
    String? moEngageAndroidAppid,
    String? moEngageIosAppid,
    String? moEngageWebAppid,
    bool? moEngageEnabled,
  }) =>
      MoEngageConfig(
        moEngageAndroidAppid: moEngageAndroidAppid ?? this.moEngageAndroidAppid,
        moEngageIosAppid: moEngageIosAppid ?? this.moEngageIosAppid,
        moEngageWebAppid: moEngageWebAppid ?? this.moEngageWebAppid,
        moEngageEnabled: moEngageEnabled ?? this.moEngageEnabled,
      );

  factory MoEngageConfig.fromJson(Map<String, dynamic> json) =>
      _$MoEngageConfigFromJson(json);

  Map<String, dynamic> toJson() => _$MoEngageConfigToJson(this);
}

@JsonSerializable()
class PlatformVersion {
  PlatformVersion({
    required this.appVersion,
    required this.isWarnable,
    required this.isKillable,
    this.downloadUrl,
  });

  @JsonKey(name: "app_version")
  String? appVersion;
  @JsonKey(name: "is_killable", defaultValue: false)
  bool isKillable;
  @JsonKey(name: "is_warnable", defaultValue: false)
  bool isWarnable;
  @JsonKey(name: "download_url")
  String? downloadUrl;

  PlatformVersion copyWith({
    String? appVersion,
    bool? isWarnable,
    bool? isKillable,
    String? downloadUrl,
  }) =>
      PlatformVersion(
        appVersion: appVersion ?? this.appVersion,
        isWarnable: isWarnable ?? this.isWarnable,
        isKillable: isKillable ?? this.isKillable,
        downloadUrl: downloadUrl ?? this.downloadUrl,
      );

  factory PlatformVersion.fromJson(Map<String, dynamic> json) =>
      _$PlatformVersionFromJson(json);

  Map<String, dynamic> toJson() => _$PlatformVersionToJson(this);
}

@JsonSerializable()
class Versioning {
  Versioning({
    required this.web,
    required this.android,
    required this.ios,
  });

  @JsonKey(name: "web_app")
  PlatformVersion web;
  @JsonKey(name: "android_app")
  PlatformVersion android;
  @JsonKey(name: "ios_app")
  PlatformVersion ios;

  Versioning copyWith({
    PlatformVersion? web,
    PlatformVersion? android,
    PlatformVersion? ios,
  }) =>
      Versioning(
        web: web ?? this.web,
        android: android ?? this.android,
        ios: ios ?? this.ios,
      );

  factory Versioning.fromJson(Map<String, dynamic> json) =>
      _$VersioningFromJson(json);

  Map<String, dynamic> toJson() => _$VersioningToJson(this);
}

@JsonSerializable()
class ForcedLogoutSettings {
  ForcedLogoutSettings({
    required this.isEnable,
    this.forcedLogoutTimestamp,
    this.forcedLogoutMessage,
  });

  @JsonKey(name: "is_enable", defaultValue: false)
  bool isEnable;
  @JsonKey(name: "forced_logout_timestamp")
  String? forcedLogoutTimestamp;
  @JsonKey(name: "forced_logout_message")
  String? forcedLogoutMessage;

  factory ForcedLogoutSettings.fromJson(Map<String, dynamic> json) => _$ForcedLogoutSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$ForcedLogoutSettingsToJson(this);
}

/// Chart-menu flags from the company payload's `app_dashboard_config`.
///
/// Each bool shows one overflow-menu item. Missing keys stay off.
@JsonSerializable()
class AppDashboardConfig {
  AppDashboardConfig({
    this.isCsvDownload = false,
    this.isPngDownload = false,
    this.isCsvMail = false,
  });

  @JsonKey(name: "is_csv_download", defaultValue: false)
  bool isCsvDownload;
  @JsonKey(name: "is_png_download", defaultValue: false)
  bool isPngDownload;
  @JsonKey(name: "is_csv_mail", defaultValue: false)
  bool isCsvMail;

  factory AppDashboardConfig.fromJson(Map<String, dynamic> json) =>
      _$AppDashboardConfigFromJson(json);

  Map<String, dynamic> toJson() => _$AppDashboardConfigToJson(this);
}
