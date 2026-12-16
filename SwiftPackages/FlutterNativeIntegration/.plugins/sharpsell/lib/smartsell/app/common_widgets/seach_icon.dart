import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SearchIcon extends StatelessWidget {
  final double? height;
  final double? width;

  const SearchIcon({
    Key? key,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConfigurableImage(
      imageName: context.theme.appIcons.iconSearch.icon,
      height: height ?? 24,
      width: width ?? 24,
    );
  }
}
