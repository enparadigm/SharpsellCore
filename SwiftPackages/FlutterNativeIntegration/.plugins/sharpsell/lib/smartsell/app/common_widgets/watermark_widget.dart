import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/providers/watermark_state_notifier.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';

class WatermarkWidget extends StatelessWidget {
  const WatermarkWidget({super.key});

  /// Calculate the angle from bottom left to top right corner based on screen dimensions
  double _calculateDiagonalAngle(Size screenSize) {
    return math.atan2(screenSize.height, screenSize.width);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<WatermarkStateNotifier, SmartsellAppTheme>(
      builder: (context, watermarkNotifier, theme, child) {
        final screenSize = MediaQuery.sizeOf(context);
        final diagonalAngle = -_calculateDiagonalAngle(screenSize);

        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            final neededH = height > width ? height : width;

            return IgnorePointer(
              child: OverflowBox(
                maxWidth: neededH,
                maxHeight: neededH,
                child: Transform.rotate(
                  angle: diagonalAngle,
                  child: SizedBox(
                    width: neededH,
                    height: neededH,
                    child: Align(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          watermarkNotifier.watermarkText,
                          textAlign: TextAlign.center,
                          style: context.theme.textTheme.heading3Dark.copyWith(
                            color: context.theme.black.withOpacity(0.4),
                            fontSize: 24,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
