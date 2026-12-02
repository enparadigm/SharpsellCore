import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class ComboCoverTemplate extends BIBaseTemplate {
  String? planSubtitle = '';
  String? planName = '';
  String? planBenefitHighlight;
  String? disclaimer;
  String? giftLogoUrl;
  String? introducingText;

  String? insuredHeadingAddressText = '';
  String? insuredHeading = '';
  String? coverImageUrl;
  String? brandLogoUrl;
  String? aboutPlanFooterImageUrl;

  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.theme.white,
      child: getCoverBody(context),
    );
  }

  Widget getCoverBody(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: SmartsellSpacingConstants.spacing12),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: SmartsellSpacingConstants.spacing48,
              ),
              child: Align(
                alignment: Alignment.topRight,
                child: BIConfigurableImage(imageUrl: brandLogoUrl),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing12,
              ),
              child: _planNameWithFeature(context),
            ),
            Container(
              color: context.theme.primaryLight,
              height: SmartsellSpacingConstants.spacing4,
            ),
            Expanded(
                child: BIConfigurableImage(
              imageUrl: coverImageUrl,
              boxFit: BoxFit.cover,
            )),
          ],
        ),
        Align(
            alignment: Alignment.bottomRight, child: showCustomerName(context)),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            color: context.theme.accentDark,
            height: SmartsellSpacingConstants.spacing4,
          ),
        ),
      ],
    );
  }

  Widget _planNameWithFeature(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: SmartsellSpacingConstants.spacing12,
        ),
        if (disclaimer != null && disclaimer!.isNotEmpty)
          Text(
            disclaimer!,
            textAlign: TextAlign.justify,
            style: context.theme.textTheme.paragraph3Dark.copyWith(
              color: context.theme.accentDark,
              fontSize: SmartsellSpacingConstants.spacing8,
            ),
          ),
        if (planName != null && planName!.isNotEmpty)
          Transform(
            transform: Matrix4.skew(-30 / 100, 0),
            child: Container(
              color: context.theme.accentDark,
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing32 * 2,
                vertical: SmartsellSpacingConstants.spacing8,
              ),
              child: Text(
                planName ?? "",
                textAlign: TextAlign.center,
                style: context.theme.textTheme.heading1Dark.copyWith(
                    color: context.theme.primaryLight,
                    height: 1.3207,
                    shadows: [
                      Shadow(
                          color: context.theme.fullBlack,
                          offset: const Offset(1, 1)),
                      Shadow(
                          color: context.theme.white,
                          offset: const Offset(-0.5, -0.5)),
                    ]),
              ),
            ),
          ),
        if (planSubtitle != null && planSubtitle!.isNotEmpty) ...[
          SizedBox(
            height: SmartsellSpacingConstants.spacing8,
          ),
          Text(
            planSubtitle ?? "",
            textAlign: TextAlign.center,
            style: context.theme.textTheme.paragraph1Dark
                .withColor(context.theme.primaryLight),
          ),
        ],
        if (introducingText != null && introducingText!.isNotEmpty) ...[
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          Text(
            introducingText!,
            style: context.theme.textTheme.paragraph2Dark
                .withColor(context.theme.accentDark),
          ),
        ],
        if (aboutPlanFooterImageUrl != null &&
            aboutPlanFooterImageUrl!.isNotEmpty) ...[
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          ConstrainedBox(
            constraints:
                BoxConstraints(maxHeight: SmartsellSpacingConstants.spacing12),
            child: BIConfigurableImage(imageUrl: aboutPlanFooterImageUrl),
          )
        ],
        if (giftLogoUrl != null && giftLogoUrl!.isNotEmpty) ...[
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 128),
            child: BIConfigurableImage(imageUrl: giftLogoUrl),
          )
        ],
        SizedBox(
          height: SmartsellSpacingConstants.spacing12,
        ),
      ],
    );
  }

  Widget showCustomerName(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Color(0xFF1E2836),
          ],
        ),
      ),
      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (insuredHeadingAddressText != null)
            Text(
              insuredHeadingAddressText ?? '',
              style: context.theme.textTheme.paragraph3Light
                  .copyWith(fontSize: 14),
            ),
          if (insuredHeading != null && insuredHeading!.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing4),
              child: Text(
                insuredHeading!,
                style: context.theme.textTheme.paragraph3Light
                    .copyWith(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return [build(context)];
  }

  ComboCoverTemplate({
    required this.planSubtitle,
    this.planBenefitHighlight,
    required this.planName,
    required this.insuredHeading,
    required this.coverImageUrl,
    required this.aboutPlanFooterImageUrl,
    required this.brandLogoUrl,
    required this.insuredHeadingAddressText,
    required this.disclaimer,
    required this.giftLogoUrl,
    required this.introducingText,
  }) : super() {
    insuredHeading ??= '';
    if (insuredHeading!.startsWith('"')) {
      insuredHeading = insuredHeading!.substring(1, insuredHeading!.length - 1);
    }
  }

  factory ComboCoverTemplate.fromMap(Map<String, dynamic> map) {
    return ComboCoverTemplate(
      insuredHeading: map[TemplateVariables.insuredHeading.name] as String?,
      insuredHeadingAddressText:
          map[TemplateVariables.insuredHeadingAddressText.name] as String?,
      brandLogoUrl: map[TemplateVariables.brandLogoUrl.name] as String?,
      planName: map[TemplateVariables.planName.name] as String?,
      planSubtitle: map[TemplateVariables.planSubtitle.name] as String?,
      coverImageUrl: map[TemplateVariables.coverImageUrl.name] as String?,
      aboutPlanFooterImageUrl:
          map[TemplateVariables.aboutPlanFooterImageUrl.name] as String?,
      planBenefitHighlight:
          map[TemplateVariables.planBenefitHighlight.name] as String?,
      disclaimer: map[TemplateVariables.coverDisclaimer.name] as String?,
      introducingText:
          map[TemplateVariables.coverIntroducingText.name] as String?,
      giftLogoUrl: map[TemplateVariables.coverGiftLogoUrl.name] as String?,
    );
  }
}
