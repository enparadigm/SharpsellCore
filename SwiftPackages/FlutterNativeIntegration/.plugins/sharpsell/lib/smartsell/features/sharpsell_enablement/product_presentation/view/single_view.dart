import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/zoomable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/output/output_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/page_with_info.dart';
import 'package:universal_platform/universal_platform.dart';

class SinglePage extends StatelessWidget {
  final int index;
  final ScreenshotController controller;

  const SinglePage(this.index, this.controller, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((OutputViewModel model) => model);
    final PageWithInfo page = viewModel.getPage(index);
    final File? bgFile = page.bgFile;
    final String? bgFileUrl = page.bgFileUrl;
    if (bgFile == null) {
      Log.e("Bg image is null for page id ${page.page.id}");
    }
    return Padding(
      padding: EdgeInsets.all(viewModel.paddingOffset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: viewModel.getPageTopOffset(index)),
          Expanded(
            child: ZoomViewer(
              scaleDuration: const Duration(milliseconds: 600),
              child: Screenshot(
                controller: controller,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                      child: bgFile == null
                          ? Container(
                              color: context.theme.white,
                              height: viewModel.getPageHeight(index),
                              width: viewModel.getPageWidth(index),
                            )
                          : UniversalPlatform.isWeb
                              ? Image.network(
                                  bgFileUrl!,
                                  height: viewModel.getPageHeight(index),
                                  width: viewModel.getPageWidth(index),
                                  fit: BoxFit.fill,
                                )
                              : Image.file(
                                  bgFile,
                                  height: viewModel.getPageHeight(index),
                                  width: viewModel.getPageWidth(index),
                                  fit: BoxFit.fill,
                                ),
                    ),
                    ..._getTextWidgets(context, page, viewModel, index),
                    ..._getImageWidgets(context, page, viewModel, index),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: viewModel.getPageTopOffset(index) - 15 > 0
                ? viewModel.getPageTopOffset(index) - 15
                : viewModel.getPageTopOffset(index),
          ),
        ],
      ),
    );
  }

  List<Widget> _getTextWidgets(
    BuildContext context,
    PageWithInfo page,
    OutputViewModel viewModel,
    int index,
  ) {
    final List<Widget> list = [];
    for (final element in page.textElements) {
      list.add(
        Positioned(
          top: viewModel.getTop(element.topMargin.toDouble(), index),
          left: viewModel.getLeft(element.leftMargin.toDouble(), index),
          right: viewModel.getRight(element.rightMargin.toDouble(), index),
          child: Text(
            viewModel.getFormattedText(element.defaultValue),
            textAlign: element.textAlign,
            style: element.fontFamily == 'primary'
                ? context.theme.textTheme.primaryStyle.copyWith(
                    fontSize: viewModel.getFont(element.fontSize.toDouble(), index),
                    color: element.color,
                  )
                : context.theme.textTheme.secondaryStyle.copyWith(
                    fontSize: viewModel.getFont(element.fontSize.toDouble(), index),
                    color: element.color,
                  ),
          ),
        ),
      );
    }
    return list;
  }

  List<Widget> _getImageWidgets(
    BuildContext context,
    PageWithInfo page,
    OutputViewModel viewModel,
    int index,
  ) {
    final List<Widget> list = [];
    for (final element in page.imageElements) {
      final Uint8List? imageBytes = viewModel.updatedLogo;
      final ProfilePicInfo? profilePicInfo = viewModel.profilePicInfo;
      final showPlaceHolderImage = viewModel.showPlaceHolderImage(element);
      Widget widget;
      if (!element.isProfileImage && imageBytes != null) {
        widget = Image.memory(
          imageBytes,
          height: viewModel.getHeight(element.height.toDouble(), index),
          width: viewModel.getWidth(element.width.toDouble(), index),
          fit: BoxFit.cover,
        );
      } else if (element.isProfileImage && profilePicInfo != null && profilePicInfo.profilePicExists) {
        if (profilePicInfo.isLocalPath) {
          widget = UniversalPlatform.isWeb
              ? Image.network(
                  profilePicInfo.path,
                  height: viewModel.getHeight(element.height.toDouble(), index),
                  width: viewModel.getWidth(element.width.toDouble(), index),
                  fit: BoxFit.cover,
                )
              : Image.file(
                  File(profilePicInfo.path),
                  height: viewModel.getHeight(element.height.toDouble(), index),
                  width: viewModel.getWidth(element.width.toDouble(), index),
                  fit: BoxFit.cover,
                );
        } else {
          widget = CachedImage(
            height: viewModel.getHeight(element.height.toDouble(), index),
            width: viewModel.getWidth(element.width.toDouble(), index),
            fit: BoxFit.cover,
            imageUrl: profilePicInfo.path,
            cacheManager: FileStore.cache,
            errorWidget: Container(
              color: context.theme.backgroundGreyDeprecated,
              child: Icon(Icons.error_outline, color: context.theme.white),
            ),
            placeHolder: SvgPicture.asset('assets/images/ic_profile_pic_default.svg', package: 'sharpsell'),
          );
        }
      } else {
        if (!showPlaceHolderImage) continue;
        widget = Container(
          height: viewModel.getHeight(element.height.toDouble(), index),
          width: viewModel.getWidth(element.width.toDouble(), index),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset('assets/images/ic_profile_pic_default.svg', package: 'sharpsell'),
        );
      }

      if (element.imageShape == ImageElementShape.circle) {
        widget = ClipOval(child: widget);
      }
      list.add(
        Positioned(
          top: viewModel.getTop(element.topMargin.toDouble(), index),
          left: viewModel.getLeft(element.leftMargin.toDouble(), index),
          child: widget,
        ),
      );
    }
    return list;
  }
}
