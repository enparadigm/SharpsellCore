import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/dotted_decoration.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_footer.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class PlanDetailsTemplate extends BIBaseTemplate {
  List<Map<String, dynamic>>? customerDetails;
  List<Map<String, dynamic>>? policyDetails;

  String? pageTitle;
  String? pageHeaderBackgroundImageUrl;

  String? premiumDetailIconUrl;

  String? backgroundUrl;
  String? footerImageUrl;
  String? footerCornerImage;

  // int numOfRows = 0;

  PlanDetailsTemplate({
    required this.pageTitle,
    required this.pageHeaderBackgroundImageUrl,
    required this.premiumDetailIconUrl,
    this.backgroundUrl,
    this.footerImageUrl,
    this.customerDetails,
    this.policyDetails,
    this.footerCornerImage,
  }) : super() {
    pageTitle ??= 'Plan Details';
  }

  factory PlanDetailsTemplate.fromMap(Map<String, dynamic> map) {
    return PlanDetailsTemplate(
      pageTitle: map[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      policyDetails: (map[TemplateVariables.policyDetails.name] != null &&
              map[TemplateVariables.policyDetails.name].toString().isNotEmpty)
          ? json
              .decode(map[TemplateVariables.policyDetails.name] as String)
              .cast<Map<String, dynamic>>() as List<Map<String, dynamic>>?
          : [],
      customerDetails: (map[TemplateVariables.customerDetails.name] != null &&
              map[TemplateVariables.customerDetails.name].toString().isNotEmpty)
          ? json
              .decode(map[TemplateVariables.customerDetails.name] as String)
              .cast<Map<String, dynamic>>() as List<Map<String, dynamic>>?
          : [],
      premiumDetailIconUrl:
          map[TemplateVariables.premiumDetailIconUrl.name] as String?,
      backgroundUrl: map[TemplateVariables.backgroundImageUrl.name] as String?,
      footerImageUrl: map[TemplateVariables.footerImage.name] as String?,
      footerCornerImage:
          map[TemplateVariables.footerCornerImage.name] as String?,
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
          child: Column(
            children: [
              BIPageHeader(
                header: pageTitle ?? "",
                pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(
                    SmartsellSpacingConstants.spacing16,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: SmartsellSpacingConstants.spacing8,
                          ),
                          child: customerDetailView(context),
                        ),
                      ),
                      Flexible(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SmartsellSpacingConstants.spacing8,
                          ),
                          child: policyDetailView(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        BIPageFooter(footerImageUrl: footerCornerImage)
      ],
    );
  }

  Widget customerDetailView(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Customer details",
          style: context.theme.textTheme.heading3Dark
              .copyWith(color: context.theme.secondaryLight),
        ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing8,
        ),
        Divider(
          color: context.theme.secondaryLight,
          thickness: 2,
        ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing8,
        ),
        ...?customerDetails?.map(
          (e) => labelWithValueTile(
            context,
            valueFontColor: context.theme.secondaryLight,
            label: e['header'],
            value: e['text'],
          ),
        ),
        Expanded(
            child: Center(
                child: BIConfigurableImage(
          imageUrl: footerImageUrl,
        ))),
      ],
    );
  }

  Widget policyDetailView(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Policy details",
          style: context.theme.textTheme.heading3Dark
              .copyWith(color: context.theme.accentDark),
        ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing8,
        ),
        Divider(
          color: context.theme.accentDark,
          thickness: 2,
        ),
        SizedBox(
          height: SmartsellSpacingConstants.spacing8,
        ),
        ...?policyDetails?.map(
          (e) => labelWithValueTile(
            context,
            valueFontColor: context.theme.accentDark,
            label: e['header'],
            value: e['text'],
          ),
        ),
      ],
    );
  }

  Widget labelWithValueTile(
    BuildContext context, {
    required dynamic label,
    required dynamic value,
    required Color valueFontColor,
  }) {
    return Padding(
      padding:
          EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label',
            style: context.theme.textTheme.paragraph1Dark
                .copyWith(fontWeight: FontWeight.normal),
          ),
          SizedBox(
            height: SmartsellSpacingConstants.spacing2,
          ),
          Text(
            '$value',
            style: context.theme.textTheme.paragraph2Dark
                .copyWith(color: valueFontColor),
          ),
          SizedBox(
            height: SmartsellSpacingConstants.spacing4,
          ),
          Container(
            decoration:
                DottedDecoration(color: context.theme.black, dash: [3, 2]),
            height: SmartsellSpacingConstants.spacing2,
          ),
        ],
      ),
    );
  }
}
