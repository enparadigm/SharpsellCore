import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/product_performance_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/widgets/label_checkbox.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/widgets/performance_expansion_tile.dart';
import 'package:sharpsell/smartsell/app/common_widgets/performance_switch.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class BenefitCategoryTile extends StatefulWidget {
  final ProductBenefitInputData data;

  const BenefitCategoryTile(this.data, {Key? key}) : super(key: key);

  @override
  _BenefitCategoryTileState createState() => _BenefitCategoryTileState();
}

class _BenefitCategoryTileState extends State<BenefitCategoryTile> {
  bool isExpanded = false;

  late ProductPerformanceViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<ProductPerformanceViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
      decoration: BoxDecoration(
        color: context.theme.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: context.theme.black.withOpacity(0.16),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: PerformanceExpansionTile(
          onExpansionChanged: (bool value) {
            setState(() {
              isExpanded = value;
              viewModel.updateSelectedCategories(
                data: widget.data,
                isSelected: value,
              );
            });
          },
          header: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.data.categoryWithParams.category.name,
                    style: context.theme.textTheme.heading3Dark,
                  ),
                ),
                SizedBox(width: SmartsellSpacingConstants.spacing12),
                Text(
                  'OFF',
                  style: context.theme.textTheme.paragraph3Dark,
                ),
                SizedBox(width: SmartsellSpacingConstants.spacing4),
                PerformanceSwitch(
                  activeTrackColor: context.theme.brandSecondaryLight,
                  inactiveTrackColor: context.theme.grey2,
                  activeThumbColor: context.theme.white,
                  inactiveThumbColor: context.theme.white,
                  isActive: isExpanded,
                ),
                SizedBox(width: SmartsellSpacingConstants.spacing4),
                Text(
                  'ON',
                  style: context.theme.textTheme.paragraph3Dark,
                ),
              ],
            ),
          ),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
              child: Divider(
                height: 1,
                thickness: 1,
                color: context.theme.lightGrey,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
              child: Text(
                widget.data.categoryWithParams.category.benefitsHeader,
                style: context.theme.textTheme.paragraph2Dark,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
              child: Text(
                'Select minimum 1 checkbox',
                style: context.theme.textTheme.paragraph3Dark,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing8),
            ..._getBenefits(),
            const SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
              child: Text(
                widget.data.categoryWithParams.category.parameterHeader,
                style: context.theme.textTheme.paragraph2Dark,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
              child: Text(
                'Select minimum 1 and maximum ${math.min(4, widget.data.categoryWithParams.params.length)} checkboxes',
                style: context.theme.textTheme.paragraph3Dark,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing8),
            ..._getParams(),
            SizedBox(height: SmartsellSpacingConstants.spacing8),
          ],
        ),
      ),
    );
  }

  List<Widget> _getBenefits() {
    final List<Widget> res = [];
    for (final ele in widget.data.benefitsWithParams) {
      res.add(Container(
        margin: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing12,
          vertical: SmartsellSpacingConstants.spacing4,
        ),
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: const BorderRadius.all(Radius.circular(4)),
          boxShadow: [
            BoxShadow(
              color: context.theme.black.withOpacity(0.15),
              spreadRadius: 2.0,
              blurRadius: 2,
            ),
          ],
        ),
        child: LabelCheckBox(
          key: UniqueKey(),
          onChanged: (value) {
            viewModel.updateSelectedBenefitsInCategory(
              categoryId: widget.data.categoryWithParams.category.id,
              benefitId: ele.benefit.id,
              isSelected: value,
            );
          },
          initValue: viewModel.isBenefitSelected(
            benefitId: ele.benefit.id,
            categoryId: widget.data.categoryWithParams.category.id,
          ),
          text: ele.benefit.name,
          activeColor: context.theme.brandSecondaryLight,
          textStyle: context.theme.textTheme.heading4Dark.size(16),
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing16,
            vertical: SmartsellSpacingConstants.spacing12,
          ),
        ),
      ),);
    }
    return res;
  }

  List<Widget> _getParams() {
    final List<Widget> res = [];
    for (final param in widget.data.categoryWithParams.params) {
      res.add(
        Container(
          margin: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing12,
            vertical: SmartsellSpacingConstants.spacing4,
          ),
          decoration: BoxDecoration(
            color: context.theme.white,
            borderRadius: const BorderRadius.all(Radius.circular(4)),
            boxShadow: [
              BoxShadow(
                color: context.theme.black.withOpacity(0.15),
                spreadRadius: 2.0,
                blurRadius: 2,
              ),
            ],
          ),
          child: LabelCheckBox(
            key: UniqueKey(),
            onChanged: (value) {
              viewModel.updateSelectedParamsInCategory(
                categoryId: widget.data.categoryWithParams.category.id,
                paramId: param.id,
                isSelected: value,
                onSelectingMoreThanFour: () {
                  Toast.show(context: context, text: "Cannot select more than 4 columns");
                  setState(() {
                  });
                },
              );
            },
            initValue: viewModel.isParamSelected(
              paramId: param.id,
              categoryId: widget.data.categoryWithParams.category.id,
            ),
            text: param.value,
            activeColor: context.theme.brandSecondaryLight,
            textStyle: context.theme.textTheme.heading4Dark,
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing16,
              vertical: SmartsellSpacingConstants.spacing12,
            ),
          ),
        ),
      );
    }
    return res;
  }
}
