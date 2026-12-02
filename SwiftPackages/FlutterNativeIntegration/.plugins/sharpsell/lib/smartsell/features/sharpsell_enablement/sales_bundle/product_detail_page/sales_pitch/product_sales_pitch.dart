import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/show_all.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/show_any_one.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/show_any_three.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/ui_types/show_any_two.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class ProductSalesPitch extends StatelessWidget {
  final ProductBulletCollateral salesPitch;

  const ProductSalesPitch({
    Key? key,
    required this.salesPitch,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((ProductSalesPitchViewModel m) => m);
    switch (salesPitch.uiType) {
      case UiTypeKey.empty:
        return const Center(child: Text('No Data Found'));
      case UiTypeKey.brochure:
        return ShowAnyOne.brochure(
          salesPitch,
          salesPitchViewModel: viewModel,
        );
      case UiTypeKey.pager:
        return ShowAnyOne.pager(salesPitch, salesPitchViewModel: viewModel);
      case UiTypeKey.pagerBrochure:
        return ShowAnyTwo.pagerBrochure(salesPitch, salesPitchViewModel: viewModel, context: context);
      case UiTypeKey.video:
        return ShowAnyOne.video(salesPitch, salesPitchViewModel: viewModel);
      case UiTypeKey.videoBrochure:
        return ShowAnyTwo.videoBrochure(salesPitch, salesPitchViewModel: viewModel, context: context);
      case UiTypeKey.videoPager:
        return ShowAnyTwo.videoPager(salesPitch, salesPitchViewModel: viewModel, context: context);
      case UiTypeKey.videoPagerBrochure:
        return ShowAnyThree.videoPagerBrochure(salesPitch, viewModel, context: context);
      case UiTypeKey.bullet:
        return ShowAnyOne.bullet(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletBrochure:
        return ShowAnyTwo.bulletBrochure(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletPager:
        return ShowAnyTwo.bulletPager(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletPagerBrochure:
        return ShowAnyThree.bulletPagerBrochure(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletVideo:
        return ShowAnyTwo.bulletVideo(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletVideoBrochure:
        return ShowAnyThree.bulletVideoBrochure(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.bulletVideoPager:
        return ShowAnyThree.bulletVideoPager(salesPitch, context: context, salesPitchViewModel: viewModel);
      case UiTypeKey.showAll:
        return ShowAll(salesPitch, viewModel);
    }
  }
}
