import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class LabelCheckBox extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? activeColor;
  final EdgeInsets? padding;
  final bool initValue;

  final Function(bool isChecked) onChanged;

  const LabelCheckBox({
    Key? key,
    required this.text,
    required this.onChanged,
    required this.initValue,
    this.textStyle,
    this.activeColor,
    this.padding,
  }) : super(key: key);

  @override
  _LabelCheckBoxState createState() => _LabelCheckBoxState();
}

class _LabelCheckBoxState extends State<LabelCheckBox> {
  late bool value;

  @override
  void initState() {
    super.initState();
    value = widget.initValue;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        updateCheckboxState();
      },
      child: Padding(
        padding: widget.padding ?? EdgeInsets.all(SmartsellSpacingConstants().s),
        child: Row(
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: Checkbox(
                activeColor: widget.activeColor ?? context.theme.brandSecondaryLight,
                value: value,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onChanged: (bool? value) {
                  updateCheckboxState();
                },
              ),
            ),
            SizedBox(width: SmartsellSpacingConstants.spacing12),
            Expanded(
              child: Text(
                widget.text,
                style: widget.textStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void updateCheckboxState() {
    value = !value;
    setState(() {});
    widget.onChanged(value);
  }
}
