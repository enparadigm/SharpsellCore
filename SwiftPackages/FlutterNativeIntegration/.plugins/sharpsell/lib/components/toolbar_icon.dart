import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class ToolbarIcon extends StatelessWidget {
  final double? height;
  final double? width;
  final VoidCallback onClick;
  final String imageName;
  final Color? filter;

  const ToolbarIcon({
    Key? key,
    this.height,
    this.width,
    this.filter,
    required this.imageName,
    required this.onClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(100)),
      child: Material(
        borderRadius: const BorderRadius.all(Radius.circular(100)),
        color: context.theme.transparent,
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(100)),
          child: InkWell(
            onTap: onClick,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ConfigurableImage(
                imageName: imageName,
                height: height ?? 30,
                width: width ?? 30,
                filter: filter,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
