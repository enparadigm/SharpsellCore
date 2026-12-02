import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:universal_platform/universal_platform.dart';

import 'native_channel.dart';

enum PermissionType { camera, gallery, contacts, microphone, file, location }

class UserPermissionDialog {
  static final SharpsellPreference _pref = SharpsellPreference();

  static Future requestCameraPermission({
    required BuildContext context,
    required Function(XFile?) onImageSelected,
    bool isForRolePlayChallenge = false,
  }) async {
    final PermissionStatus status = await Permission.camera.status;
    Log.d('Camera Permission status - $status');
    if (status.isGranted) {
      /* we should not open the camera for the roleplay challenges, so restricting to open camera for the same . */
      if (isForRolePlayChallenge) {
        onImageSelected(null);
      } else {
        final XFile? image = await _openCamera();
        onImageSelected(image);
      }
    } else if (status.isDenied && !_pref.isCameraDisclosureShown) {
      _showPermissionDialog(
        context: context,
        permissionType: PermissionType.camera,
        onClickAllowPermission: () async {
          _pref.setCameraDisclosureShown(true);
          if (isForRolePlayChallenge) {
            onImageSelected(null);
          } else {
            final XFile? image = await _openCamera();
            onImageSelected(image);
          }
        },
        onClickDoNotAllowPermission: () {
          _pref.setCameraDisclosureShown(false);
        },
      );
    } else if (status.isDenied && Config.isSdk && UniversalPlatform.isIOS) {
      try {
        if (isForRolePlayChallenge) {
          onImageSelected(null);
        } else {
          final XFile? image = await _openCamera();
          onImageSelected(image);
        }
      } on PlatformException {
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.camera,
          onClickOpenSettingsButton: () {
            openAppSettings();
          },
          onClickNotNowButton: () {},
        );
      }
    } else {
      /*Asking request again because user may selected ask everytime in the settings on android*/
      final PermissionStatus pStatus = await Permission.camera.request();
      if (pStatus.isGranted) {
        if (isForRolePlayChallenge) {
          await Permission.camera.request();
          onImageSelected(null);
        } else {
          final XFile? image = await _openCamera();
          onImageSelected(image);
        }
      } else {
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.camera,
          onClickOpenSettingsButton: () {
            openAppSettings();
          },
          onClickNotNowButton: () {},
        );
      }
    }
  }

  static Future requestFilePermission({
    required BuildContext context,
    required Function() onClickAllow,
    required Function() onClickDoNotAllow,
  }) {
    if (UniversalPlatform.isWeb) {
      return Future.value(onClickAllow.call());
    } else {
      return _showPermissionDialog(
        context: context,
        permissionType: PermissionType.file,
        onClickAllowPermission: onClickAllow,
        onClickDoNotAllowPermission: onClickDoNotAllow,
      );
    }
  }

  static Future requestGalleryPermission({
    required BuildContext context,
    required Function(XFile?) onImageSelected,
    Function? onPermissionAllowedFromDisclaimer,
    bool isForRolePlayChallenge = false,
  }) async {
    if (UniversalPlatform.isIOS) {
      final PermissionStatus status = await Permission.photos.status;
      Log.d('Gallery Permission status - $status');
      if (status.isGranted) {
        /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
        if (isForRolePlayChallenge) {
          onImageSelected(null);
        } else {
          final XFile? image = await _openGallery();
          onImageSelected(image);
        }
      } else if (status.isDenied && !_pref.isGalleryDisclosureShown) {
        _showPermissionDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickAllowPermission: () async {
            _pref.setGalleryDisclosureShown(true);
            /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
              final PermissionStatus permissionStatus =  await Permission.photos.request();
              if(permissionStatus == PermissionStatus.denied || permissionStatus == PermissionStatus.permanentlyDenied){
                showOpenSettingsDialog(
                  context: context,
                  permissionType: PermissionType.gallery,
                  onClickOpenSettingsButton: () {
                    openAppSettings();
                  },
                  onClickNotNowButton: () {},
                );
                return;
              }
              // This is added because by default here it only opens pickImage whereas what if we
              // want pickVideo or pickMultipleMedia, those options we can handle where it is called
              if(onPermissionAllowedFromDisclaimer != null){
                onPermissionAllowedFromDisclaimer();
                return;
              }
            if (isForRolePlayChallenge) {
              onImageSelected(null);
            } else {
              final XFile? image = await _openGallery();
              onImageSelected(image);
            }
          },
          onClickDoNotAllowPermission: () {
            _pref.setGalleryDisclosureShown(false);
          },
        );
      } else if (status.isDenied && Config.isSdk && UniversalPlatform.isIOS) {
        try {
          /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
          if (isForRolePlayChallenge) {
            final PermissionStatus pStatus = await Permission.photos.request();
            onImageSelected(null);
          } else {
            final XFile? image = await _openGallery();
            onImageSelected(image);
          }
        } on PlatformException {
          showOpenSettingsDialog(
            context: context,
            permissionType: PermissionType.gallery,
            onClickOpenSettingsButton: () {
              openAppSettings();
            },
            onClickNotNowButton: () {},
          );
        }
      } else if (UniversalPlatform.isIOS && status.isLimited) {
        /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
          final PermissionStatus pStatus = await Permission.photos.request();
        if (isForRolePlayChallenge) {
          onImageSelected(null);
        } else {
          final XFile? image = await _openGallery();
          onImageSelected(image);
        }
      } else {
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickOpenSettingsButton: () {
            openAppSettings();
          },
          onClickNotNowButton: () {},
        );
      }
    } else if (UniversalPlatform.isAndroid) {
      final PermissionStatus status = await Permission
          .camera.status; // just added here to make context available.
      /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
      if (!_pref.isGalleryDisclosureShown) {
        _showPermissionDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickAllowPermission: () async {
            _pref.setGalleryDisclosureShown(true);

            // This is added because by default here it only opens pickImage whereas what if we
            // want pickVideo or pickMultipleMedia, those options we can handle where it is called
            if(onPermissionAllowedFromDisclaimer != null){
              onPermissionAllowedFromDisclaimer();
              return;
            }

            /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
            if (isForRolePlayChallenge) {
              onImageSelected(null);
            } else {
              final XFile? image = await _openGallery();
              onImageSelected(image);
            }
          },
          onClickDoNotAllowPermission: () {
            _pref.setGalleryDisclosureShown(false);
          },
        );
      } else {
        if (isForRolePlayChallenge) {
          onImageSelected(null);
        } else {
          final XFile? image = await _openGallery();
          onImageSelected(image);
        }
      }
    } else {
      /* we should not open the gallery for the roleplay challenges, so restricting to open camera for the same . */
      if (isForRolePlayChallenge) {
        onImageSelected(null);
      } else {
        final XFile? image = await _openGallery();
        onImageSelected(image);
      }
    }
  }

  static Future requestVideoPermission({
    required BuildContext context,
    required Function() onImageSelected,
  }) async {
    if (UniversalPlatform.isIOS) {
      final PermissionStatus status = await Permission.photos.status;
      Log.d('Video Permission status - $status');
      if (status.isGranted) {
        onImageSelected();
      } else if (status.isDenied && Config.isSdk && UniversalPlatform.isIOS) {
        try {
          final PermissionStatus pStatus = await Permission.photos.request();
          if (pStatus.isGranted || pStatus.isLimited) {
            onImageSelected();
          } else if (pStatus.isPermanentlyDenied || pStatus.isDenied) {
            showOpenSettingsDialog(
              context: context,
              permissionType: PermissionType.gallery,
              onClickOpenSettingsButton: () {
                openAppSettings();
              },
              onClickNotNowButton: () {},
            );
          }
        } on PlatformException {
          showOpenSettingsDialog(
            context: context,
            permissionType: PermissionType.gallery,
            onClickOpenSettingsButton: () {
              openAppSettings();
            },
            onClickNotNowButton: () {},
          );
        }
      } else if (status.isDenied && !_pref.isGalleryDisclosureShown) {
        _showPermissionDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickAllowPermission: () async {
            _pref.setGalleryDisclosureShown(true);
            onImageSelected();
          },
          onClickDoNotAllowPermission: () {
            _pref.setGalleryDisclosureShown(false);
          },
        );
      } else if (status.isDenied && Config.isSdk || status.isLimited) {
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickOpenSettingsButton: () {
            openAppSettings();
          },
          onClickNotNowButton: () {},
        );
      } else {
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.gallery,
          onClickOpenSettingsButton: () {
            openAppSettings();
          },
          onClickNotNowButton: () {},
        );
      }
    } else if (UniversalPlatform.isAndroid) {
      onImageSelected();
    } else {
      onImageSelected();
    }
  }

  static Future requestContactPermission({
    required BuildContext context,
    required Function() onPermissionAllowed,
  }) async {
    // Permission handler doesn't support contacts permission request in web
    if (UniversalPlatform.isWeb) {
      onPermissionAllowed();
      return;
    }

    final PermissionStatus status = await Permission.contacts.status;
    if (status.isGranted) {
      onPermissionAllowed();
    } else if (status.isDenied && !_pref.isContactDisclosureShown) {
      _showPermissionDialog(
        context: context,
        permissionType: PermissionType.contacts,
        onClickAllowPermission: () async {
          _pref.setContactDisclosureShown(true);
          final PermissionStatus pStatus = await Permission.contacts.request();
          if (pStatus.isGranted) {
            onPermissionAllowed();
          }
        },
        onClickDoNotAllowPermission: () {
          _pref.setContactDisclosureShown(false);
        },
      );
    } else if (status.isDenied && Config.isSdk && UniversalPlatform.isIOS) {
      final PermissionStatus pStatus = await Permission.contacts.request();
      if (pStatus.isGranted) {
        onPermissionAllowed();
      } else {
        Log.e("Sharpsell - Permission denied for contacts");
      }
    } else {
      showOpenSettingsDialog(
        context: context,
        permissionType: PermissionType.contacts,
        onClickOpenSettingsButton: () {
          openAppSettings();
        },
        onClickNotNowButton: () {},
      );
    }
  }

  static Future requestMicroPhonePermission({
    required BuildContext context,
    required Function onPermissionAllowed,
    bool enablePop = true,
  }) async {
    void showMicrophonePermissionDeniedPopup() {
      UserPermissionDialog.showPermissionDeniedAlertMessageDialog(
        context: context,
        title: 'Microphone Access Required',
        message:
            'You have denied the microphone permission. Please allow access to your camera and microphone to continue.',
        onClickOk: () {
          RouterCommands.pop(context);
        },
      );
    }

    /* Handling iOS SDK permission separately using Native iOS code.
     Because Permission handler is not working fine for iOS SDK
    */
    if (Config.isSdk && UniversalPlatform.isIOS) {
      // check if user have permission or not
      final bool isAccessGranted =
          await NativeChannel.checkMicrophonePermissionGrantedForIOS();
      if (isAccessGranted) {
        onPermissionAllowed();
      } else {
        //Request Permission for iOS
        _showPermissionDialog(
          context: context,
          permissionType: PermissionType.microphone,
          onClickAllowPermission: () async {
            final bool isMicroPhoneGranted =
                await NativeChannel.requestMicrophonePermissionForIOS();
            Log.d(
                'Microphone Permission status after Requesting from iOS Native- $isMicroPhoneGranted');
            if (isMicroPhoneGranted) {
              onPermissionAllowed();
            } else {
              showOpenSettingsDialog(
                context: context,
                permissionType: PermissionType.microphone,
                onClickOpenSettingsButton: () {
                  openAppSettings();
                },
                onClickNotNowButton: () {
                  showMicrophonePermissionDeniedPopup();
                },
              );
            }
          },
          onClickDoNotAllowPermission: () {
            _pref.setMicrophoneDisclosureShown(false);
            RouterCommands.pop(context);
          },
        );
      }
    } else {
      // Request permission for rest of the device platforms
      final PermissionStatus status = await Permission.microphone.status;
      Log.d('Microphone Permission status - $status');
      if (status.isGranted) {
        onPermissionAllowed();
      } else if (status.isDenied && !_pref.isMicrophoneDisclosureShown) {
        _showPermissionDialog(
          context: context,
          permissionType: PermissionType.microphone,
          onClickAllowPermission: () async {
            _pref.setMicrophoneDisclosureShown(true);
            final PermissionStatus pStatus =
                await Permission.microphone.request();
            if (pStatus.isGranted) {
              onPermissionAllowed();
            } else {
              if(enablePop){
                RouterCommands.pop(context);
              }
            }
          },
          onClickDoNotAllowPermission: () {
            _pref.setMicrophoneDisclosureShown(false);
            if(enablePop){
              RouterCommands.pop(context);
            }
          },
        );
      } else {
        // If the permission is permanently denied then it will not request the permission and
        // simply return the status as permanentlyDenied.
        final PermissionStatus status = await Permission.microphone.request();
        if(status.isGranted){
          onPermissionAllowed();
          return;
        }
        showOpenSettingsDialog(
          context: context,
          permissionType: PermissionType.microphone,
          onClickOpenSettingsButton: () {
            if(enablePop){
              RouterCommands.pop(context);
            }
            openAppSettings();
          },
          onClickNotNowButton: () {
            if(enablePop){
              RouterCommands.pop(context);
            }
          },
        );
      }
    }
  }

  static Future<XFile?> _openCamera() async {
    try {
      final XFile? image = await ImagePicker()
          .pickImage(source: ImageSource.camera, imageQuality: 60);
      return image;
    } on PlatformException {
      rethrow;
    }
  }

  static Future<XFile?> _openGallery() async {
    try {
      final XFile? image = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 40);
      return image;
    } on PlatformException catch (e) {
      Log.e("Sharpsell - Gallery exception Permission status - ${e.details}");
      rethrow;
    }
  }

  static String _permissionDisclosureSubtitle(PermissionType permissionType) {
    switch (permissionType) {
      case PermissionType.contacts:
        return "This app uses your contacts to help you quickly share content through WhatsApp and other apps.\n\n"
            "Contact access is used only when you choose to share content. Your contacts are not stored or shared with third parties.\n\n"
            "You can change this permission anytime in your device settings.";
      case PermissionType.gallery:
        return "This app uses your photos and videos to:\n\n"
            "Capture images for personalized collateral\n"
            "Capture images or video for upload features\n\n"
            "Access is used only when you choose to upload media from your device.\n\n"
            "Only the media selected by you will be added or shared through the app. Media is securely stored and not shared to any third parties unless included in content shared by you.\n\n"
            "You can change this permission anytime in your device settings.";
      case PermissionType.microphone:
        return "This app uses your microphone to record audio for learning content and voice-enabled interactions.\n\n"
            "Microphone access is used only when you start a recording or initiate a conversation.\n"
            "Recordings may be securely stored and shared with reviewers or trainers, and not shared to any third parties.\n\n"
            "You can change this permission anytime in your device settings.";
      case PermissionType.camera:
        return "This app uses your camera to:\n\n"
            "Capture images for personalized collateral\n"
            "Capture images for upload features\n"
            "Record learning pitches and videos\n\n"
            "Camera access is used only when you choose to use these features.\n"
            "Images and Videos are securely stored and maybe shared with reviewers, and not shared to any third parties unless included in content shared by you.\n\n"
            "You can change this permission anytime in your device settings.";
      case PermissionType.file:
        return "• We require access to your files for uploading your documents for user onboarding."
            "\n\n • We need this access only while you use this app, on the click of upload document before submitting the application."
            "\n\n • Only the documents selected by you will get added to the application."
            "\n\n • The documents are not shared by the app with any third party."
            "\n\n • You can change this permission anytime from your mobile settings";
      case PermissionType.location:
        return "This app uses your precise location to verify and record the location of meetings, customer visits, and other field activities.\n\n"
            "Location is accessed only when you perform actions that require location verification, such as logging activities or visits.\n\n"
            "Location information may be stored with activity records to support compliance, reporting, and audit requirements defined by your organization.\n\n"
            "You can change this permission anytime in your device settings.";
    }
  }

  static String _openSettingsMessage(PermissionType permissionType) {
    if (permissionType == PermissionType.location &&
        ActionIntent.isMobileOrTabletBrowser()) {
      return 'Unable to fetch your location. Please check that location is enabled and try again';
    }
    return 'You have denied the ${permissionType.name} permission. '
        'Please allow access to your ${permissionType.name} in '
        '${UniversalPlatform.isWeb ? 'browser' : 'mobile'} settings';
  }

  /// Shared in-app disclosure shown before the OS permission prompt.
  static Future showPermissionDisclosureDialog({
    required BuildContext context,
    required PermissionType permissionType,
    required Function() onClickAllowPermission,
    required Function() onClickDoNotAllowPermission,
  }) {
    return _showPermissionDialog(
      context: context,
      permissionType: permissionType,
      onClickAllowPermission: onClickAllowPermission,
      onClickDoNotAllowPermission: onClickDoNotAllowPermission,
    );
  }

  static Future _showPermissionDialog({
    required BuildContext context,
    required PermissionType permissionType,
    required Function() onClickAllowPermission,
    required Function() onClickDoNotAllowPermission,
  }) {
    return showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.8),
      builder: (BuildContext context) {
        return PrimaryPopup(
          child: Dialog(
            //TODO: Change this hardcoded padding values to design specified values from SmartsellSpacingConstants
            insetPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 70),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: _PermissionDialog(
              onClickAllowPermission: onClickAllowPermission,
              onClickDoNotAllowPermission: onClickDoNotAllowPermission,
              permissionType: permissionType,
            ),
          ),
        );
      },
    );
  }

  static Future showPermissionDeniedAlertMessageDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onClickOk,
  }) {
    return showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.9),
      builder: (BuildContext context) {
        return PrimaryPopup(
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SharpsellDynamicSheet(
              headerSettings: ModalHeaderSettings(
                heading: title,
                alignment: CrossAxisAlignment.center,
                showCloseButton: true,
              ),
              footerSettings: ModalFooterSettings(
                accentButton: SharpsellButtonSettings(
                  text: 'Okay',
                  onTap: onClickOk,
                ),
              ),
              isForDialog: true,
              isDividedEnabled: true,
              shouldPopOnAction: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants.spacing16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message,
                      style: context.theme.textTheme.paragraph1Dark,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static String microphoneOpenSettingsMessage() {
    final appName = _pref.getCompanyName()?.trim();
    final displayName =
        (appName != null && appName.isNotEmpty) ? appName : 'App';
    return '$displayName needs access to your microphone to proceed. '
        'Please enable microphone permissions in your device settings.';
  }

  static Future showOpenSettingsDialog({
    required BuildContext context,
    required PermissionType permissionType,
    required Function() onClickOpenSettingsButton,
    required Function() onClickNotNowButton,
  }) {
    return showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.9),
      builder: (BuildContext context) {
        return PrimaryPopup(
          child: Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: _OpenSettingsDialog(
              permissionType: permissionType,
              onClickOpenSettingsButton: onClickOpenSettingsButton,
              onClickNotNowButton: onClickNotNowButton,
            ),
          ),
        );
      },
    );
  }
}

