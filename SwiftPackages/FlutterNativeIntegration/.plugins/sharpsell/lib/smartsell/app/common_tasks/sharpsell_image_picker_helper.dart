import 'dart:math';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:universal_platform/universal_platform.dart';

class SharpsellImagePickerHelper {
  Future<void> getImageFromCamera(
    BuildContext context,
    UserSignature currentSignature,
    {required Function(XFile) onImageSelected,}
  ) async {
    await UserPermissionDialog.requestCameraPermission(
      context: context,
      onImageSelected: (image) async {
        final file = await checkImageSize(image, context, currentSignature);
        if (file != null) {
          // not opening the camera when user in using via web
          if (!UniversalPlatform.isWeb) {
            onImageSelected(file);
          }
        }
      },
      
    );
  }

  Future<void> getImageFromGallery(
    BuildContext context,
    UserSignature currentSignature,
     {required Function(XFile) onImageSelected,}
  ) async {
    await UserPermissionDialog.requestGalleryPermission(
      context: context,
      onImageSelected: (image) async {
        final XFile? file = await checkImageSize(image, context, currentSignature);
        if (file != null) {
          onImageSelected(file);
        }
      },
    );
  }

  Future<XFile?> checkImageSize(XFile? image, BuildContext context,
      UserSignature currentSignature) async {
    if (image != null) {
      final int bytes = await image.length();
      final int i = (log(bytes) / log(1024)).floor();
      if ((bytes / pow(1024, i)) > 10 && i >= 2) {
        if (!context.mounted) return null;
        Toast.show(
            context: context,
            text: "Please upload a picture of size below 10 MB!!");
        return null;
      }
    }
    return image;
  }
}
