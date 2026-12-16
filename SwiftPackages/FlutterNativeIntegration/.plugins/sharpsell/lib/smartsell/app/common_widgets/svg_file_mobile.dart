import 'package:flutter/material.dart';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'package:flutter_svg/svg.dart';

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
    if (imageName.endsWith('.svg')) {
      //downloaded file is an svg
      return SvgPicture.file(
        File(p.join(snapshot.data!, imageName)),
        height: height,
        width: width,
        color: color,
        fit: fit,
      );
    } else {
      return Image.file(
        File(p.join(snapshot.data!, imageName)),
        height: height,
        width: width,
        color: color,
        fit: fit,
      );
    }
  }
}
