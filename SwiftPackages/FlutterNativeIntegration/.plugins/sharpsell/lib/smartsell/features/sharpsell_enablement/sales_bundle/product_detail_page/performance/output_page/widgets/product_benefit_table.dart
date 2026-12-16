import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output_view_model.dart';

class ProductBenefitTable extends StatelessWidget {
  final ProductBenefitInputData benefitInputData;
  final int startTableIndex;
  final int endTableIndex;

  const ProductBenefitTable({
    required this.benefitInputData,
    required this.startTableIndex,
    required this.endTableIndex,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((PerformanceOutputViewModel m) => m);
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(color: context.theme.unNamedColor1Deprecated),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Table(
          border: TableBorder.symmetric(
            inside: BorderSide(color: context.theme.unNamedColor1Deprecated),
          ),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            _getTableHeader(
              context: context,
              vm: viewModel,
              data: viewModel.getHeaderData(data: benefitInputData),
            ),
            ...List.generate(
              endTableIndex - startTableIndex,
              (index) {
                return _getTableRow(
                  vm: viewModel,
                  data: viewModel.getRowData(
                    data: benefitInputData,
                    index: index + startTableIndex,
                  ),
                  bgColor: index % 2 == 0
                      ? context.theme.white
                      : context.theme.lightGrey,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  TableRow _getTableHeader({
    required BuildContext context,
    required PerformanceOutputViewModel vm,
    required List<String> data,
  }) {
    return TableRow(
      decoration: BoxDecoration(color: context.theme.white),
      children: List.generate(data.length, (index) {
        return Padding(
          padding: vm.tblHeaderPadding,
          child: Text(
            data[index],
            style: vm.tblHeaderStyle,
            textAlign: index == 0 ? TextAlign.start : TextAlign.center,
          ),
        );
      }),
    );
  }

  TableRow _getTableRow({
    required PerformanceOutputViewModel vm,
    required List<String> data,
    required Color bgColor,
  }) {
    return TableRow(
      decoration: BoxDecoration(color: bgColor),
      children: List.generate(data.length, (index) {
        return Padding(
          padding: vm.tblRowPadding,
          child: Text(
            data[index],
            style: vm.tblRowStyle,
            textAlign: index == 0 ? TextAlign.start : TextAlign.center,
          ),
        );
      }),
    );
  }
}
