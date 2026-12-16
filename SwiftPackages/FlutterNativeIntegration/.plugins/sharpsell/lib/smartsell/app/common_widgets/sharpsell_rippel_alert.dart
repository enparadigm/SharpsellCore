import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_tool_tip.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

/// A reusable widget that displays an alert icon with optional ripple animation and tooltip.
///
/// This widget shows a circular icon with an exclamation mark that can optionally
/// display a ripple animation and tooltip to indicate alerts or warnings.
class SharpsellRippleAlert extends StatefulWidget {
  /// Whether to show the tooltip when hovering/tapping the icon.
  final bool showTooltip;

  /// Whether to show the ripple animation effect.
  final bool showRipple;

  /// The text to display in the tooltip. Required if [showTooltip] is true.
  final String? toolTipText;

  const SharpsellRippleAlert({
    super.key,
    this.showTooltip = false,
    this.showRipple = false,
    this.toolTipText,
  }) : assert(
          !showTooltip || toolTipText != null,
          'toolTipText must be provided when showTooltip is true',
        );

  @override
  State<SharpsellRippleAlert> createState() => _SharpsellRippleAlertState();
}

class _SharpsellRippleAlertState extends State<SharpsellRippleAlert>
    with SingleTickerProviderStateMixin {
  static const Duration animationDuration = Duration(milliseconds: 1500);
  static const Duration displayDuration = Duration(seconds: 5);
  static const int rippleCount = 3;
  static const double rippleDelayStep = 0.33;
  static const double maxScale = 2.8;
  static const double maxOpacity = 0.5;

  AnimationController? _animationController;
  bool _showAnimation = true;

  @override
  void initState() {
    super.initState();
    if (widget.showRipple) {
      _initializeAnimation();
    }
  }

  void _initializeAnimation() {
    _animationController = AnimationController(
      duration: animationDuration,
      vsync: this,
    )..repeat();

    Future.delayed(displayDuration, () {
      if (mounted) {
        setState(() {
          _showAnimation = false;
        });
        _animationController?.stop();
      }
    });
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }

  Widget _buildIcon() {
    if (widget.showRipple && _showAnimation && _animationController != null) {
      return _AnimatedRippleIcon(animationController: _animationController!);
    }
    return _StaticIcon();
  }

  @override
  Widget build(BuildContext context) {
    final icon = RepaintBoundary(child: _buildIcon());

    if (widget.showTooltip && widget.toolTipText != null) {
      return SharpsellToolTip(
        toolTipText: widget.toolTipText!,
        preferredDirection: AxisDirection.left,
        hideDuration: 4,
        defaultToolTipWidth: 280,
        child: icon,
      );
    }

    return icon;
  }
}

class _AnimatedRippleIcon extends StatelessWidget {
  final AnimationController animationController;

  const _AnimatedRippleIcon({
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            ..._buildRipples(context),
            _StaticIcon(),
          ],
        );
      },
    );
  }

  List<Widget> _buildRipples(BuildContext context) {
    return List.generate(_SharpsellRippleAlertState.rippleCount, (index) {
      final delay = index * _SharpsellRippleAlertState.rippleDelayStep;
      final adjustedValue = _calculateAdjustedValue(delay);
      final scale = 1.0 + (adjustedValue * (_SharpsellRippleAlertState.maxScale - 1.0));
      final opacity = (_SharpsellRippleAlertState.maxOpacity * (1 - adjustedValue))
          .clamp(0.0, _SharpsellRippleAlertState.maxOpacity);

      if (opacity <= 0 || scale <= 1.0) {
        return const SizedBox.shrink();
      }

      return Transform.scale(
        scale: scale,
        child: Opacity(
          opacity: opacity,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: context.theme.lightVermilion,
              shape: BoxShape.circle,
              border: Border.all(
                color: context.theme.lightVermilion.withOpacity(0.4),
                width: 1.5,
              ),
            ),
          ),
        ),
      );
    });
  }

  double _calculateAdjustedValue(double delay) {
    if (animationController.value >= delay) {
      return ((animationController.value - delay) / (1.0 - delay)).clamp(0.0, 1.0);
    }
    return 0.0;
  }
}

class _StaticIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: context.theme.lightVermilion,
        shape: BoxShape.circle,
      ),
      child: Align(
        child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: context.theme.vermilion,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.priority_high,
            size: 14,
            color: context.theme.white,
          ),
        ),
      ),
    );
  }
}

