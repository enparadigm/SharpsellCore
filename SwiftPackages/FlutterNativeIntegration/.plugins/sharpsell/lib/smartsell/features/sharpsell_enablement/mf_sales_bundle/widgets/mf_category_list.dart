import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/models/mf_products_view_model.dart';

class MfCategoryList extends StatelessWidget {
  final List<String> subCategories;
  ScrollController scrollController = ScrollController();

  MfCategoryList(this.subCategories, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((MfProductsViewModel model) => model);
    return ValueListenableBuilder<String?>(
      valueListenable: viewModel.selectedSubCategoryId,
      builder: (_, selectedSubCategory, __) {
        selectedSubCategory ??= subCategories[0];
        return SizedBox(
          height: 32,
          child: ListView.separated(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: subCategories.length,
            //padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
            separatorBuilder: (context, index) {
              return const SizedBox(width: 6);
            },
            itemBuilder: (context, index) {
              final String subCategory = subCategories[index];
              final bool isSelected = selectedSubCategory == subCategory;
              return LegacyChipComponent(
                onPressed: () {
                  viewModel.updateSubSelectedCategory(subCategory: subCategory, context: context);
                },
                primary: isSelected
                    ? context.theme.brandSecondaryLight
                    : context.theme.white,
                side: BorderSide(color: context.theme.brandSecondaryLight),
                text: subCategory,
                textStyle: isSelected
                    ? context.theme.textTheme.heading3Light
                    : context.theme.textTheme.heading4Dark
                        .copyWith(color: context.theme.brandPrimaryLight),
              );
            },
          ),
        );
      },
    );
  }
}
