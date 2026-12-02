import 'package:flutter/material.dart';

extension TextStyleExtenstions on TextStyle {
  TextStyle withOpacity(double opacity) =>
      copyWith(color: color?.withOpacity(opacity));

  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  TextStyle size(double size) => copyWith(fontSize: size);

  TextStyle withColor(Color color) => copyWith(color: color);
}
