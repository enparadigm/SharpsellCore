import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/presentation_category.dart';

class PresentationCategoryList extends StatelessWidget {
  final List<PresentationCategory> categories;
  ScrollController scrollController = ScrollController();

  PresentationCategoryList(this.categories, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((InputViewModel model) => model);
    return ValueListenableBuilder<PresentationCategory?>(
      valueListenable: viewModel.selectedCategoryId,
      builder: (_, selectedCategory, __) {
        selectedCategory ??= categories[0];
        return SizedBox(
          height:  32,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
            controller: scrollController,
            scrollDirection:  Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) {
              return const SizedBox(width: 6);
            },
            itemBuilder: (context, index) {
              final PresentationCategory category = categories[index];
              final bool isSelected = selectedCategory?.id == category.id;
              return LegacyChipComponent(
                onPressed: () {
                  // when category is changed, isLoadingFirstTime becomes false
                  viewModel.isLoadingFirstTime = false;
                  viewModel.updateSelectedCategoryId(category);
                },
                primary: isSelected
                    ? context.theme.brandSecondaryLight
                    : context.theme.white,
                side: BorderSide(color: context.theme.brandSecondaryLight),
                text: category.name,
                textLeftAlign: true,
                textStyle: isSelected
                    ? context.theme.textTheme.heading3Light
                    : context.theme.textTheme.heading4Light.copyWith(color: context.theme.brandSecondaryLight),
              );
            },
          ),
        );
      },
    );
  }
}
