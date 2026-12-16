import 'dart:collection';

import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/company_settings/app_colors.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_icons.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_text_theme.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:universal_platform/universal_platform.dart';

class SmartsellAppTheme extends ChangeNotifier {
  final Color black = const Color(0xFF1D1D1D);
  final Color white = const Color(0xFFFFFFFF);
  final Color darkGrey = const Color(0xFF656565);
  final Color darkGrey2 = const Color(0xFFDCDCDC);
  final Color darkGrey2Deprecated = const Color(0xFFDCDCDC);
  final Color grey = const Color(0xFF656565);
  final Color grey2 = const Color(0xFFDCDCDC);
  final Color grey3 = const Color(0xFFA6A6A6);
  final Color grey900 = const Color(0xFF101828);
  final Color grey600 = const Color(0xFF475467);
  final Color lightGrey = const Color(0xFFF4F4F4);
  final Color backgroundGreyDeprecated = const Color(0xFFF4F4F4);
  final Color lightRedDeprecated = const Color(0xFFFFDDDD);
  final Color lightGreen = const Color(0xFFDEF5D8);
  final Color darkRedDeprecated = const Color(0xFFCC0000);
  final Color iconGrey = const Color(0xFF363636);
  final Color primaryTonal = const Color(0xFFFFE1ED);
  final Color likePink = const Color(0xFFFF007F);

  final Color unNamedColor1Deprecated = const Color(0xFFF4F4F4);
  final Color unNamedColor2Deprecated = const Color(0xFF1D1D1D);
  final Color unNamedColor3Deprecated = const Color(0xFF1D1D1D);
  final Color unNamedColor4Deprecated = const Color(0xFFDCDCDC);
  final Color unNamedColor5Deprecated = const Color(0xFFA6A6A6);
  final Color unNamedColor6Deprecated = const Color(0xFF79D563);
  final Color unNamedColor7Deprecated = const Color(0xFFFF1616);
  final Color goGreen = const Color(0xFF79D563);
  final Color goGreenDark = const Color(0xFF67B055);
  final Color yellowMellow = const Color(0xFFFFD016);
  final Color vermilion = const Color(0xFFFF1616);
  final Color lightYellowMellow = const Color(0xFFFFF1B9);

  final Color lightVermilion = const Color(0xFFFFDDDD);
  final Color vermilionDark = const Color(0xFFCC0000);
  final Color gameBackground = const Color(0xFFFF7816);
  final Color carBackground = const Color(0xFFAFE0FF);
  final Color basketBallBackground = const Color(0xFFF6A71C);
  final Color basketBallBorder = const Color(0xFFF0F0F0);
  final Color quizCorrectAnswerBg = const Color(0xFF0FD64C);
  final Color quizWrongAnswerBg = const Color(0xFFEA1C1C);
  final Color basketBallOptionSelectedBg = const Color(0xFF071532);
  final Color carNeutralOptionBg = const Color(0xFF435670);
  final Color greyLabelColorDeprecated = const Color(0xFFDCDCDC);
  final Color greyGradient = const Color(0x1A000000);

  final Color lightYellow = const Color(0xFFFFF1B9);
  final Color darkYellow = const Color(0xFFB54708);
  final Color transparent = Colors.transparent;
  final Color fullBlack = Colors.black;

  final Color shimmerBaseColor = const Color(0xFFDCDCDC);
  final Color shimmerHighlightColor = const Color(0xFFF4F4F4);

  final BoxShadow smallShadow = BoxShadow(
    color: const Color(0xFF1D1D1D).withOpacity(0.16),
    blurRadius: 6.0,
    offset: const Offset(0, 1),
  );

  final BoxShadow mediumShadow = BoxShadow(
    color: const Color(0xFF1D1D1D).withOpacity(0.16),
    blurRadius: 8.0,
    offset: const Offset(0, 2),
  );

  final BoxShadow largeShadow = BoxShadow(
    color: const Color(0xFF1D1D1D).withOpacity(0.16),
    blurRadius: 12.0,
    offset: const Offset(0, 3),
  );

  final BoxShadow iconShadow = BoxShadow(
    color: Colors.black.withOpacity(0.6),
    blurRadius: 4.0,
    offset: const Offset(0, 1),
  );

  final BoxShadow xlShadow = BoxShadow(
    color: const Color(0xFF1D1D1D).withOpacity(0.16),
    blurRadius: 12.0,
    offset: const Offset(0, 6),
    spreadRadius: 2,
  );

