import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class BulletList extends StatefulWidget {
  final CollateralBulletList data;
  final ScreenshotController screenshotController;
  final ProductSalesPitchViewModel salesPitchViewModel;

  const BulletList({
    Key? key,
    required this.data,
    required this.screenshotController,
    required this.salesPitchViewModel,
  }) : super(key: key);

  @override
  State<BulletList> createState() => _BulletListState();
}

class _BulletListState extends State<BulletList> {
  @override
  void initState() {
    super.initState();
    widget.salesPitchViewModel
        .sendSalesBundleViewProductPageEvent(contentType: Analytics.analyticBulletedListContentID);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Screenshot(
            controller: widget.screenshotController,
            child: Container(
              color: context.theme.white,
              padding: context.getBreakPoint == BreakPoint.mobile
                  ? EdgeInsets.symmetric(
                      horizontal: SmartsellSpacingConstants.spacing16,
                    )
                  : EdgeInsets.zero,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: HtmlText(
                      widget.data.header,
                      style: context.theme.textTheme.heading1Dark,
                    ),
                  ),
                  SizedBox(height: SmartsellSpacingConstants.spacing8),
                  ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.data.points.length,
                    separatorBuilder: (context, index) {
                      return SizedBox(height: SmartsellSpacingConstants.spacing8);
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
                        decoration: BoxDecoration(
                          color: context.theme.white,
                          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                          boxShadow: [
                            BoxShadow(
                              color: context.theme.black.withOpacity(0.16),
                              blurRadius: 6,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 20,
                              width: 20,
                              padding: const EdgeInsets.only(bottom: 2),
                              decoration: BoxDecoration(
                                color: context.theme.brandSecondaryLight,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  "${index + 1}",
                                  style: context.theme.textTheme.paragraph2Light,
                                ),
                              ),
                            ),
                            SizedBox(width: SmartsellSpacingConstants.spacing16),
                            Expanded(
                              child: HtmlText(
                                widget.data.points[index],
                                style: context.theme.textTheme.heading4Dark,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  if (widget.data.disclaimer != "") SizedBox(height: SmartsellSpacingConstants.spacing8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: HtmlText(
                      widget.data.disclaimer,
                      style: context.theme.textTheme.paragraph1Dark.copyWith(color: context.theme.grey),
                      // ignore: deprecated_member_use
                    ),
                  ),
                  // const SizedBox(height: 100),//Recreate the widget separately
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
