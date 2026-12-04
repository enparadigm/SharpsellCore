import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellIconButton extends StatelessWidget {
  final bool? isThemedIcon;
  final bool? isIconWhite;
  final bool? isBackgroundCircled;
  final VoidCallback? onButtonPressed;
  final bool? isIconDisabled;
  final String? tooltip;
  final double? iconSize;
  final IconData? icon;
  final ConfigurableImage? widget;
  final Color? hoverColor;

  const SharpsellIconButton({
    Key? key,
    this.icon,
    this.isThemedIcon = false,
    this.isIconWhite = false,
    this.isBackgroundCircled = false,
    required this.onButtonPressed,
    this.tooltip = '',
    this.widget,
    this.hoverColor,
    this.isIconDisabled = false,
    this.iconSize = 24,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AbsorbPointer(
          absorbing: isIconDisabled!,
          child: Tooltip(
            message: tooltip,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: isBackgroundCircled! ? context.theme.fullBlack.withOpacity(0.3) : Colors.transparent,
                  borderRadius: BorderRadius.circular(isBackgroundCircled! ? 24 : 0),
                ),
                child: Center(
                  child: icon != null
                      ? IconButton(
                          iconSize: iconSize,
                          padding: const EdgeInsets.all(8),
                          onPressed: onButtonPressed,
                          color: getIconColor(context),
                          hoverColor: hoverColor ?? context.theme.grey3.withOpacity(0.2),
                          splashRadius: 24,
                          icon: Icon(icon),
                        )
                      : InkWell(
                          customBorder: const CircleBorder(),
                          onTap: onButtonPressed ?? () {},
                          child: widget ?? Container(),
                        ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color getIconColor(BuildContext context) {
    if (isIconDisabled!) {
      return context.theme.grey2;
    } else if (isThemedIcon!) {
      return context.theme.brandSecondaryLight;
    } else if (isIconWhite!) {
      return context.theme.white;
    } else {
      return context.theme.black;
    }
  }
}
