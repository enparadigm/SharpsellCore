import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class SliderImageThumbShape extends SliderComponentShape {
  ui.Image image;

  SliderImageThumbShape({required this.image});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.zero;
  }

  @override
  void paint(PaintingContext context, Offset center,
      {required Animation<double> activationAnimation,
      required Animation<double> enableAnimation,
      required bool isDiscrete,
      required TextPainter labelPainter,
      required RenderBox parentBox,
      required SliderThemeData sliderTheme,
      required TextDirection textDirection,
      required double value,
      required double textScaleFactor,
      required Size sizeWithOverflow}) {
    final canvas = context.canvas;
    final imageWidth = image.width;
    final imageHeight = image.height;
    final Offset imageOffset =
        Offset(center.dx - (imageWidth / 2), center.dy - (imageHeight / 2));
    final Paint paint = Paint()..filterQuality = FilterQuality.high;
    canvas.drawImage(image, imageOffset, paint);
  }
}

class CustomThumbShape extends SliderComponentShape {
  final BuildContext context;

  CustomThumbShape(this.context);

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(12, 12); // Small neat thumb
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required Size sizeWithOverflow,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
  }) {
    final canvas = context.canvas;
    final paint = Paint()
      ..color = sliderTheme.thumbColor ?? Colors.blue
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 6, paint); // Draw a neat 6-radius circle
  }
}
