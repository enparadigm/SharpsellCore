import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

/// BackgroundHelper provides utilities to parse and render backgrounds
/// Supports:
/// 1. Network URLs (https://...)
/// 2. Hex colors (#...)
/// 3. Gradients (G-hexcode-hexcode-direction)
/// 4. Enum values (black, white, primary_light, etc.)
class BackgroundHelper {
  /// Parses a background string and returns a Widget that represents it
  static Widget buildBackground({
    required String background,
    required BuildContext context,
    BoxFit fit = BoxFit.cover,
  }) {
    // Check for network URL
    if (background.startsWith('https://') || background.startsWith('http://')) {
      return CachedImage(
        imageUrl: background,
        fit: fit,
        cacheManager: FileStore.cache,
      );
    }

    // Check for hex color
    if (background.startsWith('#')) {
      return Container(
        color: _parseHexColor(background),
      );
    }

    // Check for gradient
    if (background.startsWith('G-')) {
      return Container(
        decoration: BoxDecoration(
          gradient: _parseGradient(background, context),
        ),
      );
    }

    // Default to enum-based color
    return Container(
      color: _parseEnumColor(background, context),
    );
  }

  /// Returns a Color from background string
  static Color getColor(String background, BuildContext context) {
    if (background.startsWith('#')) {
      return _parseHexColor(background);
    }

    if (background.startsWith('G-')) {
      // For gradients, return the first color
      final gradient = _parseGradient(background, context);
      if (gradient is LinearGradient) {
        return gradient.colors.first;
      }
    }

    return _parseEnumColor(background, context);
  }

