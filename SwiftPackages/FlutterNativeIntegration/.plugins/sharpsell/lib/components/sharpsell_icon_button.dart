import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellIconButton extends StatelessWidget {
  final bool? isThemedIcon;
  final bool? isBackgroundCircled;
  final bool isButtonDisabled;
  final VoidCallback? onButtonPressed;
  final String? tooltip;
  final bool isSmallerButton;
  final IconData icon;
  final BuildContext? cntxt;
  final Color? backgroundColor;

  const SharpsellIconButton({
    Key? key,
    required this.icon,
    this.isThemedIcon = false,
    this.cntxt,
    this.backgroundColor,
    this.isSmallerButton = false,
    this.isBackgroundCircled = false,
    this.isButtonDisabled = false,
    required this.onButtonPressed,
    this.tooltip = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Tooltip(
            message: tooltip,
            child: SizedBox(
              height: isSmallerButton ? 32 : 48,
              width: isSmallerButton ? 32 : 48,
              child: Container(
                height: isSmallerButton ? 32 : 40,
                width: isSmallerButton ? 32 : 40,
                decoration: BoxDecoration(
                  color: isBackgroundCircled! ? backgroundColor ?? Colors.white : null,
                  borderRadius: BorderRadius.circular(isBackgroundCircled! ? 24 : 0),
                ),
                child: Center(
                  child: IconButton(
                    splashRadius: isSmallerButton ? 16 : 24,
                    iconSize: 24,
                    padding: EdgeInsets.all(isSmallerButton ? 0 : 8),
                    onPressed: onButtonPressed,
                    color: isButtonDisabled
                        ? (cntxt ?? context).theme.grey3
                        : isThemedIcon!
                            ? (cntxt ?? context).theme.brandSecondaryLight
                            : (cntxt ?? context).theme.black,
                    hoverColor: (cntxt ?? context).theme.darkGrey2,
                    icon: Icon(icon),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
