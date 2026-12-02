import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class UploadFcmTokenAndDeviceDetails {
  static void upload({String? fcmToken}) {
    final Config? config = SharpsellPreference().getConfig();
    final String userFcmToken = (fcmToken != null && fcmToken.isNotEmpty)
        ? fcmToken
        : (config != null && config.fcmToken.isNotEmpty)
            ? config.fcmToken
            : "";
    if (userFcmToken.isNotEmpty) {
      Log.i('Sharpsell - FCM TOKEN : $userFcmToken');
      final SharpsellPreference pref = SharpsellPreference();
      pref.setFcmToken(userFcmToken);
      //todo: update platform and device type on user patch
      SharpsellApiService().restClient.userPatch({"fcm": userFcmToken}).then((value) async {
        if (value.success ?? false) {
          pref.setFcmTokenUploaded(isFcmTokenUploaded: true);
          Log.i('Sharpsell - FCM TOKEN UPLOADED SUCCESSFULLY');
        }
      }).catchError((error) {
        Log.e('Sharpsell - Failed to upload fcm token');
      });
    } else {
      Log.e('Sharpsell - Fcm token is empty in the configs');
    }
  }
}
