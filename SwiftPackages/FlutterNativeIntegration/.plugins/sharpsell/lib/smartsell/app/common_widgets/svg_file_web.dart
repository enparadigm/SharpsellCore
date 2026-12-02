
import 'package:flutter/material.dart';

class SvgFile extends StatelessWidget {

  final String imageName;
  final AsyncSnapshot<String> snapshot;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit fit;

  const SvgFile({
    Key? key,
    required this.imageName,
    required this.snapshot,
    this.height,
    this.width,
    this.color,
    this.fit = BoxFit.contain,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
