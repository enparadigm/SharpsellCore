import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum ProdFaqState { empty, emptyOnSearch, showList }

class ProductFaqViewModel {
  List<ProductFAQ> originalFaqs;
  final Analytics analytics;
  final String productName;
  final String productCategory;
  final String pageName;
  final int analyticsIsDefaultPage;
  final searchQuery = BehaviorSubject<String>();


  ValueNotifier<List<ProductFAQ>> faqsToDisplay = ValueNotifier([]);
  ValueNotifier<ProdFaqState> state = ValueNotifier(ProdFaqState.empty);

  ProductFaqViewModel({
    required this.originalFaqs,
    required this.analytics,
    required this.productName,
    required this.productCategory,
    required this.pageName,
    required this.analyticsIsDefaultPage,
  }) {
    if (originalFaqs.isEmpty) {
      state = ValueNotifier(ProdFaqState.empty);
    } else {
      final List<ProductFAQ> list = _filterData("");
      _pushDataToUi(list);
    }
    searchQuery
        .debounce((_) => TimerStream(true, const Duration(milliseconds: 250)))
        .switchMap((query) async* {
      yield _filterData(query);
    }).listen((dataToDisplay) {
      _pushDataToUi(dataToDisplay);
    });
  }

  List<ProductFAQ> _filterData(String? query) {
    final List<ProductFAQ> res = [];
    if (query != null && query.length >= 2) {
      for (final ProductFAQ faq in originalFaqs) {
        if (faq.question.containsIgnoreCase(query)) {
          res.add(faq);
        }
      }
    } else {
      res.addAll(originalFaqs);
    }
    return res;
  }

  void _pushDataToUi(List<ProductFAQ> faqs) {
    if (faqs.isEmpty) {
      state.value = ProdFaqState.emptyOnSearch;
    } else {
      faqsToDisplay.value = faqs;
      state.value = ProdFaqState.showList;
    }
  }

  void search(String query) {
    searchQuery.add(query);
  }

  void sendSalesBundleShareProductPageEvent({
    required int pageType,
    required int shareQuestionId,
    required String shareSource,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = pageType;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyQuestionId] = shareQuestionId;
    eventProperty[Analytics.propertyContentType] = Analytics.analyticFAQs;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyShareContentSource] = shareSource;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleShare, eventProperty);
  }

  void sendSalesBundleShareViaAppsEvent({
    required int pageType,
    required int shareQuestionId,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPageName] = pageName;
    eventProperty[Analytics.propertyPageType] = pageType;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyProductCategory] = productCategory;
    eventProperty[Analytics.propertyQuestionId] = shareQuestionId;
    eventProperty[Analytics.propertyContentType] = Analytics.analyticFAQs;
    eventProperty[Analytics.propertyPageIsDefault] = analyticsIsDefaultPage;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleIntentShareViaApps, eventProperty);
  }

  String get query => searchQuery.hasValue && searchQuery.value.length >= 2
      ? searchQuery.value
      : "";
}
