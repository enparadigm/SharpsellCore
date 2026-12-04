import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';

class DateRangeFilterWidget extends StatefulWidget {
  final DateTime? selectedStartDate;
  final DateTime? selectedEndDate;
  final String? selectedDateRange;
  final Function(String identifierKey, String startDate, String endDate) onCustomDateSelected;
  final Function(String identifierKey) onQuickRangeSelected;
  final Function() onClearSelection;
  final List<SortAndFilterValues> dateRangeList;

  const DateRangeFilterWidget({
    super.key,
    required this.selectedStartDate,
    required this.selectedEndDate,
    required this.onCustomDateSelected,
    required this.onQuickRangeSelected,
    required this.dateRangeList,
    this.selectedDateRange, required this.onClearSelection,
  });

  @override
  State<DateRangeFilterWidget> createState() => _DateRangeFilterWidgetState();
}

class _DateRangeFilterWidgetState extends State<DateRangeFilterWidget> {
  //region Property Declaration
  final customRange = 'custom_range';
  String _selectedRange = '';
  //endregion

  //region Build Methods
  @override
  void initState() {
    super.initState();
    if (widget.selectedDateRange != null && widget.selectedDateRange!.isNotEmpty) {
      _selectedRange = widget.selectedDateRange!;
    } else {
      _selectedRange = '';
    }
  }
  //endregion