class _PermissionDialog extends StatelessWidget {
  final Function() onClickAllowPermission;
  final Function() onClickDoNotAllowPermission;
  final PermissionType permissionType;

  const _PermissionDialog({
    Key? key,
    required this.onClickAllowPermission,
    required this.onClickDoNotAllowPermission,
    required this.permissionType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SharpsellDynamicSheet(
      headerSettings: ModalHeaderSettings(
        heading: "Allow us to use your ${permissionType.name} details",
        alignment: CrossAxisAlignment.start,
        showCloseButton: true,
      ),
      footerSettings: ModalFooterSettings(
        linkButton: UniversalPlatform.isIOS
            ? null
            : SharpsellButtonSettings(
                text: "Don't Allow",
                onTap: () {
                  RouterCommands.pop(context);
                  onClickDoNotAllowPermission();
                },
              ),
        accentButton: SharpsellButtonSettings(
          text: UniversalPlatform.isIOS ? "Continue" : "Allow",
          onTap: () {
            RouterCommands.pop(context);
            onClickAllowPermission();
          },
        ),
      ),
      isForDialog: true,
      isDividedEnabled: true,
      shouldPopOnAction: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing16,
        ),
        child: Text(
          UserPermissionDialog._permissionDisclosureSubtitle(permissionType),
          style: context.theme.textTheme.paragraph1Dark,
          textAlign: TextAlign.left,
        ),
      ),
    );
  }
}