  /// Returns a BoxDecoration from background string
  static BoxDecoration? getDecoration(
    String background,
    BuildContext context, {
    BoxFit fit = BoxFit.cover,
    ImageRepeat repeat = ImageRepeat.noRepeat,
  }) {
    // Network URL
    if (background.startsWith('https://') || background.startsWith('http://')) {
      return BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(background),
          fit: fit,
          repeat: repeat,
        ),
      );
    }

    // Hex color
    if (background.startsWith('#')) {
      return BoxDecoration(
        color: _parseHexColor(background),
      );
    }

    // Gradient
    if (background.startsWith('G-')) {
      return BoxDecoration(
        gradient: _parseGradient(background, context),
      );
    }

    // Enum color
    return BoxDecoration(
      color: _parseEnumColor(background, context),
    );
  }

  /// Parses hex color string (#RRGGBB or #AARRGGBB)
  static Color _parseHexColor(String hexString) {
    try {
      String hex = hexString.replaceFirst('#', '');
      if (hex.length == 6) {
        // Add alpha if not present
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (e) {
      return Colors.transparent;
    }
  }

  /// Parses gradient string: G-color1-color2-direction
  /// Supports both hex codes and predefined color names
  /// Examples:
  ///   G-#FF0000-#0000FF-LR (hex codes)
  ///   G-white-black-TB (color names)
  ///   G-primary_light-primary_dark-LR (color names)
  /// Directions: LR, RL, TB, BT, TLBR, TRBL, BLTR, BRTL
  static Gradient _parseGradient(String gradientString, BuildContext context) {
    try {
      // Remove 'G-' prefix
      String gradient = gradientString.substring(2);
      final parts = gradient.split('-');

      if (parts.length < 3) {
        return const LinearGradient(
          colors: [Colors.transparent, Colors.transparent],
        );
      }

      // Parse color1 - check if it's hex or color name
      final color1String = parts[0];
      final Color color1 = color1String.startsWith('#')
          ? _parseHexColor(color1String)
          : _parseEnumColor(color1String, context);

      // Parse color2 - check if it's hex or color name
      final color2String = parts[1];
      final Color color2 = color2String.startsWith('#')
          ? _parseHexColor(color2String)
          : _parseEnumColor(color2String, context);

      final direction = parts.length > 2 ? parts[2].toUpperCase() : 'LR';

      return LinearGradient(
        transform: GradientRotation(_angleForDirection(direction)),
        colors: [color1, color2],
      );
    } catch (e) {
      return const LinearGradient(
        colors: [Colors.transparent, Colors.transparent],
      );
    }
  }

  static double _angleForDirection(String direction) {
    switch (direction) {
      case 'LR':
        return 0;
      case 'RL':
        return math.pi;
      case 'TB':
        return math.pi / 2;
      case 'BT':
        return -math.pi / 2;
      case 'TLBR':
        return math.pi / 4; // 45°
      case 'TRBL':
        return 3 * math.pi / 4; // 135°
      case 'BLTR':
        return -math.pi / 4; // -45°
      case 'BRTL':
        return -3 * math.pi / 4; // -135°
      default:
        return 0;
    }
  }

  /// Converts string background to BackgroundColor enum
  /// Used when converting NewHomeScreenBody to HomeScreenBody
  static BackgroundColor stringToBackgroundColor(String background) {
    // If it's not an enum value (URL, hex, gradient), default to transparent
    if (background.startsWith('https://') ||
        background.startsWith('http://') ||
        background.startsWith('#') ||
        background.startsWith('G-')) {
      return BackgroundColor.transparent;
    }

    // Try to parse as enum
    final normalized = background.toLowerCase().replaceAll('_', '');
    try {
      return BackgroundColor.values.firstWhere(
        (e) => e.name == normalized,
        orElse: () => BackgroundColor.transparent,
      );
    } catch (e) {
      // Handle common variations
      switch (normalized) {
        case 'black':
          return BackgroundColor.black;
        case 'white':
          return BackgroundColor.white;
        case 'transparent':
        case 'transperent': // Handle typo
          return BackgroundColor.transparent;
        case 'primarylight':
          return BackgroundColor.primaryLight;
        case 'primarydark':
          return BackgroundColor.primaryDark;
        case 'accentlight':
          return BackgroundColor.accentLight;
        case 'accentdark':
          return BackgroundColor.accentDark;
        case 'secondarylight':
          return BackgroundColor.secondaryLight;
        case 'secondarydark':
          return BackgroundColor.secondaryDark;
        case 'brandprimarylight':
          return BackgroundColor.brandPrimaryLight;
        case 'brandprimarydark':
          return BackgroundColor.brandPrimaryDark;
        case 'brandsecondarylight':
          return BackgroundColor.brandSecondaryLight;
        case 'brandsecondarydark':
          return BackgroundColor.brandSecondaryDark;
        case 'brandtertiarylight':
          return BackgroundColor.brandTertiaryLight;
        case 'brandtertiarydark':
          return BackgroundColor.brandTertiaryDark;
        case 'fontcolorlight':
          return BackgroundColor.fontColorLight;
        case 'fontcolordark':
          return BackgroundColor.fontColorDark;
        case 'darkgrey':
          return BackgroundColor.darkGrey;
        case 'lightgrey':
          return BackgroundColor.lightGrey;
        default:
          return BackgroundColor.transparent;
      }
    }
  }

  /// Parses enum-based color string
  static Color _parseEnumColor(String background, BuildContext context) {
    try {
      if (background == 'dark') {
        return context.theme.getColor(BackgroundColor.fontColorDark);
      }
      if (background == 'light') {
        return context.theme.getColor(BackgroundColor.fontColorLight);
      }
      // Try to parse as BackgroundColor enum
      final backgroundColor = BackgroundColor.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            background.toLowerCase().replaceAll('_', ''),
        orElse: () => BackgroundColor.transparent,
      );

      return context.theme.getColor(backgroundColor);
    } catch (e) {
      // If parsing fails, try common variations
      final normalized = background.toLowerCase().replaceAll('_', '');
      switch (normalized) {
        case 'black':
          return context.theme.getColor(BackgroundColor.black);
        case 'white':
          return context.theme.getColor(BackgroundColor.white);
        case 'transparent':
        case 'transperent': // Handle typo
          return Colors.transparent;
        case 'primarylight':
          return context.theme.getColor(BackgroundColor.primaryLight);
        case 'primarydark':
          return context.theme.getColor(BackgroundColor.primaryDark);
        case 'accentlight':
          return context.theme.getColor(BackgroundColor.accentLight);
        case 'accentdark':
          return context.theme.getColor(BackgroundColor.accentDark);
        case 'secondarylight':
          return context.theme.getColor(BackgroundColor.secondaryLight);
        case 'secondarydark':
          return context.theme.getColor(BackgroundColor.secondaryDark);
        case 'brandprimarylight':
          return context.theme.getColor(BackgroundColor.brandPrimaryLight);
        case 'brandprimarydark':
          return context.theme.getColor(BackgroundColor.brandPrimaryDark);
        case 'brandsecondarylight':
          return context.theme.getColor(BackgroundColor.brandSecondaryLight);
        case 'brandsecondarydark':
          return context.theme.getColor(BackgroundColor.brandSecondaryDark);
        case 'brandtertiarylight':
          return context.theme.getColor(BackgroundColor.brandTertiaryLight);
        case 'brandtertiarydark':
          return context.theme.getColor(BackgroundColor.brandTertiaryDark);
        case 'fontcolorlight':
          return context.theme.getColor(BackgroundColor.fontColorLight);
        case 'fontcolordark':
          return context.theme.getColor(BackgroundColor.fontColorDark);
        case 'light':
          return context.theme.getColor(BackgroundColor.fontColorLight);
        case 'dark':
          return context.theme.getColor(BackgroundColor.fontColorDark);
        case 'darkgrey':
          return context.theme.getColor(BackgroundColor.darkGrey);
        case 'lightgrey':
          return context.theme.getColor(BackgroundColor.lightGrey);
        default:
          return context.theme.getColor(BackgroundColor.transparent);
      }
    }
  }
}
