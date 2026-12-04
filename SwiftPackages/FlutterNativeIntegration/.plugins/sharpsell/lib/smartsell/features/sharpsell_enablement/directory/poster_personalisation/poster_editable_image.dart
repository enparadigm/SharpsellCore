import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/crop_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:universal_platform/universal_platform.dart';

class PosterEditableImage extends StatefulWidget {
  final bool isEditingEnabled;
  final PosterImageElement imageElement;
  final double heightMultiplier;
  final double widthMultiplier;

  const PosterEditableImage({
    Key? key,
    required this.widthMultiplier,
    required this.heightMultiplier,
    required this.isEditingEnabled,
    required this.imageElement,
  }) : super(key: key);

  double get width => widthMultiplier * imageElement.width;

  double get height => heightMultiplier * imageElement.height;

  double get topMargin => heightMultiplier * imageElement.topMargin;

  double get leftMargin => widthMultiplier * imageElement.leftMargin;

  @override
  _PosterEditableImageState createState() => _PosterEditableImageState();
}

class _PosterEditableImageState extends State<PosterEditableImage> {
  Uint8List? croppedFileBytes;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _editValue() async {
    if (widget.isEditingEnabled) {
      if (UniversalPlatform.isWeb) {
        getImageFromGallery();
      } else {
        showDialog(
          useRootNavigator: false,
          context: context,
          builder: (context) => SimpleDialog(
            title: const Text("Select an option"),
            children: <Widget>[
              SimpleDialogOption(
                onPressed: () {
                  getImageFromCamera();
                  RouterCommands.pop(context);
                },
                child: const Text('Camera'),
              ),
              SimpleDialogOption(
                onPressed: () {
                  getImageFromGallery();
                  RouterCommands.pop(context);
                },
                child: const Text('Gallery'),
              ),
            ],
          ),
        );
      }
    }
  }

  Future getImageFromCamera() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
    cropImage(image);
  }

  Future getImageFromGallery() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    cropImage(image);
  }

  Future<void> cropImage(XFile? image) async {
    if (image != null) {
      Uint8List? bytes;
      if (UniversalPlatform.isWeb) {
        bytes = await image.readAsBytes();
        final decodedImage = await decodeImageFromList(bytes);
        if (!mounted) return;
        CropImage.cropPosterElementInWeb(
          context: context,
          height: widget.height,
          width: widget.width,
          originalHeight: decodedImage.height,
          originalWidth: decodedImage.width,
          isCircle: widget.imageElement.imageShape == ImageElementShape.circle,
          imageBytes: bytes,
          onCropped: (croppedBytes) {
            setState(() {
              croppedFileBytes = croppedBytes;
            });
          },
        );
      } else {
        Future<void> showImageCropView() async {
          final CroppedFile? croppedFile = await CropImage.cropPosterElement(
            imagePath: image.path,
            height: widget.height,
            width: widget.width,
            cropStyle: widget.imageElement.imageShape == ImageElementShape.circle
                ? CropStyle.circle
                : CropStyle.rectangle,
          );
          bytes = await croppedFile?.readAsBytes();
          setState(() {
            croppedFileBytes = bytes;
          });
        }

        if (Config.isSdk && UniversalPlatform.isIOS){
          Future.delayed(const Duration(seconds: 1), () async {
            final bool isTopViewControllerIsNavigationViewController = await NativeChannel.checkTopVcIsNavigationControllerForIOS();
            if (isTopViewControllerIsNavigationViewController){
              showImageCropView();
            }  else {
              final Uint8List imageBytes = await image.readAsBytes();
              setState(() {
                croppedFileBytes = imageBytes;
              });
            }
          });

        } else {
          showImageCropView();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.topMargin,
      left: widget.leftMargin,
      child: InkWell(
        onTap: _editValue,
        child: widget.imageElement.imageShape == ImageElementShape.circle ? getCircleImage() : getRectangleImage(),
      ),
    );
  }

  Widget getCircleImage() {
    final Uint8List? bytes = croppedFileBytes;
    return ClipOval(
      child: Container(
        width: widget.width,
        height: widget.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(widget.width)),
          border: Border.all(
            width: 2,
            color: widget.isEditingEnabled ? context.theme.fullBlack : context.theme.transparent,
          ),
          color: widget.isEditingEnabled ? context.theme.white.withOpacity(0.2) : context.theme.transparent,
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants().xS),
            child: ClipOval(
              child: bytes != null
                  ? Image.memory(bytes)
                  : Image.asset(
                      "assets/images/ss_ic_insert_photo_black_24dp.png",
                      package: 'sharpsell',
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getRectangleImage() {
    final Uint8List? bytes = croppedFileBytes;
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          width: 2,
          color: widget.isEditingEnabled ? context.theme.fullBlack : context.theme.transparent,
        ),
        color: widget.isEditingEnabled ? context.theme.white.withOpacity(0.2) : context.theme.transparent,
      ),
      child: Padding(
        padding: EdgeInsets.all(SmartsellSpacingConstants().xS),
        child: bytes != null
            ? Image.memory(bytes)
            : Image.asset(
                "assets/images/ss_ic_insert_photo_black_24dp.png",
                package: 'sharpsell',
              ),
      ),
    );
  }
}
