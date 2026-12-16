import 'package:flutter/cupertino.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';

class ThemeHelper {
  static void setCompanyBranding(BuildContext context) {
    final CompanyInfo? companyInfo = context.preferences.getCompanyInfo();
    if (companyInfo != null && companyInfo.branding != null) {
      context.theme.setBrandingValuesFromServer(companyBranding: companyInfo.branding!);
    } else {
      context.theme.setDefaultValues();
      Log.e("Sharpsell - Company Info is null on SDK Start");
    }
  }

// static void setCompanyBrandingForAdminPreviewHome(BuildContext context) {
//   final CompanyInfo? companyInfo = context.preferences.getCompanyInfo();
//   if (companyInfo != null) {
//     context.theme.setBrandingValuesFromServer(companyBranding: companyInfo.branding);
//   } else {
//     context.theme.setDefaultValues();
//     Log.e("Sharpsell - Company Info is null on SDK Start");
//   }
// }
}
