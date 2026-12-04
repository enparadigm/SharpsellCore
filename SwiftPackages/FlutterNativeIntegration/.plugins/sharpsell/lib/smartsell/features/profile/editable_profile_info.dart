import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sharpsell/util/get_saved_profile_image_command.dart';
import 'package:sharpsell/components/center_in_large_screens.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_helpers/text_field_validators.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_checkbox_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/profile/profile_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/widgets/label_checkbox.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart'
    show HeaderInfo, SharpsellTextField;
import 'package:universal_platform/universal_platform.dart';

class EditableProfileInfo extends StatelessWidget {
  final bool showEditView;
  final ProfileModel profileModel;
  final bool showAsDialog;

  const EditableProfileInfo({
    Key? key,
    required this.profileModel,
    required this.showEditView,
    this.showAsDialog = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _getPadding(),
      child: ValueListenableBuilder<UserSignature?>(
        valueListenable: context.appModel.userSignature,
        builder: (_, userSignature, __) {
          final UserSignature effectiveSignature =
              userSignature ?? context.preferences.getSignature();
          if (effectiveSignature.signatureFieldMap.isEmpty) {
            return const SizedBox();
          } else {
            return _EditableProfileView(
              userSignature: effectiveSignature,
              showEditView: showEditView,
              profileModel: profileModel,
              showAsDialog: showAsDialog,
            );
          }
        },
      ),
    );
  }

  EdgeInsetsGeometry _getPadding() {
    if (showAsDialog) {
      if (showEditView) {
        return const EdgeInsets.only(left: 70, right: 100);
      } else {
        return const EdgeInsets.symmetric(horizontal: 30);
      }
    } else {
      return const EdgeInsets.symmetric(horizontal: 12);
    }
  }
}

class _EditableProfileView extends StatelessWidget {
  final UserSignature userSignature;
  final bool showEditView;
  final ProfileModel profileModel;
  final bool showAsDialog;

  const _EditableProfileView({
    required this.userSignature,
    required this.profileModel,
    required this.showEditView,
    required this.showAsDialog,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ProfilePicInfo?>(
      future: GetSavedProfileImageCommand().run(userSignature),
      builder: (_, snapshot) {
        final ProfilePicInfo? profilePicInfo = snapshot.data;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: showAsDialog ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Align(
              alignment: showAsDialog ? Alignment.centerLeft : Alignment.center,
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: showAsDialog && !showEditView ? 5 : 0),
                    child: ClipOval(
                      child: SizedBox(
                        height: _getProfilePicSize(),
                        width: _getProfilePicSize(),
                        child: _getProfilePicWidget(context, profilePicInfo),
                      ),
                    ),
                  ),
                  if (userSignature.signatureFieldMap["#profile_image_url#"]?.isEditable ?? true)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: InkWell(
                        onTap: () async {
                          final bool isProfileDisclaimerEnabled =
                              context.preferences.getCompanyInfo()?.global.isProfileImageDisclaimerEnabled ?? false;
                          if (isProfileDisclaimerEnabled) {
                            final companyInfo = context.preferences.getCompanyInfo();
                            final disclaimerText = companyInfo?.templates?.profileDisclaimerText ?? "";
                            profileModel.isProfilePicDisclaimerAccepted.value = false;
                            _showPictureDisclaimerDialog(
                              context,
                              disclaimerText: disclaimerText,
                              onAccept: () async {
                                if (!UniversalPlatform.isWeb) {
                                  // Permission handler doesn't support photos permission request in web
                                  final status = await Permission.photos.request();
                                }
                                await _showImagePickerOptions(
                                  context,
                                  profilePicInfo,
                                );
                              },
                            );
                          } else {
                            await _showImagePickerOptions(
                              context,
                              profilePicInfo,
                            );
                          }
                        },
                        child: Container(
                          width: _getProfileButtonSize(),
                          height: _getProfileButtonSize(),
                          padding: EdgeInsets.all(
                            SmartsellSpacingConstants().s,
                          ),
                          decoration: BoxDecoration(
                            color: context.theme.brandPrimaryLight,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: context.theme.black.withOpacity(0.4),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: context.theme.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().l1),
            if (showEditView)
              ..._getEditView(
                context: context,
                signature: userSignature,
                profileModel: profileModel,
                onChanged: (field, newValue) {
                  profileModel.updateInputValue(
                    field: field,
                    newValue: newValue,
                  );
                },
                onClickSave: () async {
                  await profileModel.updateUserDetails(
                    updatedValues: profileModel.userEditedValues,
                    context: context,
                    onSavingEmptyValue: (key) {
                      Toast.show(
                        context: context,
                        duration: const Duration(seconds: 4),
                        text: "$key can't be be empty. Add proper value to save your changes.",
                      );
                    },
                    onSuccess: () {
                      Log.i("Sharpsell - Profile details updated successfully");
                      profileModel.updateSignature(currentSignature: userSignature);
                      if (profileModel.isSignupState) {
                        final loginData = context.preferences.getLoginNewData();
                        if (loginData != null) {
                          loginData.user.isSignupRequired = false;
                          context.preferences.setLoginNewResponse(loginData);
                          Toast.show(context: context, text: SharpsellStringConstants.profileChangesSaved);
                          RouterCommands.goToHome(context);
                        } else {
                          Log.e("Sharpsell - No login data present in shared preferences");
                          Toast.show(context: context, text: "Oops! An error occurred");
                        }
                      } else {
                        Toast.show(context: context, text: SharpsellStringConstants.profileChangesSaved);
                        RouterCommands.pop(context);
                      }
                    },
                  );
                },
                showAsDialog: showAsDialog,
              )
            else
              _getName(context),
          ],
        );
      },
    );
  }

