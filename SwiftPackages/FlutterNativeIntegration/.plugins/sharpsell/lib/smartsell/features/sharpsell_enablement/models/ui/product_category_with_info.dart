import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ProductCategoryWithInfo {
  final ProductCategory category;
  final List<Product> products;

  ProductCategoryWithInfo({
    required this.category,
    required this.products,
  });

  ProductCategoryWithInfo copyWithFilteredList({
    required List<Product> filteredProducts,
  }) {
    return ProductCategoryWithInfo(
      category: category,
      products: filteredProducts,
    );
  }
}
