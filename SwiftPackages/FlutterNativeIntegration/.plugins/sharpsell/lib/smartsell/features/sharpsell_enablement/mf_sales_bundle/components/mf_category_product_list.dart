import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/search_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/models/mf_products_view_model.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';

class MfCategoryProductList extends StatelessWidget {
  final VoidCallback onClickSeeAll;
  final bool isFromSearch;

  const MfCategoryProductList({
    Key? key,
    required this.onClickSeeAll,
    this.isFromSearch = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((MfProductsViewModel model) => model);
    return ValueListenableBuilder<MfProductsPageState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        return ValueListenableBuilder<List<Fund>>(
          valueListenable: viewModel.dataToDisplay,
          builder: (_, dataToDisplay, __) {
            if (state == MfProductsPageState.init) {
              return const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularLoader(),
                ],
              );
            }
            if (dataToDisplay.isEmpty || state == MfProductsPageState.empty) {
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
                              errorImage: 'assets/images/mf_no_content.svg',
                              errorHeading: 'No results found!',
                              errorSubHeading:
                                  'We’re sorry, we did’t find any results for your search. Try a different keyword or browse the list',
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing8),
                          if (viewModel.query.isNotEmpty)
                            SharpsellButton(
                              label: 'See All',
                              hierarchy: ButtonHierarchy.filled,
                              onPressed: onClickSeeAll,
                            ),
                          SizedBox(height: SmartsellSpacingConstants.spacing16),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            return ColoredBox(
              color: context.theme.white,
              child: _MfProductList(
                list: dataToDisplay,
                query: viewModel.query,
                vm: viewModel,
                isFromSearch: isFromSearch,
              ),
            );
          },
        );
      },
    );
  }
}

class _MfProductList extends StatelessWidget {
  final List<Fund> list;
  final String query;
  final MfProductsViewModel vm;
  final bool isFromSearch;

  const _MfProductList({
    Key? key,
    required this.list,
    required this.query,
    required this.vm,
    required this.isFromSearch,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int productCount = list.whereType<Fund>().length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (query.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants.spacing16,
              bottom: SmartsellSpacingConstants.spacing6,
            ),
            child: Text(
              "$productCount ${productCount > 1 ? "results" : "result"} found",
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing2,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraint) {
              return ListView.separated(
                padding: EdgeInsets.only(
                  left: SmartsellSpacingConstants.spacing16,
                  right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                      ? constraint.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                      : SmartsellSpacingConstants.spacing16,
                  bottom: SmartsellSpacingConstants.spacing8,
                  top: SmartsellSpacingConstants.spacing2,
                ),
                itemCount: list.length,
                separatorBuilder: (context, index) {
                  return SizedBox(height: SmartsellSpacingConstants.spacing8);
                },
                itemBuilder: (context, index) {
                  return _getProductItem(
                    context: context,
                    fund: list[index],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _getProductItem({
    required BuildContext context,
    required Fund fund,
  }) {
    return InkWell(
      onTap: () {
        vm.sendSbProductClick(
          context: context,
          clickSource: SbClickSource.list,
          category: fund.fundCategory,
          subCategory: fund.subCategory,
          productName: fund.fundName,
        );
        //Navigate to product detail view
        RouterCommands.pushMfProductDetails(
          context: context,
          fundId: fund.fundId.toString(),
          fundName: fund.fundName,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing16,
          vertical: SmartsellSpacingConstants.spacing12,
        ),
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
              fund.fundName,
              query,
            ),
            style: context.theme.textTheme.heading4Dark,
          ),
        ),
      ),
    );
  }
}
