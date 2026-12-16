import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell_design_library/app/app.dart';

class HeadingWithSearch extends StatelessWidget {
  final bool isSearching;
  final bool isInitState;

  const HeadingWithSearch({Key? key, required this.isSearching, this.isInitState = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.select((HomeViewModel model) => model);
    return Container(
      key: ValueKey(context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).name),
      padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing12, vertical: SmartsellSpacingConstants.spacing12),
      decoration: BoxDecoration(
        color: context.theme.white,
        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
        border: Border.all(
          color: context.theme.grey2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerWidget(
            isLoading: isInitState,
            baseColor: context.theme.backgroundGreyDeprecated,
            child: Text(
              context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading,
              maxLines: 2,
              style: context.theme.textTheme.heading2Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing4),
          ShimmerWidget(
            isLoading: isInitState,
            baseColor: context.theme.backgroundGreyDeprecated,
            child: Text(
              context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).description,
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          Row(
            children: [
              Expanded(
                child: ShimmerWidget(
                  isLoading: isInitState,
                  baseColor: context.theme.backgroundGreyDeprecated,
                  child: AppSearchBar(
                    controller: homeViewModel.productSearchController,
                    hintText: context.homeScreenWidgetInfo
                        .getWidgetInfo(WidgetName.product_bundle)
                        .hint,
                    autofocus: isSearching,
                    onTextChanged: (value) => homeViewModel.searchProduct(value),
                    onClear: () => homeViewModel.clearSearch(context),
                  ),
                ),
              ),
              SizedBox(width: SmartsellSpacingConstants.spacing8),
              ShimmerWidget(
                isLoading: isInitState,
                baseColor: context.theme.brandSecondaryLight,
                highlightColor: context.theme.backgroundGreyDeprecated,
                child: SharpsellButton(
                  label: 'See All',
                  hierarchy: ButtonHierarchy.filled,
                  onPressed: () {
                    if (!SharpsellPreference().getIsDummyHome) {
                      homeViewModel.sendSaleBundlePageVisitEvent(
                        isFromHomeScreenSeeAllButton: true,
                      );
                      RouterCommands.pushProductBundle(context);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
