import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class PrimaryPopup extends StatelessWidget {
  final Widget child;
  final double width;

  const PrimaryPopup({
    super.key,
    required this.child,
    this.width = 480,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: context.theme.black.withOpacity(0.8),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Align(child: SizedBox(width: width, child: child)),
      ),
    );
  }
}
