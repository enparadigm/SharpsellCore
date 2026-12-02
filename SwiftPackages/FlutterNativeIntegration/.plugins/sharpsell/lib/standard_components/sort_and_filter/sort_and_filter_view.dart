import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart' hide SharpsellIconButton;
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/components/sharpsell_xlider/another_xlider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';
import 'package:sharpsell/standard_components/sort_and_filter/view_model/sort_and_filter_view_model.dart';
import 'package:sharpsell/standard_components/sort_and_filter/widgets/date_range_filter_widget.dart';
import 'package:sharpsell/standard_components/sort_and_filter/widgets/integer_filter_widget.dart';
import 'package:sharpsell/util/enums.dart';

class SortAndFilterView extends StatefulWidget {
  final String heading;
  final IconData? headingPrefix;
  final bool isForDialog;
  final Function() onApplyClick;
  final SortAndFilterViewModel viewModel;
  /// Called on Apply/Clear with the **raw, un-wrapped** sort/filter payload
  /// (applied keys on Apply, empty on Clear). Callers merge any extra deeplink
  /// state and wrap it into the opaque token before updating the URL.
  final void Function(Map<String, String> sortFilterPayload)? onUrlUpdateNeeded;

  const SortAndFilterView({
    super.key,
    required this.heading,
    required this.viewModel,
    this.headingPrefix,
    this.isForDialog = false,
    required this.onApplyClick,
    this.onUrlUpdateNeeded,
  });

  @override
  State<SortAndFilterView> createState() => _SortAndFilterViewState();
}

