import 'package:flutter/material.dart';
import 'dart:math' as math;

/// A customizable animated gradient border widget that creates a rotating gradient effect
/// around its child widget. This widget is inspired by ZoAnimatedGradientBorder but built
/// specifically for the Sharpsell app with enhanced customization options.
class AnimatedGradientBorder extends StatefulWidget {
  /// The child widget to be wrapped with the animated gradient border
  final Widget child;

  /// List of colors for the gradient. Must have at least 2 colors.
  /// Defaults to a blue to green gradient.
  final List<Color> gradientColors;

  /// Thickness of the border in pixels. Defaults to 3.0.
  final double borderThickness;

  /// Border radius for the container. Defaults to 8.0.
  final double borderRadius;

  /// Duration for one complete rotation of the gradient. Defaults to 3 seconds.
  final Duration rotationDuration;

  /// Whether the animation is currently running. Defaults to true.
  final bool isAnimating;

  /// The type of gradient to use. Defaults to linear.
  final GradientType gradientType;

  /// The direction of the gradient. Defaults to top to bottom.
  final GradientDirection gradientDirection;

  /// Optional shadow properties for the border
  final BoxShadow? shadow;

  /// Optional padding around the child widget
  final EdgeInsetsGeometry? padding;

  const
  AnimatedGradientBorder({
    super.key,
    required this.child,
    this.gradientColors = const [Color(0xFF2196F3), Color(0xFF4CAF50)],
    this.borderThickness = 3.0,
    this.borderRadius = 8.0,
    this.rotationDuration = const Duration(seconds: 3),
    this.isAnimating = true,
    this.gradientType = GradientType.linear,
    this.gradientDirection = GradientDirection.topToBottom,
    this.shadow,
    this.padding,
  }) : assert(
            gradientColors.length >= 2, 'Gradient must have at least 2 colors');

  @override
  State<AnimatedGradientBorder> createState() => _AnimatedGradientBorderState();
}

class _AnimatedGradientBorderState extends State<AnimatedGradientBorder>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.rotationDuration,
      vsync: this,
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    ));

    if (widget.isAnimating) {
      _animationController.repeat();
    }
  }

  @override
  void didUpdateWidget(AnimatedGradientBorder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.rotationDuration != oldWidget.rotationDuration) {
      _animationController.duration = widget.rotationDuration;
    }

    if (widget.isAnimating != oldWidget.isAnimating) {
      if (widget.isAnimating) {
        _animationController.repeat();
      } else {
        _animationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return CustomPaint(
          painter: _GradientBorderPainter(
            gradient: _createGradient(),
            borderThickness: widget.borderThickness,
            borderRadius: widget.borderRadius,
            shadow: widget.shadow,
          ),
          child: Container(
            // Remove margin to eliminate unwanted space
            padding: widget.padding,
            child: widget.child,
          ),
        );
      },
    );
  }

  Gradient _createGradient() {
    final colors = widget.gradientColors;

    switch (widget.gradientType) {
      case GradientType.linear:
        return LinearGradient(
          colors: colors,
          begin: _getGradientBegin(),
          end: _getGradientEnd(),
          transform: GradientRotation(_rotationAnimation.value),
        );

      case GradientType.radial:
        return RadialGradient(
          colors: colors,
          center: Alignment.center,
          radius: 0.8,
          transform: GradientRotation(_rotationAnimation.value),
        );

      case GradientType.sweep:
        return SweepGradient(
          colors: colors,
          startAngle: _rotationAnimation.value,
          endAngle: _rotationAnimation.value + 2 * math.pi,
          transform: GradientRotation(_rotationAnimation.value),
        );
    }
  }

  Alignment _getGradientBegin() {
    switch (widget.gradientDirection) {
      case GradientDirection.topToBottom:
        return Alignment.topCenter;
      case GradientDirection.bottomToTop:
        return Alignment.bottomCenter;
      case GradientDirection.leftToRight:
        return Alignment.centerLeft;
      case GradientDirection.rightToLeft:
        return Alignment.centerRight;
      case GradientDirection.topLeftToBottomRight:
        return Alignment.topLeft;
      case GradientDirection.topRightToBottomLeft:
        return Alignment.topRight;
      case GradientDirection.bottomLeftToTopRight:
        return Alignment.bottomLeft;
      case GradientDirection.bottomRightToTopLeft:
        return Alignment.bottomRight;
    }
  }

  Alignment _getGradientEnd() {
    switch (widget.gradientDirection) {
      case GradientDirection.topToBottom:
        return Alignment.bottomCenter;
      case GradientDirection.bottomToTop:
        return Alignment.topCenter;
      case GradientDirection.leftToRight:
        return Alignment.centerRight;
      case GradientDirection.rightToLeft:
        return Alignment.centerLeft;
      case GradientDirection.topLeftToBottomRight:
        return Alignment.bottomRight;
      case GradientDirection.topRightToBottomLeft:
        return Alignment.bottomLeft;
      case GradientDirection.bottomLeftToTopRight:
        return Alignment.topRight;
      case GradientDirection.bottomRightToTopLeft:
        return Alignment.topLeft;
    }
  }
}

