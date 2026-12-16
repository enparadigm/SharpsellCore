import 'dart:typed_data';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sharpsell/company_settings/app_colors.dart';
import 'package:sharpsell/smartsell/app/common_tasks/crop_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';

class UploadLogo extends StatefulWidget {
  final InputElementInfo element;
  final Function(Uint8List) onFileSelected;
  final Function onFileRemoved;

  const UploadLogo({
    Key? key,
    required this.element,
    required this.onFileSelected,
    required this.onFileRemoved,
  }) : super(key: key);

  @override
  _UploadLogoState createState() => _UploadLogoState();
}

class _UploadLogoState extends State<UploadLogo> {
  Uint8List? addedLogoFile;
  String? uploadedFileName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
              text: widget.element.label,
              children: <InlineSpan>[
                if (widget.element.isMandatory)TextSpan(
                  text: ' *', style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.vermilionDark),
                )
              ]
          ),
          style: context.theme.textTheme.paragraph2Dark,
        ),
        SizedBox(height: SmartsellSpacingConstants().s),
        if (addedLogoFile != null)
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: context.theme.white,
              borderRadius: const BorderRadius.all(Radius.circular(4.0)),
              border: Border.all(color: context.theme.grey2),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: SmartsellSpacingConstants().xS),
              child: Row(
                children: [
                  SizedBox(width: SmartsellSpacingConstants().l1),
                  Expanded(
                    flex: 8,
                    child: Text(
                      uploadedFileName ?? "${widget.element.label}.jpg",
                      style: context.theme.textTheme.heading4Dark,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        widget.onFileRemoved();
                        setState(() {
                          addedLogoFile = null;
                          uploadedFileName = null;
                        });
                      },
                      child: Icon(
                        Icons.close,
                        color: context.theme.black,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(width: SmartsellSpacingConstants().s),
                ],
              ),
            ),
          )
        else
          InkWell(
            onTap: () async {
              if (UniversalPlatform.isWeb) {
                // _getImageFromGallery(context);
                final XFile? image = await ImagePicker().pickImage(
                  source: ImageSource.gallery,
                );
                final extension = image!.mimeType.toString().split('/')[1];
                if (extension == "png" || extension == "jpeg" || extension == "jpg") {
                  cropImage(image);
                  html.querySelector("#__image_picker_web-file-input")?.children.clear();
                } else {
                  Toast.show(context: context, text: "Invalid Format");
                }
              } else {
                await _showImagePickerOption(context);
              }
            },
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: context.theme.white,
                borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                border: Border.all(color: context.theme.grey2),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: SmartsellSpacingConstants().s),
                child: Row(
                  children: [
                    SizedBox(width: SmartsellSpacingConstants().l1),
                    Text(
                      'only JPG, PNG, JPEG Format',
                      style: context.theme.textTheme.heading4Dark.copyWith(color: context.theme.grey3),
                    ),
                    SizedBox(width: SmartsellSpacingConstants().xS),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [Icon(Icons.upload_outlined, color: context.theme.brandSecondaryLight, size: 20)],
                      ),
                    ),
                    SizedBox(width: SmartsellSpacingConstants().l1),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Future<String?> _showImagePickerOption(BuildContext context) {
    return showDialog<String>(
      useRootNavigator: false,
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text("Select an option"),
        children: <Widget>[
          SimpleDialogOption(
            onPressed: () async {
              await UserPermissionDialog.requestCameraPermission(
                context: context,
                onImageSelected: (image) {
                  if (image != null) cropImage(image);
                  Navigator.pop(context, image?.path);
                },
              );
            },
            child: const Text('Camera'),
          ),
          SimpleDialogOption(
            onPressed: () async {
              await UserPermissionDialog.requestGalleryPermission(
                context: context,
                onImageSelected: (image) {
                  if (image != null) cropImage(image);
                  Navigator.pop(context, image?.path);
                },
              );
            },
            child: const Text('Gallery'),
          ),
        ],
      ),
    );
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
          height: 300,
          width: 300,
          originalHeight: decodedImage.height,
          originalWidth: decodedImage.width,
          isCircle: false,
          imageBytes: bytes,
          onCropped: (croppedBytes) {
            widget.onFileSelected(croppedBytes);
            setState(() {
              uploadedFileName = image.name;
              addedLogoFile = croppedBytes;
            });
          },
        );
      } else {
        if (Config.isSdk && UniversalPlatform.isIOS){
          Future.delayed(const Duration(seconds: 1), () async {
            final bool isTopViewControllerIsNavigationViewController = await NativeChannel.checkTopVcIsNavigationControllerForIOS();
            if (isTopViewControllerIsNavigationViewController){
              final CroppedFile? croppedFile = await CropImage.crop(imagePath: image.path);
              bytes = await croppedFile?.readAsBytes();
            }  else {
              bytes = await image.readAsBytes();
            }
            if (bytes != null) {
              widget.onFileSelected(bytes!);
              setState(() {
                uploadedFileName = image.name;
                addedLogoFile = bytes;
              });
            }
          });
      } else {
          final CroppedFile? croppedFile = await CropImage.crop(imagePath: image.path);
          bytes = await croppedFile?.readAsBytes();
          if (bytes != null) {
            widget.onFileSelected(bytes);
            setState(() {
              uploadedFileName = image.name;
              addedLogoFile = bytes;
            });
          }
        }
      }
    }
  }
}
