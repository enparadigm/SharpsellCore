import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class FilterIcon extends StatelessWidget {
  final double? height;
  final double? width;
  final double? shadowSpread;
  final double? shadowBlur;
  final Color? shadowColor;
  final VoidCallback onClick;

  const FilterIcon({
    Key? key,
    this.height,
    this.width,
    this.shadowBlur,
    this.shadowSpread,
    this.shadowColor,
    required this.onClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
        height: height ?? 40,
        width: width ?? 40,
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: const BorderRadius.all(Radius.circular(4.0)),
          boxShadow: [
            BoxShadow(
              color: shadowColor ?? context.theme.black.withOpacity(0.15),
              spreadRadius: shadowSpread ?? 0.5,
              blurRadius: shadowBlur ?? 2,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants().s),
          child: ConfigurableImage(
            imageName: context.theme.appIcons.iconFilter.icon,
            height: 24,
            width: 24,
          ),
        ),
      ),
    );
  }
}
