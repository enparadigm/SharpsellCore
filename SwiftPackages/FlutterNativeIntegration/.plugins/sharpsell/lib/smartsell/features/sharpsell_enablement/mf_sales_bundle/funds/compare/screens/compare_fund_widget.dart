import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_checkbox_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_expansion_card.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/compare/view_models/mf_compare_fund_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';


class CompareFundsWidget extends StatefulWidget {
  final MfProductDetailViewModel model;
  const CompareFundsWidget({Key? key, required this.model}) : super(key: key);

  @override
  State<CompareFundsWidget> createState() => _CompareFundsWidgetState();
}

class _CompareFundsWidgetState extends State<CompareFundsWidget> {

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) =>  widget.model.getFundListFromServer(context: context));
    context.read<MfProductDetailViewModel>().compareFundClick = () {
      FocusScope.of(context).unfocus();
      widget.model.validateAndCompareFunds(context: context);
    };
  }

  @override
  Widget build(BuildContext context) {
   return ValueListenableBuilder<MfCompareFundState>(
        valueListenable: widget.model.compareFundListState,
        builder: (_, state, __) {
          switch (state){
            case MfCompareFundState.loading:
              return Container();
            case MfCompareFundState.empty:
              return emptyStateView(context: context,
                heading: 'No data found',
                subHeading: 'We’re sorry, please come back later!',
              );
            case MfCompareFundState.showData:
              if (context.getBreakPoint == BreakPoint.mobile) {
                return Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 64),
                      child: getCompareFunds(context),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: EdgeInsets.only(
                          bottom: SmartsellSpacingConstants.spacing12,
                          left: SmartsellSpacingConstants.spacing12,
                          right: SmartsellSpacingConstants.spacing12,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: SharpsellButton(
                                label: "Compare",
                                hierarchy: ButtonHierarchy.filled,
                                leftIcon: Icon(Icons.compare_arrows),
                                onPressed: () {
                                  FocusScope.of(context).unfocus();
                                  widget.model.validateAndCompareFunds(context: context);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                );
              } else {
                return getCompareFunds(context);
              }
          }
        },
    );
  }

  // region Widget Declaration
  Widget getCompareFunds(BuildContext context){
    return  SingleChildScrollView(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants.spacing16,
              right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant : SmartsellSpacingConstants.spacing16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Select Parameters
                Padding(
                  padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing4),
                  child: SharpsellExpansionCard(
                    title: "Select Parameters",
                    isPrimaryHeadingColor: false,
                    isFullWidth: true,
                    child: Padding(
                      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: widget.model.compareFundParameters.length,
                            separatorBuilder: (context, index) {
                              return SizedBox(height: SmartsellSpacingConstants.spacing8);
                            },
                            itemBuilder: (context, index) {
                              return SharpsellCheckBoxText(
                                key: UniqueKey(),
                                onChanged: (value) {
                                  widget.model.compareFundParameters[index].isSelected = value;
                                },
                                initValue: widget.model.compareFundParameters[index].isSelected,
                                text: widget.model.compareFundParameters[index].item,
                                textStyle: context.theme.textTheme.heading4Dark,
                                padding: EdgeInsets.symmetric(
                                  horizontal: SmartsellSpacingConstants.spacing16,
                                  vertical: SmartsellSpacingConstants.spacing12,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing8),
                // Select Competitor Fund
                SharpsellExpansionCard(
                  title: '',
                  isInitiallyExpanded: true,
                  richTextHeading: RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Select Funds',
                          style: context.theme.textTheme.heading3Dark,
                        ),
                        TextSpan(
                          text: ' [ Minimum ${widget.model.performanceCompareConfigs?.comparisonMinProducts ?? 1} ]',
                          style: context.theme.textTheme.paragraph1Dark,
                        ),
                      ],
                    ),),
                  isPrimaryHeadingColor: false,
                  isFullWidth: true,
                  child: Padding(
                    padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Search bar
                        AppSearchBar(
                            onTextChanged: (searchText){
                              EasyDebounce.debounce('compare-fund-debounced', const Duration(milliseconds: 300), () => widget.model.searchFundsForCompare());
                            },
                            onClear: () {
                              widget.model.compareFundSearchController.clear();
                              widget.model.searchFundsForCompare();
                            },
                            controller: widget.model.compareFundSearchController,
                            hintText: 'Search for fund',
                          ),
                        SizedBox(height: SmartsellSpacingConstants.spacing8),
                        // List of Funds
                        ValueListenableBuilder<bool>(
                          valueListenable: widget.model.isCompareFundListUpdated,
                          builder: (_,isCompareFundUpdated,__) {
                            List<MFSelectedParameter> fundsList = widget.model.compareFunds;
                            if (widget.model.isCompareFundsSearching){
                              fundsList = widget.model.compareFundsSearchResult;
                            }
                            if (fundsList.isEmpty){
                              return emptyStateView(context: context,
                                heading: 'No product found',
                                subHeading: 'We’re sorry, we did’t find any results for your search.\nTry a different keyword.',
                              );
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Search result count text
                                if (widget.model.isCompareFundsSearching)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: SmartsellSpacingConstants.spacing12),
                                    child: Text(
                                      "Found '${fundsList.length}' Results ",
                                      style: context.theme.textTheme.paragraph3Dark,
                                    ),
                                  ),
                                // Select All or De select All
                                if (!widget.model.isCompareFundsSearching)
                                  SharpsellCheckBoxText(
                                    key: UniqueKey(),
                                    isSearching: widget.model.isCompareFundsSearching,
                                    searchQuery: widget.model.compareFundSearchController.text,
                                    onChanged: (selected) {
                                      widget.model.updateAllFundsSelection(isAllSelected: selected);
                                    },
                                    initValue: widget.model.isAllCompareFundsSelected,
                                    text: 'Select all',
                                    textStyle: context.theme.textTheme.heading4Dark,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: SmartsellSpacingConstants.spacing16,
                                      vertical: SmartsellSpacingConstants.spacing12,
                                    ),
                                  ),
                                SizedBox(height: SmartsellSpacingConstants.spacing8),
                                // List of Funds check boxes
                                ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: fundsList.length,
                                  separatorBuilder: (context, index) {
                                    return SizedBox(height: SmartsellSpacingConstants.spacing8);
                                  },
                                  itemBuilder: (context, index) {
                                    return SharpsellCheckBoxText(
                                      key: UniqueKey(),
                                      isSearching: widget.model.isCompareFundsSearching,
                                      searchQuery: widget.model.compareFundSearchController.text,
                                      onChanged: (value) {
                                        widget.model.updateFundSelection(selectedIndex: index, updatedValue: value, selectedFund: fundsList[index].item);
                                      },
                                      initValue: fundsList[index].isSelected,
                                      text: fundsList[index].item,
                                      textStyle: context.theme.textTheme.heading4Dark,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: SmartsellSpacingConstants.spacing16,
                                        vertical: SmartsellSpacingConstants.spacing12,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing8),
                // Select Performance Duration
                SharpsellExpansionCard(
                  title: "Select Performance Duration",
                  isInitiallyExpanded: true,
                  isPrimaryHeadingColor: false,
                  isFullWidth: true,
                  child: Padding(
                    padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.model.compareFundPerformanceDuration.length,
                          separatorBuilder: (context, index) {
                            return SizedBox(height: SmartsellSpacingConstants.spacing8);
                          },
                          itemBuilder: (context, index) {
                            return SharpsellCheckBoxText(
                              key: UniqueKey(),
                              onChanged: (value) {
                                widget.model.compareFundPerformanceDuration[index].isSelected = value;
                              },
                              initValue: widget.model.compareFundPerformanceDuration[index].isSelected,
                              text: widget.model.compareFundPerformanceDuration[index].item,
                              textStyle: context.theme.textTheme.heading4Dark,
                              padding: EdgeInsets.symmetric(
                                horizontal: SmartsellSpacingConstants.spacing16,
                                vertical: SmartsellSpacingConstants.spacing12,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing4),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget emptyStateView({required BuildContext context,required String heading,required String subHeading}) {
    return Padding(
      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
      child:  Container(
        color: context.theme.white,
        alignment: Alignment.center,
        child: EmptyStateWidget(
          errorImage: 'assets/images/mf_no_content.svg',
          errorHeading: heading,
          errorSubHeading:subHeading,
        ),
      ),
    );
  }
}
