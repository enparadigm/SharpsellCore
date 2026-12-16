import 'package:flutter/material.dart';

/// WhatsApp-style bubble tail from Figma (`Tail`, 15×18).
///
/// Path tip points right by default. Inbound flips it so the tip points left.
class BubbleTail extends StatelessWidget {
  const BubbleTail({
    required this.fillColor,
    required this.isOutbound,
    super.key,
  });

  static const double width = 15;
  static const double height = 18;

  /// Figma places the tail at `right: -7.5px` on the bubble.
  static const double overhang = 7.5;

  final Color fillColor;
  final bool isOutbound;

  @override
  Widget build(BuildContext context) {
    final Widget painted = CustomPaint(
      size: const Size(width, height),
      painter: _BubbleTailPainter(fillColor: fillColor),
    );

    // Default path tip points right (outbound). Flip X for inbound.
    if (isOutbound) return painted;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.diagonal3Values(-1, 1, 1),
      child: painted,
    );
  }
}

class _BubbleTailPainter extends CustomPainter {
  const _BubbleTailPainter({required this.fillColor});

  final Color fillColor;

  /// Figma fill path (viewBox ≈ 13.45 × 17.97), scaled into 15×18.
  static Path _fillPath(Size size) {
    const double vw = 13.4483;
    const double vh = 17.9743;
    final double sx = size.width / vw;
    final double sy = size.height / vh;

    final Path path = Path()
      ..moveTo(7.5 * sx, 4 * sy)
      ..lineTo(7.5 * sx, 0)
      ..lineTo(0, 0)
      ..lineTo(0, 14 * sy)
      ..cubicTo(
        3.65938 * sx,
        17.2528 * sy,
        10.6252 * sx,
        17.8604 * sy,
        13.1 * sx,
        17.9739 * sy,
      )
      ..cubicTo(
        13.4071 * sx,
        17.988 * sy,
        13.5646 * sx,
        17.6021 * sy,
        13.3479 * sx,
        17.3841 * sy,
      )
      ..cubicTo(
        11.7002 * sx,
        15.727 * sy,
        7.5 * sx,
        10.8328 * sy,
        7.5 * sx,
        4 * sy,
      )
      ..close();
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      _fillPath(size),
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor;
  }
}
