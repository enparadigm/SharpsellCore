import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_tooltip/just_the_tooltip.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:sharpsell/components/sharpsell_tooltip/models/just_the_controller.dart';

class SharpsellToolTip extends StatefulWidget {
  final Widget? toolTipContent;
  final String toolTipText;
  final Color? backgroundColor;
  final AxisDirection preferredDirection;
  final Widget child;
  final double defaultToolTipWidth;
  final VoidCallback? onToolTipShow;
  final int hideDuration;
  const SharpsellToolTip({
    super.key,
    this.toolTipContent,
    this.onToolTipShow,
    this.backgroundColor,
    this.preferredDirection = AxisDirection.right,
    this.defaultToolTipWidth = 240,
    this.hideDuration = 2,
    required this.child,
    required this.toolTipText,
  });

  @override
  State<SharpsellToolTip> createState() => _SharpsellToolTipState();
}

class _SharpsellToolTipState extends State<SharpsellToolTip> {
  late JustTheController toolTipController;
  @override
  void initState() {
    super.initState();
    //This tool t
    toolTipController = JustTheController();
  }

  @override
  Widget build(BuildContext context) {
    return JustTheTooltip(
      isModal: !UniversalPlatform.isWeb,
      controller: toolTipController,
      onShow: () {
        Future.delayed( Duration(seconds: widget.hideDuration), () {
          if (mounted) {
            toolTipController.hideTooltip(immediately: true);
          }
        });
        widget.onToolTipShow?.call();
      },
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: widget.toolTipContent ??
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: widget.defaultToolTipWidth),
              child: Text(
                widget.toolTipText,
                textAlign: TextAlign.left,
                style: context.theme.textTheme.paragraph3Light,
              ),
            ),
      ),
      backgroundColor: widget.backgroundColor ?? context.theme.iconGrey,
      preferredDirection: widget.preferredDirection,
      borderRadius: BorderRadius.circular(8),
      elevation: 3,
      tailLength: 8,
      tailBaseWidth: 12,
      child: widget.child,
    );
  }
}
