import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/footer.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/header.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/product_benefit_table.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ProductBenefit extends StatelessWidget {
  final Product product;
  final ProductBenefitInputData benefitInputData;
  final int currentPage;
  final int totalPages;
  final int startTableIndex;
  final int endTableIndex;
  final int totalTableRows;
  final bool calculateHeight;
  final ScreenshotController screenshotController;

  const ProductBenefit({
    Key? key,
    required this.product,
    required this.benefitInputData,
    required this.currentPage,
    required this.totalPages,
    required this.startTableIndex,
    required this.endTableIndex,
    required this.totalTableRows,
    required this.screenshotController,
    this.calculateHeight = false,
  }) : super(key: key);

  ProductBenefit.calculateHeight({
    Key? key,
    required Product product,
    required ProductBenefitInputData benefitInputData,
  }) : this(
          key: key,
          product: product,
          benefitInputData: benefitInputData,
          currentPage: 0,
          totalPages: 10,
          startTableIndex: 0,
          endTableIndex: 10,
          totalTableRows: 0,
          calculateHeight: true,
          screenshotController: ScreenshotController(),
        );

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((PerformanceOutputViewModel m) => m);
    return Padding(
      padding: EdgeInsets.all(viewModel.pdfPagePadding),
      child: Screenshot(
        controller: screenshotController,
        child: Container(
          decoration: BoxDecoration(
            color: context.theme.white,
            borderRadius: const BorderRadius.all(Radius.circular(4.0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: SmartsellSpacingConstants().l2),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l1),
                child: Header(title: product.name),
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Expanded(
                child: LayoutBuilder(builder: (_, constraints) {
                  if (calculateHeight) {
                    viewModel.calculatePageDivisions(
                      context: context,
                      maxHeight: constraints.maxHeight,
                      maxWidth: constraints.maxWidth,
                    );
                    return const SizedBox();
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _getName(viewModel),
                        _getDescription(viewModel),
                        SizedBox(height: SmartsellSpacingConstants().s),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
                          child: ProductBenefitTable(
                            benefitInputData: benefitInputData,
                            startTableIndex: startTableIndex,
                            endTableIndex: endTableIndex,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(height: SmartsellSpacingConstants().s),
                        _getDisclaimer(viewModel),
                      ],
                    );
                  }
                },),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l1),
                child: Footer(
                  currentPage: currentPage,
                  totalPages: totalPages,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getName(PerformanceOutputViewModel vm) {
    if (!vm.isStartOfTable(startTableIndex: startTableIndex)) {
      return const SizedBox();
    }
    return Padding(
      padding: vm.namePadding,
      child: Text(
        vm.getName(benefitInputData),
        style: vm.nameStyle,
      ),
    );
  }

  Widget _getDescription(PerformanceOutputViewModel vm) {
    final String? desc = vm.getDescription(benefitInputData);
    if (desc == null || !vm.isStartOfTable(startTableIndex: startTableIndex)) {
      return const SizedBox();
    }
    return Padding(
      padding: vm.descPadding,
      child: Text(desc, style: vm.descStyle),
    );
  }

  Widget _getDisclaimer(PerformanceOutputViewModel vm) {
    final String? disclaimer = vm.getDisclaimer(benefitInputData);
    final isEnd = vm.isEndOfTable(
      endTableIndex: endTableIndex,
      totalTableRows: totalTableRows,
    );
    if (disclaimer == null || !isEnd) {
      return const SizedBox();
    }
    return Padding(
      padding: vm.disclaimerPadding,
      child: Text(disclaimer, style: vm.disclaimerStyle),
    );
  }
}
