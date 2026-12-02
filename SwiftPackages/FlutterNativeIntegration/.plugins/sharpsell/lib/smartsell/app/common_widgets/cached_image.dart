import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CachedImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit? fit;
  final CacheManager cacheManager;
  final Widget? placeHolder;
  final Widget? errorWidget;
  final double? height;
  final double? width;
  final int? memCacheHeight;
  final int? memCacheWidth;
  final Color? color;
  final Alignment alignment;

  const CachedImage({
    Key? key,
    required this.imageUrl,
    this.fit,
    required this.cacheManager,
    this.placeHolder,
    this.errorWidget,
    this.height,
    this.width,
    this.memCacheHeight,
    this.memCacheWidth,
    this.color,
    this.alignment = Alignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: height,
      width: width,
      memCacheHeight: memCacheHeight,
      memCacheWidth: memCacheWidth,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholderFadeInDuration: Duration.zero,
      imageUrl: imageUrl,
      fit: fit,
      alignment: alignment,
      color: color,
      cacheManager: cacheManager,
      httpHeaders: const {"Access-Control-Allow-Origin": "*"},
      placeholder: (_, __) {
        return placeHolder ??
            SvgPicture.asset(
              'assets/images/ss_content_placeholder.svg',
              height: height,
              width: width,
              fit: fit ?? BoxFit.contain,
              package: 'sharpsell',
            );
      },
      errorWidget: (_, __, ___) {
        return errorWidget ??
            SvgPicture.asset(
              'assets/images/ss_content_placeholder.svg',
              height: height,
              width: width,
              fit: fit ?? BoxFit.contain,
              package: 'sharpsell',
            );
      },
    );
  }
}
