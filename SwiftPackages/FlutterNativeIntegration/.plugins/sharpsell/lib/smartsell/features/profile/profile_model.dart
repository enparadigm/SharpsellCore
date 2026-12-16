import 'dart:collection';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:sharpsell/smartsell/features/profile/commands/fetch_app_version_string_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/is_any_signature_field_editable_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/send_logout_event_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/send_profile_picture_updated_event_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/send_signature_updated_event_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/set_user_signature_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/should_show_certificate_tile_command.dart';
import 'package:sharpsell/smartsell/features/profile/commands/upload_and_save_profile_image_url_command.dart';
import 'package:sharpsell/smartsell/app/common_tasks/crop_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:universal_platform/universal_platform.dart';

enum ProfileState { loading, showProfile, noData }

class ProfileModel {
  late bool isAnySignatureFieldEditable;
  late String appVersionString;
  String? previousLoginAt;
  bool shouldShowCertificateTile = false;
  ValueNotifier<bool> isProfilePicDisclaimerAccepted = ValueNotifier(false);
  ValueNotifier<bool> isProfileDetailsUpdated = ValueNotifier(false);
  final HashMap<String, String> userEditedValues = HashMap();
  ValueNotifier<ProfileState> state = ValueNotifier(ProfileState.loading);

  bool get isSignupState {
    return SharpsellPreference().getLoginNewData()?.user.isSignupRequired ?? false;
  }

  String? get getPreviousLoginAt => (SharpsellPreference().getLoginNewData()?.user.previousLoginAt != null &&
          SharpsellPreference().getLoginNewData()!.user.previousLoginAt!.isNotEmpty)
      ? (SharpsellPreference().getLoginNewData()?.user.previousLoginAt!.last)
      : null;

  Future<void> load(UserSignature? currentSignature) async {
    final bool isSignatureEmpty = _isSignatureEmpty(currentSignature);
    if (isSignatureEmpty) {
      state.value = ProfileState.noData;
    } else {
      isAnySignatureFieldEditable = IsAnySignatureFieldEditableCommand().run();
      previousLoginAt = getPreviousLoginAt?.toLocalDateTime(dateTimeFormat: "dd-MM-yyyy HH:mm:ss");
      appVersionString = await FetchAppVersionStringCommand().run();
      shouldShowCertificateTile = await ShouldShowCertificateTileCommand().run();
      state.value = ProfileState.showProfile;
    }
  }

  void updateInputValue({
    required MetaRule field,
    required String newValue,
  }) {
    userEditedValues[field.metaName] = newValue;
    isProfileDetailsUpdated.value = true;
  }

  void clearUserInputsIfAny() {
    userEditedValues.clear();
  }

  void updateSignature({required UserSignature currentSignature}) {
    final LinkedHashMap<String, MetaRule> map = LinkedHashMap();
    for (final existingFieldMeta in currentSignature.signatureFieldMap.values) {
      if (userEditedValues.containsKey(existingFieldMeta.metaName)) {
        final String val = userEditedValues[existingFieldMeta.metaName]!;
        final MetaRule newField = existingFieldMeta.copyWith(defaultValue: val);
        map[existingFieldMeta.metaName] = newField;
      } else {
        map[existingFieldMeta.metaName] = existingFieldMeta;
      }
    }
    final UserSignature newSignature = currentSignature.copyWithNewSignatureMap(map: map);
    SendSignatureUpdatedEventCommand().run();
    SetUserSignatureCommand().run(newSignature);
  }

  Future<void> logout(BuildContext context) async {
    SendLogoutEventCommand().run();
    await Logout.logout(context);
  }

  // This is only for app store review process. This will soft delete the user.
  // Will be shown only for the guest user
  Future<void> deleteUser(BuildContext context) async {

    CircularLoader.show(context: context);
    return SharpsellApiService().restClient.deleteUser({}).then((response) async {
      CircularLoader.hide();
      if (response.success ?? false) {
        Toast.show(
          context: context,
          text: response.message ?? "Account deleted successfully",
        );
        await logout(context);

      } else {
        Toast.show(
          context: context,
          duration: const Duration(seconds: 4),
          text: response.message ??
              "Not able to delete account at this moment. Please try again after some time.",
        );
        await logout(context);
      }
    }).catchError((error) async {
      CircularLoader.hide();
      await logout(context);
      Log.e("Sharpsell - Delete user failed. Error - $error");
    });
  }

