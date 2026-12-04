import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_checkbox_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/choice_header.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ChooseSection extends StatelessWidget {
  final List<SectionWithInfo> sectionList;

  const ChooseSection(this.sectionList, {Key? key}) : super(key: key);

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
              number: 2,
              heading: context.watch<SmartsellAppTexts>().presentationStep2Name,
            ),
            SizedBox(height: SmartsellSpacingConstants().s),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: sectionList.length,
              itemBuilder: (context, index) => _SectionCheckBox(
                selectedSectionInfo: viewModel.selectedSections.value,
                sectionWithInfo: sectionList[index],
                onChanged: (sectionWithInfo, isChecked) {
                  viewModel.addOrRemoveFromSelectedSectionList(
                    changedSection: sectionWithInfo,
                    isChecked: isChecked,
                  );
                },
              ),
              separatorBuilder: (context, index) {
                return const SizedBox(height: 12);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCheckBox extends StatefulWidget {
  final SectionWithInfo sectionWithInfo;
  final List<SectionWithInfo> selectedSectionInfo;
  final Function(SectionWithInfo sectionWithInfo, bool isChecked) onChanged;

  const _SectionCheckBox({
    Key? key,
    required this.sectionWithInfo,
    required this.onChanged,
    required this.selectedSectionInfo,
  }) : super(key: key);

  @override
  __SectionCheckBoxState createState() => __SectionCheckBoxState();
}

class __SectionCheckBoxState extends State<_SectionCheckBox> {
  bool value = false;

  @override
  void initState() {
    super.initState();
    value = widget.sectionWithInfo.sectionInfo.isSelectedByDefault ||
        widget.sectionWithInfo.sectionInfo.isMandatory ||
        widget.selectedSectionInfo.contains(widget.sectionWithInfo);
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: widget.sectionWithInfo.sectionInfo.isMandatory,
      child: Opacity(
        opacity: widget.sectionWithInfo.sectionInfo.isMandatory ? 0.5 : 1,
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [context.theme.smallShadow],

            color: context.theme.white,
          ),
            child: SharpsellCheckBoxText(
                text: widget.sectionWithInfo.section.name,
                onChanged: (_) => updateCheckboxState(),
                initValue: value,
                isBorderVisible: false,
            ),
        ),
      ),
    );
  }

  void updateCheckboxState() {
    value = !value;
    setState(() {});
    widget.onChanged(widget.sectionWithInfo, value);
  }
}
