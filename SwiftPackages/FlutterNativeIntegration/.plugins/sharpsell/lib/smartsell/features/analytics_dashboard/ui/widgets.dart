import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SimpleCard extends StatelessWidget {
  const SimpleCard({required this.child, Key? key}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(SmartsellSpacingConstants().xS),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: context.theme.black.withOpacity(0.1),
            blurRadius: 6,
          ),
        ],
      ),
      child: child,
    );
  }
}
