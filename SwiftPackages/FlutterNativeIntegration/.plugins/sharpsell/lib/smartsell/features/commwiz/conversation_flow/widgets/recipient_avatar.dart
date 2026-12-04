import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Initials avatar for a conversation row, with the free-form-window ring.
///
/// The ring is drawn only while the 24h reply window is open. It **empties**
/// as the window closes and carries a label of the hours remaining
/// (`18h` → `1h` → `45m`), so a glance tells the seller how long they can still
/// reply freely.
///
/// The ring overflows the 44×44 layout box on purpose — the box stays 44 so the
/// row's 16px gap matches the design, and the arc/label are decorative overflow
/// via `Clip.none`.
class RecipientAvatar extends StatelessWidget {
  RecipientAvatar({
    required this.name,
    super.key,
    this.phoneNumber,
    this.windowRemaining,
    this.isOptedOut = false,
    this.size = _defaultSize,
    this.textStyle,
  });

  final String? name;
  final String? phoneNumber;

  /// Null when the window is closed — no ring is drawn.
  final Duration? windowRemaining;

  final bool isOptedOut;

  /// Layout box. Header rows use 40; the recipient sheet uses 96.
  final double size;

  TextStyle? textStyle;

  static const double _defaultSize = 40;
  static const double _ringInset = -2;
  static const double _ringStroke = 2;

  @override
  Widget build(BuildContext context) {
    final Duration? remaining = windowRemaining;

    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(AppSpacing.spacing4),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: BrandColors.brandSecondaryLight20,
            ),
            alignment: Alignment.center,
            child: Text(
              ConversationFormatters.initials(name, phoneNumber: phoneNumber),
              style: (textStyle ?? BrandTypography.p2Mob).copyWith(
                color: BrandColors.brandSecondaryLight50,
              ),
            ),
          ),
          if (remaining != null)
            Positioned(
              left: _ringInset,
              top: _ringInset,
              right: _ringInset,
              bottom: _ringInset,
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _WindowRingPainter(
                    fraction: ConversationFormatters.windowFraction(remaining),
                    color: BrandColors.brandSecondaryLight,
                    strokeWidth: _ringStroke,
                  ),
                ),
              ),
            ),
          if (remaining != null)
            Positioned(
              right: -10,
              bottom: -4,
              child: _WindowLabel(
                text: ConversationFormatters.windowLabel(remaining),
              ),
            ),
          if (isOptedOut)
            Positioned(
              left: -AppSpacing.spacing2,
              bottom: -AppSpacing.spacing2,
              child: _OptedOutGlyph(),
            ),
        ],
      ),
    );
  }
}

class _WindowLabel extends StatelessWidget {
  const _WindowLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing4,
        vertical: AppSpacing.spacing1,
      ),
      decoration: BoxDecoration(
        color: BrandColors.brandSecondaryLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: BrandColors.white),
      ),
      child: Text(
        text,
        style: BrandTypography.p6Mob.copyWith(color: BrandColors.white),
      ),
    );
  }
}

class _OptedOutGlyph extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.spacing1),
      decoration: BoxDecoration(
        color: BrandColors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.block,
        size: 14,
        color: BrandColors.grey600,
      ),
    );
  }
}

/// Arc showing how much of the 24h window is left. Starts at 12 o'clock and
/// sweeps clockwise; [fraction] 1.0 is a full circle, 0.0 draws nothing.
class _WindowRingPainter extends CustomPainter {
  const _WindowRingPainter({
    required this.fraction,
    required this.color,
    required this.strokeWidth,
  });

  final double fraction;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (fraction <= 0) return;

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Rect rect = Offset.zero & size;
    canvas.drawArc(
      rect.deflate(strokeWidth / 2),
      -math.pi / 2,
      2 * math.pi * fraction,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_WindowRingPainter oldDelegate) =>
      oldDelegate.fraction != fraction ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}
