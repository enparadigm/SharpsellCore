import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/deeplink_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum DPEProductListStatus { loading, fail, showProducts, empty }

class DPEProductListViewModel extends ChangeNotifier {
  final RestClient api;
  final SharpsellPreference pref;
  final Analytics analytics;
  String productId = "";
  ValueNotifier<DPEProductListStatus> state =
      ValueNotifier(DPEProductListStatus.loading);
  Map<String, dynamic> categoryProductList = {};

  ProductData? response;

  DPEProductListViewModel({
    required this.api,
    required this.pref,
    required this.analytics,
    this.productId = "",
  });

  Future<void> getDPEProductListResponse() async {
    Map<String, dynamic>? data = SharpsellPreference().getDPEProductInfo();
    if (data != null) {
      response = ProductData.fromJson(data);
      for (int i = 0; i < response!.productFeaturesList!.length; i++) {
        ProductFeatures features = response!.productFeaturesList![i];
        if (categoryProductList.containsKey(features.category)) {
          List<ProductFeatures> list =
              categoryProductList[features.category] as List<ProductFeatures>;
          list.add(features);
          categoryProductList[features.category] = list;
        } else {
          List<ProductFeatures> list = [];
          list.add(features);
          categoryProductList[features.category] = list;
        }
      }
    }

    state.value = DPEProductListStatus.showProducts;
  }
}
