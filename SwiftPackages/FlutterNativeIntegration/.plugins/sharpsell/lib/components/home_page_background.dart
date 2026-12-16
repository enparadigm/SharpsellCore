import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';

class HomePageBackground extends StatelessWidget {
  final String backGroundImageUrl;

  const HomePageBackground({
    Key? key,
    required this.backGroundImageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConfigurableImage(
      imageName: backGroundImageUrl,
      height: double.infinity,
      width: double.infinity,
      boxFit: BoxFit.cover,
    );
  }
}
