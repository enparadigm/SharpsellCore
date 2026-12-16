import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

class MfHeadingWithSearch extends StatelessWidget {
  final bool isSearching;
  final bool isInitState;
  final bool fromLandingScreen;
  final TabController? tabController;
  final TextEditingController? searchController;

  const MfHeadingWithSearch({
    Key? key,
    required this.isSearching,
    this.isInitState = false,
    this.fromLandingScreen = false,
    this.tabController,
    this.searchController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.select((HomeViewModel model) => model);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SmartsellSpacingConstants.spacing12,
        vertical: fromLandingScreen
            ? SmartsellSpacingConstants.spacing4
            : SmartsellSpacingConstants.spacing12,
      ),
      decoration: fromLandingScreen
          ? null
          : BoxDecoration(
              color: context.theme.white,
              borderRadius: const BorderRadius.all(Radius.circular(4.0)),
              border: Border.all(
                color: context.theme.grey2,
              ),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              gotoFundListing(viewModel: homeViewModel, context: context);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!fromLandingScreen)
                  ShimmerWidget(
                    isLoading: isInitState,
                    baseColor: context.theme.backgroundGreyDeprecated,
                    child: Text(
                      context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.mf_sales_bundle)
                          .heading,
                      maxLines: 2,
                      style: context.theme.textTheme.heading2Dark,
                    ),
                  ),
                if (!fromLandingScreen)
                  SizedBox(height: SmartsellSpacingConstants.spacing4),
                if (!fromLandingScreen)
                  ShimmerWidget(
                    isLoading: isInitState,
                    baseColor: context.theme.backgroundGreyDeprecated,
                    child: Text(
                      context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.mf_sales_bundle)
                          .description,
                      style: context.theme.textTheme.paragraph1Dark,
                    ),
                  ),
                if (!fromLandingScreen)
                  SizedBox(height: SmartsellSpacingConstants.spacing8),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: ShimmerWidget(
                  isLoading: isInitState,
                  baseColor: context.theme.backgroundGreyDeprecated,
                  child: SizedBox(
                    height: 40,
                    child: AppSearchBar(
                        onTextChanged: (value) {
                          return EasyDebounce.debounce('search-mf-product',
                              const Duration(milliseconds: 500), () async {
                            MFSalesBundleAnalytics(context.analytics)
                                .sendSbSearch(
                              viaSource: SbViaSource.home,
                            );
                            homeViewModel.mfProductSearchController.text = value;
                            homeViewModel.mfProductSearchController.selection =
                                TextSelection.fromPosition(
                              TextPosition(
                                offset: homeViewModel
                                    .mfProductSearchController.text.length,
                              ),
                            );
                            homeViewModel.searchMfProduct(
                              homeViewModel.mfProductSearchController.value.text,
                            );
                          });
                        },
                        onClear: () {
                          homeViewModel.mfProductSearchController.clear();
                          homeViewModel.searchMfProduct('');
                        },
                        controller: searchController ??
                            homeViewModel.mfProductSearchController,
                        hintText: context.homeScreenWidgetInfo
                            .getWidgetInfo(WidgetName.mf_sales_bundle)
                            .hint,
                      ),
                  ),
                ),
              ),
              if (!fromLandingScreen)
                SizedBox(width: SmartsellSpacingConstants.spacing8),
              if (!fromLandingScreen)
                ShimmerWidget(
                  isLoading: isInitState,
                  baseColor: context.theme.brandSecondaryLight,
                  highlightColor: context.theme.backgroundGreyDeprecated,
                  child: SharpsellButton(
                    label: 'See All',
                    hierarchy: ButtonHierarchy.filled,
                    onPressed: () {
                      gotoFundListing(
                        viewModel: homeViewModel,
                        context: context,
                      );
                    },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  //region Common Function
  void gotoFundListing({
    required HomeViewModel viewModel,
    required BuildContext context,
  }) {
    if (!SharpsellPreference().getIsDummyHome) {
      MFSalesBundleAnalytics(context.analytics).sendSbClick(
        clickSource: SbClickSource.home,
        sbViaSource: SbViaSource.home,
        category: "",
        subCategory: "",
      );
      RouterCommands.pushMfSalesBundle(context);
    }
  }
//endregion Common Function
}
