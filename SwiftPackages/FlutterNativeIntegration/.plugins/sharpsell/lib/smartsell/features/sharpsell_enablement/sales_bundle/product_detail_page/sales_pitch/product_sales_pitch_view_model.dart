import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

class ProductSalesPitchViewModel {
  final Analytics analytics;
  final String productName;
  final String pageName;
  final String productCategory;
  final int analyticsIsDefaultPage;

  ProductSalesPitchViewModel({
    required this.productName,
    required this.pageName,
    required this.analytics,
    required this.productCategory,
    required this.analyticsIsDefaultPage,
  });

  void sendSalesBundleShareContentEvent({
    required String contentType,
    required String shareSource,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticBulletListWithCollateral;
    eventProperty[Analytics.propertyContentType] = contentType;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyShareContentSource] = shareSource;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleShare, eventProperty);
  }

  bool get prospectCollectionConfigForSalesBundle {
    return SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle;
  }

  void sendSalesBundleShareFabEvent({
    required String contentType,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticBulletListWithCollateral;
    eventProperty[Analytics.propertyContentType] = contentType;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleShareFab, eventProperty);
  }

  void sendSalesBundleShareViaAppsEvents({
    required String contentType,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticBulletListWithCollateral;
    eventProperty[Analytics.propertyContentType] = contentType;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(
      Analytics.eventBundleIntentShareViaApps,
      eventProperty,
    );
  }

  void sendSalesBundleViewProductPageEvent({
    required String contentType,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = Analytics.analyticBulletListWithCollateral;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyContentType] = contentType;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleViewProductPage, eventProperty);
  }
}
