import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// WhatsApp-style bubble tail rendered from [commwiz_tail.svg].
///
/// Asset tip points right (outbound). Inbound flips X so the tip points left.
/// [fillColor] is applied via [ColorFilter] so inbound/outbound match the bubble.
class BubbleTailSvg extends StatelessWidget {
  const BubbleTailSvg({
    required this.fillColor,
    required this.isOutbound,
    super.key,
  });

  static const double width = 15;
  static const double height = 19;
  static const double overhang = 6.5;

  static const String _assetPath = 'assets/images/commwiz_tail.svg';

  final Color fillColor;
  final bool isOutbound;

  @override
  Widget build(BuildContext context) {
    final Widget svg = SvgPicture.asset(
      _assetPath,
      package: 'sharpsell',
      width: width,
      height: height,
      colorFilter: ColorFilter.mode(fillColor, BlendMode.srcIn),
    );

    // Default SVG tip points right (outbound). Flip X for inbound.
    if (isOutbound) return svg;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.diagonal3Values(-1, 1, 1),
      child: svg,
    );
  }
}
