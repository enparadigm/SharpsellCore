import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:universal_html/html.dart';

class ProductPerformanceViewModel {
  final List<ProductBenefitInputData> originalList;
  final SmartsellDatabase db;
  final ProductSection productSection;
  final Product product;
  final Analytics analytics;
  final int analyticsIsDefaultPage;
  final HashMap<int, SelectedCategory> userSelection = HashMap();
  ProductPerformanceViewModel({
    required this.originalList,
    required this.db,
    required this.productSection,
    required this.product,
    required this.analytics,
    required this.analyticsIsDefaultPage,
  });
  void updateSelectedCategories({
    required ProductBenefitInputData data,
    required bool isSelected,
  }) {
    final categoryWithParams = data.categoryWithParams;
    final benefitWithParamsList = data.benefitsWithParams;
    final int categoryId = categoryWithParams.category.id;
    if (isSelected) {
      if (!userSelection.containsKey(categoryId)) {
        userSelection[categoryId] = SelectedCategory(categoryId);
        for (final ele in benefitWithParamsList) {
          updateSelectedBenefitsInCategory(
            categoryId: categoryId,
            benefitId: ele.benefit.id,
            isSelected: isSelected,
          );
        }
        for (final ele in categoryWithParams.params) {
          updateSelectedParamsInCategory(
            categoryId: categoryId,
            paramId: ele.id,
            isSelected: isSelected,
          );
        }
      }
    } else {
      userSelection.remove(categoryId);
    }
  }

  void updateSelectedBenefitsInCategory({
    required int categoryId,
    required int benefitId,
    required bool isSelected,
  }) {
    if (userSelection.containsKey(categoryId)) {
      final SelectedCategory prop = userSelection[categoryId]!;
      if (isSelected) {
        prop.benefitIds.add(benefitId);
      } else {
        prop.benefitIds.remove(benefitId);
      }
    }
  }

  void updateSelectedParamsInCategory({
    required int categoryId,
    required int paramId,
    required bool isSelected,
    VoidCallback? onSelectingMoreThanFour,
  }) {
    if (userSelection.containsKey(categoryId)) {
      final SelectedCategory prop = userSelection[categoryId]!;

      if (isSelected) {
        if (prop.paramIds.length >= 4) {
          onSelectingMoreThanFour?.call();
          return;
        }
        prop.paramIds.add(paramId);
      } else {
        prop.paramIds.remove(paramId);
      }
    }
  }

  String? getErrorIfAny() {
    if (userSelection.isEmpty) {
      return 'Please select at least one section';
    }
    for (final selectedCategory in userSelection.values) {
      if (selectedCategory.benefitIds.isEmpty) {
        return 'Please select proper values';
      }
      if (selectedCategory.paramIds.isEmpty) {
        return 'Please select proper values';
      }
      if (selectedCategory.paramIds.length > 4) {
        return 'Please select maximum 4 columns';
      }
    }
    return null;
  }

  List<ProductBenefitInputData> getSelectedInput() {
    final List<ProductBenefitInputData> res = [];
    for (final element in originalList) {
      final int categoryId = element.categoryWithParams.category.id;
      if (userSelection.containsKey(categoryId)) {
        final SelectedCategory selectedCategory = userSelection[categoryId]!;
        final category = element.categoryWithParams.withFilteredParams(
          selectedCategory.paramIds,
        );
        final benefits = element.benefitsWithParams
            .where((e) => selectedCategory.benefitIds.contains(e.benefit.id))
            .map((e) => e.withFilteredParams(selectedCategory.paramIds))
            .toList();
        res.add(ProductBenefitInputData(
          categoryWithParams: category,
          benefitsWithParams: benefits,
        ),);
      }
    }
    return res;
  }

  Future<ProductBulletMultiple?> getAboutCompanyPage() async {
    return db.productsDao.getAboutCompanyPage(sectionId: productSection.id);
  }

  bool isBenefitSelected({
    required int benefitId,
    required int categoryId,
  }) {
    final SelectedCategory? selectedCategory = userSelection[categoryId];
    if (selectedCategory != null) {
      return selectedCategory.benefitIds.contains(benefitId);
    }
    return false;
  }

  bool isParamSelected({
    required int paramId,
    required int categoryId,
  }) {
    final SelectedCategory? selectedCategory = userSelection[categoryId];
    if (selectedCategory != null) {
      return selectedCategory.paramIds.contains(paramId);
    }
    return false;
  }
}