class _OpenSettingsDialog extends StatelessWidget {
  final Function() onClickOpenSettingsButton;
  final Function() onClickNotNowButton;
  final PermissionType permissionType;

  const _OpenSettingsDialog({
    Key? key,
    required this.onClickOpenSettingsButton,
    required this.onClickNotNowButton,
    required this.permissionType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SharpsellDynamicSheet(
      headerSettings: ModalHeaderSettings(
        heading: 'Permissions Required',
        alignment: CrossAxisAlignment.start,
        showCloseButton: true,
      ),
      footerSettings: ModalFooterSettings(
        linkButton: SharpsellButtonSettings(
          text: 'Not Now',
          onTap: () {
            RouterCommands.pop(context);
            onClickNotNowButton();
          },
        ),
        accentButton: SharpsellButtonSettings(
          text: UniversalPlatform.isWeb ? 'Ok' : 'Open Settings',
          onTap: () {
            RouterCommands.pop(context);
            onClickOpenSettingsButton();
          },
        ),
      ),
      isForDialog: true,
      isDividedEnabled: true,
      shouldPopOnAction: false,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing16,
        ),
        child: Text(
          UserPermissionDialog._openSettingsMessage(permissionType),
          style: context.theme.textTheme.heading4Dark,
          textAlign: TextAlign.left,
        ),
      ),
    );
  }
}
