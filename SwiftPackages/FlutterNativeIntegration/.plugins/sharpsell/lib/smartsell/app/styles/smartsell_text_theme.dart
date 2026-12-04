import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sharpsell/company_settings/app_text_styles.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell_fonts/sharpsell_fonts.dart';

class SmartsellTextTheme {
  //Default fonts
  static const String primary = 'Zilla Slab';
  static const String secondary = 'Nunito';

  TextStyle primaryStyle = const TextStyle(
    fontFamily: primary,
    package: 'sharpsell',
  );

  TextStyle secondaryStyle = const TextStyle(
    fontFamily: secondary,
    package: 'sharpsell',
  );

  TextStyle _heading1Dark = AppTextStyles.heading1Dark;
  TextStyle _heading2Dark = AppTextStyles.heading2Dark;
  TextStyle _heading3Dark = AppTextStyles.heading3Dark;
  TextStyle _heading4Dark = AppTextStyles.heading4Dark;
  TextStyle _heading5Dark = AppTextStyles.heading5Dark;
  TextStyle _paragraph1Dark = AppTextStyles.paragraph1Dark;
  TextStyle _paragraph2Dark = AppTextStyles.paragraph2Dark;
  TextStyle _paragraph3Dark = AppTextStyles.paragraph3Dark;
  TextStyle _paragraph4Dark = AppTextStyles.paragraph4Dark;
  TextStyle _paragraph5Dark = AppTextStyles.paragraph5Dark;
  TextStyle _paragraph6Dark = AppTextStyles.paragraph6Dark;
  TextStyle _heading1Light = AppTextStyles.heading1Light;
  TextStyle _heading2Light = AppTextStyles.heading2Light;
  TextStyle _heading3Light = AppTextStyles.heading3Light;
  TextStyle _heading4Light = AppTextStyles.heading4Light;
  TextStyle _heading5Light = AppTextStyles.heading5Light;
  TextStyle _paragraph1Light = AppTextStyles.paragraph1Light;
  TextStyle _paragraph2Light = AppTextStyles.paragraph2Light;
  TextStyle _paragraph3Light = AppTextStyles.paragraph3Light;
  TextStyle _paragraph4Light = AppTextStyles.paragraph4Light;
  TextStyle _paragraph5Light = AppTextStyles.paragraph5Light;
  TextStyle _paragraph6Light = AppTextStyles.paragraph6Light;
  final TextStyle _buttonWeb = AppTextStyles.buttonWeb;

  bool _isInitialized = false;
  Future<void>? _initializationFuture;

  SmartsellTextTheme(SmartsellAppTheme appTheme, {Branding? companyBranding}) {
    if (companyBranding != null) {
      _initializationFuture =
          _setTextStyleValuesFromServer(appTheme, companyBranding);
    } else {
      _isInitialized = true;
    }
  }

  /// Returns a Future that completes when text styles are initialized
  /// This should be awaited before using text styles
  Future<void> ensureInitialized() async {
    if (_isInitialized) return;
    if (_initializationFuture != null) {
      await _initializationFuture;
      _isInitialized = true;
    }
  }

