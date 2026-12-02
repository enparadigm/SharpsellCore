import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_drop_down.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/smartsell/app/common_helpers/text_field_validators.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';
import 'package:sharpsell_design_library/app/app.dart'
    show HeaderInfo, InputFieldType, SharpsellTextField;

/// A widget that provides integer filtering functionality with operator selection
/// and value input fields. Supports both single value and range (between) filtering.
///
/// This widget allows users to:
/// - Select an operator from a dropdown (e.g., <, >, =, Between)
/// - Enter integer values for filtering
/// - Use two input fields when "Between" operator is selected
/// - Apply validation to ensure proper range values
/// - Clear current selection
class IntegerFilterWidget extends StatefulWidget {
  /// The currently selected operator (e.g., '<', '>', '=', 'Between')
  final String? selectedOperator;
  final String? selectedValue;
  final List<SortAndFilterValues> operatorRangeList;
  final Function(String operator, String value) onFilterChanged;
  final Function() onClearSelection;

  /// Creates an IntegerFilterWidget
  ///
  /// [selectedOperator] - The initially selected operator
  /// [selectedValue] - The initially selected value(s)
  /// [onFilterChanged] - Callback for filter changes
  /// [onClearSelection] - Callback for clear selection
  /// [operatorRangeList] - List of available operators
  const IntegerFilterWidget({
    super.key,
    this.selectedOperator,
    this.selectedValue,
    required this.onFilterChanged,
    required this.onClearSelection,
    required this.operatorRangeList,
  });

  @override
  State<IntegerFilterWidget> createState() => _IntegerFilterWidgetState();
}

class _IntegerFilterWidgetState extends State<IntegerFilterWidget> {
  //region Property Declaration
  late TextEditingController _valueController;
  late TextEditingController _fromValueController;
  late TextEditingController _toValueController;
  String _selectedOperator = '';
  String _selectedValue = '';

  /// List of operators formatted for dropdown
  List<DropDownValueModel> _operatorList = [];
  //endregion

  //region Build Methods
  /// Initializes the widget state
  ///
  /// Sets up text controllers, selected operator, and initializes
  /// the operator list and value controllers with existing values.
  @override
  void initState() {
    super.initState();
    _valueController = TextEditingController();
    _fromValueController = TextEditingController();
    _toValueController = TextEditingController();
    _selectedOperator = widget.selectedOperator ?? widget.operatorRangeList.first.identifierKey;
    _selectedValue = widget.selectedValue ?? '';
    _initializeOperatorList();
    _initializeValueControllers();
  }

