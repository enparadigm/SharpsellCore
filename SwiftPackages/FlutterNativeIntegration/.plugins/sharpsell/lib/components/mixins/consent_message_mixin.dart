import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/consent_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

mixin ConsentMessageMixin {
  //region Function Declaration

  String consentMessage() => SharpsellPreference().getCompanyInfo()?.templates?.consentMessage ?? "";
  ///**
  /// * Adding Consent message
  /// -> Add consent message only if the prospect data is enabled and consent message is not empty
  /// -> when performing this check if the internet is not available then we should show a no internet toast
  /// * This consent message will be added along with the share text
  /// * For example:
  /// * **Example Consent Message:**
  ///     You’re receiving this message as part of xxx updates over WhatsApp, email, and SMS. If you'd like to stop future messages, please email xxxx@yyyy.com. Terms and conditions apply.”
  ///  **Example Share Text:**
  ///  *Lets find out how ready are you to support every milestone of your child's life.\n\nI am sharing a quick tool that can help you check your financial readiness for your child's education.\n\n Let me know if you have any questions.*
  ///  **Final expected output:**
  ///   `<share text>` /n `<consent message from admin>`
  ///  *
  /// * */
  Future<String> appendConsentMessageInShareTextIfRequired({
    required bool isProspectDataCollectionEnabled,
    required String prospectNumber,
    required BuildContext context,
  }) async {
    final consentText = consentMessage();
    if (isProspectDataCollectionEnabled && prospectNumber.isNotEmpty && consentText.isNotEmpty) {
      // Removing 91 or starts with 0 or space here also to make sure even if any other places if it is not done
      String contactNumber = prospectNumber.replaceAll('+91', '').replaceAll(' ', '').replaceAll('(', '').replaceAll(')', '').replaceAll('-', '');
      contactNumber = contactNumber.startsWith('0') ? contactNumber.replaceFirst('0', '') : contactNumber;
      final bool? isConsentRequired = await checkIfConsentMessageIsRequired(
        prospectMobileNumber: contactNumber,
        consentMessage: consentText,
        context: context,
      );
      if (isConsentRequired != null && isConsentRequired && consentText.isNotEmpty) {
        return "\n\n $consentText";
      }
    }
    return '';
  }

  //endregion Function Declaration
  //region API Call
  Future<bool?> checkIfConsentMessageIsRequired({
    required String prospectMobileNumber,
    required String consentMessage,
    required BuildContext context,
  }) async {
    if (!await SharpsellApiService().isInternetConnected()) {
      ToastNew.showNoInternetToast(context: context);
      return null;
    }
    final Map<String, String> consentData = {
      "prospect_mobile_number": prospectMobileNumber,
      "consent_message": consentMessage,
    };
    return await SharpsellApiService().restClient.consent(consentData).then((ConsentResponse consentResponse) async {
      return consentResponse.data != null && consentResponse.data!.consentRequired;
    }).catchError((error, stacktrace) {
      Log.e('Sharpsell - Failed to get the consent required or not. Error - $error');
      return null;
    });
  }
//endregion API Call
}
