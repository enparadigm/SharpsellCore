import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/home/home_page/product_search_delegate.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

enum ProductsPageState { init, empty, showList }

class ProductsViewModel implements ProductSearchDelegate {
  final SmartsellDatabase db;
  final Analytics analytics;

  final ValueNotifier<ProductsPageState> _state = ValueNotifier(ProductsPageState.init);
  final ValueNotifier<List<ProductCategoryWithInfo>> _dataToDisplay = ValueNotifier([]);
  final ValueNotifier<ProductCategory?> _selectedCategory = ValueNotifier(null);
  LinkedHashMap<int, ProductCategoryWithInfo> _originalData = LinkedHashMap();
  List<ProductCategoryWithInfo> _dataForSelectedCategory = [];
  final _searchQuery = BehaviorSubject<String>();
  final TextEditingController _searchController = TextEditingController();

  ProductsViewModel({
    required this.db,
    required this.analytics,
  }) {
    _searchQuery.debounce((_) => TimerStream(true, const Duration(milliseconds: 250))).switchMap((query) async* {
      yield _filterData(query);
    }).listen((dataToDisplay) {
      _pushDataToUI(dataToDisplay);
    });
  }

  void _prepareDataForSelectedCategory() {
    final List<ProductCategoryWithInfo> res = [];
    final ProductCategory? selectedCategory = _selectedCategory.value;
    if (selectedCategory == null || selectedCategory.id == ProductCategory.dummyAll().id) {
      for (final element in _originalData.values) {
        res.add(element);
      }
    } else {
      final ProductCategoryWithInfo obj = _originalData[selectedCategory.id]!;
      res.add(obj);
    }
    _dataForSelectedCategory = res;
  }

  void _pushDataToUI(List<ProductCategoryWithInfo> dataToDisplay) {
    _dataToDisplay.value = List.from(dataToDisplay);
    _state.value = ProductsPageState.showList;
  }

  List<ProductCategoryWithInfo> _filterData(String? query) {
    List<ProductCategoryWithInfo> res = [];
    if (query == null || query.trim().length < 2) {
      res = _dataForSelectedCategory;
    } else {
      for (final category in _dataForSelectedCategory) {
        final List<Product> products = [];
        for (final product in category.products) {
          if (product.name.containsIgnoreCase(query)) {
            products.add(product);
          }
        }
        if (products.isNotEmpty) {
          res.add(category.copyWithFilteredList(filteredProducts: products));
        }
      }
    }
    return res;
  }

  Future<void> loadProductsData() async {
    _originalData = await db.productsDao.getAllCategoriesWithProducts();
    if (_originalData.isEmpty) {
      _state.value = ProductsPageState.empty;
    } else {
      _prepareDataForSelectedCategory();
      _pushDataToUI(_dataForSelectedCategory);
    }
  }

  void updateSelectedCategoryId(BuildContext context, ProductCategory category,
      {bool isFromHome = false}) {
    _selectedCategory.value = category;
    _prepareDataForSelectedCategory();
    _pushDataToUI(
      _filterData(_searchQuery.hasValue ? _searchQuery.value : null),
    );
    final path = GoRouterState.of(context).uri.path;
    if (!path.contains(AppRouter.productDetails) &&
        path.contains(AppRouter.productBundle)) {
      if (isFromHome) {
        AppRouter().router.pushNamed(AppRouter.productBundle,
            pathParameters: {AppRouter.bundleCategoryId: category.id.toString()});
      } else {
        AppRouter().router.replaceNamed(
          AppRouter.productBundle,
          pathParameters: {AppRouter.bundleCategoryId: category.id.toString()},
          extra: const SkipPluginSync(),
        );
      }
    }
  }

  void search(String query) {
    _searchQuery.add(query);
  }

  void resetSearch(BuildContext context, {bool isFromHome = false}) {
    _searchController.text = "";
    _searchQuery.value = "";
    updateSelectedCategoryId(context, ProductCategory.dummyAll(), isFromHome: isFromHome);
  }

  List<ProductCategory> getCategories() {
    final List<ProductCategory> res = [];
    if (_originalData.values.map((e) => e.category).toList().isNotEmpty) {
      final ProductCategory dummyAll = ProductCategory.dummyAll();
      res.add(dummyAll);
    }
    res.addAll(_originalData.values.map((e) => e.category).toList());
    return res;
  }

  List<dynamic> getDataToDisplay() {
    final List<dynamic> res = [];
    for (final element in _dataToDisplay.value) {
      res.add(element.category);
      res.addAll(element.products);
    }
    return res;
  }

  LinkedHashMap<int, ProductCategoryWithInfo> get originalData => _originalData;

  ValueNotifier<ProductsPageState> get state => _state;

  ValueNotifier<List<ProductCategoryWithInfo>> get dataToDisplay => _dataToDisplay;

  ValueNotifier<ProductCategory?> get selectedCategoryId => _selectedCategory;

  String get query => _searchQuery.hasValue && _searchQuery.value.length >= 2 ? _searchQuery.value : "";

  TextEditingController get searchController => _searchController;
}
