import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/brochure_one_pager.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/one_pager.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/bullet_list_template.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/video_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ShowAnyOne extends StatelessWidget {
  final Widget child;

  const ShowAnyOne({required this.child, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return child;
  }

  ShowAnyOne.brochure(ProductBulletCollateral salesPitch, {Key? key, required ProductSalesPitchViewModel salesPitchViewModel})
      : this(
          key: key,
          child: _template(
            body: BrochureOnePager(
              salesPitch.brochure,
              viewModel: salesPitchViewModel,
            ),
          ),
        );

  ShowAnyOne.pager(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          child: _template(
            body: OnePager(
              salesPitch.onePager,
              viewModel: salesPitchViewModel,
            ),
          ),
        );

  ShowAnyOne.video(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) : this(
          key: key,
          child: _template(
            body: VideoView(
              salesPitch.video,
              salesPitchViewModel: salesPitchViewModel,
            ),
          ),
        );

  ShowAnyOne.bullet(
    ProductBulletCollateral salesPitch, {
    Key? key,
    required ProductSalesPitchViewModel salesPitchViewModel,
    required BuildContext context,
  }) : this(
          key: key,
          child: BulletListTemplate.showAnyOne(
            context: context,
            bulletListData: salesPitch.bulletList,
            salesPitchViewModel: salesPitchViewModel,
          ),
        );

  static Widget _template({required Widget body}) {
    return Center(child: body);
  }
}