  Future<void> _setTextStyleValuesFromServer(SmartsellAppTheme appTheme, Branding companyBranding) async {
    final Fonts sharpsellFont = companyBranding.fonts;

    primaryStyle = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: 20,
      sharpsellFontWeight: "regular",
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: FontType.primary, companyThemeDetails: companyBranding.companyColorsV2),
    );

    secondaryStyle = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: 20,
      sharpsellFontWeight: "regular",
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading1Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.h1FontSize,
      sharpsellFontWeight: sharpsellFont.h1FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h1FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading2Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.h2FontSize,
      sharpsellFontWeight: sharpsellFont.h2FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h2FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading3Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.h3FontSize,
      sharpsellFontWeight: sharpsellFont.h3FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h3FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading4Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.h4FontSize,
      sharpsellFontWeight: sharpsellFont.h4FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h4FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading5Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.h5FontSize,
      sharpsellFontWeight: sharpsellFont.h5FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h5FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph1Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p1FontSize,
      sharpsellFontWeight: sharpsellFont.p1FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p1FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph2Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p2FontSize,
      sharpsellFontWeight: sharpsellFont.p2FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p2FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph3Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p3FontSize,
      sharpsellFontWeight: sharpsellFont.p3FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p3FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph4Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p4FontSize ?? 12,
      sharpsellFontWeight: sharpsellFont.p4FontWeight ?? 'bold',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p4FontFamily ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );
    _paragraph5Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p5FontSize ?? 10,
      sharpsellFontWeight: sharpsellFont.p5FontWeight ?? 'regular',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p5FontFamily ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );
    _paragraph6Dark = await _getTextStyle(
      color: appTheme.fontColorDark,
      fontSize: sharpsellFont.p6FontSize ?? 10,
      sharpsellFontWeight: sharpsellFont.p6FontWeight ?? 'bold',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p6FontFamily  ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading1Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.h1FontSize,
      sharpsellFontWeight: sharpsellFont.h1FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h1FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading2Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.h2FontSize,
      sharpsellFontWeight: sharpsellFont.h2FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h2FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading3Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.h3FontSize,
      sharpsellFontWeight: sharpsellFont.h3FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h3FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading4Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.h4FontSize,
      sharpsellFontWeight: sharpsellFont.h4FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h4FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _heading5Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.h5FontSize,
      sharpsellFontWeight: sharpsellFont.h5FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.h5FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph1Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p1FontSize,
      sharpsellFontWeight: sharpsellFont.p1FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p1FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph2Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p2FontSize,
      sharpsellFontWeight: sharpsellFont.p2FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p2FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph3Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p3FontSize,
      sharpsellFontWeight: sharpsellFont.p3FontWeight,
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p3FontFamily, companyThemeDetails: companyBranding.companyColorsV2),
    );

    _paragraph4Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p4FontSize ?? 12,
      sharpsellFontWeight: sharpsellFont.p4FontWeight ?? 'bold',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p4FontFamily ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );
    _paragraph5Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p5FontSize ?? 10,
      sharpsellFontWeight: sharpsellFont.p5FontWeight ?? 'regular',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p5FontFamily ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );
    _paragraph6Light = await _getTextStyle(
      color: appTheme.fontColorLight,
      fontSize: sharpsellFont.p6FontSize ?? 10,
      sharpsellFontWeight: sharpsellFont.p6FontWeight ?? 'bold',
      sharpsellFontFamilyMap:
      _getFontFamilyName(fontType: sharpsellFont.p6FontFamily ?? FontType.secondary, companyThemeDetails: companyBranding.companyColorsV2),
    );
  }

  Future<TextStyle> _getTextStyle({
    required Color color,
    required int fontSize,
    required String sharpsellFontWeight,
    required Map<String, String> sharpsellFontFamilyMap,
  }) async {
    TextStyle textStyle = TextStyle(
      color: color,
      fontSize: fontSize.toDouble(),
      fontWeight: sharpsellFontWeight.fontWeight,
      fontFamily: sharpsellFontFamilyMap.keys.first,
      package: 'sharpsell',
    );

    try {
      textStyle = GoogleFonts.getFont(
        sharpsellFontFamilyMap.keys.first,
        color: color,
        fontSize: fontSize.toDouble(),
        fontWeight: sharpsellFontWeight.fontWeight,
      );
    } on Exception catch (_) {
      Log.i("Sharpsell - $sharpsellFontFamilyMap is not available in Google Fonts, checking in sharpsell");
      try {
        textStyle = await SharpsellFonts.getFont(
          fontDetails: sharpsellFontFamilyMap,
          color: color,
          fontSize: fontSize.toDouble(),
          fontWeight: sharpsellFontWeight.fontWeight,
        );
      } on Exception catch (e) {
        Log.i("Sharpsell - Error in downloading font - $sharpsellFontFamilyMap");
        Log.e("Sharpsell - $e");
      }
    }
    return textStyle;
  }

  TextTheme get textTheme => const TextTheme();

  TextStyle get heading1Dark => _heading1Dark;

  TextStyle get heading2Dark => _heading2Dark;

  TextStyle get heading3Dark => _heading3Dark;

  TextStyle get heading4Dark => _heading4Dark;

  TextStyle get heading5Dark => _heading5Dark;

  TextStyle get paragraph1Dark => _paragraph1Dark;

  TextStyle get paragraph2Dark => _paragraph2Dark;

  TextStyle get paragraph3Dark => _paragraph3Dark;

  TextStyle get paragraph4Dark => _paragraph4Dark;

  TextStyle get paragraph5Dark => _paragraph5Dark;

  TextStyle get paragraph6Dark => _paragraph6Dark;

  TextStyle get heading1Light => _heading1Light;

  TextStyle get heading2Light => _heading2Light;

  TextStyle get heading3Light => _heading3Light;

  TextStyle get heading4Light => _heading4Light;

  TextStyle get heading5Light => _heading5Light;

  TextStyle get paragraph1Light => _paragraph1Light;

  TextStyle get paragraph2Light => _paragraph2Light;

  TextStyle get paragraph3Light => _paragraph3Light;

  TextStyle get paragraph4Light => _paragraph4Light;

  TextStyle get paragraph5Light => _paragraph5Light;

  TextStyle get paragraph6Light => _paragraph6Light;

  TextStyle get buttonWeb => _buttonWeb;

  //region Function Declaration

  Map<String, String> _getFontFamilyName({required FontType fontType, required CompanyColorsV2 companyThemeDetails}) {
    if (fontType == FontType.primary) {
      return {companyThemeDetails.primaryFontFamily: companyThemeDetails.primaryFontFamilyUrl};
    } else {
      return {companyThemeDetails.secondaryFontFamily: companyThemeDetails.secondaryFontFamilyUrl};
    }
  }
//endregion Function Declaration
}
