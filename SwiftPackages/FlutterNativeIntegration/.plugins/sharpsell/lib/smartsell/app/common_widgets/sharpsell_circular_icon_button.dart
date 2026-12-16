import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SharpsellCircularIconButton extends StatelessWidget {
  final BuildContext context;
  final bool isEnabled;
  final IconData icon;
  final VoidCallback onClick;

  const SharpsellCircularIconButton({
    super.key,
    required this.context,
    required this.isEnabled,
    required this.icon,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnabled ? () {
        onClick();
      } : null,
      child: Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          color: isEnabled ? context.theme.white : context.theme.grey2,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: context.theme.grey2, blurRadius: 5)],
        ),
        child: Center(
          child: Icon(
            size: 24,
            icon,
            color: isEnabled ? context.theme.brandSecondaryLight : context.theme.grey3,
          ),
        ),
      ),
    );
  }
}
