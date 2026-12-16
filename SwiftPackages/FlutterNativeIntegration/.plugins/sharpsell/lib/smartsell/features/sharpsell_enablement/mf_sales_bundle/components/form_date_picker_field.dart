import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/app/common_widgets/mandatory_field_text.dart';

class FormDatePicker extends StatelessWidget {
  final String headingText;
  final String valueText;
  final bool isMandatory;

  const FormDatePicker({Key? key, required this.headingText, required this.valueText, this.isMandatory = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        getHeadingText(context, headingText, isMandatory),
        SizedBox(height: SmartsellSpacingConstants.spacing4,),
        Container(
          height: 40,
          decoration: BoxDecoration(
            borderRadius:
            const BorderRadius.all(Radius.circular(4.0)),
            border: Border.all(
              color: context.theme.grey2,
            ),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_month_outlined, size: 20,color: context.theme.iconGrey,),
              SizedBox(width: SmartsellSpacingConstants.spacing8,),
              Text(valueText, style: context.theme.textTheme.paragraph2Dark,),
            ],
          ),
        )
      ],
    );
  }

  Widget getHeadingText(BuildContext context, String headingText, bool isMandatory) {
    if (headingText.isNotEmpty) {
      if (isMandatory) {
        return MandatoryFieldText(title: headingText);
      } else {
        return Text(
          headingText,
          style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.darkGrey),
        );
      }
    } else {
      return Container();
    }
  }
}
