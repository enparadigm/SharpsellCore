// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/components/sharpsell_tooltip/just_the_tooltip.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/app/common_widgets/mandatory_field_text.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

@Deprecated(
  'Use SharpsellTextField from package:sharpsell_design_library/app/app.dart. '
  'Kept only for fields that need growable min/max lines.',
)
class SharpsellTextFieldWithSuffixHelperWidget extends StatefulWidget {
  final bool isMandatory;
  final String headingText;
  final String subHeadingText;
  final String? hintText;
  final bool isCopyEnabled;
  final bool? isSuffixInfoEnabled;
  final bool isCurrencyFiled;
  final String? suffixInfo;
  final int? maxLines;
  final int? minLines;
  final int? minIntValue;
  final int? maxIntValue;
  final int? minValidationValue;
  final int? maxValidationValue;
  final bool isIntTextField;
  final bool isDoubleTextField;
  final int maxCharacterAllowed;
  final int? minCharacterAllowed;
  final String defaultValue;
  final Function(String text, bool isFieldContainsError) onTextChanged;
  final bool shouldShowCharCount;
  final EdgeInsets? contentPadding;
  final bool isTextFieldEnabled;
  final List<TextInputFormatter>? textInputFormatter;
  final String? initialValue;
  final bool? isValidationEnabledOnLoad;
  final TextInputType? keyboardType;
  final TextEditingController? customEditingController;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isUrlField;
  final bool shouldCheckWhitespaceForLength;
  final String? toolTipText;
  final FocusNode? focusNode;
  // final double? height;

  const SharpsellTextFieldWithSuffixHelperWidget({
    super.key,
    required this.isMandatory,
    this.headingText = '',
    this.subHeadingText = '',
    this.hintText = '',
    this.isCopyEnabled = false,
    this.maxLines = 5,
    this.minLines = 1,
    this.maxCharacterAllowed = 900,
    this.minCharacterAllowed = 0,
    required this.defaultValue,
    required this.onTextChanged,
    this.shouldShowCharCount = false,
    this.contentPadding,
    this.isTextFieldEnabled = true,
    this.textInputFormatter,
    this.initialValue,
    this.isSuffixInfoEnabled = false,
    this.isCurrencyFiled = true,
    this.suffixInfo = '',
    this.isValidationEnabledOnLoad = true,
    this.keyboardType,
    this.customEditingController,
    this.minIntValue,
    this.maxIntValue,
    this.minValidationValue,
    this.maxValidationValue,
    this.isIntTextField = false,
    this.isDoubleTextField = false,
    this.prefixIcon,
    this.suffixIcon,
    this.isUrlField = false,
    this.shouldCheckWhitespaceForLength = false,
    this.toolTipText,
    this.focusNode,
    // this.height,
  });

  @override
  State<SharpsellTextFieldWithSuffixHelperWidget> createState() => _SharpsellTextFieldWithSuffixHelperWidgetState();
}

class _SharpsellTextFieldWithSuffixHelperWidgetState extends State<SharpsellTextFieldWithSuffixHelperWidget>  {
  final TextEditingController textEditingController = TextEditingController();
  final BorderRadius partialBorderRadius = const BorderRadius.only(topLeft: Radius.circular(4.0), bottomLeft: Radius.circular(4.0));
  final BorderRadius fullBorderRadius = const BorderRadius.all(Radius.circular(4));
  final ValueNotifier<int> enteredCharCount = ValueNotifier(0);
  final ValueNotifier<bool> isFieldContainsError = ValueNotifier(false);
  List<TextInputFormatter> textInputFormatters = [];

