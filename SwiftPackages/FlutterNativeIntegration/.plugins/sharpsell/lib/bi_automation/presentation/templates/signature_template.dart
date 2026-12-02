import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_rich_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

import '../widgets/bi_page_footer.dart';

class SignatureTemplate extends BIBaseTemplate {
  String? backgroundImageUrl = '';
  String? pageTitle = '';
  String? pageHeaderBackgroundImageUrl = '';
  String? disclaimerTitle = '';
  String? advisorName = '';
  String? advisorDesignation = '';
  String? advisorEmail = '';
  String? advisorMobileNumber = '';
  String? advisorEmailImage = '';
  String? advisorMobileNumberImage = '';
  String? footerCornerImage = '';
  List<Map<String, dynamic>>? disclaimers = [];

  SignatureTemplate({
    required this.advisorName,
    required this.backgroundImageUrl,
    required this.advisorDesignation,
    required this.advisorEmail,
    required this.advisorMobileNumber,
    required this.advisorEmailImage,
    required this.advisorMobileNumberImage,
    required this.pageTitle,
    required this.pageHeaderBackgroundImageUrl,
    required this.disclaimerTitle,
    required this.disclaimers,
    required this.footerCornerImage,
  }) : super() {
    advisorMobileNumber ??= '';
    advisorEmail ??= '';
    advisorDesignation ??= '';
    advisorName ??= '';
    advisorEmailImage ??= '';
    advisorMobileNumberImage ??= '';
    pageTitle ??= '';
    disclaimerTitle ??= '';
    disclaimers ??= [];
  }

  factory SignatureTemplate.fromMap(Map<String, dynamic>? map) {
    return SignatureTemplate(
      footerCornerImage:
          map?[TemplateVariables.footerCornerImage.name] as String?,
      backgroundImageUrl:
          map?[TemplateVariables.backgroundImageUrl.name] as String?,
      advisorName: map?[TemplateVariables.advisorName.name] as String?,
      advisorDesignation:
          map?[TemplateVariables.advisorDesignation.name] as String?,
      advisorEmail: map?[TemplateVariables.advisorEmail.name] as String?,
      advisorMobileNumber:
          map?[TemplateVariables.advisorMobileNumber.name] as String?,
      advisorEmailImage:
          map?[TemplateVariables.advisorEmailImage.name] as String?,
      advisorMobileNumberImage:
          map?[TemplateVariables.advisorMobileNumberImage.name] as String?,
      pageTitle: map?[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map?[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      disclaimerTitle: map?[TemplateVariables.disclaimerTitle.name] as String?,
      disclaimers: (map?[TemplateVariables.disclaimers.name] != null &&
              map![TemplateVariables.disclaimers.name].toString().isNotEmpty)
          ? json
              .decode(map?[TemplateVariables.disclaimers.name] as String)
              .cast<Map<String, dynamic>>() as List<Map<String, dynamic>>?
          : [],
    );
  }

  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(backgroundImageUrl!),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BIPageHeader(
              header: pageTitle!,
              pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl!,
            ),
            getAdvisorDetails(context),
            Text(
              disclaimerTitle!,
              textAlign: TextAlign.center,
              style: context.theme.textTheme.heading3Dark.copyWith(
                color: context.theme.accentDark,
                fontWeight: FontWeight.w700,
                fontSize: SmartsellSpacingConstants.spacing16,
              ),
            ),
            SizedBox(
              height: SmartsellSpacingConstants.spacing8,
            ),
            getDisclaimers(context),
          ],
        ),
        BIPageFooter(footerImageUrl: footerCornerImage ?? ""),
      ],
    );
  }

  Widget getAdvisorDetails(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        SmartsellSpacingConstants.spacing12,
        SmartsellSpacingConstants.spacing12,
        SmartsellSpacingConstants.spacing12,
        SmartsellSpacingConstants.spacing16,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.white,
          border: Border(
            bottom: BorderSide(
              color: context.theme.accentDark,
              width: SmartsellSpacingConstants.spacing2,
            ),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(SmartsellSpacingConstants.spacing12),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Padding(
                  padding:
                      EdgeInsets.only(top: SmartsellSpacingConstants.spacing16),
                  child: Text(
                    advisorName!,
                    style: context.theme.textTheme.heading1Dark.copyWith(
                      color: context.theme.accentDark,
                      fontSize: SmartsellSpacingConstants.spacing16,
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants.spacing4),
                Text(
                  advisorDesignation!,
                  style: context.theme.textTheme.paragraph2Dark.copyWith(
                    color: context.theme.fontColorDark,
                    fontSize: 14,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    SmartsellSpacingConstants.spacing8,
                    0,
                    SmartsellSpacingConstants.spacing16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (advisorEmail != null && advisorEmail!.isNotEmpty)
                        Row(
                          children: [
                            BIConfigurableImage(
                              imageUrl: advisorEmailImage,
                              height: SmartsellSpacingConstants.spacing16,
                              width: SmartsellSpacingConstants.spacing16,
                            ),
                            SizedBox(width: SmartsellSpacingConstants.spacing8),
                            Text(
                              advisorEmail!,
                              style: context.theme.textTheme.paragraph1Dark
                                  .copyWith(
                                color: context.theme.fontColorDark,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      SizedBox(width: SmartsellSpacingConstants.spacing8),
                      if (advisorMobileNumber != null &&
                          advisorMobileNumber!.isNotEmpty)
                        Row(
                          children: [
                            BIConfigurableImage(
                              imageUrl: advisorMobileNumberImage,
                              height: SmartsellSpacingConstants.spacing16,
                              width: SmartsellSpacingConstants.spacing16,
                            ),
                            SizedBox(width: SmartsellSpacingConstants.spacing8),
                            Text(
                              advisorMobileNumber!,
                              style: context.theme.textTheme.paragraph1Dark
                                  .copyWith(
                                color: context.theme.fontColorDark,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget getDisclaimers(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...?disclaimers
              ?.map(
                (e) => BIRichText(
                  richText: e["richText"] as Map<String, dynamic>,
                  textAlign: TextAlign.justify,
                  textStyle: context.theme.textTheme.paragraph3Dark.copyWith(
                    color: context.theme.fontColorDark,
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )
              .toList()
              .expand(
                (textWidget) => [
                  textWidget,
                  Text(
                    "",
                    textAlign: TextAlign.justify,
                    style: context.theme.textTheme.paragraph3Dark.copyWith(
                      color: context.theme.fontColorDark,
                      fontSize: 9,
                      fontWeight: FontWeight.w400,
                    ),
                  ), // Space between lines
                ],
              ),
        ],
      ),
    );
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return [build(context)];
  }
}
