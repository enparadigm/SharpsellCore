// ignore_for_file: argument_type_not_assignable, for_in_of_invalid_type
import 'dart:collection';
import 'dart:convert';

import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ProductBenefitInputData {
  final ProductBenefitCategoryWithParams categoryWithParams;
  final List<ProductBenefitWithParams> benefitsWithParams;

  ProductBenefitInputData({
    required this.categoryWithParams,
    required this.benefitsWithParams,
  });
}

class ProductBenefitCategoryWithParams {
  final ProductBenefitCategory category;
  late final List<Param> params;
  late bool isSharable;
  String? shareTxt;

  ProductBenefitCategoryWithParams(this.category) {
    params = [];
    isSharable = category.isSharable;

    if (category.parametersList != null) {
      final parameters = jsonDecode(category.parametersList!);
      for (final key in parameters.keys) {
        final Param? param = Param.createParam(
            parameters.keys.toList().indexOf(key), parameters[key]);
        if (param != null) params.add(param);
      }
    }
  }

  ProductBenefitCategoryWithParams.withParams({
    required this.category,
    required this.params,
    required this.isSharable,
    this.shareTxt,
  });

  ProductBenefitCategoryWithParams withFilteredParams(HashSet paramIds) {
    final List<Param> filteredParams = [];
    for (final ele in params) {
      if (paramIds.contains(ele.id)) {
        filteredParams.add(ele);
      }
    }
    return ProductBenefitCategoryWithParams.withParams(
        category: category,
        params: filteredParams,
        isSharable: category.isSharable,
        shareTxt: category.shareText);
  }
}

class ProductBenefitWithParams {
  final ProductBenefit benefit;
  late final List<Param> params;

  ProductBenefitWithParams(this.benefit) {
    params = [];

    if (benefit.parameterValuesList != null) {
      final parameters = jsonDecode(benefit.parameterValuesList!);
      for (final key in parameters.keys) {
        final Param? param = Param.createParam(
            parameters.keys.toList().indexOf(key), parameters[key]);
        if (param != null) params.add(param);
      }
    }
  }

  ProductBenefitWithParams.withParams({
    required this.benefit,
    required this.params,
  });

  ProductBenefitWithParams withFilteredParams(HashSet paramIds) {
    final List<Param> filteredParams = [];
    for (final ele in params) {
      if (paramIds.contains(ele.id)) {
        filteredParams.add(ele);
      }
    }
    return ProductBenefitWithParams.withParams(
      benefit: benefit,
      params: filteredParams,
    );
  }
}

class Param {
  final int id;
  final String value;

  Param({
    required this.id,
    required this.value,
  });

  static Param? createParam(int id, String? originalParam) {
    if (originalParam != null && originalParam.isNotEmpty) {
      return Param(id: id, value: originalParam);
    } else {
      return null;
    }
  }
}

class SelectedCategory {
  final int categoryId;
  final HashSet<int> paramIds = HashSet();
  final HashSet<int> benefitIds = HashSet();

  SelectedCategory(this.categoryId);
}

class StartEndIndex {
  final int start;
  final int end;

  StartEndIndex({
    required this.start,
    required this.end,
  });
}
