import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/buttons.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/bullet_list_template.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/video_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ShowAnyThree extends StatelessWidget {
  final Widget child;

  const ShowAnyThree({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return child;
  }

  ShowAnyThree.videoPagerBrochure(
    ProductBulletCollateral salesPitch,
    ProductSalesPitchViewModel salesPitchViewModel, {
    Key? key,
    required BuildContext context,
  }) : this(
          key: key,
          child: _template(
            body: VideoView(
              salesPitch.video,
              salesPitchViewModel: salesPitchViewModel,
              button: OnePagerButton.primary(
                salesPitch.onePager,
                viewModel: salesPitchViewModel,
              ),
              buttonTwo: BrochureButton.primary(
                salesPitch.brochure,
                viewModel: salesPitchViewModel,
              ),
              relatedCollateralText: salesPitch.relatedCollateralText ?? "Related Collateral",
            ),
            context: context,
          ),
        );

  ShowAnyThree.bulletPagerBrochure(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyThree(
            context: context,
            bulletListData: salesPitch.bulletList,
            firstButton: OnePagerButton.primary(
              salesPitch.onePager,
              viewModel: salesPitchViewModel,
            ),
            secondButton: BrochureButton.primary(
              salesPitch.brochure,
              viewModel: salesPitchViewModel,
            ),
            salesPitchViewModel: salesPitchViewModel,
          ),
        );

  ShowAnyThree.bulletVideoBrochure(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyThree(
            context: context,
            bulletListData: salesPitch.bulletList,
            firstButton: VideoButton.primary(
              salesPitch.video,
              viewModel: salesPitchViewModel,
            ),
            secondButton: BrochureButton.primary(
              salesPitch.brochure,
              viewModel: salesPitchViewModel,
            ),
            salesPitchViewModel: salesPitchViewModel,
          ),

          // _template(
          //   body: BulletList(salesPitch.bulletList),
          //   firstButton: VideoButton.primary(salesPitch.video),
          //   secondButton: BrochureButton.accent(salesPitch.brochure),
          // ),
        );

  ShowAnyThree.bulletVideoPager(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyThree(
            context: context,
            bulletListData: salesPitch.bulletList,
            firstButton: VideoButton.primary(
              salesPitch.video,
              viewModel: salesPitchViewModel,
            ),
            secondButton: OnePagerButton.primary(
              salesPitch.onePager,
              viewModel: salesPitchViewModel,
            ),
            salesPitchViewModel: salesPitchViewModel,
          ),
        );

  static Widget _template({
    required Widget body,
    required BuildContext context,
  }) {
    return Center(child: body);
  }
}