  Future getImageFromCamera(
    BuildContext context,
    UserSignature currentSignature,
  ) async {
    await UserPermissionDialog.requestCameraPermission(
      context: context,
      onImageSelected: (image) async {
        checkImageSize(image, context, currentSignature);
      },
    );
  }

  Future getImageFromGallery(
    BuildContext context,
    UserSignature currentSignature,
  ) async {
    await UserPermissionDialog.requestGalleryPermission(
      context: context,
      onImageSelected: (image) async {
        checkImageSize(image, context, currentSignature);
      },
    );
  }

  //this method has been added to check the file size(Image Size)
  Future checkImageSize(XFile? image, BuildContext context, UserSignature currentSignature) async {
    if (image != null) {
      final int bytes = await image.length();
      final int i = (log(bytes) / log(1024)).floor();
      if ((bytes / pow(1024, i)) > 10 && i >= 2) {
        if (!context.mounted) return;
        Toast.show(
          context: context,
          text: "Please upload a picture of size below 10 MB!!",
        );
        return;
      } else {
        if (!context.mounted) return;
        _cropImage(context, currentSignature, image);
      }
    }
  }

  Future<void> removeProfilePicture(UserSignature currentSignature, BuildContext context) async {
    await updateProfilePicDetailsOnUserAPI(
      profileImageS3URL: "",
      context: context,
      currentSignature: currentSignature,
      toastMessage: "Profile image removed",
      isFromRemoveProfilePic: true,
    );
    final UserSignature signature = currentSignature.copyWithProfilePicFileName(profilePicFileName: "");
    SendProfilePictureUpdatedEventCommand().run();
    SetUserSignatureCommand().run(signature);
  }

  Future<void> uploadAfterCrop({required Uint8List croppedBytes, required String fileName, required BuildContext context, required UserSignature currentSignature, Function(bool)? isSuccess}) async {
      CircularLoader.show(context: context);
      await UploadAndSaveProfileImageUrlCommand().run(
        currentSignature: currentSignature,
        bytes: croppedBytes,
        fileName: fileName,
        onFail: (){
          CircularLoader.hide();
          isSuccess?.call(false);
          ToastNew.show(
            context: context,
            title: 'Failed to upload a profile pic',
            message: 'Try again after some time',
            type: ToastType.error,
          );
        },
        onSuccess: (profileImageS3URL) async {
          CircularLoader.hide();
          isSuccess?.call(true);
          await updateProfilePicDetailsOnUserAPI(
            profileImageS3URL: profileImageS3URL,
            context: context,
            currentSignature: currentSignature,
            toastMessage: "Profile image uploaded successfully",
            isFromRemoveProfilePic: false,
          );
        },
      );
    }

  Future<void> _cropImage(BuildContext context,UserSignature currentSignature,XFile image) async {
    if (UniversalPlatform.isWeb) {
      final Uint8List bytes = await image.readAsBytes();
      final decodedImage = await decodeImageFromList(bytes);
      CropImage.cropProfileImageInWeb(
        context: context,
        imageBytes: bytes,
        originalWidth: decodedImage.width,
        originalHeight: decodedImage.height,
        onCropped: (croppedBytes) {
          uploadAfterCrop(croppedBytes: croppedBytes, fileName: image.name, context: context, currentSignature: currentSignature);
        },
      );
    } else {
      final String fileName = p.basename(image.path);
      Future<void> showImageCropView() async {
        final String filePath = await FileStore.getProfilePicturePath(fileName: fileName);
        final CroppedFile? croppedFile = await CropImage.crop(imagePath: image.path, filePath: filePath);
        if (croppedFile != null) {
          final Uint8List croppedBytes = await croppedFile.readAsBytes();
          uploadAfterCrop(croppedBytes: croppedBytes, fileName: fileName.substring(fileName.lastIndexOf('.')), context: context, currentSignature: currentSignature);
        }
      }

        if (Config.isSdk && UniversalPlatform.isIOS){
          Future.delayed(const Duration(seconds: 1), () async {
            final bool isTopViewControllerIsNavigationViewController = await NativeChannel.checkTopVcIsNavigationControllerForIOS();
            if (isTopViewControllerIsNavigationViewController){
              showImageCropView();
            }  else {
              final Uint8List imageBytes = await image.readAsBytes();
              uploadAfterCrop(croppedBytes: imageBytes, fileName: fileName.substring(fileName.lastIndexOf('.')), context: context, currentSignature: currentSignature);
            }
          });
      } else {
        showImageCropView();
      }
    }
  }

