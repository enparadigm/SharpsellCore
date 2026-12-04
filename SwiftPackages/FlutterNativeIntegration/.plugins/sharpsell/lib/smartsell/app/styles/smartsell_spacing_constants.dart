import 'package:flutter/material.dart';

class SmartsellSpacingConstants {
  @Deprecated('Use AppSpacing.spacing2 instead')
  double get doubleXS => 2;

  @Deprecated('Use AppSpacing.spacing4 instead')
  double get xS => 4;

  @Deprecated('Use AppSpacing.spacing8 instead')
  double get s => 8;

  @Deprecated('Use AppSpacing.spacing12 instead')
  double get m => 12;

  @Deprecated('Use AppSpacing.spacing16 instead')
  double get l1 => 16;

  @Deprecated('Use AppSpacing static spacing getters instead')
  //TODO: Can we verify this?
  double get l2 => 20;

  @Deprecated('Use AppSpacing.spacing24 instead')
  double get l3 => 24;

  @Deprecated('Use AppSpacing static spacing getters instead')
  double get l4 => 28;

  @Deprecated('Use AppSpacing.spacing32 instead')
  double get l5 => 32;

  @Deprecated('Use AppSpacing.spacing40 instead')
  double get xL => 40;

  @Deprecated('Use AppSpacing.spacing48 instead')
  double get doubleXL => 48;

  @Deprecated('Use AppSpacing static spacing getters instead')
  double get tripleXL => 56;

  @Deprecated('Use AppSpacing static spacing getters instead')
  double get fourXL => 72;

  @Deprecated('Use AppSpacing static spacing getters instead')
  double get fiveXL => 96;

  @Deprecated('Use AppSpacing static spacing getters instead')
  double get sixXL => 120;

  @Deprecated('Use AppSpacing.spacing2 instead')
  static double get spacing2 => 2;

  @Deprecated('Use AppSpacing.spacing4 instead')
  static double get spacing4 => 4;

  @Deprecated('Use AppSpacing.spacing6 instead')
  static double get spacing6 => 6;

  @Deprecated('Use AppSpacing.spacing8 instead')
  static double get spacing8 => 8;

  @Deprecated('Use AppSpacing.spacing12 instead')
  static double get spacing12 => 12;

  @Deprecated('Use AppSpacing.spacing16 instead')
  static double get spacing16 => 16;

  @Deprecated('Use AppSpacing.spacing24 instead')
  static double get spacing24 => 24;

  @Deprecated('Use AppSpacing.spacing32 instead')
  static double get spacing32 => 32;

  @Deprecated('Use AppSpacing.spacing40 instead')
  static double get spacing40 => 40;

  @Deprecated('Use AppSpacing.spacing48 instead')
  static double get spacing48 => 48;

  static double get spacing80 => 80;

  static double get maxWidthConstant => 720;

  static double get maxWidthConstantHomeScreenMobile => 840;

  static double get desktopViewMaxWidthConstant => 1280;
}

final breadcrumbPadding = EdgeInsets.only(
    left: SmartsellSpacingConstants().fourXL,
    top: SmartsellSpacingConstants().l3);
