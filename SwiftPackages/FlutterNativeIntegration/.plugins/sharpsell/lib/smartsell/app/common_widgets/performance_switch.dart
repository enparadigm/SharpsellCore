import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class PerformanceSwitch extends StatelessWidget {
  final double height;
  final double width;
  final Color activeTrackColor;
  final Color inactiveTrackColor;
  final Color activeThumbColor;
  final Color inactiveThumbColor;
  final double radius;
  final bool isActive;
  final bool showThumbShadow;

  const PerformanceSwitch({
    Key? key,
    this.height = 20,
    this.width = 36,
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    required this.activeThumbColor,
    required this.inactiveThumbColor,
    this.radius = 12,
    required this.isActive,
    this.showThumbShadow = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: isActive ? activeTrackColor : inactiveTrackColor,
              borderRadius: BorderRadius.all(Radius.circular(radius)),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            left: isActive ? null : 2,
            right: isActive ? 2 : null,
            child: Container(
              height: 16,
              width: 16,
              decoration: BoxDecoration(
                color: context.theme.white,
                shape: BoxShape.circle,
                boxShadow: showThumbShadow
                    ? [
                        BoxShadow(
                          color: context.theme.black.withOpacity(0.15),
                          spreadRadius: 2.0,
                          blurRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? activeThumbColor : inactiveThumbColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