  Future<void> _showImagePickerOptions(
    BuildContext context,
    ProfilePicInfo? profilePicInfo,
  ) async {
    return _getImagePickerWidget(
      context: context,
      showAsDialog: showAsDialog,
      profilePicInfo: profilePicInfo,
      onClickCamera: () {
        profileModel.getImageFromCamera(
          context,
          context.appModel.userSignature.value!,
        );
        RouterCommands.pop(context);
      },
      onClickGallery: () {
        profileModel.getImageFromGallery(
          context,
          context.appModel.userSignature.value!,
        );
        RouterCommands.pop(context);
      },
      onClickRemove: () async {
        await profileModel.removeProfilePicture(context.appModel.userSignature.value!, context);
        CircularLoader.hide();
        RouterCommands.pop(context);
        profileModel.isProfilePicDisclaimerAccepted.value = false;
      },
    );
  }

  double _getProfilePicSize() {
    if (showAsDialog) {
      if (showEditView) {
        return 130;
      } else {
        return 74;
      }
    } else {
      return 110;
    }
  }

  double _getProfileButtonSize() {
    if (showAsDialog) {
      if (showEditView) {
        return 36;
      } else {
        return 32;
      }
    } else {
      return 36;
    }
  }

  Widget _getName(BuildContext context) {
    return ValueListenableBuilder<UserSignature?>(
      valueListenable: context.appModel.userSignature,
      builder: (_, userSignature, __) {
        return Text(
          userSignature?.getEditedName() ?? "",
          style: showAsDialog ? context.theme.textTheme.heading3Dark : context.theme.textTheme.heading2Dark,
        );
      },
    );
  }

