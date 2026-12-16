import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/sales_pitch_dialogs.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class BrochureButton extends StatelessWidget {
  final CollateralBrochure data;
  final bool isColorAccent;
  final double width;
  final ProductSalesPitchViewModel viewModel;

  const BrochureButton({
    Key? key,
    required this.data,
    required this.isColorAccent,
    required this.width,
    required this.viewModel,
  }) : super(key: key);

  const BrochureButton.primary(
    CollateralBrochure data, {
    double width = 178,
    Key? key,
    required ProductSalesPitchViewModel viewModel,
  }) : this(key: key, data: data, isColorAccent: false, width: width, viewModel: viewModel);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        SalesPitchDialogs.showShareBrochureOnePagerDialog(
          context: context,
          data: data,
          viewModel: viewModel,
        );
      },
      child: SizedBox(
        width: 56,
        child: Column(
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: context.theme.brandSecondaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
              child: SvgPicture.asset(
                'assets/images/ic_brochure.svg',
                package: 'sharpsell',
                color: context.theme.brandSecondaryDark,
                height: 26,
                width: 26,
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Text(
              data.buttonName,
              style: context.theme.textTheme.paragraph3Dark,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class VideoButton extends StatelessWidget {
  final CollateralVideo data;
  final bool isColorAccent;
  final double width;
  final ProductSalesPitchViewModel salesPitchViewModel;

  const VideoButton({
    Key? key,
    required this.data,
    required this.isColorAccent,
    required this.width,
    required this.salesPitchViewModel,
  }) : super(key: key);

  const VideoButton.primary(
    CollateralVideo data, {
    required ProductSalesPitchViewModel viewModel,
    double width = 178,
    Key? key,
  }) : this(key: key, data: data, isColorAccent: false, width: width, salesPitchViewModel: viewModel);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        SalesPitchDialogs.showShareVideoDialog(context: context, data: data, salesPitchViewModel: salesPitchViewModel);
      },
      child: SizedBox(
        width: 56,
        child: Column(
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: context.theme.brandSecondaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SvgPicture.asset(
                'assets/images/ic_watch_video.svg',
                package: 'sharpsell',
                color: context.theme.brandSecondaryDark,
                height: 26,
                width: 26,
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Text(
              data.buttonName,
              style: context.theme.textTheme.paragraph3Dark,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class OnePagerButton extends StatelessWidget {
  final CollateralOnePager data;
  final bool isColorAccent;
  final double width;
  final ProductSalesPitchViewModel viewModel;

  const OnePagerButton({
    Key? key,
    required this.data,
    required this.isColorAccent,
    required this.width,
    required this.viewModel,
  }) : super(key: key);

  const OnePagerButton.primary(
    CollateralOnePager data, {
    required ProductSalesPitchViewModel viewModel,
    double width = 178,
    Key? key,
  }) : this(key: key, data: data, isColorAccent: false, width: width, viewModel: viewModel);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        SalesPitchDialogs.showShareOnePagerDialog(
          context: context,
          data: data,
          viewModel: viewModel,
        );
      },
      child: SizedBox(
        width: 56,
        child: Column(
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: context.theme.brandSecondaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SvgPicture.asset(
                'assets/images/ic_one_pager.svg',
                package: 'sharpsell',
                color: context.theme.brandSecondaryDark,
                height: 26,
                width: 26,
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
            Text(
              data.buttonName,
              style: context.theme.textTheme.paragraph3Dark,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