  Future<void> updateProfilePicDetailsOnUserAPI({
    required bool isFromRemoveProfilePic,
    required String profileImageS3URL,
    required BuildContext context,
    required UserSignature currentSignature,
    required String toastMessage,
  }) async {
    await updateUserDetails(
      isFromRemoveProfilePic: isFromRemoveProfilePic,
      updatedValues: {"profile_image_url": profileImageS3URL},
      context: context,
      onSavingEmptyValue: (value) {},
      onSuccess: () {
        CircularLoader.hide();
        Log.i("Sharpsell - $toastMessage");
        updateSignature(
          currentSignature: UserSignature(
            userId: currentSignature.userId,
            signatureFieldMap: currentSignature.signatureFieldMap,
            profilePicFileName: profileImageS3URL,
          ),
        );
        Toast.show(context: context, text: toastMessage);
      },
    );
  }

  bool _isSignatureEmpty(UserSignature? currentSignature) {
    if (currentSignature != null) {
      if (currentSignature.signatureFieldMap.isNotEmpty) {
        return false;
      }
    }
    return true;
  }

  Future<void> updateUserDetails({
    bool isFromRemoveProfilePic = false,
    required Map<String, String> updatedValues,
    required BuildContext context,
    required Function(String) onSavingEmptyValue,
    required Function() onSuccess,
  }) async {
    /// Validate and Parse the data
    bool isUpdatedValueContainsEmptyValue = false;
    final Map<String, dynamic> hashRemovedUpdatedValues = {};
    final Map<String, dynamic> updateUserMetaData = {};
    updatedValues.forEach((key, value) {
      //check user trying to save empty value or not
      // While removing the profile pic we are updating profile_pic_info key to empty value
      if (value.removeWhitespace().isEmpty && !isFromRemoveProfilePic) {
        //Return meta display name to show alert
        SharpsellPreference()
            .getLoginNewData()
            ?.metaRules
            .where((element) => element.roleCode == "app-user")
            .forEach((metaRule) {
          if (metaRule.metaName == key.replaceAll("#", "") && metaRule.isMandatory) {
            onSavingEmptyValue(metaRule.displayName);
            isUpdatedValueContainsEmptyValue = true;
            return;
          }
        });
      }
      // add values to json
      if (key == "profile_image_url" ||
          key == "#reporting_to#" ||
          key == "#last_name#" ||
          key == "#first_name#" ||
          key == "#email#" ||
          key == "#phone#" ||
          key == "#external_unique_id#" ||
          key == "#country_code#") {
        hashRemovedUpdatedValues[key.replaceAll("#", "")] = value;
      } else {
        // add values inside user_meta_data key in json
        updateUserMetaData[key.replaceAll("#", "")] = value;
      }
    });
    if (isUpdatedValueContainsEmptyValue) {
      return;
    }

    if (updateUserMetaData.isNotEmpty) {
      hashRemovedUpdatedValues["user_meta_data"] = updateUserMetaData;
    }

    /// Call the API
    final String? accessToken = SharpsellPreference().getAccessToken();
    if (accessToken != null) {
      CircularLoader.show(context: context);
      return SharpsellApiService().restClient.userPatch(hashRemovedUpdatedValues).then((userUpdateValue) {
        CircularLoader.hide();
        if (userUpdateValue.success ?? false) {
          onSuccess();
          return;
        } else {
          Toast.show(
            context: context,
            duration: const Duration(seconds: 4),
            text: userUpdateValue.message == null
                ? "Not able to update changes at this moment. Please try again after some time."
                : userUpdateValue.message,
          );
          return;
        }
      }).catchError((error) {
        CircularLoader.hide();
        if (error is DioError &&
            (error.response?.statusCode == 401 || error.response?.statusCode == 404) &&
            error.response?.data != null) {
          //todo: handel 401 & 404 by replacing refresh token
          Log.e("Sharpsell - User patch failed. Status Code - ${error.response?.statusCode} ");
          Toast.show(
            context: context,
            duration: const Duration(seconds: 4),
            text: "Not able to update changes at this moment. Please try again after some time.",
          );
        } else {
          Log.e("Sharpsell - User patch failed. Error - $error");
          Toast.show(
            context: context,
            duration: const Duration(seconds: 4),
            text: "Not able to update changes at this moment. Please try again after some time.",
          );
        }
      });
    } else {
      Log.e("Sharpsell - Access token is null on user patch while api call");
      Toast.show(
        context: context,
        text: "Not able to update changes at this moment. Please try again after some time.",
      );
    }
  }
}
