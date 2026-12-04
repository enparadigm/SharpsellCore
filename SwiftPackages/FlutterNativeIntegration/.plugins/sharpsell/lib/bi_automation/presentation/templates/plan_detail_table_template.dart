import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_footer.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_table.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class PlanDetailsTableTemplate extends BIBaseTemplate {
  List<List<dynamic>>? premiumDetailTableRows = [];
  bool premiumDetailsTableLastRowBold = true;
  List<dynamic>? premiumDetailTableHeaders = [];
  List<List<dynamic>>? premiumAllocationTableRows = [];
  bool riderTableLastRowBold = true;

  List<String>? riderDetailTableHeaders = [
    'Rider Name',
    'Rider SA (₹)',
    'Rider Term',
    'Rider Premium (Yearly) (₹)',
  ];
  List<List<dynamic>>? riderDetailTableRows = [];

  String? pageTitle;
  String? pageHeaderBackgroundImageUrl;

  String? backgroundUrl;
  String? footerImageUrl;
  String? footerCornerImage;
  String? firstColumnFlex;

  // int numOfRows = 0;

  PlanDetailsTableTemplate({
    required this.pageTitle,
    required this.pageHeaderBackgroundImageUrl,
    required this.premiumDetailTableRows,
    required this.premiumDetailsTableLastRowBold,
    required this.premiumAllocationTableRows,
    required this.riderTableLastRowBold,
    required this.riderDetailTableHeaders,
    required this.riderDetailTableRows,
    required this.premiumDetailTableHeaders,
    this.backgroundUrl,
    this.footerImageUrl,
    this.firstColumnFlex,
    this.footerCornerImage,
  }) : super() {
    pageTitle ??= 'Plan Details';

    premiumDetailTableRows ??= [];
    premiumDetailTableHeaders ??= [];

    premiumAllocationTableRows ??= [];

    riderDetailTableHeaders ??= [];
    riderDetailTableRows ??= [];
  }

  factory PlanDetailsTableTemplate.fromMap(Map<String, dynamic> map) {
    return PlanDetailsTableTemplate(
      pageTitle: map[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      premiumDetailTableRows:
          (map[TemplateVariables.premiumDetailTableRows.name] != null &&
                  map[TemplateVariables.premiumDetailTableRows.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.premiumDetailTableRows.name]
                        as String,
                  )
                  .cast<List<dynamic>>() as List<List<dynamic>>
              : [],
      premiumDetailsTableLastRowBold:
          map[TemplateVariables.premiumDetailsTableLastRowBold.name]
                  .toString()
                  .toLowerCase() ==
              "true",
      premiumAllocationTableRows:
          (map[TemplateVariables.premiumAllocationTableRows.name] != null &&
                  map[TemplateVariables.premiumAllocationTableRows.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.premiumAllocationTableRows.name]
                        as String,
                  )
                  .cast<List<dynamic>>() as List<List<dynamic>>
              : [],
      riderTableLastRowBold: map[TemplateVariables.riderTableLastRowBold.name]
              .toString()
              .toLowerCase() ==
          "true",
      premiumDetailTableHeaders:
          (map[TemplateVariables.premiumDetailTableHeaders.name] != null &&
                  map[TemplateVariables.premiumDetailTableHeaders.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.premiumDetailTableHeaders.name]
                        .toString(),
                  )
                  .cast<String>() as List<String>
              : [],
      riderDetailTableHeaders:
          (map[TemplateVariables.riderDetailTableHeaders.name] != null &&
                  map[TemplateVariables.riderDetailTableHeaders.name]
                      .toString()
                      .trim()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.riderDetailTableHeaders.name]
                        .toString(),
                  )
                  ?.cast<String>() as List<String>?
              : [],
      riderDetailTableRows:
          (map[TemplateVariables.riderDetailTableRows.name] != null &&
                  map[TemplateVariables.riderDetailTableRows.name]
                      .toString()
                      .isNotEmpty)
              ? json
                  .decode(
                    map[TemplateVariables.riderDetailTableRows.name] as String,
                  )
                  .cast<List<dynamic>>() as List<List<dynamic>>
              : [],
      backgroundUrl: map[TemplateVariables.backgroundImageUrl.name] as String?,
      footerImageUrl: map[TemplateVariables.footerImage.name] as String?,
      footerCornerImage:
          map[TemplateVariables.footerCornerImage.name] as String?,
      firstColumnFlex: map[TemplateVariables.firstColumnFlex.name] as String?,
    );
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return [
      _buildPremiumDetailsPage(context),
    ];
  }

  Widget _buildPremiumDetailsPage(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: CachedNetworkImageProvider(backgroundUrl ?? ""),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BIPageHeader(
                header: pageTitle ?? '',
                pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl!,
              ),
              if (premiumDetailTableHeaders != null &&
                  premiumDetailTableHeaders!.isNotEmpty &&
                  premiumDetailTableRows != null &&
                  premiumDetailTableRows!.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(
                    left: SmartsellSpacingConstants.spacing12,
                    top: SmartsellSpacingConstants.spacing12,
                    right: SmartsellSpacingConstants.spacing12,
                  ),
                  child: BITable(
                    tableHeaders: premiumDetailTableHeaders,
                    rows: premiumDetailTableRows,
                    lastRowBold: premiumDetailsTableLastRowBold,
                  ),
                ),
              if (riderDetailTableHeaders != null &&
                  riderDetailTableHeaders!.isNotEmpty &&
                  riderDetailTableRows != null &&
                  riderDetailTableRows!.isNotEmpty) ...[
                SizedBox(
                  height: SmartsellSpacingConstants.spacing24,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: SmartsellSpacingConstants.spacing12,
                    bottom: SmartsellSpacingConstants.spacing12,
                    right: SmartsellSpacingConstants.spacing12,
                  ),
                  child: BITable(
                    firstColumnFlex: int.tryParse(firstColumnFlex ?? "1") ?? 1,
                    tableHeaders: riderDetailTableHeaders,
                    rows: riderDetailTableRows,
                    lastRowBold: riderTableLastRowBold,
                  ),
                ),
              ],
              const Spacer(),
            ],
          ),
        ),
        BIPageFooter(footerImageUrl: footerCornerImage),
      ],
    );
  }
}
