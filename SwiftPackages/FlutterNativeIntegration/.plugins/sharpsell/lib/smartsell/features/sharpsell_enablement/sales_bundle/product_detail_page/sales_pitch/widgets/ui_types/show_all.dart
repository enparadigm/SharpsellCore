import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/buttons.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/bullet_list_template.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ShowAll extends StatelessWidget {
  final ProductBulletCollateral salesPitch;
  final ProductSalesPitchViewModel viewModel;

  const ShowAll(this.salesPitch, this.viewModel, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BulletListTemplate.showAll(
      context: context,
      bulletListData: salesPitch.bulletList,
      topLeftButton: OnePagerButton.primary(
        salesPitch.onePager,
        viewModel: viewModel,
      ),
      thirdButton: VideoButton.primary(
        salesPitch.video,
        viewModel: viewModel,
      ),
      secondButton: BrochureButton.primary(
        salesPitch.brochure,
        viewModel: viewModel,
      ),
      salesPitchViewModel: viewModel,
    );
  }

  static Widget _template({
    required Widget body,
    required Widget topLeftButton,
    required Widget thirdButton,
    required Widget secondButton,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: body),
        SizedBox(height: SmartsellSpacingConstants().s),
        Row(
          children: [
            SizedBox(width: SmartsellSpacingConstants().l3),
            Expanded(child: topLeftButton),
            SizedBox(width: SmartsellSpacingConstants().s),
            Expanded(child: thirdButton),
            SizedBox(width: SmartsellSpacingConstants().l3),
          ],
        ),
        SizedBox(height: SmartsellSpacingConstants().m),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l3),
          child: secondButton,
        ),
        SizedBox(height: SmartsellSpacingConstants().m),
      ],
    );
  }
}
