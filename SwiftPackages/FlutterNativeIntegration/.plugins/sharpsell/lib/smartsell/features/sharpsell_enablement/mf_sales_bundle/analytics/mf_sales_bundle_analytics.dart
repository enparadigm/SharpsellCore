import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum SbViaSource { home, deeplink, sdk }

enum SbClickSource { home, home_search, search, list }

enum SbShareType { unsaved_contact, via_apps, share_close }

enum SbPageType {
  none,
  highlight_with_collateral,
  faq,
  performance,
  comparison,
  sip_calculator,
  swp_calculator
}

class MFSalesBundleAnalytics {
  final Analytics analytics;

  MFSalesBundleAnalytics(this.analytics);

  void sendSbClick({
    required SbClickSource clickSource,
    required SbViaSource sbViaSource,
    required String category,
    required String subCategory,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyClickSource] = clickSource.name;
    eventProperty[Analytics.propertyViaSource] = sbViaSource.name;
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbClick, eventProperty);
  }

  void sendSbProductClick({
    required String category,
    required String subCategory,
    required SbClickSource clickSource,
    required String productName,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyClickSource] = clickSource.name;
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbProductClick, eventProperty);
  }

  void sendSbPageClick({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbPageClick, eventProperty);
  }

  void sendSbPageActionClick({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
    required String actionType,
    required String compareParameters,
    required String compareFunds,
    required String compareDuration,
    required String createParameter,
    required String createDuration,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyActionType] = actionType;
    eventProperty[Analytics.propertyCompareParameters] = compareParameters;
    eventProperty[Analytics.propertyCompareFund] = compareFunds;
    eventProperty[Analytics.propertyCompareDuration] = compareDuration;
    eventProperty[Analytics.propertyCreateParameter] = createParameter;
    eventProperty[Analytics.propertyCreateDuration] = createDuration;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbPageActionClick, eventProperty);
  }

  void sendSbShare({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
    required SbShareType shareType,
    required String shareContentName,
    required String shareContentType,
    required String generatedUrl,
    required String prospectDataFlag,
    required String prospectName,
    required String prospectNumber,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyShareType] = shareType.name;
    eventProperty[Analytics.propertyShareContentName] = shareContentName;
    eventProperty[Analytics.propertyShareContentType] = shareContentType;
    eventProperty[Analytics.propertyProspectName] = prospectName;
    eventProperty[Analytics.propertyProspectNumber] = prospectNumber;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    eventProperty[Analytics.propertyGeneratedUrl] = generatedUrl;
    eventProperty[Analytics.propertyProspectDataFlag] = prospectDataFlag.isEmpty ? "false" : prospectDataFlag;
    analytics.sendEvent(Analytics.eventSbShare, eventProperty);
  }

  void sendSbContactSelection({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
    required SbShareType shareType,
    required String shareContentName,
    required String shareContentType,
    required String prospectName,
    required String prospectNumber,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyShareType] = shareType.name;
    eventProperty[Analytics.propertyShareContentName] = shareContentName;
    eventProperty[Analytics.propertyShareContentType] = shareContentType;
    eventProperty[Analytics.propertyProspectName] = prospectName;
    eventProperty[Analytics.propertyProspectNumber] = prospectNumber;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbAutofillFromContact, eventProperty);
  }

  void sendEventSbWhatsappShareStep1({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
    required SbShareType shareType,
    required String shareContentName,
    required String shareContentType,
    required String generatedUrl,
    required String prospectDataFlag,
    required String prospectName,
    required String prospectNumber,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyShareType] = shareType.name;
    eventProperty[Analytics.propertyShareContentName] = shareContentName;
    eventProperty[Analytics.propertyShareContentType] = shareContentType;
    eventProperty[Analytics.propertyProspectName] = prospectName;
    eventProperty[Analytics.propertyProspectNumber] = prospectNumber;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyGeneratedUrl] = generatedUrl;
    eventProperty[Analytics.propertyProspectDataFlag] = prospectDataFlag.isEmpty ? "false" : prospectDataFlag;
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbWhatsappShareStep1, eventProperty);
  }

  void sendEventSbWhatsappShareStep2({
    required String category,
    required String subCategory,
    required String productName,
    required SbPageType pageType,
    required String pageName,
    required SbShareType shareType,
    required String shareContentName,
    required String shareContentType,
    required String prospectName,
    required String prospectNumber,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyCategorySelect] = category;
    eventProperty[Analytics.propertySubCategorySelect] = subCategory;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPageType] = pageType.index;
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyShareType] = shareType.name;
    eventProperty[Analytics.propertyShareContentName] = shareContentName;
    eventProperty[Analytics.propertyShareContentType] = shareContentType;
    eventProperty[Analytics.propertyProspectName] = prospectName;
    eventProperty[Analytics.propertyProspectNumber] = prospectNumber;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbWhatsappShareStep2, eventProperty);
  }

  void sendSbSearch({
    required SbViaSource viaSource,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyViaSource] = viaSource.name;
    eventProperty[Analytics.propertyPluginHeader] = getPluginHeader();
    eventProperty[Analytics.propertyPluginName] = getPluginName();
    analytics.sendEvent(Analytics.eventSbSearch, eventProperty);
  }

  String getPluginName() {
    final LoginResponseData? loginResponse =
        SharpsellPreference().getLoginNewData();
    if (loginResponse != null) {
      final List<ActivePlugin?> plugin = loginResponse.activePlugins
          .where((element) => element?.name == WidgetName.mf_sales_bundle.name)
          .toList();
      if (plugin.isNotEmpty) {
        if (plugin.first != null) {
          return plugin.first?.name ?? "";
        }
      }
    }
    return "";
  }

  String getPluginHeader() {
    final LoginResponseData? loginResponse =
        SharpsellPreference().getLoginNewData();
    if (loginResponse != null) {
      final List<ActivePlugin?> plugin = loginResponse.activePlugins
          .where((element) => element?.name == WidgetName.mf_sales_bundle.name)
          .toList();
      if (plugin.isNotEmpty) {
        if (plugin.first != null) {
          return plugin.first?.heading ?? "";
        }
      }
    }
    return "";
  }
}
