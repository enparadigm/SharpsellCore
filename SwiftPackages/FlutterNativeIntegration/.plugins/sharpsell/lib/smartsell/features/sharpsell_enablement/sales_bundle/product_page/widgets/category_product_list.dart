import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/search_helper.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/product_category_with_info.dart';
import 'package:sharpsell/standard_components/utility.dart';

class CategoryProductList extends StatelessWidget {
  final VoidCallback onClickSeeAll;
  final Analytics analytics;
  final bool isFromSearch;

  const CategoryProductList({
    Key? key,
    required this.onClickSeeAll,
    required this.analytics,
    this.isFromSearch = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((ProductsViewModel model) => model);
    return ValueListenableBuilder<List<ProductCategoryWithInfo>>(
      valueListenable: viewModel.dataToDisplay,
      builder: (_, dataToDisplay, __) {
        final List<dynamic> list = viewModel.getDataToDisplay();
        if (list.isEmpty) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                color: context.theme.white,
                alignment: Alignment.center,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        color: context.theme.white,
                        alignment: Alignment.center,
                        child: const EmptyStateWidget(
                          errorImage: 'assets/images/no_content.svg',
                          errorHeading: 'No Results found!',
                          errorSubHeading:
                              'We’re sorry, we did’t find any results for your search. Try a different keyword or browse the list',
                        ),
                      ),
                      SizedBox(height: SmartsellSpacingConstants.spacing8),
                      if (viewModel.query.isNotEmpty)
                        Center(
                          child: SharpsellButton(
                            label: 'See All',
                            hierarchy: ButtonHierarchy.filled,
                            onPressed: onClickSeeAll,
                          ),
                        ),
                      SizedBox(height: SmartsellSpacingConstants.spacing16),
                    ],
                  ),
                ),
              );
            },
          );
        }
        return _CategoryProductList(
          list: viewModel.getDataToDisplay(),
          query: viewModel.query,
          vm: viewModel,
          analytics: analytics,
          isFromSearch: isFromSearch,
        );
      },
    );
  }
}

class _CategoryProductList extends StatelessWidget {
  final List<dynamic> list;
  final String query;
  final ProductsViewModel vm;
  final Analytics analytics;
  final bool isFromSearch;

  const _CategoryProductList({
    Key? key,
    required this.list,
    required this.query,
    required this.vm,
    required this.analytics,
    required this.isFromSearch,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int productCount = list.whereType<Product>().length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (query.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants.spacing16,
              top: SmartsellSpacingConstants.spacing12,
              bottom: SmartsellSpacingConstants.spacing16,
            ),
            child: Text(
              "$productCount ${productCount > 1 ? "results" : "result"} found",
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing12,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraint) {
              return ListView.separated(
                padding: EdgeInsets.only(
                  left: SmartsellSpacingConstants.spacing16,
                  right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraint.maxWidth - SmartsellSpacingConstants.maxWidthConstant : SmartsellSpacingConstants().l3,
                  bottom: SmartsellSpacingConstants.spacing8,
                ),
                itemCount: list.length,
                separatorBuilder: (context, index) {
                  final dynamic obj = list[index];
                  if (obj is ProductCategory) {
                    return SizedBox(height: SmartsellSpacingConstants.spacing8);
                  } else if (obj is Product) {
                    return SizedBox(height: SmartsellSpacingConstants.spacing24);
                  }
                  return const SizedBox();
                },
                itemBuilder: (context, index) {
                  final dynamic obj = list[index];
                  if (obj is ProductCategory) {
                    return _getTitle(context, obj);
                  } else if (obj is Product) {
                    return _getProductItem(
                      context: context,
                      product: obj,
                      category: vm.originalData[obj.categoryId]!.category,
                    );
                  }
                  return const SizedBox();
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _getTitle(BuildContext context, ProductCategory category) {
    return Text(
      category.name,
      style: context.theme.textTheme.heading5Dark,
    );
  }

  Widget _getProductItem({
    required BuildContext context,
    required ProductCategory category,
    required Product product,
  }) {
    return InkWell(
      onTap: () {
        //Send Firebase analytics event
        bool isSearchResult = false;
        if (query.isNotEmpty || isFromSearch) {
          isSearchResult = true;
        }
        _sendSaleBundlePageVisitEvent(
          isFromSearchResult: isSearchResult,
          productName: product.name,
        );
        //Navigate to product detail view
        RouterCommands.pushProductDetails(
          context: context,
          product: product,
          category: category,
          sectionId: "-1",
          extra: const SkipPluginSync(),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing16, vertical: SmartsellSpacingConstants.spacing12,),
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: const BorderRadius.all(Radius.circular(4.0)),
          boxShadow: [
            BoxShadow(
              color: context.theme.black.withOpacity(0.16),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: RichText(
          text: TextSpan(
            children: SearchHelper.highlightOccurrences(
              context,
              product.name,
              query,
            ),
            style: context.theme.textTheme.heading4Dark,
          ),
        ),
      ),
    );
  }

  void _sendSaleBundlePageVisitEvent({
    required bool isFromSearchResult,
    required String productName,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertySource] = isFromSearchResult
        ? Analytics.analyticSalesBundleProductSearchClick
        : Analytics.analyticSalesBundleProductClick;
    eventProperty[Analytics.propertyProductName] = productName;
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventBundleViewProduct, eventProperty);
  }
}
