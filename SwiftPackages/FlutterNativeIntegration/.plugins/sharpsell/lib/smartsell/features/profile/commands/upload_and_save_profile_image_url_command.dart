import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/profile/commands/send_profile_picture_updated_event_command.dart';
import 'package:sharpsell/smartsell/models/network/common_response.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class UploadAndSaveProfileImageUrlCommand {
  Future<bool> run({
    required UserSignature currentSignature,
    required Uint8List? bytes,
    required String fileName,
    required Function(String) onSuccess,
    void Function()? onFail,
  }) async {
    bool isFileUploaded = false;
    if (bytes != null) {
      final String? baseUrl = SharpsellPreference().getConfig()?.baseUrl;
      if (baseUrl == null) {
        if (onFail != null) onFail();
        return false;
      }
      final headers = {
        'Accept': '*/*',
        'Connection': 'keep-alive',
        'X-File-Name': 'X$fileName',
      };
      Log.i("Sharpsell - Calling '$baseUrl${RestClient.s3}' \n with header - $headers ");
      await http
          .post(
        Uri.parse('$baseUrl${RestClient.s3}'),
        headers: headers,
        body: bytes,
      )
          .then((response) {
        try {
          final CommonResponse uploadResponse = CommonResponse.fromJson(jsonDecode(response.body));
          if ((uploadResponse.success ?? false) && uploadResponse.data != null && uploadResponse.data!.isNotEmpty) {
            isFileUploaded = true;
            SendProfilePictureUpdatedEventCommand().run();
            onSuccess(uploadResponse.data!);
          }
        } catch (error) {
          Log.e("Sharpsell - Image upload error - $error");
          isFileUploaded = false;
          if (onFail != null) onFail();
        }
      }).onError((error, stackTrace) {
        Log.e("Sharpsell - $error  and $stackTrace");
        isFileUploaded = false;
        if (onFail != null) onFail();
      });
    }
    return isFileUploaded;
  }
}