  //region Build Functions
  @override
  void initState() {
    // Show error at run time if the mandatory fields are not available
    if (widget.isIntTextField) {
      assert(widget.minIntValue != null && widget.maxIntValue != null,
      "If isIntTextField is true then minIntValue and maxIntValue should contains value");
    }

    // Add the text input formatters
    textInputFormatters = [LengthLimitingTextInputFormatter(widget.maxCharacterAllowed + 1), ...widget.textInputFormatter ?? []];
    if (widget.isIntTextField) {
      textInputFormatters.add(FilteringTextInputFormatter.digitsOnly);
    } else if (widget.isDoubleTextField) {
      textInputFormatters.add(FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')));
    }
    super.initState();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Use Passed edit controller instead of default
    if (widget.customEditingController != null) {
      widget.customEditingController!.text = widget.defaultValue;
    } else {
      textEditingController.text = widget.defaultValue;
    }
    enteredCharCount.value = widget.defaultValue.length;

    if (widget.isValidationEnabledOnLoad!) checkIfAllValidationPassed();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Heading Widget
        Row(
          children: [
            getHeadingText(),
            const SizedBox(width: 4),
            if (widget.toolTipText != null)
              JustTheTooltip(
                content: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: SizedBox(
                    width: 200,
                    child: Text(
                      widget.toolTipText!,
                      textAlign: TextAlign.center,
                      style: context.theme.textTheme.paragraph2Dark,
                    ),
                  ),
                ),
                preferredDirection: AxisDirection.up,
                borderRadius: BorderRadius.circular(8),
                elevation: 3,
                tailLength: 8,
                tailBaseWidth: 12,
                child: const Icon(Icons.info_outlined, size: 14),
              )
          ],
        ),
        // 2. Text Field and Copy Widget
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ValueListenableBuilder<bool>(
                    valueListenable: isFieldContainsError,
                    builder: (_, charCount, __) {
                      return TextFormField(
                        selectAllOnFocus: false,
                        initialValue: widget.initialValue,
                        cursorColor: context.theme.grey3,
                        controller: widget.customEditingController ?? textEditingController,
                        textInputAction: TextInputAction.done,
                        maxLines: widget.maxLines,
                        minLines: widget.minLines,
                        keyboardType: getKeyboardType(),
                        enabled: widget.isTextFieldEnabled,
                        focusNode: widget.focusNode,
                        style: widget.isTextFieldEnabled
                            ? context.theme.textTheme.heading4Dark
                            : context.theme.textTheme.heading4Dark.copyWith(color: context.theme.grey3),
                        decoration: InputDecoration(
                          hintText: widget.hintText,
                          fillColor: widget.isTextFieldEnabled ? context.theme.white : context.theme.lightGrey,
                          filled: true,
                          isDense: true,
                          contentPadding: widget.contentPadding ??
                              EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing8, horizontal: SmartsellSpacingConstants.spacing12),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: isFieldContainsError.value ? context.theme.vermilion : context.theme.grey2),
                            borderRadius: (widget.isCopyEnabled || widget.isSuffixInfoEnabled!) ? partialBorderRadius : fullBorderRadius,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: isFieldContainsError.value ? context.theme.vermilion : context.theme.grey2),
                            borderRadius: (widget.isCopyEnabled || widget.isSuffixInfoEnabled!) ? partialBorderRadius : fullBorderRadius,
                          ),
                          prefixIcon: widget.prefixIcon,
                          suffixIcon: widget.suffixIcon,
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: context.theme.grey2),
                            borderRadius: (widget.isCopyEnabled || widget.isSuffixInfoEnabled!) ? partialBorderRadius : fullBorderRadius,
                          ),
                        ),
                        inputFormatters: textInputFormatters,
                        onChanged: (value) {
                          checkIfAllValidationPassed();
                          enteredCharCount.value = value.trim().length;
                          EasyDebounce.debounce(
                            '${widget.key}-debouncer',
                            const Duration(milliseconds: 100),
                            () => widget.onTextChanged(value, isFieldContainsError.value),
                          );
                        },
                      );
                    }),
              ),
              if (widget.isCopyEnabled)
                ValueListenableBuilder<int>(
                    valueListenable: enteredCharCount,
                    builder: (_, charCount, __) {
                      return getCopyButton(context, hasValue: charCount != 0);
                    }),
              if (widget.isSuffixInfoEnabled!) getGrowableSuffixWidget(context),
            ],
          ),
        ),
        // 3. SubHeading and Text Count
        ValueListenableBuilder<int>(
          valueListenable: enteredCharCount,
          builder: (_, charCount, __) {
            return Row(
              children: [
                if (widget.subHeadingText.isNotEmpty || isFieldContainsError.value)
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: getSubHeadingText(),
                    ),
                  ),
                if (widget.shouldShowCharCount) ...[
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text('$charCount/${widget.maxCharacterAllowed}',
                        style: context.theme.textTheme.paragraph1Dark
                            .copyWith(color: isFieldContainsError.value ? context.theme.vermilion : context.theme.darkGrey)),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
  //endregion


  //region Common Functions
  TextInputType? getKeyboardType() {
    if (widget.keyboardType != null) {
      return widget.keyboardType!;
    } else {
      if (widget.isIntTextField) {
        if (widget.isIntTextField) {
          ///Since, the return is not available in iOS number keyboard,
          ///showing signed keyboard which have default text input action
          return const TextInputType.numberWithOptions(signed: true);
        }
        return TextInputType.number;
      } else if (widget.isDoubleTextField) {
        return const TextInputType.numberWithOptions(decimal: true);
      } else {
        return null;
      }
    }
  }

  void checkIfAllValidationPassed() {
    // Int TextField Validation

    /*
    * Check if the text filed is URL and check if the entered text contains https to show the warning
    */
    if (widget.isUrlField) {
      final userEnteredText = textEditingController.text;
      if (userEnteredText.contains('https')) {
        isFieldContainsError.value = false;
      } else {
        isFieldContainsError.value = true;
      }
      return;
    }

    // Check if the text filed is int validation and check if the entered text is within min and max value
    if ((widget.isIntTextField || widget.isDoubleTextField) &&
        ((widget.minIntValue != null && widget.maxIntValue != null) || widget.maxValidationValue != null || widget.minValidationValue != null)) {
      var userEnteredText = textEditingController.text;
      if (widget.customEditingController != null) userEnteredText = widget.customEditingController!.text;

      if (isEnteredTextEmpty(textLength: userEnteredText.trim().length) ||
          isIntOrDoubleValidationOutOfRange(text: userEnteredText) ||
          maxValueComparisonValidation(text: userEnteredText) ||
          minValueComparisonValidation(text: userEnteredText)) {
        isFieldContainsError.value = true;
      } else {
        isFieldContainsError.value = false;
      }
      return;
    }

    // TextField Validation
    var textLength = widget.shouldCheckWhitespaceForLength ? textEditingController.text.length : textEditingController.text.trim().length;
    if (widget.customEditingController != null) {
      textLength = widget.customEditingController!.text.length;
    }
    // 1. Check if text is empty
    // 2. check if text exceeded max char length
    // 3. check text is lower than minimum char
    if (isEnteredTextEmpty(textLength: textLength) ||
        isMaximumCharLimitReached(textLength: textLength) ||
        isMinimumCharLimitNotReached(textLength: textLength)) {
      isFieldContainsError.value = true;
    } else {
      isFieldContainsError.value = false;
    }
  }

  bool  isIntOrDoubleValidationOutOfRange({required String text}) {
    if ((widget.isIntTextField || widget.isDoubleTextField) && widget.minIntValue != null && widget.maxIntValue != null && text.isNotEmpty) {
      try {
        // Double Validation
        if (widget.isDoubleTextField){
          final double parsedValue = double.tryParse(text) ?? 0.0;
          return parsedValue < widget.minIntValue!.toDouble() || parsedValue > widget.maxIntValue!.toDouble();
        }
        // Int Validation
        final textInIntValue = int.tryParse(text);
        if (textInIntValue != null) {
          return textInIntValue < widget.minIntValue! || textInIntValue > widget.maxIntValue!;
        } else {
          Log.e('Sharpsell - TextField Error - Failed to parse $text to int value');
          return true;
        }
      } catch (e) {
        Log.e('Sharpsell - TextField Error - Failed to parse $text to int value - $e');
      }
    }
    return false;
  }

  bool maxValueComparisonValidation({required String text}) {
    if (widget.isIntTextField && widget.maxValidationValue != null && text.isNotEmpty) {
      try {
        final textInIntValue = int.tryParse(text);
        if (textInIntValue != null) {
          return textInIntValue > widget.maxValidationValue!;
        } else {
          Log.e('Sharpsell - TextField Error - Failed to parse $text to int value');
          return true;
        }
      } catch (e) {
        Log.e('Sharpsell - TextField Error - Failed to parse $text to int value - $e');
      }
    }
    return false;
  }

  bool minValueComparisonValidation({required String text}) {
    if (widget.isIntTextField && widget.minValidationValue != null && text.isNotEmpty) {
      try {
        final textInIntValue = int.tryParse(text);
        if (textInIntValue != null) {
          return textInIntValue < widget.minValidationValue!;
        } else {
          Log.e('Sharpsell - TextField Error - Failed to parse $text to int value');
          return false;
        }
      } catch (e) {
        Log.e('Sharpsell - TextField Error - Failed to parse $text to int value - $e');
      }
    }
    return false;
  }

  bool isEnteredTextEmpty({required int textLength}) {
    return widget.isMandatory && (textLength == 0);
  }

  bool isMaximumCharLimitReached({required int textLength}) {
    return textLength > widget.maxCharacterAllowed;
  }

  bool isMinimumCharLimitNotReached({required int textLength}) {
    return (textLength > 0) && (textLength < (widget.minCharacterAllowed ?? 0));
  }
  //endregion

  // region Widgets Functions
  Widget getHeadingText() {
    if (widget.headingText.isNotEmpty) {
      if (widget.isMandatory) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: MandatoryFieldText(title: widget.headingText),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Text(
            widget.headingText,
            style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.darkGrey),
          ),
        );
      }
    } else {
      return Container();
    }
  }

  Widget getSubHeadingText() {
    String subHeadingText = widget.subHeadingText;
    var textLength = widget.shouldCheckWhitespaceForLength ? textEditingController.text.length : textEditingController.text.trim().length;
    var userEnteredText = textEditingController.text;
    if (widget.customEditingController != null) {
      textLength =
      widget.shouldCheckWhitespaceForLength ? widget.customEditingController!.text.length : widget.customEditingController!.text.trim().length;
      userEnteredText = widget.customEditingController!.text;
    }
    Color textColor = context.theme.grey600;
    if (isFieldContainsError.value) {
      if (isIntOrDoubleValidationOutOfRange(text: userEnteredText)) {
        if (widget.isCurrencyFiled) {
          subHeadingText =
          "Min value should be ${SharpsellStringConstants.stringRupeeSymbol}${Utility().formatAmount(widget.minIntValue)} and Max value should be ${SharpsellStringConstants.stringRupeeSymbol}${Utility().formatAmount(widget.maxIntValue)}  ";
        } else {
          subHeadingText = "Min value should be ${widget.minIntValue} and Max value should be ${widget.maxIntValue}  ";
        }

        textColor = context.theme.vermilion;
      } else if (maxValueComparisonValidation(text: userEnteredText) && widget.isCurrencyFiled) {
        subHeadingText =
        "Entered value cannot be more than ${SharpsellStringConstants.stringRupeeSymbol}${Utility().formatAmount(widget.maxValidationValue)}";
        textColor = context.theme.vermilion;
      } else if (minValueComparisonValidation(text: userEnteredText) && widget.isCurrencyFiled) {
        subHeadingText =
        "Entered value cannot be less than ${SharpsellStringConstants.stringRupeeSymbol}${Utility().formatAmount(widget.minValidationValue)}";
        textColor = context.theme.vermilion;
      } else if (isEnteredTextEmpty(textLength: textLength)) {
        subHeadingText = "Can't be empty";
        textColor = context.theme.vermilion;
      } else if (isMaximumCharLimitReached(textLength: textLength)) {
        subHeadingText = "Maximum character length should be below ${widget.maxCharacterAllowed}";
        textColor = context.theme.vermilion;
      } else if (isMinimumCharLimitNotReached(textLength: textLength)) {
        subHeadingText = "Minimum character length should be above ${widget.minCharacterAllowed}";
        textColor = context.theme.vermilion;
      } else if (widget.isUrlField) {
        subHeadingText = "Warning: The URL is not the standard format.";
        textColor = context.theme.vermilion;
      }
    }
    return Text(
      subHeadingText,
      maxLines: 2,
      style: context.theme.textTheme.paragraph1Dark.copyWith(color: textColor),
    );
  }

  Widget getCopyButton(BuildContext context, {required bool hasValue}) {
    return SizedBox(
      width: 40,
      height: double.infinity,
      child: Tooltip(
        message: "Copy Text",
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: context.theme.grey3, width: 1),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
            ),
            child: InkWell(
              onTap: !hasValue
                  ? () {}
                  : () async {
                await Clipboard.setData(ClipboardData(
                    text: (widget.customEditingController != null) ? widget.customEditingController!.text : textEditingController.text));
                Toast.show(context: context, text: "Data copied");
              },
              child: Icon(
                Icons.copy,
                size: 20.0,
                color: hasValue ? context.theme.darkGrey : context.theme.lightGrey,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getGrowableSuffixWidget(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      child: Container(
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: context.theme.grey3, width: 1),
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 14, right: 12),
            child: Text(
              widget.suffixInfo!,
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
        ),
      ),
    );
  }

// endregion Widgets Functions
}
