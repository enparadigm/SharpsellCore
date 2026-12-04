import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class CoverTemplate extends BIBaseTemplate {
  String? planSubtitle =
      'A Non-Linked Non-Participating Endowment Life Insurance Plan';
  String? planName = 'Guaranteed Income Goal';
  String? planBenefitHighlight;
  String? disclaimer;
  String? giftLogoUrl;
  String introducingText = "INTRODUCING";

  String? insuredHeadingAddressText = '';
  String? insuredHeading = 'Hi, Mr Arun Subramanian';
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
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(coverImageUrl ?? ""),
              fit: BoxFit.cover,
            ),
          ),
        ),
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
            const Spacer(),
            showCustomerName(context),
            SizedBox(height: SmartsellSpacingConstants.spacing4),
          ],
        ),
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
      crossAxisAlignment: CrossAxisAlignment.end,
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
        Text(
          planName ?? "",
          textAlign: TextAlign.end,
          style: context.theme.textTheme.heading1Dark
              .copyWith(color: context.theme.accentDark, height: 1.3207),
        ),
        if (planSubtitle != null && planSubtitle!.isNotEmpty)
          Text(
            planSubtitle ?? "",
            textAlign: TextAlign.end,
            style: (disclaimer != null && disclaimer!.isNotEmpty)
                ? context.theme.textTheme.paragraph1Dark
                    .withColor(context.theme.primaryLight)
                : context.theme.textTheme.paragraph3Dark.copyWith(fontSize: 22),
          ),
        if (planBenefitHighlight != null && planBenefitHighlight!.isNotEmpty)
          Text(
            planBenefitHighlight ?? "",
            textAlign: TextAlign.end,
            style: context.theme.textTheme.paragraph3Dark
                .copyWith(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        SizedBox(height: SmartsellSpacingConstants.spacing12),
        ConstrainedBox(
            constraints:
                BoxConstraints(maxHeight: SmartsellSpacingConstants.spacing12),
            child: BIConfigurableImage(imageUrl: aboutPlanFooterImageUrl)),
        if (giftLogoUrl != null && giftLogoUrl!.isNotEmpty) ...[
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          Text(
            introducingText,
            style: context.theme.textTheme.paragraph2Dark
                .withColor(context.theme.accentDark),
          ),
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 64),
            child: BIConfigurableImage(
                height: SmartsellSpacingConstants.spacing32 * 2,
                imageUrl: giftLogoUrl),
          )
        ]
      ],
    );
  }

  Widget showCustomerName(BuildContext context) {
    return Container(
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
          if (insuredHeading != null)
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

  CoverTemplate({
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
  }) : super() {
    insuredHeading ??= '';
    if (insuredHeading!.startsWith('"')) {
      insuredHeading = insuredHeading!.substring(1, insuredHeading!.length - 1);
    }
  }

  factory CoverTemplate.fromMap(Map<String, dynamic> map) {
    return CoverTemplate(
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
      giftLogoUrl: map[TemplateVariables.coverGiftLogoUrl.name] as String?,
    );
  }
}
