import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_checkbox_text.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_expansion_card.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/compare/view_models/mf_compare_fund_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/performance/view_models/mf_fund_performance_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';


class MFSalesBundlePerformanceWidget extends StatefulWidget {
  final MfProductDetailViewModel model;
  const MFSalesBundlePerformanceWidget({Key? key, required this.model}) : super(key: key);

  @override
  State<MFSalesBundlePerformanceWidget> createState() => _MFSalesBundlePerformanceWidgetState();
}

class _MFSalesBundlePerformanceWidgetState extends State<MFSalesBundlePerformanceWidget> {

  @override
  void initState() {
    super.initState();
    context.read<MfProductDetailViewModel>().createPerformanceClick = () {
      widget.model.validateAndPerformanceFunds(context: context);
    };
  }
  @override
  Widget build(BuildContext context) {
     if (context.getBreakPoint == BreakPoint.mobile) {
      return Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 64),
            child: getFundPerformance(context),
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
                      label: "Create performance",
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: Icon(Icons.speed),
                      onPressed: () {
                        widget.model.validateAndPerformanceFunds(context: context);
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
      return getFundPerformance(context);
    }
  }

  Widget getFundPerformance(BuildContext context) {
    return SingleChildScrollView(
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
                              itemCount: widget.model.performanceFundParameters.length,
                              separatorBuilder: (context, index) {
                                return SizedBox(height: SmartsellSpacingConstants.spacing8);
                              },
                              itemBuilder: (context, index) {
                                return SharpsellCheckBoxText(
                                  key: UniqueKey(),
                                  onChanged: (value) {
                                    widget.model.performanceFundParameters[index].isSelected = value;
                                  },
                                  initValue: widget.model.performanceFundParameters[index].isSelected,
                                  text: widget.model.performanceFundParameters[index].item,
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
                            itemCount: widget.model.performanceDurations.length,
                            separatorBuilder: (context, index) {
                              return SizedBox(height: SmartsellSpacingConstants.spacing8);
                            },
                            itemBuilder: (context, index) {
                              return SharpsellCheckBoxText(
                                key: UniqueKey(),
                                onChanged: (value) {
                                  widget.model.performanceDurations[index].isSelected = value;
                                },
                                initValue: widget.model.performanceDurations[index].isSelected,
                                text: widget.model.performanceDurations[index].item,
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
}