  late Color brandSecondaryLight;
  late Color brandSecondaryDark;
  late Color brandPrimaryLight;
  late Color brandPrimaryDark;
  late Color brandTertiaryLight;
  late Color brandTertiaryDark;
  late Color fontColorLight;
  late Color fontColorDark;
  late SmartsellTextTheme textTheme;
  late SmartsellAppIcons appIcons;
  late HashMap<BackgroundColor, Color> _colorMap;

  SmartsellAppTheme({CompanyInfo? companyInfo}) {
    if (companyInfo != null && companyInfo.branding != null) {
      setBrandingValuesFromServer(companyBranding: companyInfo.branding!);
    } else {
      setDefaultValues(notify: false);
    }
  }

  Future<void> setBrandingValuesFromServer({
    required Branding companyBranding,
    bool notify = true,
  }) async {
    brandSecondaryLight = companyBranding.companyColorsV2.brandSecondaryLightColor.color;
    brandSecondaryDark = companyBranding.companyColorsV2.brandSecondaryDarkColor.color;
    brandPrimaryLight = companyBranding.companyColorsV2.brandPrimaryLightColor.color;
    brandPrimaryDark = companyBranding.companyColorsV2.brandPrimaryDarkColor.color;
    brandTertiaryLight = companyBranding.companyColorsV2.brandTertiaryLightColor.color;
    brandTertiaryDark = companyBranding.companyColorsV2.brandTertiaryDarkColor.color;
    fontColorLight = companyBranding.companyColorsV2.fontLightColor.color;
    fontColorDark = companyBranding.companyColorsV2.fontDarkColor.color;
    textTheme = SmartsellTextTheme(this, companyBranding: companyBranding);
    appIcons = SmartsellAppIcons(sharpsellIcons: companyBranding.iconConfig);
    // appTexts = SmartsellAppTexts(null);
    _createColorMap();

    // Wait for text theme initialization to complete before using text styles
    await textTheme.ensureInitialized();


    if (notify){
    // Initialize Figma Design Library theme
      SharpsellDesignLibraryThemeHelper.initializeFromSmartsellTheme(
      brandSecondaryLight: brandSecondaryLight,
      brandSecondaryDark: brandSecondaryDark,
      brandPrimaryLight: brandPrimaryLight,
      brandPrimaryDark: brandPrimaryDark,
      brandTertiaryLight: brandTertiaryLight,
      brandTertiaryDark: brandTertiaryDark,
      fontColorLight: fontColorLight,
      fontColorDark: fontColorDark,
      // Font families
      primaryFontFamily: companyBranding.companyColorsV2.primaryFontFamily,
      secondaryFontFamily: companyBranding.companyColorsV2.secondaryFontFamily,
      // Text styles from SmartsellTextTheme (now guaranteed to be initialized)
      h1Mob: textTheme.heading1Dark,
      h2Mob: textTheme.heading2Dark,
      h3Mob: textTheme.heading3Dark,
      h4Mob: textTheme.heading4Dark,
      h5Mob: textTheme.heading5Dark,
      p1Mob: textTheme.paragraph1Dark,
      p2Mob: textTheme.paragraph2Dark,
      p3Mob: textTheme.paragraph3Dark,
      p4Mob: textTheme.paragraph4Dark,
      p5Mob: textTheme.paragraph5Dark,
      p6Mob: textTheme.paragraph6Dark,
    );
      notifyListeners();
    }
  }

