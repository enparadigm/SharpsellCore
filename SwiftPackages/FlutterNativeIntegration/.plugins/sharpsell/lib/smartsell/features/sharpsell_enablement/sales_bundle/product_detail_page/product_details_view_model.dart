import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum ProductDetailState { init, empty, showSections }

enum ProductCategoryState { init, empty, showData }

class ProductDetailViewModel {
  Product? product;
  ProductCategory? category;
  final SmartsellDatabase db;
  final Analytics analytics;
  final String productId;
  final String categoryId;
  final String? sectionId;
  Function(bool isWhatsappShare)? shareClick;
  Function()? compareClick;

  final ValueNotifier<ProductDetailState> state = ValueNotifier(ProductDetailState.init);
  late final ValueNotifier<ProductSectionWithInfo?> selectedSection = ValueNotifier(null);
  final ValueNotifier<ProductCategoryState> productCategoryState = ValueNotifier(ProductCategoryState.init);

  List<ProductSectionWithInfo> sections = [];

  ProductDetailViewModel({
    required this.productId,
    required this.categoryId,
    this.sectionId,
    required this.db,
    required this.analytics,
  });

  Future<void> loadData() async {
    productCategoryState.value = ProductCategoryState.init;
    product = await db.productsDao.getProductFromId(int.parse(productId));
    category = await db.productsDao.getCategoryFromId(int.parse(categoryId));
    state.value = ProductDetailState.init;
    if (product == null || category == null) {
      productCategoryState.value = ProductCategoryState.empty;
    } else {
      productCategoryState.value = ProductCategoryState.showData;
      sections = await db.productsDao.getProductDetails(productId: product!.id);
      if (sections.isEmpty) {
        state.value = ProductDetailState.empty;
      } else {
        selectedSection.value = getSelectedSection(sectionId);
        state.value = ProductDetailState.showSections;

        /// We are passing section as 0 here to log the data of first page after loading
        sendSalesBundleViewProductPageEvent(
          sectionIndex: 0,
          productName: product!.name,
          productCategory: product!.categoryId.toString(),
        );
      }
    }
  }

  // ignore: use_setters_to_change_properties
  void selectSection(ProductSectionWithInfo section) {
    selectedSection.value = section;
  }

  void sendSalesBundleViewProductPageEvent({
    required String productName,
    required String productCategory,
    required int sectionIndex,
  }) {
    int? pageType;
    switch (sections[sectionIndex].section.type) {
      case SectionType.salesPitch:
        // This event is called in product_sales_pitch_view_model instead of here to log content_type too
        pageType = null;
        break;
      case SectionType.performance:
        pageType = Analytics.analyticPerformanceReport;
        break;
      case SectionType.others:
        pageType = Analytics.analyticMultipleBullets;
        break;
      case SectionType.faqs:
        pageType = Analytics.analyticFAQs;
        break;
      default:
        pageType = null;
    }

    if (pageType != null) {
      final HashMap<String, dynamic> eventProperty = HashMap();
      eventProperty[Analytics.propertyPageName] = sections[sectionIndex].section.name;
      eventProperty[Analytics.propertyPageType] = pageType;
      eventProperty[Analytics.propertyProductName] = productName;
      eventProperty[Analytics.propertyProductCategory] = productCategory;
      eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage();
      eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
      eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
      analytics.sendEvent(Analytics.eventBundleViewProductPage, eventProperty);
    }
  }

  ProductSectionWithInfo? getSelectedSection(String? sectionId) {
    final List<ProductSectionWithInfo> selectedList =
        sections.where((element) => element.section.id.toString() == sectionId).toList();
    return (selectedList.isNotEmpty) ? selectedList[0] : sections[0];
  }

  int analyticsIsDefaultPage() => sections.indexOf(selectedSection.value!) == 0
      ? Analytics.analyticsDefaultPageID
      : Analytics.analyticsNotDefaultPageID;
}
