// import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sharpsell/smartsell/app/common_widgets/svg_file_mobile.dart' if (dart.library.js) 'svg_file_web.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';

class ConfigurableImage extends StatelessWidget {
  final String imageName;
  final double? height;
  final double? width;
  final Color? filter;
  final BoxFit boxFit;
  final Widget? placeHolder;
  final String assetPackage;

  const ConfigurableImage({
    Key? key,
    required this.imageName,
    this.height,
    this.width,
    this.filter,
    this.boxFit = BoxFit.contain,
    this.placeHolder,
    this.assetPackage = 'sharpsell',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageName.startsWith('http')) {
      if (imageName.endsWith('.svg')) {
        //downloaded file is an svg
        return SvgPicture.network(
          imageName,
          height: height,
          width: width,
          color: filter,
          fit: boxFit,
          placeholderBuilder: (context) => SvgPicture.asset(
            'assets/images/ss_content_placeholder.svg',
            height: height,
            width: width,
            fit: boxFit,
            package: 'sharpsell',
          ),
        );
      } else {
        return CachedImage(
          imageUrl: imageName,
          width: height,
          height: width,
          cacheManager: FileStore.cache,
          color: filter,
          fit: boxFit,
          placeHolder: placeHolder,
        );
      }
    } else if (imageName.startsWith('assets')) {
      if (imageName.endsWith('.svg')) {
        return SvgPicture.asset(
          imageName,
          height: height,
          width: width,
          color: filter,
          fit: boxFit,
          package: assetPackage,
        );
      } else {
        return Image.asset(
          imageName,
          height: height,
          width: width,
          color: filter,
          fit: boxFit,
          package: assetPackage,
        );
      }
    } else {
      return FutureBuilder<String>(
        future: FileStore.getConfigurableIconsFolderPath(
          deleteOlderFiles: false,
        ),
        builder: (_, snapshot) {
          if (snapshot.data == null || snapshot.hasError) {
            return SizedBox(
              height: height,
              width: width,
            );
          }
          return SvgFile(
            height: height,
            width: width,
            color: filter,
            fit: boxFit,
            imageName: imageName,
            snapshot: snapshot,
          );
        },
      );
    }
  }
}
