import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';

enum ProdFaqState { empty, emptyOnSearch, showList }

class MfProductFaqViewModel {
  List<FAQ> originalFaqs;
  final Analytics analytics;
  final String productName;
  final String productCategory;
  final String productSubCategory;
  final String pageName;
  final int analyticsIsDefaultPage;
  final searchQuery = BehaviorSubject<String>();

  ValueNotifier<List<FAQ>> faqsToDisplay = ValueNotifier([]);
  ValueNotifier<ProdFaqState> state = ValueNotifier(ProdFaqState.empty);

  MfProductFaqViewModel({
    required this.originalFaqs,
    required this.analytics,
    required this.productName,
    required this.productCategory,
    required this.productSubCategory,
    required this.pageName,
    required this.analyticsIsDefaultPage,
  }) {
    if (originalFaqs.isEmpty) {
      state = ValueNotifier(ProdFaqState.empty);
    } else {
      final List<FAQ> list = _filterData("");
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

  List<FAQ> _filterData(String? query) {
    final List<FAQ> res = [];
    if (query != null && query.length >= 2) {
      for (final FAQ faq in originalFaqs) {
        if (faq.question.containsIgnoreCase(query)) {
          res.add(faq);
        }
      }
    } else {
      res.addAll(originalFaqs);
    }
    return res;
  }

  void _pushDataToUi(List<FAQ> faqs) {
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

  String get query => searchQuery.hasValue && searchQuery.value.length >= 2
      ? searchQuery.value
      : "";
}
