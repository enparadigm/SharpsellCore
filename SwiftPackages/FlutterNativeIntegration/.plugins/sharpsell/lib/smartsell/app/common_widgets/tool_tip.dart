import 'package:flutter/material.dart';

class TapTooltip extends StatefulWidget {
  final Widget child;
  final Widget tooltipContent;

  const TapTooltip(
      {super.key, required this.child, required this.tooltipContent});

  @override
  State<TapTooltip> createState() => _TapTooltipState();
}

class _TapTooltipState extends State<TapTooltip> {
  OverlayEntry? _overlayEntry;

  void _showOverlay(BuildContext context) {
    final renderBox = context.findRenderObject() as RenderBox;
    final targetPosition = renderBox.localToGlobal(Offset.zero);
    final targetSize = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: targetPosition.dx,
        top: targetPosition.dy + targetSize.height + 8,
        child: Material(
          color: Colors.transparent,
          child: widget.tooltipContent,
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);

    Future.delayed(Duration(seconds: 3), () => _hideOverlay());
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showOverlay(context),
      child: widget.child,
    );
  }
}
