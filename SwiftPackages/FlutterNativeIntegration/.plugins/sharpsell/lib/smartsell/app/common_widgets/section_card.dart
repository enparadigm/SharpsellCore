import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SectionCard extends StatelessWidget {
  final Widget child;
  const SectionCard({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.white,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        boxShadow: [context.theme.smallShadow],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
        child: Theme(
          data: context.theme.themeData.copyWith(
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: child,
        ),
      ),
    );
  }
}
