import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/product_performance_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/widgets/benefit_category_tile.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ProductPerformance extends StatelessWidget {
  const ProductPerformance({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((ProductPerformanceViewModel m) => m);
    // using layout builder, constrained box and intrinsic height
    // because the button has to bottom aligned in a scrollable view
    // https://stackoverflow.com/questions/56326005/how-to-use-expanded-in-singlechildscrollview/56327933#56327933
    context.read<ProductDetailViewModel>().compareClick = () {
      _onClickCreate(context, viewModel);
    };
    if(context.getBreakPoint == BreakPoint.mobile) {
      return Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing4),
            child: _getProductPerformance(viewModel, context),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                top: SmartsellSpacingConstants.spacing12,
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
                      leftIcon: Icon(Icons.compare_arrows_outlined),
                      onPressed: () {
                        _onClickCreate(context, viewModel);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }else{
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing4),
        child: _getProductPerformance(viewModel, context),
      );
    }
  }

  LayoutBuilder _getProductPerformance(ProductPerformanceViewModel viewModel, BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant : 0,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        // ..._getPageTitle(viewModel, context),
                        if (context.getBreakPoint == BreakPoint.mobile)
                          SizedBox(height: SmartsellSpacingConstants.spacing16),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: SmartsellSpacingConstants.spacing12),
                              child: Text(
                                'Choose at least one report to compare',
                                style: context.theme.textTheme.paragraph1Dark,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: SmartsellSpacingConstants.spacing8),
                        ..._getExpansionCards(viewModel),
                        if (context.getBreakPoint == BreakPoint.mobile) const Spacer(),
                        if (context.getBreakPoint == BreakPoint.mobile)
                          const SizedBox(height: 60),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _getPageTitle(ProductPerformanceViewModel viewModel, BuildContext context) {
    final List<Widget> result = [];
    return result;
  }

  List<Widget> _getExpansionCards(ProductPerformanceViewModel viewModel) {
    final List<Widget> result = [];
    for (final benefitCategory in viewModel.originalList) {
      result.add(BenefitCategoryTile(benefitCategory));
      result.add(SizedBox(height: SmartsellSpacingConstants.spacing8));
    }
    return result;
  }

  Future<void> _onClickCreate(
    BuildContext context,
    ProductPerformanceViewModel viewModel,
  ) async {
    final String? error = viewModel.getErrorIfAny();
    if (error != null) {
      Toast.show(context: context, text: error);
    } else {
      final List<ProductBenefitInputData> modifiedInput = viewModel.getSelectedInput();
      final aboutCompany = await viewModel.getAboutCompanyPage();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => Provider<PerformanceOutputViewModel>(
            create: (_) => PerformanceOutputViewModel(
              product: viewModel.product,
              selectedBenefits: modifiedInput,
              productSection: viewModel.productSection,
              aboutCompanyInfo: aboutCompany,
              context: context,
              analytics: viewModel.analytics,
              analyticsIsDefaultPage: viewModel.analyticsIsDefaultPage,
            ),
            child: const PerformanceOutput(),
          ),
        ),
      );
    }
  }
}
