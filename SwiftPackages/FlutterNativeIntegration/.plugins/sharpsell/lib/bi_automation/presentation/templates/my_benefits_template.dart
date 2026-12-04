import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_footer.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_table.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class MyBenefitsTemplate extends BIBaseTemplate {
  List<dynamic>? myBenefitOverviewHeader;
  List<List<dynamic>>? myBenefitOverviewColumns;

  List<dynamic>? myBenefitYearTableHeader = [];
  List<List<dynamic>>? myBenefitYearTableColumn = [];
  String? myBenefitPayAnnualPrem;
  String? myBenefitGuranteedDeathBenefit;
  String? myBenefitMaturityBenefit;
  String? myBenefitDisclaimer;

  String? pageTitle;
  String? pageHeaderBackgroundImageUrl;

  String? backgroundUrl;
  String? footerCornerImage;

  // int numOfRows = 0;

  MyBenefitsTemplate({
    required this.pageTitle,
    required this.pageHeaderBackgroundImageUrl,
    required this.myBenefitOverviewHeader,
    required this.myBenefitOverviewColumns,
    required this.myBenefitYearTableHeader,
    required this.myBenefitYearTableColumn,
    required this.myBenefitPayAnnualPrem,
    required this.myBenefitGuranteedDeathBenefit,
    required this.myBenefitMaturityBenefit,
    required this.myBenefitDisclaimer,
    required this.backgroundUrl,
    required this.footerCornerImage,
  }) : super() {
    pageTitle ??= 'My Benefitss';
  }

  factory MyBenefitsTemplate.fromMap(Map<String, dynamic> map) {
    return MyBenefitsTemplate(
      pageTitle: map[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      myBenefitOverviewHeader:
          (map[TemplateVariables.myBenefitsOverviewHeader.name] != null &&
                  map[TemplateVariables.myBenefitsOverviewHeader.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.myBenefitsOverviewHeader.name]
                        .toString(),
                  )
                  .cast<String>() as List<String>
              : [],
      myBenefitOverviewColumns:
          (map[TemplateVariables.myBenefitsOverviewColumns.name] != null &&
                  map[TemplateVariables.myBenefitsOverviewColumns.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.myBenefitsOverviewColumns.name]
                        as String,
                  )
                  .cast<List<dynamic>>() as List<List<dynamic>>
              : [],
      myBenefitYearTableColumn:
          (map[TemplateVariables.myBenefitsYearTableColumn.name] != null &&
                  map[TemplateVariables.myBenefitsYearTableColumn.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.myBenefitsYearTableColumn.name]
                        as String,
                  )
                  .cast<List<dynamic>>() as List<List<dynamic>>
              : [],
      myBenefitYearTableHeader:
          (map[TemplateVariables.myBenefitsYearTableHeader.name] != null &&
                  map[TemplateVariables.myBenefitsYearTableHeader.name]
                      .toString()
                      .trim()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.myBenefitsYearTableHeader.name]
                        .toString(),
                  )
                  ?.cast<String>() as List<String>?
              : [],
      backgroundUrl: map[TemplateVariables.backgroundImageUrl.name] as String?,
      footerCornerImage:
          map[TemplateVariables.footerCornerImage.name] as String?,
      myBenefitPayAnnualPrem:
          map[TemplateVariables.myBenefitsPayAnnualPrem.name] as String?,
      myBenefitGuranteedDeathBenefit:
          map[TemplateVariables.myBenefitsGuranteedDeathBenefit.name]
              as String?,
      myBenefitMaturityBenefit:
          map[TemplateVariables.myBenefitsMaturityBenefit.name] as String?,
      myBenefitDisclaimer:
          map[TemplateVariables.myBenefitsDisclaimer.name] as String?,
    );
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return [
      _buildPlanDetailsPage(context),
    ];
  }

  Widget _buildPlanDetailsPage(
    BuildContext context,
  ) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: CachedNetworkImageProvider(backgroundUrl ?? ""),
            ),
          ),
        ),
        BIPageFooter(footerImageUrl: footerCornerImage),
        Column(
          children: [
            BIPageHeader(
              header: pageTitle ?? "",
              pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl ?? "",
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (myBenefitOverviewHeader != null &&
                      myBenefitOverviewHeader!.isNotEmpty &&
                      myBenefitOverviewColumns != null &&
                      myBenefitOverviewColumns!.isNotEmpty) ...[
                    BITable(
                      tableHeaders: myBenefitOverviewHeader,
                      rows: myBenefitOverviewColumns,
                      dataFirstColumnTextStyle:
                          context.theme.textTheme.paragraph3Dark.copyWith(
                        fontSize: 10,
                        color: context.theme.accentDark,
                      ),
                    ),
                    SizedBox(
                      height: SmartsellSpacingConstants.spacing12,
                    ),
                  ],
                  if (myBenefitPayAnnualPrem != null &&
                      myBenefitPayAnnualPrem!.isNotEmpty) ...[
                    textDivider(
                      myBenefitPayAnnualPrem,
                      context,
                      isColorFill: true,
                    ),
                    SizedBox(
                      height: SmartsellSpacingConstants.spacing12,
                    ),
                  ],
                  if (myBenefitYearTableHeader != null &&
                      myBenefitYearTableHeader!.isNotEmpty &&
                      myBenefitYearTableColumn != null &&
                      myBenefitYearTableColumn!.isNotEmpty) ...[
                    BITable(
                      tableHeaders: myBenefitYearTableHeader,
                      rows: myBenefitYearTableColumn,
                      dataFirstColumnTextStyle:
                          context.theme.textTheme.paragraph3Dark.copyWith(
                        fontSize: 10,
                        color: context.theme.accentDark,
                      ),
                    ),
                    SizedBox(
                      height: SmartsellSpacingConstants.spacing12,
                    ),
                  ],
                  if (myBenefitGuranteedDeathBenefit != null &&
                      myBenefitGuranteedDeathBenefit!.isNotEmpty) ...[
                    textDivider(myBenefitGuranteedDeathBenefit, context),
                    SizedBox(
                      height: SmartsellSpacingConstants.spacing12,
                    ),
                  ],
                  if (myBenefitMaturityBenefit != null &&
                      myBenefitMaturityBenefit!.isNotEmpty) ...[
                    textDivider(myBenefitMaturityBenefit, context),
                    SizedBox(
                      height: SmartsellSpacingConstants.spacing12,
                    ),
                  ],
                  if (myBenefitDisclaimer != null &&
                      myBenefitDisclaimer!.isNotEmpty)
                    Text(
                      myBenefitDisclaimer ?? "",
                      style: context.theme.textTheme.paragraph3Dark.copyWith(
                        fontSize: SmartsellSpacingConstants.spacing8,
                      ),
                    )
                ],
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget textDivider(
    String? text,
    BuildContext context, {
    bool isColorFill = false,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isColorFill
            ? context.theme.primaryLight
            : context.theme.transparent,
        border: Border.all(color: context.theme.primaryLight),
        borderRadius: BorderRadius.circular(SmartsellSpacingConstants.spacing8),
      ),
      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing8),
      child: Text(
        text ?? "",
        textAlign: TextAlign.center,
        style: context.theme.textTheme.paragraph3Light.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 10,
            color:
                isColorFill ? context.theme.white : context.theme.accentDark),
      ),
    );
  }
}
