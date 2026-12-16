import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sharpsell/smartsell/app/common_tasks/crop_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_image_picker_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:universal_platform/universal_platform.dart';

/// A widget that provides image upload functionality with options for gallery, camera, and removal.
///
/// This widget displays a bottom sheet with options to select images from gallery or camera,
/// with optional cropping functionality and image removal capability.
class PictureUploadWidget extends StatefulWidget {
  final String title;
  final String? currentImageUrl;
  final String? currentImagePath;
  final bool showRemoveOption;
  final bool enableCropping;
  final VoidCallback? onRemoveImage;
  // final bool showAsDialog;
  final Function()? onGallerySelection;
  final Function()? onClickCamera;
  final Function(XFile)? onImageSelected;
  final String? buttonText;

  const PictureUploadWidget({
    super.key,
    this.title = "Upload profile pic",
    this.currentImageUrl,
    this.currentImagePath,
    this.showRemoveOption = false,
    this.enableCropping = true,
    this.onRemoveImage,
    // this.showAsDialog = false,
    this.onGallerySelection,
    this.onClickCamera,
    this.onImageSelected,
    this.buttonText,
  });

  @override
  State<PictureUploadWidget> createState() => _PictureUploadContentState();
}

class _PictureUploadContentState extends State<PictureUploadWidget> {
  @override
  Widget build(BuildContext context) {
    return _buildBottomSheetContent(context);
  }

  //region Widget(s) Declartion

  /// Builds the main bottom sheet content with image upload options.
  ///
  /// Creates a container with title and row of action buttons for gallery, camera, and remove options.
  /// The camera option is only shown on non-web platforms.
  Widget _buildBottomSheetContent(BuildContext context) {
    return Container(
      color: context.theme.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: SmartsellSpacingConstants().l2),
            Text(
              widget.title,
              style: context.theme.textTheme.heading2Dark,
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
            Row(
              children: [
                SizedBox(width: SmartsellSpacingConstants().l3),
                _ProfilePicOption(
                  svgAsset: 'assets/images/ic_gallery.svg',
                  text: 'Gallery',
                  bgColor: context.theme.brandPrimaryLight,
                  onClick: () {
                    _pickImageFromGallery();
                  },
                ),
                if (!UniversalPlatform.isWeb) SizedBox(width: SmartsellSpacingConstants.spacing40),
                if (!UniversalPlatform.isWeb)
                  _ProfilePicOption(
                    svgAsset: 'assets/images/ic_camera.svg',
                    text: 'Camera',
                    bgColor: context.theme.brandPrimaryLight,
                    onClick: () {
                      _pickImageFromCamera();
                      // RouterCommands.pop(context);
                    },
                  ),
                if (widget.showRemoveOption) ...[
                  SizedBox(width: SmartsellSpacingConstants.spacing40),
                  _ProfilePicOption(
                    svgAsset: 'assets/images/ic_delete.svg',
                    text: 'Remove Photo',
                    bgColor: context.theme.brandSecondaryLight,
                    onClick: _handleRemoveImage,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
  //endregion

  //region Common Functions

  /// Handles image selection from gallery with optional cropping.
  ///
  /// Uses SharpsellImagePickerHelper to pick an image from the device gallery.
  /// If cropping is enabled, the image will be cropped before being returned.
  /// On web platforms, cropping is handled differently using CropImage.cropProfileImageInWeb.
  /// The selected image is passed to the onImageSelected callback.
  Future<void> _pickImageFromGallery() async {
    try {
      Log.i("Sharpsell - Picking image from gallery");
      await SharpsellImagePickerHelper().getImageFromGallery(
        context,
        SharpsellPreference().getSignature(),
        onImageSelected: (file) async {
          if (widget.enableCropping) {
            if (UniversalPlatform.isWeb) {
              final Uint8List bytes = await file.readAsBytes();
              final decodedImage = await decodeImageFromList(bytes);
              if (mounted) {
                CropImage.cropProfileImageInWeb(
                  context: context,
                  imageBytes: bytes,
                  originalHeight: decodedImage.height,
                  originalWidth: decodedImage.width,
                  onCropped: (image) {
                    widget.onImageSelected?.call(XFile.fromData(
                      image,
                      mimeType: lookupMimeType(file.name),
                    ));
                  },
                );
              }
            } else {
              final croppedImage = await CropImage.crop(imagePath: file.path);
              if (croppedImage != null) {
                widget.onImageSelected?.call(XFile(croppedImage.path));
              }
            }
          } else {
            widget.onImageSelected?.call(file);
          }
        },
      );
    } catch (e) {
      Log.e("Sharpsell - Error picking image from gallery: $e");
    }
  }

  /// Handles image capture from camera with optional cropping.
  ///
  /// Uses SharpsellImagePickerHelper to capture an image from the device camera.
  /// If cropping is enabled, the captured image will be cropped before being returned.
  /// On web platforms, cropping is handled differently using CropImage.cropProfileImageInWeb.
  /// The captured image is passed to the onImageSelected callback.
  Future<void> _pickImageFromCamera() async {
    try {
      // This will open the camera and take the photo and then crop it if required and then return the file as callback
      Log.i("Sharpsell - Picking image from camera");
      await SharpsellImagePickerHelper().getImageFromCamera(context, context.appModel.userSignature.value!,
          onImageSelected: (file) async {
        if (widget.enableCropping) {
          if (UniversalPlatform.isWeb) {
            final Uint8List bytes = await file.readAsBytes();
            final decodedImage = await decodeImageFromList(bytes);
            if (mounted) {
              CropImage.cropProfileImageInWeb(
                context: context,
                imageBytes: bytes,
                originalHeight: decodedImage.height,
                originalWidth: decodedImage.width,
                onCropped: (image) {
                  widget.onImageSelected?.call(XFile.fromData(
                    image,
                    mimeType: lookupMimeType(file.name),
                  ));
                },
              );
            }
          } else {
            final croppedImage = await CropImage.crop(imagePath: file.path);
            if (croppedImage != null) {
              widget.onImageSelected?.call(XFile(croppedImage.path));
            }
          }
        } else {
          widget.onImageSelected?.call(file);
        }
      });
    } catch (e) {
      Log.e("Sharpsell - Error picking image from camera: $e");
    }
  }

  /// Handles the removal of the current image.
  ///
  /// Calls the onRemoveImage callback if provided, allowing the parent widget
  /// to handle the image removal logic.
  void _handleRemoveImage() {
    widget.onRemoveImage?.call();
  }
  //endregion
}

/// A widget that represents a single image upload option (gallery, camera, or remove).
///
/// Displays an icon with a circular background and text label below it.
/// When tapped, it triggers the provided onClick callback.
class _ProfilePicOption extends StatelessWidget {
  final String svgAsset;
  final String text;
  final Color bgColor;
  final VoidCallback onClick;

  const _ProfilePicOption({
    required this.svgAsset,
    required this.text,
    required this.bgColor,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            padding: EdgeInsets.all(SmartsellSpacingConstants().s),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              svgAsset,
              package: 'sharpsell',
            ),
          ),
          SizedBox(
            height: SmartsellSpacingConstants().s,
          ),
          Text(text, style: context.theme.textTheme.heading3Dark),
        ],
      ),
    );
  }
}
