import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/choice_header.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ReorderChosenSection extends StatelessWidget {
  final List<SectionWithInfo> selectedSections;

  const ReorderChosenSection(this.selectedSections, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((InputViewModel model) => model);
    final Presentation? selectedPresentation = viewModel.selectedPresentation.value;

    return Card(
      key: ValueKey<int>(
        selectedPresentation != null ? selectedPresentation.id : 0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(SmartsellSpacingConstants().l1),
        child: Column(
          children: [
            ChoiceHeader(
              number: 3,
              heading: context.watch<SmartsellAppTexts>().presentationStep3Name,
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
            ReorderableList(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: selectedSections.length,
              onReorder: (int oldIndex, int newIndex) {
                viewModel.reOrderSelectedSectionList(oldIndex: oldIndex, newIndex: newIndex);
              },
              proxyDecorator: (Widget child, int index, Animation<double> animation) {
                final SectionWithInfo sectionWithInfo = selectedSections[index];
                return _SectionCard(
                  key: ValueKey<int>(sectionWithInfo.section.id),
                  index: index,
                  sectionWithInfo: sectionWithInfo,
                  bgColor: context.theme.white.withOpacity(0.7),
                );
              },
              itemBuilder: (BuildContext context, int index) {
                final SectionWithInfo sectionWithInfo = selectedSections[index];
                return MouseRegion(
                  key: ValueKey<int>(sectionWithInfo.section.id),
                  cursor: SystemMouseCursors.click,
                  child: _SectionCard(
                    key: ValueKey<int>(sectionWithInfo.section.id),
                    index: index,
                    sectionWithInfo: sectionWithInfo,
                    bgColor: context.theme.white,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final SectionWithInfo sectionWithInfo;
  final int index;
  final Color bgColor;

  const _SectionCard({
    required Key key,
    required this.sectionWithInfo,
    required this.index,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: sectionWithInfo.sectionInfo.isPositionFixed,
      child: ReorderableDelayedDragStartListener(
        index: index,
        child: Container(
          margin: EdgeInsets.all(SmartsellSpacingConstants.spacing4),
          padding: EdgeInsets.all(SmartsellSpacingConstants().m),
          decoration: BoxDecoration(
            color: bgColor.withOpacity(sectionWithInfo.sectionInfo.isPositionFixed ? 0.5 : 1),
            borderRadius: const BorderRadius.all(Radius.circular(4.0)),
            boxShadow: [context.theme.smallShadow],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  sectionWithInfo.section.name,
                  style: context.theme.textTheme.heading4Dark
                      .withOpacity(sectionWithInfo.sectionInfo.isPositionFixed ? 0.5 : 1),
                ),
              ),
              if (sectionWithInfo.sectionInfo.isPositionFixed)
                const SizedBox()
              else
                SizedBox(width: SmartsellSpacingConstants().l1),
              if (sectionWithInfo.sectionInfo.isPositionFixed)
                const SizedBox()
              else
                Icon(
                  Icons.drag_handle,
                  size: 24,
                  color: context.theme.darkGrey,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