  void _showPictureDisclaimerDialog(
    BuildContext context, {
    required String disclaimerText,
    required VoidCallback onAccept,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        if (context.getBreakPoint == BreakPoint.mobile) {
          return CenterInLargeScreen(
            flex: 50,
            child: Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      "Disclaimer",
                      style: context.theme.textTheme.heading2Dark,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    HtmlText(
                      disclaimerText,
                      style: context.theme.textTheme.heading4Dark,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    SharpsellCheckBoxText(
                      activeColor: context.theme.brandPrimaryLight,
                      isBorderVisible: false,
                      text: "I Agree",
                      onChanged: (value) => profileModel.isProfilePicDisclaimerAccepted.value = value,
                      initValue: profileModel.isProfilePicDisclaimerAccepted.value,
                    ),
                    const SizedBox(height: 24),
                    ValueListenableBuilder(
                      valueListenable: profileModel.isProfilePicDisclaimerAccepted,
                      builder: (_, bool val, __) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: SharpsellButton(
                                label: "Cancel",
                                hierarchy: ButtonHierarchy.grey,
                                onPressed: () => RouterCommands.pop(context),
                              ),
                            ),
                            SizedBox(
                              width: SmartsellSpacingConstants.spacing8,
                            ),
                            Expanded(
                              child: SharpsellButton(
                                label: "Accept",
                                hierarchy: ButtonHierarchy.filled,
                                state: profileModel.isProfilePicDisclaimerAccepted.value ? ButtonState.default_ : ButtonState.disabled,
                                onPressed: profileModel.isProfilePicDisclaimerAccepted.value
                                    ? () {
                                        RouterCommands.pop(context);
                                        onAccept();
                                      }
                                    : null,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          return PrimaryPopup(
              child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 412,
            ),
            child: Card(
              color: context.theme.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      "Disclaimer",
                      style: context.theme.textTheme.heading2Dark,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    HtmlText(
                      disclaimerText,
                      style: context.theme.textTheme.heading4Dark,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    LabelCheckBox(
                        text: "I Agree",
                        onChanged: (value) => profileModel.isProfilePicDisclaimerAccepted.value = value,
                        initValue: profileModel.isProfilePicDisclaimerAccepted.value,
                      ),
                    const SizedBox(height: 25),
                    ValueListenableBuilder(
                      valueListenable: profileModel.isProfilePicDisclaimerAccepted,
                      builder: (_, bool val, __) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: SharpsellButton(
                                label: "Cancel",
                                hierarchy: ButtonHierarchy.text,
                                onPressed: () => RouterCommands.pop(context),
                              ),
                            ),
                            SizedBox(
                              width: SmartsellSpacingConstants.spacing8,
                            ),
                            Expanded(
                              child: SharpsellButton(
                                label: "Accept",
                                hierarchy: ButtonHierarchy.deprecatedFilled,
                                state: profileModel.isProfilePicDisclaimerAccepted.value ? ButtonState.default_ : ButtonState.disabled,
                                onPressed: profileModel.isProfilePicDisclaimerAccepted.value ?
                                    () {
                                  RouterCommands.pop(context);
                                  onAccept();
                                } : null,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),);
        }
      },
    );
  }
}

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

class _TextEditableFields extends StatelessWidget {
  final MetaRule signatureField;
  final Function(MetaRule, String) onChanged;
  final String? currentValue;

  const _TextEditableFields({
    required this.signatureField,
    required this.onChanged,
    this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    final TextFieldValidators validator = TextFieldValidators();
    if (signatureField.isMandatory) {
      validator.required();
    }
    return SharpsellTextField(
      key: ValueKey('profile-field-${signatureField.metaName}'),
      headerInfo: HeaderInfo(
        headingText: signatureField.displayName,
        showAsterisk: signatureField.isMandatory,
      ),
      hintText: signatureField.displayName,
      enabled: signatureField.isEditable,
      initialValue: currentValue ?? signatureField.defaultValue ?? '',
      validator: validator,
      onTextChanged: (text, _) {
        onChanged(signatureField, text);
      },
    );
  }
}

void _getImagePickerWidget({
  required BuildContext context,
  required VoidCallback onClickCamera,
  required VoidCallback onClickGallery,
  required VoidCallback onClickRemove,
  required bool showAsDialog,
  required ProfilePicInfo? profilePicInfo,
}) {
  if (showAsDialog) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        child: Container(
          width: 372,
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: SmartsellSpacingConstants().l5),
              Text("Update photo", style: context.theme.textTheme.heading2Dark),
              SizedBox(height: SmartsellSpacingConstants().l5),
              Align(
                child: ClipOval(
                  child: SizedBox(
                    height: 138,
                    width: 138,
                    child: _getProfilePicWidget(context, profilePicInfo),
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().xL),
              SizedBox(
                width: double.infinity,
                child: SharpsellButton(
                  label: "Update Photo",
                  hierarchy: ButtonHierarchy.deprecatedFilled,
                  onPressed: onClickGallery,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l1),
              if (profilePicInfo != null)
                SizedBox(
                  width: double.infinity,
                  child: SharpsellButton(
                    label: "Remove Photo",
                    hierarchy: ButtonHierarchy.filled,
                    onPressed: onClickRemove,
                  ),
                ),
              SizedBox(height: SmartsellSpacingConstants().l5),
            ],
          ),
        ),
      ),
    );
    return;
  }

  showDialog(
    useRootNavigator: false,
    context: context,
    builder: (context) => Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 160,
        color: context.theme.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: SmartsellSpacingConstants().l2),
              Text(
                "Add Profile Picture",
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
                    onClick: onClickGallery,
                  ),
                  if (!UniversalPlatform.isWeb) SizedBox(width: SmartsellSpacingConstants().xL),
                  if (!UniversalPlatform.isWeb)
                    _ProfilePicOption(
                      svgAsset: 'assets/images/ic_camera.svg',
                      text: 'Camera',
                      bgColor: context.theme.brandPrimaryLight,
                      onClick: onClickCamera,
                    ),
                  SizedBox(width: SmartsellSpacingConstants().xL),
                  if (profilePicInfo != null)
                    _ProfilePicOption(
                      svgAsset: 'assets/images/ic_delete.svg',
                      text: 'Remove Photo',
                      bgColor: context.theme.brandSecondaryLight,
                      onClick: onClickRemove,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

List<Widget> _getEditView({
  required BuildContext context,
  required UserSignature signature,
  required ProfileModel profileModel,
  required Function(MetaRule, String) onChanged,
  required VoidCallback onClickSave,
  required bool showAsDialog,
}) {
  final List<Widget> widgets = [];
  for (final signatureField in signature.signatureFieldMap.values) {
    if (signatureField.isVisible && signatureField.isActive && signatureField.metaName != "#profile_image_url#") {
      widgets.add(
        SizedBox(
          height: showAsDialog ? SmartsellSpacingConstants().l1 : SmartsellSpacingConstants.spacing12,
        ),
      );
      widgets.add(
        _TextEditableFields(
          signatureField: signatureField,
          onChanged: onChanged,
          currentValue: profileModel.userEditedValues[signatureField.metaName] ??
              signatureField.defaultValue ??
              '',
        ),
      );
    }
  }
  return widgets;
}

Widget _getProfilePicWidget(
  BuildContext context,
  ProfilePicInfo? profilePicInfo,
) {
  final Widget defaultState = ColoredBox(
    color: context.theme.grey2,
    child: Icon(
      Icons.person,
      size: 64,
      color: context.theme.white,
    ),
  );
  if (profilePicInfo != null && profilePicInfo.profilePicExists) {
    if (profilePicInfo.isLocalPath) {
      // local profile is needed only for backward compatibility
      // once user sets a new profile pic in the updated app
      // the profile pic will be accessed via a s3 url
      return Image.file(File(profilePicInfo.path), fit: BoxFit.cover);
    } else {
      return CachedImage(
        imageUrl: profilePicInfo.path,
        cacheManager: FileStore.cache,
        fit: BoxFit.cover,
        errorWidget: ColoredBox(
          color: context.theme.backgroundGreyDeprecated,
          child: Icon(Icons.error_outline, color: context.theme.white),
        ),
        placeHolder: defaultState,
      );
    }
  }
  return defaultState;
}
