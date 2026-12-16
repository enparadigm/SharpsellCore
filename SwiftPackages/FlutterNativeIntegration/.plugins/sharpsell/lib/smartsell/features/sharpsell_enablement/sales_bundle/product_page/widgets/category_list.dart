import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/product_category.dart';
import 'package:sharpsell/standard_components/filter_chips_section_header.dart';

class CategoryList extends StatelessWidget {
  final List<ProductCategory> categories;
  ScrollController scrollController = ScrollController();

   CategoryList(this.categories, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((ProductsViewModel model) => model);
    return ValueListenableBuilder<ProductCategory?>(
      valueListenable: viewModel.selectedCategoryId,
      builder: (_, selectedCategory, __) {
        selectedCategory ??= categories[0];
        return StandardFilterChips(
          listItems: categories.map((e) => e.name).toList(),
          selected: selectedCategory.name,
          sectionClicked: (index) async {
            viewModel.updateSelectedCategoryId(context, categories[index]);
          },
        );
      },
    );
  }
}