  /// Disposes of text controllers to prevent memory leaks
  @override
  void dispose() {
    _valueController.dispose();
    _fromValueController.dispose();
    _toValueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Clear selection button
        if (_hasSelection()) _buildClearSelectionButton(context),

        _buildOperatorField(context),
        SizedBox(height: SmartsellSpacingConstants.spacing16),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing24,
            vertical: SmartsellSpacingConstants.spacing12,
          ),
          child: _buildValueField(context),
        ),
      ],
    );
  }
  //endregion

  //region Widget Methods
  /// Builds the clear selection button
  ///
  /// Shows a red "Clear selection" button when there's an active selection
  Widget _buildClearSelectionButton(BuildContext context) {
    return InkWell(
      onTap: _clearSelection,
      child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing24,
                vertical: SmartsellSpacingConstants.spacing12,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.close,
                    size: 16,
                    color: context.theme.brandPrimaryLight,
                  ),
                  SizedBox(width: SmartsellSpacingConstants.spacing8),
                  Text(
                    'Clear selection',
                    style: context.theme.textTheme.paragraph3Dark.copyWith(
                      color: context.theme.brandPrimaryLight,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: context.theme.grey2),
          ],
        ),
    );
  }

  /// Checks if there's any selection made
  ///
  /// Returns true if there's a selected operator or value
  bool _hasSelection() {
    return _selectedOperator.isNotEmpty &&
        (_valueController.text.isNotEmpty ||
            _fromValueController.text.isNotEmpty ||
            _toValueController.text.isNotEmpty);
  }

  /// Clears the current selection
  ///
  /// Resets all controllers and calls the clear selection callback
  void _clearSelection() {
    setState(() {
      _selectedValue = '';
      _valueController.clear();
      _fromValueController.clear();
      _toValueController.clear();
      _selectedOperator = widget.operatorRangeList.isNotEmpty ? widget.operatorRangeList.first.identifierKey : '';
    });
    widget.onClearSelection();
  }

  /// Builds the operator selection dropdown field
  ///
  /// Creates a dropdown with available operators and handles
  /// selection changes with validation for "Between" operator.
  Widget _buildOperatorField(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SmartsellSpacingConstants.spacing24,
        vertical: SmartsellSpacingConstants.spacing12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operator',
            style: context.theme.textTheme.paragraph2Dark.copyWith(
              color: context.theme.darkGrey,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          SharpsellDropdown(
            dropDownList: _operatorList,
            initialValue: _selectedOperator,
            dropDownTitle: 'Select Operator',
            isSearchEnabled: false,
            onChanged: (dynamic selectedOperator) {
              setState(() {
                _selectedOperator = selectedOperator.value as String;
              });
              // Trigger callback with current value if it exists
              if (_selectedOperator.toLowerCase() == 'between') {
                if (_fromValueController.text.isNotEmpty && _toValueController.text.isNotEmpty) {
                  // Apply validation when switching to between
                  _handleFromValueChange(_fromValueController.text);
                }
              } else if (_valueController.text.isNotEmpty && _isValidInteger(_valueController.text)) {
                widget.onFilterChanged(_selectedOperator, _valueController.text);
              }
            },
          ),
        ],
      ),
    );
  }

  /// Builds the value input field(s) based on selected operator
  ///
  /// Returns either:
  /// - Single value field for operators like <, >, =
  /// - Two value fields (From/To) for "Between" operator
  Widget _buildValueField(BuildContext context) {
    if (_selectedOperator.toLowerCase() == 'between') {
      return _buildBetweenValueFields(context);
    } else {
      return _buildSingleValueField(context);
    }
  }

  /// Builds a single value input field for non-range operators
  ///
  /// Used for operators like <, >, =, etc.
  /// Includes integer validation and debounced callback.
  Widget _buildSingleValueField(BuildContext context) {
    return SharpsellTextField(
      key: const ValueKey('integer-filter-value'),
      headerInfo: const HeaderInfo(headingText: 'Value'),
      hintText: 'Enter value',
      controller: _valueController,
      inputType: InputFieldType.numbers,
      enableDebounce: true,
      autoValidateMode: AutovalidateMode.always,
      validator: TextFieldValidators()
        ..minNumber(0)
        ..maxNumber(1000000),
      onTextChanged: (text, isFieldContainsError) {
        if (text.isNotEmpty && !isFieldContainsError) {
          widget.onFilterChanged(_selectedOperator, text);
        }
      },
    );
  }

  /// Builds two value input fields for "Between" operator
  ///
  /// Creates "From" and "To" fields with:
  /// - Debounced input handling to prevent excessive callbacks
  /// - Integer validation
  /// - Range validation (From cannot be greater than To)
  Widget _buildBetweenValueFields(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBetweenField(
          headingText: 'From',
          hintText: 'Enter from value',
          controller: _fromValueController,
          debounceKey: 'between-from-field',
          onValueChange: _handleFromValueChange,
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing16),
        _buildBetweenField(
          headingText: 'To',
          hintText: 'Enter to value',
          controller: _toValueController,
          debounceKey: 'between-to-field',
          onValueChange: _handleToValueChange,
        ),
      ],
    );
  }
  //endregion

  //region Custom Methods
  /// Initializes value controllers with existing values
  ///
  /// Parses existing values based on operator type:
  /// - For "Between": splits "from TO to" format
  /// - For others: uses single value
  /// Only assigns integer values to controllers, keeps empty if non-integer
  void _initializeValueControllers() {
    if (_selectedValue.isNotEmpty) {
      if (_selectedOperator.toLowerCase() == 'between') {
        // Parse the value if it's in "from TO to" format
        final parts = _selectedValue.split(' TO ');
        if (parts.length == 2) {
          // Only assign if both parts are valid integers
          if (_isValidInteger(parts[0])) {
            _fromValueController.text = parts[0];
          }
          if (_isValidInteger(parts[1])) {
            _toValueController.text = parts[1];
          }
        }
      } else {
        // Only assign if the value is a valid integer
        if (_isValidInteger(_selectedValue)) {
          _valueController.text = _selectedValue;
        }
      }
    }
  }

  /// Initializes the operator dropdown list
  ///
  /// Converts SortAndFilterValues to DropDownValueModel format
  /// for use with SharpsellDropdown component.
  void _initializeOperatorList() {
    _operatorList = widget.operatorRangeList.map((operator) {
      return DropDownValueModel(
        name: operator.displayName,
        value: operator.identifierKey,
      );
    }).toList();
  }

  /// Handles changes to the "From" value field
  ///
  /// Wrapper method that calls the common validation logic
  /// with isFromField set to true.
  void _handleFromValueChange(String fromValue) {
    _handleValueChange(fromValue, _toValueController.text, isFromField: true);
  }

  /// Handles changes to the "To" value field
  ///
  /// Wrapper method that calls the common validation logic
  /// with isFromField set to false.
  void _handleToValueChange(String toValue) {
    _handleValueChange(_fromValueController.text, toValue, isFromField: false);
  }

  /// Common validation logic for range values
  ///
  /// Validates that From value is not greater than To value.
  /// If invalid, automatically adjusts To value to From + 5.
  ///
  /// [fromValue] - The from field value
  /// [toValue] - The to field value
  /// [isFromField] - Whether the change originated from the from field
  void _handleValueChange(String fromValue, String toValue, {required bool isFromField}) {
    final fromInt = int.tryParse(fromValue);
    final toInt = int.tryParse(toValue);

    if (fromInt != null && toInt != null) {
      // Validation 1: From value cannot be greater than To value
      if (fromInt > toInt) {
        // Validation 3: If To value is less than From value, set To = From + 5
        final newToValue = fromInt + 5;
        _toValueController.text = newToValue.toString();
        _triggerFilterCallback(fromValue, newToValue.toString());
      } else {
        _triggerFilterCallback(fromValue, toValue);
      }
    } else if (fromInt != null && toValue.isNotEmpty) {
      _triggerFilterCallback(fromValue, toValue);
    } else if (toInt != null && fromValue.isNotEmpty) {
      _triggerFilterCallback(fromValue, toValue);
    }
  }

  /// Triggers the filter callback with the current values
  ///
  /// Formats the values appropriately:
  /// - For range values: "fromValue TO toValue"
  /// - For empty values: empty string
  ///
  /// [fromValue] - The from field value
  /// [toValue] - The to field value
  void _triggerFilterCallback(String fromValue, String toValue) {
    if (fromValue.isNotEmpty && toValue.isNotEmpty) {
      widget.onFilterChanged(_selectedOperator, '$fromValue TO $toValue');
    } else {
      widget.onFilterChanged(_selectedOperator, '');
    }
  }

  /// Builds a reusable between field widget
  ///
  /// Creates a text field with debounced input handling for between operator
  Widget _buildBetweenField({
    required String headingText,
    required String hintText,
    required TextEditingController controller,
    required String debounceKey,
    required Function(String) onValueChange,
  }) {
    return SharpsellTextField(
      key: ValueKey(debounceKey),
      headerInfo: HeaderInfo(headingText: headingText),
      hintText: hintText,
      controller: controller,
      inputType: InputFieldType.numbers,
      enableDebounce: true,
      autoValidateMode: AutovalidateMode.always,
      validator: TextFieldValidators()
        ..minNumber(0)
        ..maxNumber(1000000),
      onTextChanged: (text, isFieldContainsError) {
        if (text.isNotEmpty && !isFieldContainsError) {
          EasyDebounce.debounce(debounceKey, const Duration(seconds: 1), () {
            onValueChange(text);
          });
        }
      },
    );
  }

  /// Validates if a string represents a valid integer within constraints
  ///
  /// Checks if the value is:
  /// - Not empty
  /// - Not starting with negative sign
  /// - A valid integer
  /// - Within maximum value limit (999999999)
  ///
  /// [value] - The string value to validate
  /// Returns true if valid integer, false otherwise
  bool _isValidInteger(String value) {
    if (value.isEmpty) return false;

    // Check if the string starts with a negative sign
    if (value.startsWith('-')) return false;

    final intValue = int.tryParse(value);
    if (intValue == null) return false;

    return true;
  }
  //endregion
}
