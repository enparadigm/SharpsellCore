import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/common_widgets/bi_configurable_image.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_footer.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_rich_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class KeyFeaturesTemplate extends BIBaseTemplate {
  String? pageTitle;
  String? pageHeaderBackgroundImageUrl;
  List<Map<String, dynamic>>? keyFeaturesTiles = [];
  String? backgroundImageUrl;
  String? pageFooterImageUrl;
  String? footerImage;
  String? footerCornerImage;

  KeyFeaturesTemplate({
    this.pageTitle,
    this.pageHeaderBackgroundImageUrl,
    this.backgroundImageUrl,
    this.keyFeaturesTiles,
    this.footerCornerImage,
    this.footerImage,
    this.pageFooterImageUrl,
  }) : super();

  factory KeyFeaturesTemplate.fromMap(Map<String, dynamic> map) {
    return KeyFeaturesTemplate(
      pageTitle: map[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      pageFooterImageUrl:
          map[TemplateVariables.pageFooterImageUrl.name] as String?,
      backgroundImageUrl:
          map[TemplateVariables.backgroundImageUrl.name] as String?,
      keyFeaturesTiles: (map[TemplateVariables.keyFeaturesTiles.name] != null &&
              map[TemplateVariables.keyFeaturesTiles.name]
                  .toString()
                  .isNotEmpty)
          ? json
              .decode(map[TemplateVariables.keyFeaturesTiles.name] as String)
              .cast<Map<String, dynamic>>() as List<Map<String, dynamic>>?
          : [],
      footerImage: map[TemplateVariables.footerImage.name] as String?,
      footerCornerImage:
          map[TemplateVariables.footerCornerImage.name] as String?,
    );
  }

  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(backgroundImageUrl ?? ""),
              fit: BoxFit.cover,
            ),
          ),
        ),
        BIPageHeader(
          header: pageTitle!,
          pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl!,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: SmartsellSpacingConstants.spacing48 * 2,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants.spacing12),
              child: keyFeaturesView(context),
            ),
            SizedBox(
              height: SmartsellSpacingConstants.spacing24,
            ),
            if ((keyFeaturesTiles?.length ?? 0) <= 4) _footerImage(),
          ],
        ),
        BIPageFooter(footerImageUrl: footerCornerImage),
      ],
    );
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return [build(context)];
  }

  Widget _footerImage() {
    return Expanded(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: AspectRatio(
          aspectRatio: 1.47,
          child: BIConfigurableImage(
            imageUrl: footerImage ?? '',
          ),
        ),
      ),
    );
  }

  Widget keyFeatureTileWidget(Map? tileInfo, BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
              constraints: const BoxConstraints.expand(height: 72),
              child: BIConfigurableImage(
                  imageUrl: tileInfo?["iconUrl"] as String?)),
          SizedBox(
            height: SmartsellSpacingConstants.spacing12,
          ),
          BIRichText(
              richText: tileInfo?["richText"] as Map<String, dynamic>,
              textStyle: context.theme.textTheme.paragraph1Dark),
        ],
      ),
    );
  }

  Widget keyFeaturesView(BuildContext context) {
    final keyFeatLen = keyFeaturesTiles?.length ?? 0;
    final List<Widget> widgets = [];
    for (int currIdx = 0; currIdx < keyFeatLen; currIdx += 2) {
      widgets.add(keyFeaturesRowBuilder(context,
          firstIndex: currIdx,
          secondIndex: currIdx + 1 < keyFeatLen ? currIdx + 1 : null));
      if (currIdx + 2 < keyFeatLen) {
        widgets.add(
          SizedBox(
            height: SmartsellSpacingConstants.spacing32,
          ),
        );
      }
    }

    return Column(children: widgets);
  }

  Widget keyFeaturesRowBuilder(
    BuildContext context, {
    required int firstIndex,
    int? secondIndex,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        keyFeatureTileWidget(keyFeaturesTiles?[firstIndex], context),
        if (secondIndex != null) ...[
          SizedBox(
            width: SmartsellSpacingConstants.spacing16,
          ),
          keyFeatureTileWidget(keyFeaturesTiles?[secondIndex], context),
        ],
      ],
    );
  }
}
