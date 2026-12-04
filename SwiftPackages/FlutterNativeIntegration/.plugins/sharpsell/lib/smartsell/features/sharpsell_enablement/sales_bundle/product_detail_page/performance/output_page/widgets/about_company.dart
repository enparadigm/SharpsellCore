import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/performance_output_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/footer.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/output_page/widgets/header.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class AboutCompany extends StatelessWidget {
  final Product product;
  final ProductBulletMultiple companyInfo;
  final int currentPage;
  final int totalPages;
  final ScreenshotController screenshotController;

  const AboutCompany({
    Key? key,
    required this.product,
    required this.companyInfo,
    required this.currentPage,
    required this.totalPages,
    required this.screenshotController,
  }) : super(key: key);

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
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().l1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: SmartsellSpacingConstants().l2),
              Header(title: product.name),
              SizedBox(height: SmartsellSpacingConstants().s),
              Expanded(child: _AboutCompany(companyInfo)),
              Footer(
                currentPage: currentPage,
                totalPages: totalPages,
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
            ],
          ),
        ),
      ),
    );
  }
}

class _AboutCompany extends StatelessWidget {
  final ProductBulletMultiple data;

  const _AboutCompany(this.data, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HtmlText(
          data.header,
          style: context.theme.textTheme.heading2Dark,
        ),
        SizedBox(height: SmartsellSpacingConstants().s),
        _getSubHeading(context, data.headerDescription),
        SizedBox(height: SmartsellSpacingConstants().m),
        _getBulletPoints(data.bulletPoints),
        if (data.disclaimer != null) SizedBox(height: SmartsellSpacingConstants().m),
        _getDisclaimer(context, data.disclaimer),
      ],
    );
  }

  Widget _getSubHeading(BuildContext context, String? subHeading) {
    if (subHeading == null) return const SizedBox();
    return HtmlText(
      subHeading,
      style: context.theme.textTheme.paragraph3Dark,
    );
  }

  Widget _getDisclaimer(BuildContext context, String? disclaimer) {
    if (disclaimer == null) return const SizedBox();
    return HtmlText(
      disclaimer,
      style: context.theme.textTheme.paragraph1Dark.size(11),
    );
  }

  Widget _getBulletPoints(List<String> points) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: points.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: SmartsellSpacingConstants().s);
      },
      itemBuilder: (context, index) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: SmartsellSpacingConstants().xS),
            Container(
              height: 6,
              width: 6,
              margin: EdgeInsets.only(top: SmartsellSpacingConstants().xS),
              decoration: BoxDecoration(
                color: context.theme.brandTertiaryLight,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: SmartsellSpacingConstants().s),
            Expanded(
              child: HtmlText(
                points[index],
                style: context.theme.textTheme.heading4Dark,
              ),
            ),
          ],
        );
      },
    );
  }
}