class _SortAndFilterViewState extends State<SortAndFilterView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.setInitialSortAndFilter();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: widget.isForDialog ? const BoxConstraints(maxHeight: 680) : null,
      child: Material(
        borderRadius: widget.isForDialog
            ? const BorderRadius.all(Radius.circular(12.0))
            : const BorderRadius.vertical(top: Radius.circular(12.0)),
        color: context.theme.white,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(
                SmartsellSpacingConstants.spacing16,
              ).copyWith(left: SmartsellSpacingConstants.spacing24),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: context.theme.lightGrey,
                  ),
                ),
              ),
              child: Row(
                children: [
                  if (widget.headingPrefix != null)
                    Icon(
                      widget.headingPrefix,
                      size: 24,
                      color: context.theme.black,
                    ),
                  if (widget.headingPrefix != null)
                    SizedBox(
                      width: SmartsellSpacingConstants.spacing16,
                    ),
                  Expanded(
                    child: Text(
                      widget.heading,
                      style: context.theme.textTheme.heading3Dark,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SharpsellIconButton(
                    icon: Icons.close_outlined,
                    onButtonPressed: () {
                      RouterCommands.pop(context);
                    },
                    isSmallerButton: true,
                  ),
                ],
              ),
            ),
            ValueListenableBuilder<ScreenStates>(
              valueListenable: widget.viewModel.sortAndFilterState,
              builder: (_, sortAndFilterState, __) {
                switch (sortAndFilterState) {
                  case ScreenStates.loading:
                    return Expanded(
                      child: Container(
                        padding: EdgeInsets.all(
                          SmartsellSpacingConstants.spacing16,
                        ).copyWith(left: SmartsellSpacingConstants.spacing24),
                        alignment: Alignment.center,
                        child: const CircularLoader(),
                      ),
                    );
                  case ScreenStates.emptyState:
                    const errorHeading = '';
                    const errorSubHeading = 'Looks like there was an issue, please retry';
                    return Expanded(
                      child: emptyAndErrorStateView(
                        'assets/images/empty_state.svg',
                        errorHeading,
                        errorSubHeading,
                        actionButton: SharpsellButton(
                          label: 'Retry',
                          hierarchy: ButtonHierarchy.filled,
                          leftIcon: Icon(Icons.refresh_outlined),
                          onPressed: () {
                            widget.viewModel.loadSortAndFilterData();
                          },
                        ),
                      ),
                    );
                  case ScreenStates.showData:
                    return Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: LayoutBuilder(
                                      builder: (context, constraint) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            border: Border(right: BorderSide(color: context.theme.lightGrey, width: 2)),
                                          ),
                                          child: Column(
                                            children: [
                                              if (widget.viewModel.sortAndFilterResponseData!.sort.isNotEmpty)
                                                sortTileWidget(
                                                  title: 'Sort by',
                                                  isSortApplied: widget.viewModel.sortOrder != null &&
                                                      widget.viewModel.sortOrder!.isNotEmpty,
                                                  isTileSelected: widget.viewModel.isSortSelected,
                                                  onTileClick: () {
                                                    setState(() {
                                                      widget.viewModel.isSortSelected = true;
                                                      widget.viewModel.userSelectedFilterIndex = null;
                                                    });
                                                  },
                                                ),
                                              ListView.builder(
                                                shrinkWrap: true,
                                                itemCount: widget.viewModel.sortAndFilterResponseData!.filter.length,
                                                itemBuilder: (context, index) {
                                                  return filterListTileWidget(
                                                    title: widget
                                                        .viewModel.sortAndFilterResponseData!.filter[index].displayName,
                                                    isTileSelected: !widget.viewModel.isSortSelected &&
                                                        widget.viewModel.userSelectedFilterIndex != null &&
                                                        widget.viewModel.userSelectedFilterIndex == index,
                                                    isFilterApplied: widget.viewModel.isFilterApplied(
                                                        identifierKey: widget.viewModel.sortAndFilterResponseData!
                                                            .filter[index].identifierKey),
                                                    onTileClick: () {
                                                      setState(() {
                                                        widget.viewModel.isSortSelected = false;
                                                        widget.viewModel.userSelectedFilterIndex = index;
                                                        widget.viewModel.filterName =
                                                            widget.viewModel.selectedFilter.identifierKey;
                                                        widget.viewModel.searchController.clear();
                                                        widget.viewModel.filterSearch("");
                                                      });
                                                    },
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: LayoutBuilder(
                                      builder: (context, constraint) {
                                        return Container(
                                          alignment: Alignment.topCenter,
                                          decoration: BoxDecoration(
                                            border: Border(right: BorderSide(color: context.theme.lightGrey, width: 2)),
                                          ),
                                          child: widget.viewModel.isSortSelected
                                              ? ListView.builder(
                                                  shrinkWrap: true,
                                                  itemCount: widget.viewModel.sortAndFilterResponseData!.sort.length,
                                                  itemBuilder: (context, index) {
                                                    return sortOrFilterValues(
                                                      isSortTile: true,
                                                      sortOrFilter:
                                                          widget.viewModel.sortAndFilterResponseData!.sort[index],
                                                    );
                                                  },
                                                )
                                              : sortOrFilterValues(
                                                  isSortTile: false,
                                                  sortOrFilter: widget.viewModel.sortAndFilterResponseData!
                                                      .filter[widget.viewModel.userSelectedFilterIndex!],
                                                ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(
                              SmartsellSpacingConstants.spacing16,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.white,
                              boxShadow: [context.theme.mediumShadow],
                              borderRadius: widget.isForDialog
                                  ? const BorderRadius.vertical(
                                      bottom: Radius.circular(12.0),
                                    )
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: SharpsellButton(
                                    label: 'Clear all',
                                    hierarchy: ButtonHierarchy.text,
                                    onPressed: () {
                                      widget.viewModel.isUserSelectedSortOrFilterApplied.value = false;
                                      widget.viewModel.resetFilterData();
                                      widget.viewModel.updateSelectedSortAndFilter();
                                      widget.viewModel.updateAppliedFilterString();
                                      widget.onUrlUpdateNeeded?.call({});
                                      widget.onApplyClick();
                                      RouterCommands.pop(context);
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: SmartsellSpacingConstants.spacing12,
                                ),
                                Expanded(
                                  child: SharpsellButton(
                                    label: 'Apply',
                                    hierarchy: ButtonHierarchy.filled,
                                    onPressed: () {
                                      widget.viewModel.selectedSortAndFiltersAreDefault();
                                      widget.viewModel.appliedSortBy = widget.viewModel.sortBy;
                                      widget.viewModel.appliedSortOrder = widget.viewModel.sortOrder;
                                      widget.viewModel.appliedFilters =
                                          List<SelectedFilter>.from(widget.viewModel.selectedFilters);
                                      widget.viewModel.updateAppliedFilterString();
                                      widget.onUrlUpdateNeeded?.call(
                                        widget.viewModel.appliedSortFilterPayload(),
                                      );
                                      widget.onApplyClick();
                                      RouterCommands.pop(context);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyAndErrorStateView(String errorImage, String errorHeadingStr, String errorSubHeadingStr,
      {Widget? actionButton}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            alignment: Alignment.center,
            child: EmptyStateWidget(
              errorImage: errorImage,
              errorHeading: errorHeadingStr,
              errorSubHeading: errorSubHeadingStr,
              actionButton: actionButton,
            ),
          ),
        );
      },
    );
  }

  Widget sortTileWidget({
    required String title,
    bool isHeadingTile = false,
    Function()? onTileClick,
    required bool isTileSelected,
    bool isSortApplied = false,
    bool isValueTileSelected = false,
  }) {
    return InkWell(
      onTap: onTileClick,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing24,
                top: SmartsellSpacingConstants.spacing12,
                bottom: SmartsellSpacingConstants.spacing12,
                right: SmartsellSpacingConstants.spacing12,
              ),
              decoration: BoxDecoration(
                color: isTileSelected ? context.theme.brandSecondaryLight.withOpacity(0.1) : context.theme.white,
                border: Border(
                  bottom: BorderSide(
                    color: context.theme.lightGrey,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: isHeadingTile
                          ? context.theme.textTheme.paragraph4Dark
                              .copyWith(color: isTileSelected ? context.theme.brandSecondaryLight : context.theme.black)
                          : context.theme.textTheme.paragraph3Dark.copyWith(
                              color: isTileSelected || isValueTileSelected
                                  ? context.theme.brandSecondaryLight
                                  : context.theme.darkGrey),
                    ),
                  ),
                  if (isValueTileSelected || isSortApplied)
                    SizedBox(
                      width: SmartsellSpacingConstants.spacing8,
                    ),
                  if (isValueTileSelected || isSortApplied)
                    Icon(
                      isSortApplied ? Icons.circle : Icons.check_circle_outline,
                      size: isSortApplied ? 8 : 16,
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

  Widget filterListTileWidget({
    required String title,
    bool isHeadingTile = false,
    Function()? onTileClick,
    required bool isTileSelected,
    bool isFilterApplied = false,
    bool isValueSideList = false,
    bool isSelectedValue = false,
  }) {
    return InkWell(
      onTap: onTileClick,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing16,
                top: SmartsellSpacingConstants.spacing12,
                bottom: SmartsellSpacingConstants.spacing12,
                right: SmartsellSpacingConstants.spacing12,
              ),
              decoration: BoxDecoration(
                color: isTileSelected && isHeadingTile
                    ? context.theme.lightGrey
                    : isTileSelected && !isValueSideList
                        ? context.theme.brandSecondaryLight.withOpacity(0.1)
                        : context.theme.white,
                border: Border(
                  bottom: BorderSide(
                    color: context.theme.lightGrey,
                  ),
                ),
              ),
              child: Row(
                children: [
                  if (isValueSideList && !isHeadingTile)
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Checkbox(
                        value: isSelectedValue,
                        onChanged: (value) {
                          onTileClick!();
                        },
                        fillColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return context.theme.brandSecondaryLight;
                          }
                          return context.theme.white;
                        }),
                        side: BorderSide(
                          // ======> CHANGE THE BORDER COLOR HERE <======
                          color: context.theme.lightGrey,
                        ),
                        checkColor: context.theme.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  SizedBox(
                    width: SmartsellSpacingConstants.spacing8,
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: isHeadingTile
                          ? context.theme.textTheme.paragraph4Dark.copyWith(color: context.theme.black)
                          : context.theme.textTheme.paragraph3Dark.copyWith(color: context.theme.darkGrey),
                    ),
                  ),
                  if (isFilterApplied && !isTileSelected && !isHeadingTile && !isValueSideList)
                    SizedBox(
                      width: SmartsellSpacingConstants.spacing8,
                    ),
                  if (isFilterApplied && !isTileSelected && !isHeadingTile && !isValueSideList)
                    Icon(
                      Icons.circle,
                      size: 8,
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

  Widget sortOrFilterValues({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    if (isSortTile) {
      return sortOrFilterValuesList(isSortTile: isSortTile, sortOrFilter: sortOrFilter);
    } else {
      final filterType = getFilterType(sortOrFilter.filterType);
      switch (filterType) {
        case FilterType.dateRange:
          return dateRangeFilter(isSortTile: isSortTile, sortOrFilter: sortOrFilter);
        case FilterType.integerRange:
          return integerFilter(isSortTile: isSortTile, sortOrFilter: sortOrFilter);
        case FilterType.sliderRange:
          return sliderRangeFilter(isSortTile: isSortTile, sortOrFilter: sortOrFilter);
        case FilterType.multiSelect:
        default:
          return sortOrFilterValuesList(isSortTile: isSortTile, sortOrFilter: sortOrFilter);
      }
    }
  }

  FilterType getFilterType(String? filterTypeString) {
    if (filterTypeString == null) return FilterType.multiSelect;

    for (final filterType in FilterType.values) {
      if (filterType.value == filterTypeString) {
        return filterType;
      }
    }
    return FilterType.multiSelect;
  }

  Widget dateRangeFilter({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    final selectedDateRange = widget.viewModel.selectedDateRange[sortOrFilter.identifierKey];
    if (sortOrFilter.values != null && sortOrFilter.values!.isNotEmpty) {
      return DateRangeFilterWidget(
        key: ValueKey('date_range_${sortOrFilter.identifierKey}'),
        selectedStartDate: selectedDateRange != null && selectedDateRange['from'] != null
            ? DateTime.tryParse(selectedDateRange['from']!)
            : null,
        selectedEndDate: selectedDateRange != null && selectedDateRange['to'] != null
            ? DateTime.tryParse(selectedDateRange['to']!)
            : null,
        dateRangeList: sortOrFilter.values!,
        selectedDateRange: selectedDateRange != null ? selectedDateRange['range'] : '',
        onQuickRangeSelected: (String identifierKey) {
          // Initialize the map entry if it doesn't exist
          if (!widget.viewModel.selectedDateRange.containsKey(sortOrFilter.identifierKey)) {
            widget.viewModel.selectedDateRange[sortOrFilter.identifierKey] = {};
          }
          widget.viewModel.selectedDateRange[sortOrFilter.identifierKey]!['range'] = identifierKey;
          // Date-independent id (the stable display name) so a shared link can
          // be re-resolved to the current window on a later day.
          String? quickRangeId;
          for (final value in sortOrFilter.values ?? const []) {
            if (value.identifierKey == identifierKey) {
              quickRangeId = value.displayName;
              break;
            }
          }
          setState(() {
            widget.viewModel.updateSelectedFilters(
              identifierKey: sortOrFilter.identifierKey,
              operator: sortOrFilter.operator ?? '',
              selectedFilterValue: identifierKey,
              isDefault: sortOrFilter.isDefault,
              filterType: getFilterType(sortOrFilter.filterType),
              id: quickRangeId,
            );
          });
        },
        onCustomDateSelected: (String identifierKey, String startDate, String endDate) {
          setState(() {
            // Initialize the map entry if it doesn't exist
            if (!widget.viewModel.selectedDateRange.containsKey(sortOrFilter.identifierKey)) {
              widget.viewModel.selectedDateRange[sortOrFilter.identifierKey] = {};
            }
            widget.viewModel.selectedDateRange[sortOrFilter.identifierKey]!['from'] = startDate.toString();
            widget.viewModel.selectedDateRange[sortOrFilter.identifierKey]!['to'] = endDate.toString();
            widget.viewModel.selectedDateRange[sortOrFilter.identifierKey]!['range'] = identifierKey;

            widget.viewModel.updateSelectedFilters(
              identifierKey: sortOrFilter.identifierKey,
              operator: sortOrFilter.operator ?? '',
              selectedFilterValue: '$startDate TO $endDate',
              isDefault: sortOrFilter.isDefault,
              filterType: getFilterType(sortOrFilter.filterType),
              id: identifierKey,
            );
          });
        },
        onClearSelection: () {
          // Clear the local value for this key
          if (widget.viewModel.selectedDateRange.containsKey(sortOrFilter.identifierKey)) {
            widget.viewModel.selectedDateRange[sortOrFilter.identifierKey] = {};
          }
          // clear the data in the local filter
          widget.viewModel.removeAllSelection(identifierKey: sortOrFilter.identifierKey);
        },
      );
    } else {
      return Container();
    }

  }

  Widget integerFilter({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    if (sortOrFilter.supportedOperators != null && sortOrFilter.supportedOperators!.isNotEmpty) {
      // Get the current operator range from local storage
      final selectedOperatorRange = widget.viewModel.selectedOperatorRange[sortOrFilter.identifierKey];

      return IntegerFilterWidget(
        selectedOperator: selectedOperatorRange != null ? selectedOperatorRange['operator'] : null,
        selectedValue: selectedOperatorRange != null ? selectedOperatorRange['value'] : null,
        operatorRangeList: sortOrFilter.supportedOperators!,
        onFilterChanged: (String operator, String value) {
          // Initialize the map entry if it doesn't exist
          if (!widget.viewModel.selectedOperatorRange.containsKey(sortOrFilter.identifierKey)) {
            widget.viewModel.selectedOperatorRange[sortOrFilter.identifierKey] = {};
          }

          widget.viewModel.selectedOperatorRange[sortOrFilter.identifierKey]!['operator'] = operator;
          widget.viewModel.selectedOperatorRange[sortOrFilter.identifierKey]!['value'] = value;

          widget.viewModel.updateSelectedFilters(
            identifierKey: sortOrFilter.identifierKey,
            operator: operator,
            selectedFilterValue: value,
            isDefault: sortOrFilter.isDefault,
            filterType: getFilterType(sortOrFilter.filterType),
          );
        },
        onClearSelection: () {
          // Clear the local value for this key
          if (widget.viewModel.selectedOperatorRange.containsKey(sortOrFilter.identifierKey)) {
            widget.viewModel.selectedOperatorRange[sortOrFilter.identifierKey] = {};
          }
          // Clear the data in the local filter
          widget.viewModel.removeAllSelection(identifierKey: sortOrFilter.identifierKey);
        },
      );
    } else {
      return Container();
    }
  }

  Widget sliderRangeFilter({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing24,
            vertical: SmartsellSpacingConstants.spacing16,
          ),
          child: Column(
            children: [
              ValueListenableBuilder<double?>(
                valueListenable: widget.viewModel.selectedStartRange,
                builder: (_, selectedStartRange, __) {
                  return ValueListenableBuilder<double?>(
                    valueListenable: widget.viewModel.selectedEndRange,
                    builder: (_, selectedEndRange, __) {
                      final double minValue = selectedStartRange != null
                          ? selectedEndRange != null
                              ? selectedStartRange < selectedEndRange
                                  ? selectedStartRange
                                  : double.parse(sortOrFilter.validation!.min)
                              : selectedStartRange
                          : double.parse(sortOrFilter.validation!.min);
                      final double maxValue = selectedEndRange != null
                          ? selectedStartRange != null
                              ? selectedEndRange > selectedStartRange
                                  ? selectedEndRange
                                  : double.parse(sortOrFilter.validation!.max)
                              : selectedEndRange
                          : double.parse(sortOrFilter.validation!.max);
                      return FlutterSlider(
                        trackBar: FlutterSliderTrackBar(
                          inactiveTrackBar: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: context.theme.grey2,
                            border: Border.all(width: 3, color: context.theme.grey2),
                          ),
                          activeTrackBar: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: context.theme.brandSecondaryLight,
                          ),
                        ),
                        handlerAnimation: const FlutterSliderHandlerAnimation(
                          scale: 1,
                        ),
                        touchSize: 24,
                        jump: true,
                        rangeSlider: true,
                        values: [minValue, maxValue],
                        min: sortOrFilter.validation != null ? double.parse(sortOrFilter.validation!.min) : 0,
                        max: sortOrFilter.validation != null ? double.parse(sortOrFilter.validation!.max) : 0,
                        handlerWidth: 16,
                        handlerHeight: 16,
                        handler: FlutterSliderHandler(
                          child: Container(
                            height: 16,
                            width: 16,
                            decoration: BoxDecoration(
                              color: context.theme.white,
                              shape: BoxShape.circle,
                              border: Border.all(width: 1.5, color: context.theme.brandSecondaryLight),
                            ),
                          ),
                        ),
                        rightHandler: FlutterSliderHandler(
                          child: Container(
                            height: 16,
                            width: 16,
                            decoration: BoxDecoration(
                              color: context.theme.white,
                              shape: BoxShape.circle,
                              border: Border.all(width: 1.5, color: context.theme.brandSecondaryLight),
                            ),
                          ),
                        ),
                        tooltip: FlutterSliderTooltip(
                          disabled: true,
                        ),
                        onDragCompleted: (handlerIndex, lowerValue, upperValue) {
                          widget.viewModel.updateSelectedFilterFromRangeSlider(
                            identifierKey: sortOrFilter.identifierKey,
                            Operator: sortOrFilter.operator ?? '',
                            values: [lowerValue.toString(), upperValue.toString()],
                            isDefault: sortOrFilter.isDefault,
                          );
                        },
                        onDragging: (handlerIndex, lowerValue, upperValue) {
                          // widget.onChanged(_currentSliderValue.floor().toString());
                          // setState(() {
                          //   _currentSliderValue = lowerValue as double;
                          // });
                          widget.viewModel.startRangeController.text = lowerValue.toString();
                          widget.viewModel.endRangeController.text = upperValue.toString();
                        },
                      );
                    },
                  );
                },
              ),
              SizedBox(
                height: SmartsellSpacingConstants.spacing16),
            ],
          ),
        ),
      ],
    );
  }

  Widget numberOfSelectionWidget({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.theme.lightGrey,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing16, vertical: SmartsellSpacingConstants.spacing8),
      child: widget.viewModel.noOfFilterValuesSelected(identifierKey: sortOrFilter.identifierKey) > 0
          ? Row(
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    splashRadius: 16,
                    iconSize: 20,
                    onPressed: () {
                      setState(() {
                        widget.viewModel.removeAllSelection(identifierKey: sortOrFilter.identifierKey);
                      });
                    },
                    icon: Icon(
                      Icons.close_outlined,
                      color: context.theme.brandPrimaryLight,
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(
                  width: SmartsellSpacingConstants.spacing4,
                ),
                Text(
                  '${widget.viewModel.noOfFilterValuesSelected(identifierKey: sortOrFilter.identifierKey)}/${sortOrFilter.validation!.max} selected',
                  style: context.theme.textTheme.heading5Dark.copyWith(color: context.theme.brandPrimaryLight),
                ),
              ],
            )
          : Container(
              constraints: const BoxConstraints(minHeight: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                'You can choose up to ${sortOrFilter.validation!.max} items',
                style: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.grey3),
              ),
            ),
    );
  }

  Widget searchBar() {
    return Container(
      constraints: BoxConstraints(minHeight: 40, minWidth: 328, maxWidth: SmartsellSpacingConstants.maxWidthConstant),
      child: TextField(
        controller: widget.viewModel.searchController,
        onChanged: (value) {
          setState(() {
            widget.viewModel.filterSearch(value);
          });
        },
        decoration: InputDecoration(
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: context.theme.brandSecondaryLight),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: context.theme.lightGrey),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing12),
          isCollapsed: true,
          isDense: true,
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing12,
              vertical: SmartsellSpacingConstants.spacing12,
            ).copyWith(right: SmartsellSpacingConstants.spacing8),
            child: Icon(
              Icons.search_outlined,
              size: 16,
              color: context.theme.brandPrimaryLight,
            ),
          ),
          suffixIcon: widget.viewModel.searchController.text.isNotEmpty
              ? IconButton(
                  splashRadius: 20,
                  icon: Icon(Icons.close_outlined, size: 16, color: context.theme.darkGrey),
                  onPressed: () {
                    widget.viewModel.searchController.clear();
                    widget.viewModel.filterSearch("");
                  },
                )
              : null,
          hintText: 'Search',
          hintStyle: context.theme.textTheme.paragraph3Dark.copyWith(
            color: context.theme.grey3,
          ),
        ),
        textAlignVertical: TextAlignVertical.center,
        cursorColor: context.theme.black,
        style: context.theme.textTheme.paragraph3Dark.copyWith(
          color: context.theme.black,
        ),
      ),
    );
  }

  Widget sortOrFilterValuesList({required bool isSortTile, required SortAndFilter sortOrFilter}) {
    if (isSortTile) {
      return Column(
        children: [
          sortTileWidget(
            title: sortOrFilter.displayName,
            isHeadingTile: true,
            isTileSelected: false,
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: sortOrFilter.values!.length,
            itemBuilder: (context, index) {
              return sortTileWidget(
                title: sortOrFilter.values![index].displayName,
                isTileSelected: sortOrFilter.identifierKey == widget.viewModel.sortBy &&
                    sortOrFilter.values![index].identifierKey == widget.viewModel.sortOrder,
                isValueTileSelected: sortOrFilter.identifierKey == widget.viewModel.sortBy &&
                    sortOrFilter.values![index].identifierKey == widget.viewModel.sortOrder,
                onTileClick: () {
                  setState(() {
                    widget.viewModel.updateSort(
                      sortOrderData: sortOrFilter.values![index].identifierKey,
                      sortByData: sortOrFilter.identifierKey,
                      isDefault: sortOrFilter.isDefault &&
                          sortOrFilter.defaultValue == sortOrFilter.values![index].identifierKey,
                    );
                  });
                },
              );
            },
          )
        ],
      );
    } else {
      return ValueListenableBuilder<ListViewStates>(
        valueListenable: widget.viewModel.filterValuesListState,
        builder: (_, filterValuesListState, __) {
          switch (filterValuesListState) {
            case ListViewStates.loading:
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberOfSelectionWidget(isSortTile: isSortTile, sortOrFilter: sortOrFilter),
                  searchBar(),
                  Expanded(
                    child: Container(
                      color: context.theme.white,
                      alignment: Alignment.center,
                      child: const CircularLoader(),
                    ),
                  ),
                ],
              );
            case ListViewStates.emptyState:
              final isError = widget.viewModel.isFilterValuesError;
              const errorHeading = '';
              final errorSubHeading = isError
                  ? 'Looks like there was an issue, please retry'
                  : 'There are no options to display for this category right now.';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberOfSelectionWidget(isSortTile: isSortTile, sortOrFilter: sortOrFilter),
                  searchBar(),
                  Expanded(
                    child: emptyAndErrorStateView(
                      isError ? 'assets/images/empty_state.svg' : 'assets/images/no_content.svg',
                      errorHeading,
                      errorSubHeading,
                      actionButton:isError ?  SharpsellButton(
                        label: 'Retry',
                        hierarchy: ButtonHierarchy.grey,
                        leftIcon: Icon(Icons.refresh_outlined),
                        onPressed: () {
                          widget.viewModel.loadFilterValues();
                        },
                      ) : null,
                    ),
                  ),
                ],
              );
            case ListViewStates.emptySearch:
              const errorHeading = '';
              const errorSubHeading = "No result found";
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberOfSelectionWidget(isSortTile: isSortTile, sortOrFilter: sortOrFilter),
                  searchBar(),
                  Expanded(
                      child: emptyAndErrorStateView('assets/images/no_content.svg', errorHeading, errorSubHeading)),
                ],
              );
            case ListViewStates.showData:
              return Column(
                children: [
                  numberOfSelectionWidget(isSortTile: isSortTile, sortOrFilter: sortOrFilter),
                  searchBar(),
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.viewModel.hasMore
                          ? widget.viewModel.filterValuesList.length + 1
                          : widget.viewModel.filterValuesList.length,
                      itemBuilder: (context, index) {
                        if (index >= widget.viewModel.filterValuesList.length) {
                          if (!widget.viewModel.hasMore) return const SizedBox.shrink();
                          if (!widget.viewModel.isLoading) {
                            widget.viewModel.loadFilterValues(makeListEmpty: false);
                            return const Center(
                              child: SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(),
                              ),
                            );
                          } else {
                            return Container();
                          }
                        }
                        return filterListTileWidget(
                          title: widget.viewModel.filterValuesList[index].displayName,
                          isTileSelected: false,
                          isValueSideList: true,
                          isSelectedValue: widget.viewModel.isFilterValueSelected(
                              identifierKey: sortOrFilter.identifierKey,
                              filterValue: widget.viewModel.filterValuesList[index].identifierKey),
                          onTileClick: () {
                            setState(() {
                              if (!widget.viewModel.isFilterValueSelected(
                                      identifierKey: sortOrFilter.identifierKey,
                                      filterValue: widget.viewModel.filterValuesList[index].identifierKey) &&
                                  widget.viewModel.isFilterApplied(
                                      identifierKey: widget.viewModel.sortAndFilterResponseData!
                                          .filter[widget.viewModel.userSelectedFilterIndex!].identifierKey) &&
                                  widget.viewModel
                                          .noOfFilterValuesSelected(identifierKey: sortOrFilter.identifierKey) >=
                                      int.parse(widget.viewModel.sortAndFilterResponseData!
                                          .filter[widget.viewModel.userSelectedFilterIndex!].validation!.max)) {
                                ToastNew.show(
                                    context: context,
                                    title:
                                        'You cannot select more than ${widget.viewModel.sortAndFilterResponseData!.filter[widget.viewModel.userSelectedFilterIndex!].validation!.max}',
                                    type: ToastType.error);
                              } else {
                                widget.viewModel.updateSelectedFilters(
                                  identifierKey: sortOrFilter.identifierKey,
                                  operator: sortOrFilter.operator ?? '',
                                  selectedFilterValue: widget.viewModel.filterValuesList[index].identifierKey,
                                  isDefault: sortOrFilter.isDefault,
                                  filterType: getFilterType(sortOrFilter.filterType),
                                );
                              }
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
          }
        },
      );
    }
  }
}
