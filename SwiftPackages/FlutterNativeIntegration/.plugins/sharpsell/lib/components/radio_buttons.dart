import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/app/common_widgets/mandatory_field_text.dart';

class RadioButtons extends StatefulWidget {
  final Map<int, String> buttonMap;
  final Function(int) onChange;
  final String headingText;
  final bool isMandatory;
  final int defaultSelectedValue;

  const RadioButtons({
    Key? key,
    required this.buttonMap,
    required this.onChange,
    required this.headingText,
    required this.isMandatory,
    required this.defaultSelectedValue,
  }) : super(key: key);

  @override
  State<RadioButtons> createState() => _RadioButtonsState();
}

class _RadioButtonsState extends State<RadioButtons> {
  int _groupValue = -1;

  List<Widget> _buildButtons() {
    List<Widget> buttons = [];
    buttons.add(
      getHeadingText(context, widget.headingText, widget.isMandatory),
    );
    widget.buttonMap.forEach((key, value) {
      buttons.add(
        _myRadioButton(
          title: value,
          value: key,
          onChanged: (newValue) {
            if (newValue != null) {
              widget.onChange(newValue);
              setState(() {
                _groupValue = newValue;
              });
            }
          },
        ),
      );
    });
    return buttons;
  }

  Widget getHeadingText(
      BuildContext context, String headingText, bool isMandatory) {
    if (headingText.isNotEmpty) {
      if (isMandatory) {
        return MandatoryFieldText(title: headingText);
      } else {
        return Text(
          headingText,
          style: context.theme.textTheme.paragraph2Dark,
        );
      }
    } else {
      return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    _groupValue = widget.defaultSelectedValue;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _buildButtons(),
    );
  }

  Widget _myRadioButton(
      {required String title,
      required int value,
      required Function(int?) onChanged}) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding:
            EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing4),
        child: Row(
          children: [
            Radio<int>(
              activeColor: context.theme.brandSecondaryLight,
              value: value,
              groupValue: _groupValue,
              onChanged: onChanged,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            SizedBox(
              width: SmartsellSpacingConstants.spacing2,
            ), // Custom controlled spacing
            Expanded(
              child: Text(
                title,
                style: context.theme.textTheme.heading4Dark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
