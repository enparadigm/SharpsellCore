import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/home/home_page/product_search_delegate.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum MfProductsPageState { init, empty, showList }

class MfProductsViewModel implements ProductSearchDelegate {
  // region Property Declaration

  final ValueNotifier<MfProductsPageState> _state =
      ValueNotifier(MfProductsPageState.init);
  final ValueNotifier<List<Fund>> _dataToDisplay = ValueNotifier([]);
  final ValueNotifier<Map<String, List<String>>> categoriesMap =
      ValueNotifier({});
  final ValueNotifier<String?> _selectedCategory = ValueNotifier(null);
  final ValueNotifier<String?> _selectedSubCategory = ValueNotifier(null);
  final _searchQuery = BehaviorSubject<String>();
  final TextEditingController searchController = TextEditingController();
  String errorMsg = "";

  MfProductsViewModel() {
    _searchQuery
        .debounce((_) => TimerStream(true, const Duration(milliseconds: 250)))
        .switchMap((query) async* {
      yield _filterData();
    }).listen((dataToDisplay) async {
      _pushDataToUI(await dataToDisplay);
    });
  }

  Future<void> loadProductsData() async {
    await loadCategories();
    await _filterData();
  }

  Future<void> updateSelectedCategory(
      {required String category, required BuildContext context}) async {
    _selectedCategory.value = category;
    if (!await SharpsellApiService().isInternetConnected()) {
      _state.value = MfProductsPageState.empty;
      ToastNew.showNoInternetToast(context: context);
      return;
    }
    await _filterData();
  }

  Future<void> updateSubSelectedCategory(
      {required String subCategory, required BuildContext context}) async {
    _selectedSubCategory.value = subCategory;
    if (!await SharpsellApiService().isInternetConnected()) {
      _state.value = MfProductsPageState.empty;
      ToastNew.showNoInternetToast(context: context);
      return;
    }
    await _filterData();
  }

  List<String> getCategories() {
    List<String> catList = categoriesMap.value.keys.toList();
    List<String> sortedList = [];
    sortedList.add("All");
    catList.remove("All");
    sortedList.addAll(catList);
    return sortedList;
  }

  void _pushDataToUI(List<Fund> dataToDisplay) {
    _dataToDisplay.value = List.from(dataToDisplay);
    _state.value = MfProductsPageState.showList;
  }

  Future<void> loadCategories() async {
    
    final CategoryResponse jsonResponse =
        await SharpsellApiService().restClient.getFundCategory();
    // Ensure the data is of the correct type before casting
    if (jsonResponse.isSuccess) {
      final data = jsonResponse.data! as Map<String, dynamic>;

      // Check that each value in the map is a List<String>
      Set<String> values = {};
      final Map<String, List<String>> map = data.map((key, value) {
        if (value is List) {
          values.addAll(value.map((e) => e.toString()).toList());
          return MapEntry(key, List<String>.from(value));
        } else {
          throw Exception('Invalid data format for key: $key');
        }
      });
      if (map.isNotEmpty) {
        map["All"] = values.toList();
      }
      categoriesMap.value = map;
    } else {
      categoriesMap.value = {};
    }
  }

  Future<List<Fund>> _filterData() async {
    errorMsg = "";
    List<Fund> res = [];
    _state.value = MfProductsPageState.init;

    String category = selectedCategoryId.value ?? "";
    category = category == "All" ? "" : category;

    String subCategory = selectedSubCategoryId.value ?? "";
    subCategory = subCategory == "All" ? "" : subCategory;

    final FundListResponse fundListResponse = await SharpsellApiService()
        .restClient
        .getFundList(
            category: category, subCategory: subCategory, query: query);
    if (fundListResponse.isSuccess) {
      res.addAll(fundListResponse.data!.funds);
      _dataToDisplay.value = res;
      _state.value = MfProductsPageState.showList;
      return res;
    } else {
      _dataToDisplay.value = res;
      errorMsg = fundListResponse.message ?? "";
      _state.value = MfProductsPageState.empty;
      return res;
    }
  }

  void search(String query) {
    _searchQuery.add(query);
  }

  void resetSearch(BuildContext context, {bool isFromHome = false}) {
    searchController.clear();
    _searchQuery.value = "";
  }

  ValueNotifier<MfProductsPageState> get state => _state;

  ValueNotifier<List<Fund>> get dataToDisplay => _dataToDisplay;

  ValueNotifier<String?> get selectedCategoryId => _selectedCategory;

  ValueNotifier<String?> get selectedSubCategoryId => _selectedSubCategory;

  String get query => _searchQuery.hasValue ? _searchQuery.value : "";

  // TextEditingController get searchController => searchController;

  List<String> getSubCategories() {
    List<String> subCategories =
        categoriesMap.value[selectedCategoryId.value ?? ""] ?? [];
    if (subCategories.isNotEmpty && !subCategories.contains("All")) {
      subCategories.insert(0, "All");
    }
    return subCategories;
  }

  void sendSbClickEvent(BuildContext context) {
    MFSalesBundleAnalytics(context.analytics).sendSbClick(
      clickSource: SbClickSource.list,
      sbViaSource: SbViaSource.home,
      category: selectedCategoryId.value ?? "",
      subCategory: selectedSubCategoryId.value ?? "",
    );
  }

  void sendSbProductClick({
    required BuildContext context,
    required String category,
    required String subCategory,
    required SbClickSource clickSource,
    required String productName,
  }) {
    MFSalesBundleAnalytics(context.analytics).sendSbProductClick(
      category: selectedCategoryId.value ?? "",
      subCategory: selectedSubCategoryId.value ?? "",
      clickSource: SbClickSource.list,
      productName: productName,
    );
  }
}