  //region Build Methods
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildQuickSelectSection(context),
        SizedBox(height: SmartsellSpacingConstants.spacing16),
        if (_selectedRange == customRange) _buildDateRangeSection(context),
      ],
    );
  }

  /// Builds the quick select section with range options
  Widget _buildQuickSelectSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Clear selection button
        if (_selectedRange.isNotEmpty) _buildClearSelectionButton(context),

        Padding(
          padding: EdgeInsets.only(
            left: SmartsellSpacingConstants.spacing24,
            top: SmartsellSpacingConstants.spacing12,
          ),
          child: Text(
            'Select range',
            style: context.theme.textTheme.heading5Dark,
          ),
        ),
        SizedBox(height: SmartsellSpacingConstants.spacing12),
        Divider(height: 1, color: context.theme.grey2),
        ..._buildQuickItems(context),
      ],
    );
  }

  /// Builds the clear selection button
  Widget _buildClearSelectionButton(BuildContext context) {
    return InkWell(
      onTap: _clearSelection,
      child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing16,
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

  /// Clears the current selection
  void _clearSelection() {
    setState(() {
      _selectedRange = '';
    });
    widget.onClearSelection();
  }

  /// Builds list of quick range items
  List<Widget> _buildQuickItems(BuildContext context) {
    final List<Widget> items = [];

    // Add quick range options from the list
    if (widget.dateRangeList.isNotEmpty) {
      for (final quickRange in widget.dateRangeList) {
        if (quickRange.identifierKey != customRange) {
          items.add(_quickItem(context, quickRange.identifierKey, quickRange.displayName));
        }
      }
    }

    // Add Custom Range option
    items.add(_quickItem(context, customRange, 'Custom Range'));

    return items;
  }

  /// Builds individual quick range item
  Widget _quickItem(BuildContext context, String option, String label) {
    final bool isSelected = _selectedRange == option;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedRange = option;
        });
        if (option != customRange) {
          // Call the quick range callback
          widget.onQuickRangeSelected(option);
        }
      },
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                top: SmartsellSpacingConstants.spacing12,
                bottom: SmartsellSpacingConstants.spacing12,
                right: SmartsellSpacingConstants.spacing12,
              ),
              decoration: BoxDecoration(
                color: isSelected ? context.theme.brandSecondaryLight.withOpacity(0.1) : context.theme.white,
                border: Border(
                  bottom: BorderSide(
                    color: context.theme.lightGrey,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: SmartsellSpacingConstants.spacing24),
                      child: Text(
                        label,
                        style: context.theme.textTheme.paragraph3Dark.copyWith(
                          color: isSelected ? context.theme.brandSecondaryLight : context.theme.darkGrey,
                        ),
                      ),
                    ),
                  ),
                  if (isSelected)
                    SizedBox(
                      width: SmartsellSpacingConstants.spacing8,
                    ),
                  if (isSelected)
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: context.theme.brandSecondaryLight,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the custom date range section
  Widget _buildDateRangeSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Date range',
            style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.iconGrey),
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing4),
          _buildDateRangePicker(context),
        ],
      ),
    );
  }

  /// Builds the date range picker widget
  Widget _buildDateRangePicker(BuildContext context) {
    return InkWell(
      onTap: () => _showDateRangePicker(context),
      child: Container(
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
        decoration: BoxDecoration(
          border: Border.all(color: context.theme.grey2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.date_range_outlined,
              size: 20,
              color: context.theme.iconGrey,
            ),
            SizedBox(width: SmartsellSpacingConstants.spacing8),
            Expanded(
              child: Text(
                _getDateRangeDisplayText(),
                style: context.theme.textTheme.paragraph2Dark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Shows the date range picker dialog
  Future<void> _showDateRangePicker(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final firstDate = DateTime(2015, 8);

    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: today,
      initialDateRange: _getInitialDateRange(),
      builder: (context, child) => _buildDatePickerTheme(context, child),
    );

    if (picked != null) {
      _handleDateRangeSelection(context, picked);
    }
  }

  /// Gets the initial date range for the picker
  DateTimeRange? _getInitialDateRange() {
    if (widget.selectedStartDate != null && widget.selectedEndDate != null) {
      return DateTimeRange(
        start: widget.selectedStartDate!,
        end: widget.selectedEndDate!,
      );
    }
    return null;
  }

  /// Builds the themed date picker
  Widget _buildDatePickerTheme(BuildContext context, Widget? child) {

    final isMobileSize = context.getBreakPoint == BreakPoint.mobile;

    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.light(
          primary: context.theme.brandSecondaryLight,
          onPrimary: context.theme.white,
          onSurface: context.theme.iconGrey,
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: context.theme.brandSecondaryDark,
          ),
        ),
      ),
      child: Center(
        child: isMobileSize ? child :  SizedBox(width: 480, height: 600, child: child),
      ),
    );
  }



  /// Gets the display text for date range
  String _getDateRangeDisplayText() {
    if (widget.selectedStartDate != null && widget.selectedEndDate != null) {
      final startText = widget.selectedStartDate!.toString().toLocalDateTime(onlyDateFormat: true);
      final endText = widget.selectedEndDate!.toString().toLocalDateTime(onlyDateFormat: true);
      return '$startText - $endText';
    } else if (widget.selectedStartDate != null) {
      return '${widget.selectedStartDate!.toString().toLocalDateTime(onlyDateFormat: true)} - Select End Date';
    } else if (widget.selectedEndDate != null) {
      return 'Select Start Date - ${widget.selectedEndDate!.toString().toLocalDateTime(onlyDateFormat: true)}';
    } else {
      return 'Select Date Range';
    }
  }
  //endregion

  //region Custom  Methods

  /// Validates if the date range is within 365 days
  bool _isValidDateRange(DateTime startDate, DateTime endDate) {
    final difference = endDate.difference(startDate).inDays;
    return difference <= 365;
  }

  /// Sets start date time to 00:00:00
  DateTime _setStartDateTime(DateTime date) {
    return DateTime(date.year, date.month, date.day, 0, 0, 0);
  }

  /// Sets end date time to 23:59:59
  DateTime _setEndDateTime(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }

  /// Validates and processes date range selection
  void _handleDateRangeSelection(BuildContext context, DateTimeRange dateRange) {

    final startDate = _setStartDateTime(dateRange.start);
    final endDate = _setEndDateTime(dateRange.end);

    // Check if start date is after end date
    if (startDate.isAfter(endDate)) {
      ToastNew.show(
        context: context,
        title: 'From date cannot be after To date',
        type: ToastType.error,
      );
      return;
    }

    // Validate date range (365 days limit)
    if (!_isValidDateRange(startDate, endDate)) {
      ToastNew.show(
        context: context,
        title: 'Date range cannot exceed 365 days',
        type: ToastType.error,
      );
      return;
    }
    // Update both dates - pass identifierKey as first parameter
    widget.onCustomDateSelected('custom_range', getFormattedDate(startDate), getFormattedDate(endDate));
  }

  //TODO - Update the below with timeToUTC() form string ext - Aman's PR question.
  String getFormattedDate(DateTime date) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
  }
  //endregion
}
