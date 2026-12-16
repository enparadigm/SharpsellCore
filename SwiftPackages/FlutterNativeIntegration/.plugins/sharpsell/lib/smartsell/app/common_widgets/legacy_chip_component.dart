import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class LegacyChipComponent extends StatelessWidget {
  final VoidCallback onPressed;
  final Color? primary;
  final Color? onPrimary;
  final double? radius;
  final double? width;
  final double? height;
  final Widget? child;
  final String text;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final double? elevation;
  final BorderSide? side;
  final Size? minimumSize;
  final bool isEnabled;
  final bool textLeftAlign;
  final Clip clipBehavior;

  const LegacyChipComponent({
    Key? key,
    required this.onPressed,
    this.primary,
    this.onPrimary,
    this.radius,
    this.width,
    this.height,
    this.child,
    this.text = "",
    this.padding,
    this.textStyle,
    this.elevation,
    this.side,
    this.minimumSize,
    this.isEnabled = true,
    this.textLeftAlign = false,
    this.clipBehavior = Clip.none,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primaryColor = primary ?? context.theme.brandPrimaryLight;
    final onPrimaryColor = onPrimary ?? context.theme.brandPrimaryDark;
    return IgnorePointer(
      ignoring: !isEnabled,
      child: SizedBox(
        height: height,
        width: width,
        child: ElevatedButton(
          clipBehavior: clipBehavior,
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            foregroundColor: onPrimaryColor, backgroundColor: isEnabled ? primaryColor : primaryColor.withOpacity(0.4), alignment: textLeftAlign ? Alignment.centerLeft : Alignment.center,
            elevation: isEnabled ? elevation : 0,
            side: side,
            minimumSize: minimumSize,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius ?? 4),
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
          ),
          child: child ??
              Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: textStyle ?? context.theme.textTheme.heading5Light,
                maxLines: 1,
                textAlign: textLeftAlign ? TextAlign.left : TextAlign.center,
              ),
        ),
      ),
    );
  }
}