  void setDefaultValues({bool notify = true}) {
    brandPrimaryLight = AppColors.brandPrimaryLight;
    brandPrimaryDark = AppColors.brandPrimaryDark;
    brandSecondaryLight = AppColors.brandSecondaryLight;
    brandSecondaryDark = AppColors.brandSecondaryDark;
    brandTertiaryLight = AppColors.brandTertiaryLight;
    brandTertiaryDark = AppColors.brandTertiaryDark;
    fontColorLight = AppColors.fontColorLight;
    fontColorDark = AppColors.fontColorDark;
    textTheme = SmartsellTextTheme(this);
    appIcons = SmartsellAppIcons(sharpsellIcons: null);
    // temp solution, texts should come from db
    _createColorMap();


    if (notify){
    // Initialize Figma Design Library theme with defaults
      SharpsellDesignLibraryThemeHelper.initializeFromSmartsellTheme(
      brandSecondaryLight: brandSecondaryLight,
      brandSecondaryDark: brandSecondaryDark,
      brandPrimaryLight: brandPrimaryLight,
      brandPrimaryDark: brandPrimaryDark,
      brandTertiaryLight: brandTertiaryLight,
      brandTertiaryDark: brandTertiaryDark,
      fontColorLight: fontColorLight,
      fontColorDark: fontColorDark,
      // Font families (using default constants from SmartsellTextTheme)
      primaryFontFamily: SmartsellTextTheme.primary,
      secondaryFontFamily: SmartsellTextTheme.secondary,
      // Text styles from SmartsellTextTheme
      h1Mob: textTheme.heading1Dark,
      h2Mob: textTheme.heading2Dark,
      h3Mob: textTheme.heading3Dark,
      h4Mob: textTheme.heading4Dark,
      h5Mob: textTheme.heading5Dark,
      p1Mob: textTheme.paragraph1Dark,
      p2Mob: textTheme.paragraph2Dark,
      p3Mob: textTheme.paragraph3Dark,
      p4Mob: textTheme.paragraph4Dark,
      p5Mob: textTheme.paragraph5Dark,
      p6Mob: textTheme.paragraph6Dark,
    );
      notifyListeners();
    }
  }

  void _createColorMap() {
    _colorMap = HashMap<BackgroundColor, Color>.from({
      BackgroundColor.black: black,
      BackgroundColor.white: white,
      BackgroundColor.darkGrey: darkGrey,
      BackgroundColor.lightGrey: lightGrey,

      // Fallback mapping for older background colors
      BackgroundColor.primaryLight: brandSecondaryLight,
      BackgroundColor.primaryDark: brandSecondaryDark,
      BackgroundColor.accentLight: brandPrimaryLight,
      BackgroundColor.accentDark: brandPrimaryDark,
      BackgroundColor.secondaryLight: brandTertiaryLight,
      BackgroundColor.secondaryDark: brandTertiaryDark,

      // New mapping for brand colors
      BackgroundColor.brandPrimaryLight: brandPrimaryLight,
      BackgroundColor.brandPrimaryDark: brandPrimaryDark,
      BackgroundColor.brandSecondaryLight: brandSecondaryLight,
      BackgroundColor.brandSecondaryDark: brandSecondaryDark,
      BackgroundColor.brandTertiaryLight: brandTertiaryLight,
      BackgroundColor.brandTertiaryDark: brandTertiaryDark,
      BackgroundColor.fontColorLight: fontColorLight,
      BackgroundColor.fontColorDark: fontColorDark,
      BackgroundColor.transparent: transparent,
    });
  }

  ThemeData get themeData {
    return ThemeData(
      useMaterial3: false,
      primaryColor: brandSecondaryLight,
      primaryColorDark: brandSecondaryDark,
      //todo:check the color scheme as we changed from accentcolor to colorscheme
      // colorScheme: ThemeData().colorScheme.copyWith(secondary: accentLight),
      textTheme: textTheme.textTheme,
      fontFamily: SmartsellTextTheme.primary,
      // dialogTheme: DialogTheme(
      //   titleTextStyle: textTheme.heading2Dark,
      //   contentTextStyle: textTheme.heading4Dark,
      // ),
      // textButtonTheme: TextButtonThemeData(
      //   style: TextButton.styleFrom(
      //     primary: accentLight,
      //     textStyle: textTheme.heading3Dark,
      //   ),
      // ),
      // elevatedButtonTheme: ElevatedButtonThemeData(
      //   style: ElevatedButton.styleFrom(
      //     primary: accentLight,
      //     onPrimary: accentDark,
      //     textStyle: textTheme.heading3Light,
      //   ),
      // ),
      scaffoldBackgroundColor: white,
      // appBarTheme: AppBarTheme(
      //   backgroundColor: white,
      //   titleTextStyle: textTheme.heading2Dark,
      // ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: brandPrimaryLight),
      pageTransitionsTheme: UniversalPlatform.isWeb
          ? PageTransitionsTheme(
              builders: {
                for (final platform in TargetPlatform.values)
                  platform: const NoTransitionsBuilder()
              },
            )
          : null,
    );
  }

  Color getColor(BackgroundColor colorName) {
    return _colorMap[colorName] ?? brandSecondaryLight;
  }
}

class NoTransitionsBuilder extends PageTransitionsBuilder {
  const NoTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T>? route,
    BuildContext? context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget? child,
  ) {
    // only return the child without warping it with animations
    return child!;
  }
}