/// Custom painter that draws only the gradient border
class _GradientBorderPainter extends CustomPainter {
  final Gradient gradient;
  final double borderThickness;
  final double borderRadius;
  final BoxShadow? shadow;

  _GradientBorderPainter({
    required this.gradient,
    required this.borderThickness,
    required this.borderRadius,
    this.shadow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderThickness;

    // Draw shadow if provided
    if (shadow != null) {
      final shadowPaint = Paint()
        ..color = shadow!.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderThickness
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadow!.blurRadius);

      final shadowRect = rect.inflate(shadow!.blurRadius);
      final shadowPath = _createRoundedRectPath(shadowRect, borderRadius);
      canvas.drawPath(shadowPath, shadowPaint);
    }

    // Draw the gradient border
    final borderPath = _createRoundedRectPath(rect, borderRadius);
    canvas.drawPath(borderPath, paint);
  }

  Path _createRoundedRectPath(Rect rect, double radius) {
    return Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Enum for different types of gradients
enum GradientType {
  linear,
  radial,
  sweep,
}

/// Enum for different gradient directions
enum GradientDirection {
  topToBottom,
  bottomToTop,
  leftToRight,
  rightToLeft,
  topLeftToBottomRight,
  topRightToBottomLeft,
  bottomLeftToTopRight,
  bottomRightToTopLeft,
}

/// Predefined gradient color schemes for common use cases
class GradientSchemes {
  /// Blue to green gradient (default)
  static const List<Color> blueGreen = [Color(0xFF2196F3), Color(0xFF4CAF50)];

  /// Purple to pink gradient
  static const List<Color> purplePink = [Color(0xFF9C27B0), Color(0xFFE91E63)];

  /// Orange to red gradient
  // static const List<Color> orangeRed = [Color(0xFFFF9800), Color(0xFFF44336)];

  /// Yellow to green gradient
  // static const List<Color> yellowGreen = [Color(0xFFFFEB3B), Color(0xFF4CAF50)];

  /// Blue to purple gradient
  // static const List<Color> bluePurple = [Color(0xFF2196F3), Color(0xFF9C27B0)];

  /// Red to purple gradient
  // static const List<Color> redPurple = [Color(0xFFF44336), Color(0xFF9C27B0)];

  /// Green to blue gradient
  // static const List<Color> greenBlue = [Color(0xFF4CAF50), Color(0xFF2196F3)];

  /// Multi-color rainbow gradient
  static const List<Color> rainbow = [
    Color(0xFFF44336), // Red
    Color(0xFFFF9800), // Orange
    Color(0xFFFFEB3B), // Yellow
    Color(0xFF4CAF50), // Green
    Color(0xFF2196F3), // Blue
    Color(0xFF9C27B0), // Purple
  ];
}

/// Extension methods for easy gradient border creation
extension AnimatedGradientBorderExtension on Widget {
  /// Wraps this widget with an animated gradient border using default settings
  Widget withAnimatedGradientBorder({
    List<Color>? gradientColors,
    double? borderThickness,
    double? borderRadius,
    Duration? rotationDuration,
    bool? isAnimating,
    GradientType? gradientType,
    GradientDirection? gradientDirection,
    BoxShadow? shadow,
    EdgeInsetsGeometry? padding,
  }) {
    return AnimatedGradientBorder(
      gradientColors: gradientColors ?? GradientSchemes.blueGreen,
      borderThickness: borderThickness ?? 3.0,
      borderRadius: borderRadius ?? 8.0,
      rotationDuration: rotationDuration ?? const Duration(seconds: 3),
      isAnimating: isAnimating ?? true,
      gradientType: gradientType ?? GradientType.linear,
      gradientDirection: gradientDirection ?? GradientDirection.topToBottom,
      shadow: shadow,
      padding: padding,
      child: this,
    );
  }

  /// Wraps this widget with a blue-green animated gradient border
  Widget withBlueGreenBorder({
    double? borderThickness,
    double? borderRadius,
    Duration? rotationDuration,
  }) {
    return withAnimatedGradientBorder(
      gradientColors: GradientSchemes.blueGreen,
      borderThickness: borderThickness,
      borderRadius: borderRadius,
      rotationDuration: rotationDuration,
    );
  }

  /// Wraps this widget with a purple-pink animated gradient border
  Widget withPurplePinkBorder({
    double? borderThickness,
    double? borderRadius,
    Duration? rotationDuration,
  }) {
    return withAnimatedGradientBorder(
      gradientColors: GradientSchemes.purplePink,
      borderThickness: borderThickness,
      borderRadius: borderRadius,
      rotationDuration: rotationDuration,
    );
  }

  /// Wraps this widget with a rainbow animated gradient border
  Widget withRainbowBorder({
    double? borderThickness,
    double? borderRadius,
    Duration? rotationDuration,
  }) {
    return withAnimatedGradientBorder(
      gradientColors: GradientSchemes.rainbow,
      borderThickness: borderThickness,
      borderRadius: borderRadius,
      rotationDuration: rotationDuration,
    );
  }
}
