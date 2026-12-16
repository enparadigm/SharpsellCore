import 'package:flutter/material.dart';

/// Abstraction over product-list view models consumed by [HomeViewModel].
///
/// Both [ProductsViewModel] (sales bundle) and [MfProductsViewModel]
/// (MF sales bundle) implement this interface so that the home layer
/// does not depend on concrete enablement classes.
abstract class ProductSearchDelegate {
  /// The [TextEditingController] backing the search field on the home screen.
  TextEditingController get searchController;

  /// Loads (or reloads) the full product catalogue from the data source.
  Future<void> loadProductsData();

  /// Triggers a debounced search with the given [query].
  void search(String query);

  /// Clears the current search and resets the product list.
  ///
  /// [isFromHome] indicates the reset was triggered from the home screen
  /// (as opposed to the dedicated product-bundle page).
  void resetSearch(BuildContext context, {bool isFromHome = false});
}
