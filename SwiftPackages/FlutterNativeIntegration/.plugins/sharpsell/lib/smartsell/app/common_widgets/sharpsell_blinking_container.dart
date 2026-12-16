import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellBlinkingContainer extends StatefulWidget {
  const SharpsellBlinkingContainer({
    super.key,
  });

  @override
  _SharpsellBlinkingContainerState createState() => _SharpsellBlinkingContainerState();
}

class _SharpsellBlinkingContainerState extends State<SharpsellBlinkingContainer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  final bool _isStopped = false;
  final Color _finalColor = Colors.green;

  @override
  void initState() {
    super.initState();

    // Initialize AnimationController for the color animation
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true); // Repeat the animation to create a blinking effect

    // Define a ColorTween to animate between green and transparent
    _colorAnimation = ColorTween(begin: context.theme.goGreen, end: Colors.transparent).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _isStopped ? _finalColor : _colorAnimation.value,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: context.theme.white, width: 1.5),
          ),
        );
      },
    );
  }
}
