import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart' as cropper;
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';

class CropImage {
  static Future<CroppedFile?> crop({
    required String imagePath,
    String? filePath,
    bool isFreeCrop = false,
  }) async {
    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imagePath,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          aspectRatioPresets: isFreeCrop ? [] : [CropAspectRatioPreset.square],
          initAspectRatio: isFreeCrop ? null : CropAspectRatioPreset.square,
          hideBottomControls: true,
        ),
        IOSUiSettings(
          title: 'Cropper',
          minimumAspectRatio: isFreeCrop ? null : 1.0,
          aspectRatioPresets: isFreeCrop ? [] : [CropAspectRatioPreset.square],
          // aspectRatioLockEnabled: true,
          rectX: isFreeCrop ? null : 0,
          rectY: isFreeCrop ? null : 0,
          rectWidth: isFreeCrop ? null : 4000,
          rectHeight: isFreeCrop ? null : 4000,
          aspectRatioPickerButtonHidden: true,
          rotateButtonsHidden: true,
          rotateClockwiseButtonHidden: true,
          resetButtonHidden: true,
        ),
      ],
    );

    if (croppedFile != null) {
      return croppedFile;
    }
    return null;
  }

  static Future<CroppedFile?> cropPosterElement({
    required String imagePath,
    required double height,
    required double width,
    required CropStyle cropStyle,
  }) async {
    return ImageCropper().cropImage(
      sourcePath: imagePath,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          cropStyle: cropStyle,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Cropper',
          cropStyle: cropStyle,
        ),
      ],
      aspectRatio: CropAspectRatio(
        ratioX: width,
        ratioY: height,
      ),
    );
  }

  static void cropPosterElementInWeb({
    required BuildContext context,
    required double height,
    required double width,
    required bool isCircle,
    required Uint8List imageBytes,
    required int originalHeight,
    required int originalWidth,
    required ValueChanged<Uint8List> onCropped,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      barrierColor: context.theme.fullBlack,
      builder: (BuildContext context) {
        return PrimaryPopup(
          child: Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: CropImageWeb(
              imageBytes: imageBytes,
              height: height,
              width: width,
              isCircle: isCircle,
              onCropped: onCropped,
              originalHeight: originalHeight,
              originalWidth: originalWidth,
            ),
          ),
        );
      },
    );
  }

  static void cropProfileImageInWeb({
    required BuildContext context,
    required Uint8List imageBytes,
    required ValueChanged<Uint8List> onCropped,
    required int originalHeight,
    required int originalWidth,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: CropImageWeb(
            imageBytes: imageBytes,
            height: 100,
            width: 100,
            isCircle: false,
            onCropped: onCropped,
            originalHeight: originalHeight,
            originalWidth: originalWidth,
          ),
        );
      },
    );
  }
}

class CropImageWeb extends StatefulWidget {
  final double height;
  final double width;
  final bool isCircle;
  final Uint8List imageBytes;
  final ValueChanged<Uint8List> onCropped;
  final int originalHeight;
  final int originalWidth;

  const CropImageWeb({
    Key? key,
    required this.height,
    required this.width,
    required this.isCircle,
    required this.imageBytes,
    required this.onCropped,
    required this.originalHeight,
    required this.originalWidth,
  }) : super(key: key);

  @override
  State<CropImageWeb> createState() => _CropImageWebState();
}

class _CropImageWebState extends State<CropImageWeb> {
  late final cropper.CropController controller;
  _Dimension? calculatedDimension;

  @override
  void initState() {
    super.initState();
    controller = cropper.CropController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: calculatedDimension != null ? 1 : 0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 360),
        child: SizedBox(
          width: calculatedDimension?.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: SmartsellSpacingConstants().l1),
              Text("Crop Image", style: context.theme.textTheme.heading2Dark),
              SizedBox(height: SmartsellSpacingConstants().l3),
              Flexible(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    calculatedDimension ??= getDimension(
                      originalHeight: widget.originalHeight.toDouble(),
                      originalWidth: widget.originalWidth.toDouble(),
                      availableHeight: constraints.maxHeight,
                      availableWidth: MediaQuery.of(context).size.width - 24,
                    );
                    return SizedBox(
                      width: calculatedDimension!.width,
                      height: calculatedDimension!.height,
                      child: cropper.Crop(
                        controller: controller,
                        image: widget.imageBytes,
                        onCropped: (cropper.CropResult result) {
                          if (result is cropper.CropSuccess) {
                            widget.onCropped(result.croppedImage);
                            RouterCommands.pop(context);
                          }
                        },
                        withCircleUi: widget.isCircle,
                        aspectRatio: widget.width / widget.height,
                        initialRectBuilder: cropper.InitialRectBuilder.withSizeAndRatio(
                          size: 0.5,
                        ),
                        maskColor: context.theme.white.withOpacity(0.5),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().xL),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Expanded(child: SizedBox()),
                  SizedBox(width: SmartsellSpacingConstants().m),
                  SharpsellButton(
                    label: 'Cancel',
                    hierarchy: ButtonHierarchy.grey,
                    onPressed: () => RouterCommands.pop(context),
                  ),
                  SizedBox(width: SmartsellSpacingConstants().m),
                  SharpsellButton(
                    label: "Save",
                    hierarchy: ButtonHierarchy.filled,
                    onPressed: () => controller.crop(),
                  ),
                  SizedBox(width: SmartsellSpacingConstants().l5),
                ],
              ),
              SizedBox(height: SmartsellSpacingConstants().xL),
            ],
          ),
        ),
      ),
    );
  }

  _Dimension getDimension({
    required final double originalHeight,
    required final double originalWidth,
    required final double availableHeight,
    required final double availableWidth,
  }) {
    double newWidth = originalWidth;
    double newHeight = originalHeight;

    if (originalWidth > availableWidth) {
      newWidth = availableWidth;
      newHeight = (newWidth * originalHeight) / originalWidth;
    }

    if (newHeight > availableHeight) {
      newHeight = availableHeight;
      newWidth = (newHeight * originalWidth) / originalHeight;
    }

    if (2 * newHeight <= availableHeight && 2 * newWidth <= availableWidth) {
      newHeight = 2 * newHeight;
      newWidth = 2 * newWidth;
    }

    return _Dimension(height: newHeight, width: newWidth);
  }
}

class _Dimension {
  final double height;
  final double width;

  _Dimension({required this.height, required this.width});
}
