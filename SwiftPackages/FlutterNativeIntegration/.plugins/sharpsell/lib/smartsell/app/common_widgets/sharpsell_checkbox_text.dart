import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/search_helper.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SharpsellCheckBoxText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? activeColor;
  final EdgeInsets? padding;
  final bool initValue;
  // Search Query and Searching will help to highlight the search string in case of list of checkboxes
  final String? searchQuery;
  final bool? isSearching;
  final bool? isBorderVisible;

  final Function(bool isChecked) onChanged;

  const SharpsellCheckBoxText({
    Key? key,
    required this.text,
    required this.onChanged,
    required this.initValue,
    this.textStyle,
    this.isSearching = false,
    this.searchQuery = '',
    this.activeColor,
    this.padding,
    this.isBorderVisible = true,
  }) : super(key: key);

  @override
  _SharpsellCheckBoxTextState createState() => _SharpsellCheckBoxTextState();
}

class _SharpsellCheckBoxTextState extends State<SharpsellCheckBoxText> {
  late bool value;

  @override
  void initState() {
    super.initState();
    value = widget.initValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: widget.isBorderVisible!  ? BoxDecoration(
        color: context.theme.white,
          border: Border.all(color: context.theme.grey2),
        borderRadius: const BorderRadius.all(Radius.circular(4)),
      ) : null,
      child: InkWell(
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
                child: widget.isSearching! ?  RichText(
                  text: TextSpan(
                    children: SearchHelper.highlightOccurrences(
                      context,
                      widget.text,
                      widget.searchQuery!,
                    ),
                    style: widget.textStyle,
                  ),
                ) : Text(
                  widget.text,
                  style: widget.textStyle,
                ),
              ),
            ],
          ),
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
