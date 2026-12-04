import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/buttons.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/one_pager.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/bullet_list_template.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/video_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ShowAnyTwo extends StatelessWidget {
  final Widget child;

  const ShowAnyTwo({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return child;
  }

  ShowAnyTwo.pagerBrochure(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required BuildContext context,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          child: _template(
            body: OnePager(
              salesPitch.onePager,
              viewModel: salesPitchViewModel,
              button: BrochureButton.primary(
                salesPitch.brochure,
                viewModel: salesPitchViewModel,
              ),
              relatedCollateralText: salesPitch.relatedCollateralText ?? "Related Collateral",
            ),
            context: context,
          ),
        );

  ShowAnyTwo.videoBrochure(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required BuildContext context,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          child: _template(
            body: VideoView(
              salesPitch.video,
              salesPitchViewModel: salesPitchViewModel,
              button: BrochureButton.primary(
                salesPitch.brochure,
                viewModel: salesPitchViewModel,
              ),
              relatedCollateralText: salesPitch.relatedCollateralText ?? "Related Collateral",
            ),
            context: context,
          ),
        );

  ShowAnyTwo.videoPager(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required BuildContext context,
    required ProductSalesPitchViewModel salesPitchViewModel,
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
              relatedCollateralText: salesPitch.relatedCollateralText ?? "Related Collateral",
            ),
            context: context,
          ),
        );

  ShowAnyTwo.bulletBrochure(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyTwo(
            context: context,
            bulletListData: salesPitch.bulletList,
            salesPitchViewModel: salesPitchViewModel,
            secondButton: BrochureButton.primary(
              salesPitch.brochure,
              viewModel: salesPitchViewModel,
            ),
          ),
        );

  ShowAnyTwo.bulletPager(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyTwo(
            context: context,
            bulletListData: salesPitch.bulletList,
            salesPitchViewModel: salesPitchViewModel,
            secondButton: OnePagerButton.primary(
              salesPitch.onePager,
              viewModel: salesPitchViewModel,
            ),
          ),
        );

  ShowAnyTwo.bulletVideo(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyTwo(
            context: context,
            bulletListData: salesPitch.bulletList,
            secondButton: VideoButton.primary(
              salesPitch.video,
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
