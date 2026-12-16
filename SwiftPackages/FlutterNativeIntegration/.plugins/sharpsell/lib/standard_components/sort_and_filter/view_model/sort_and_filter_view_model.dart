import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/models/network/filter_values_response.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart'
    show RestClient, SharpsellApiService;
import 'package:sharpsell/util/enums.dart';

enum FilterType {
  dateRange('date_range'),
  sliderRange('slider_range'),
  multiSelect('multi_select'),
  integerRange('integer_range');

  const FilterType(this.value);
  final String value;
}

class SelectedFilter {
  final String column;
  final String operator;
  final bool isDefault;
  final List<String> values;

  /// Date-independent identity for the selection, used **only** in the deeplink
  /// token (never in the list-API payload nor [appliedFiltersString]).
  ///
  /// Set for date-range filters so a shared link can be re-resolved on a later
  /// day: quick ranges store the option's `display_name` (e.g. "Last Quarter"),
  /// custom range stores `custom_range`. Null for every other filter type and
  /// for legacy deeplinks (kept null ⇒ existing behaviour, fully backward
  /// compatible).
  final String? id;

  SelectedFilter({
    required this.column,
    required this.operator,
    required this.isDefault,
    required this.values,
    this.id,
  });

  @override
  String toString() {
    return 'SelectedFilter(column: $column, operator: $operator, values: $values, id: $id)';
  }
}

class ExtraParams {
  final String identifierKey;
  final String identifierValue;

  ExtraParams({required this.identifierKey, required this.identifierValue});

  @override
  String toString() {
    return 'ExtraParams(identifier_key: $identifierKey, identifier_value: $identifierValue)';
  }
}

/// Sort/filter state from URL query parameters for deeplink landing and sharing.
class DeeplinkSortFilterParams {
  final String? sortBy;
  final String? sortOrder;
  final List<SelectedFilter>? filters;

  /// Tab slug for tabbed LMS screens (e.g. `leads`, `activities`). Unknown/absent
  /// resolves to the first tab. Hidden inside the opaque token.
  final String? tab;

  /// Chip selection scoped to the deeplink [tab]. Stage chips use the stage **id**;
  /// label-only chips (e.g. lead actionable date) use the label.
  final String? chip;

  /// Reportee/"My ${leadLabelPlural.toUpperCase()}" dropdown selection (Leads tab). Absent ⇒ "My ${leadLabelPlural.toUpperCase()}".
  final String? assignee;

  const DeeplinkSortFilterParams({
    this.sortBy,
    this.sortOrder,
    this.filters,
    this.tab,
    this.chip,
    this.assignee,
  });

  bool get hasSortParams => sortBy != null && sortOrder != null;
  bool get hasFilters => filters != null && filters!.isNotEmpty;
  bool get hasTab => tab != null && tab!.isNotEmpty;
  bool get hasChip => chip != null && chip!.isNotEmpty;
  bool get hasAssignee => assignee != null && assignee!.isNotEmpty;
  bool get isEmpty =>
      !hasSortParams && filters == null && !hasTab && !hasChip && !hasAssignee;

  /// Single, opaque query param key that holds the base64Url-encoded deeplink
  /// state payload (sort/filter + tab/chip/assignee). Keys/values are not
  /// exposed in the URL.
  static const String queryParamKey = 'sf';

  factory DeeplinkSortFilterParams.fromQueryParams(Map<String, String> queryParams) {
    final payload = queryParams[queryParamKey];
    // Preferred: single opaque token. Falls back to legacy individual keys so
    // older/hand-typed deeplinks still resolve.
    final inner = (payload != null && payload.isNotEmpty)
        ? _decodeQueryPayload(payload)
        : _legacyInnerFromQueryParams(queryParams);

    final sortBy = inner['sort_by'];
    final sortOrder = inner['sort_order'];
    final filtersRaw = inner['filters'];
    final tab = inner['tab'];
    final chip = inner['chip'];
    final assignee = inner['assignee'];

    List<SelectedFilter>? filters;
    if (filtersRaw != null && filtersRaw.isNotEmpty) {
      try {
        final decoded = jsonDecode(filtersRaw) as List<dynamic>;
        filters = decoded.map((item) {
          final filterJson = item as Map<String, dynamic>;
          final rawId = filterJson['id'];
          return SelectedFilter(
            column: filterJson['column'] as String,
            operator: filterJson['operator'] as String,
            isDefault: false,
            values: (filterJson['values'] as List<dynamic>).cast<String>(),
            id: rawId is String && rawId.isNotEmpty ? rawId : null,
          );
        }).toList();
      } catch (_) {
        filters = null;
      }
    }

    return DeeplinkSortFilterParams(
      sortBy: (sortBy != null && sortBy.isNotEmpty) ? sortBy : null,
      sortOrder: (sortOrder != null && sortOrder.isNotEmpty) ? sortOrder : null,
      filters: filters,
      tab: (tab != null && tab.isNotEmpty) ? tab : null,
      chip: (chip != null && chip.isNotEmpty) ? chip : null,
      assignee: (assignee != null && assignee.isNotEmpty) ? assignee : null,
    );
  }

  /// Base64Url (no padding) encodes a raw [payload] map into the single opaque
  /// query value. Extend [payload] with more keys later without exposing them.
  static String encodeQueryPayload(Map<String, String> payload) {
    if (payload.isEmpty) return '';
    return base64Url.encode(utf8.encode(jsonEncode(payload))).replaceAll('=', '');
  }

  /// Wraps a raw deeplink-state [payload] into the single opaque query param,
  /// or `{}` when there is nothing to put in the URL. Shared by all callers so
  /// the encode boundary stays in one place.
  static Map<String, String> wrapPayload(Map<String, String> payload) {
    if (payload.isEmpty) return {};
    return {queryParamKey: encodeQueryPayload(payload)};
  }

  /// Decodes the opaque [encoded] query value back into the raw payload map.
  /// Returns an empty map when the value is missing or malformed.
  static Map<String, String> _decodeQueryPayload(String encoded) {
    try {
      final decoded = utf8.decode(base64Url.decode(base64Url.normalize(encoded)));
      final map = jsonDecode(decoded) as Map<String, dynamic>;
      return map.map((key, value) => MapEntry(key, value.toString()));
    } catch (_) {
      return const {};
    }
  }

  /// Backward-compat reader for pre-token deeplinks that exposed individual
  /// `sort_by` / `sort_order` / `filters` query params (plain, percent-encoded,
  /// or base64Url-encoded values). Normalises them into the inner payload shape.
  static Map<String, String> _legacyInnerFromQueryParams(
    Map<String, String> queryParams,
  ) {
    final inner = <String, String>{};
    final sortBy = _decodeMaybeBase64(queryParams['sort_by']);
    final sortOrder = _decodeMaybeBase64(queryParams['sort_order']);
    if (sortBy != null && sortBy.isNotEmpty) inner['sort_by'] = sortBy;
    if (sortOrder != null && sortOrder.isNotEmpty) inner['sort_order'] = sortOrder;

    final filtersRaw = queryParams['filters'];
    if (filtersRaw != null && filtersRaw.isNotEmpty) {
      final filtersJson = _normalizeLegacyFiltersJson(filtersRaw);
      if (filtersJson != null) inner['filters'] = filtersJson;
    }
    return inner;
  }

  /// Decodes a value that may be base64Url-encoded; only treats it as base64
  /// when it round-trips, otherwise returns the value unchanged (plain text).
  static String? _decodeMaybeBase64(String? value) {
    if (value == null || value.isEmpty) return value;
    try {
      final decoded = utf8.decode(base64Url.decode(base64Url.normalize(value)));
      if (base64Url.encode(utf8.encode(decoded)).replaceAll('=', '') == value) {
        return decoded;
      }
    } catch (_) {
      // Not base64 — fall through to plain.
    }
    return value;
  }

  /// Normalises a legacy `filters` value (base64Url JSON, percent-encoded JSON,
  /// or plain JSON) into a plain JSON-array string. Returns null when invalid.
  static String? _normalizeLegacyFiltersJson(String raw) {
    // base64Url-encoded JSON (previous iteration).
    try {
      final decoded = utf8.decode(base64Url.decode(base64Url.normalize(raw)));
      jsonDecode(decoded);
      return decoded;
    } catch (_) {
      // Fall through to percent-encoded / plain JSON.
    }

    var candidate = raw;
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        jsonDecode(candidate);
        return candidate;
      } catch (_) {
        if (!candidate.contains('%')) break;
        try {
          candidate = Uri.decodeComponent(candidate);
        } catch (_) {
          break;
        }
      }
    }
    return null;
  }
}

class SortAndFilterViewModel {
  // Press cmd + shit + minus (-) for more code readability

  // region Common Property Declaration
  int offset = 0;
  int limit = 20;
  bool isLoading = true;
  bool hasMore = true;
  final filterSearchQuery = BehaviorSubject<String>();
  TextEditingController searchController = TextEditingController();
  final ValueNotifier<ListViewStates> filterValuesListState =
      ValueNotifier(ListViewStates.showData);
  final ValueNotifier<ScreenStates> sortAndFilterState = ValueNotifier(ScreenStates.loading);
  final ValueNotifier<bool> isUserSelectedSortOrFilterApplied = ValueNotifier(false);
  List<SortAndFilterValues> filterValuesList = [];
  bool isFilterValuesError = false;
  String filterView = "";
  String filterPlugin = "";
  String? apiService;
  List<ExtraParams>? extraParams;
  String? appliedExtraParamsString;
  List<SelectedFilter> appliedFilters = [];
  String? appliedFiltersString;
  List<SelectedFilter> selectedFilters = [];
  int filterValuesCount = 0;
  SortAndFilterResponseData? sortAndFilterResponseData;
  bool isSortSelected = true;
  String? sortBy;
  bool isDefaultSortSelected = false;
  String? appliedSortBy;
  String? sortOrder;
  String? appliedSortOrder;
  int? userSelectedFilterIndex;
  Map<String, Map<String, String>> selectedDateRange = {};
  Map<String, Map<String, String>> selectedOperatorRange = {};
  TextEditingController startRangeController = TextEditingController();
  TextEditingController endRangeController = TextEditingController();
  final ValueNotifier<double?> selectedStartRange = ValueNotifier(null);
  final ValueNotifier<double?> selectedEndRange = ValueNotifier(null);
  String filterName = "";
  String identifierValue = "";
  // TODO: Update this customFilterMaps to NOT be a part of applied filters, need to have a separate property for that. for eg. chips
  List<Map<String, dynamic>>? customFilterMap;

  // endregion Common Property Declaration

  SortAndFilterViewModel() {
    filterSearchQuery
        .debounce((_) =>
            TimerStream(true, Duration(milliseconds: filterSearchString.isNotEmpty ? 500 : 0)))
        .switchMap((query) async* {
      if (selectedFilter.isDynamic) {
        offset = 0;
        yield loadFilterValues();
      } else {
        fetchFilterData();
      }
    }).listen((dataToDisplay) {});
  }

  //region API calls

  Future<void> loadSortAndFilterData({
    bool makeListEmpty = true,
    DeeplinkSortFilterParams? deeplinkParams,
  }) async {
    sortAndFilterState.value = ScreenStates.loading;
    selectedFilters = [];
    appliedFilters = [];
    await SharpsellApiService()
        .restClient
        .getFilter(
          apiService: apiService ?? '${RestClient.pyService}plugins',
          filterPlugin: filterPlugin,
          identifierValue: identifierValue,
          view: filterView,
          extraParams: appliedExtraParamsString,
        )
        .then(
      (SortAndFilterResponse sortAndFilterResponse) {
        if (sortAndFilterResponse.isSuccess &&
            (sortAndFilterResponse.data.sort.isNotEmpty ||
                sortAndFilterResponse.data.filter.isNotEmpty)) {
          if (sortAndFilterResponse.data.sort.isEmpty) {
            isSortSelected = false;
            userSelectedFilterIndex = 0;
          }
          sortAndFilterResponseData = SortAndFilterResponseData(
              sort: sortAndFilterResponse.data.sort, filter: sortAndFilterResponse.data.filter);
          updateSelectedSortAndFilter();
          if (deeplinkParams != null && !deeplinkParams.isEmpty) {
            applyDeeplinkParams(deeplinkParams);
          }
          sortAndFilterState.value = ScreenStates.showData;
        } else {
          sortAndFilterState.value = ScreenStates.emptyState;
        }
      },
    ).onError(
      (error, stackTrace) {
        Log.e(
            "Sharpsell - Failed to load roleplay list. Get roleplay list api failed in reviewer dashboard");
        sortAndFilterState.value = ScreenStates.emptyState;
      },
    );
  }

  /// Applies deeplink query param overrides after [updateSelectedSortAndFilter].
  void applyDeeplinkParams(DeeplinkSortFilterParams params) {
    if (params.isEmpty) return;

    if (params.hasSortParams) {
      sortBy = params.sortBy;
      sortOrder = params.sortOrder;
      appliedSortBy = params.sortBy;
      appliedSortOrder = params.sortOrder;
      isDefaultSortSelected = false;
    }

    if (params.hasFilters) {
      selectedFilters = List<SelectedFilter>.from(params.filters!);
      appliedFilters = List<SelectedFilter>.from(params.filters!);
      _remapDeeplinkDateRangeFilters();
    } else if (params.hasSortParams) {
      appliedFilters = [];
    }

    updateAppliedFilterString();
    isUserSelectedSortOrFilterApplied.value =
        params.hasSortParams || params.hasFilters;
  }

  /// Quick-range identifier reserved for the manual custom date range.
  static const String _customRangeKey = 'custom_range';

  /// Re-resolves deeplinked date-range filters against the freshly fetched
  /// config so a link shared on one day highlights and applies correctly on a
  /// later day.
  ///
  /// Date-range option `identifier_key`s are absolute windows recomputed daily
  /// (e.g. "Last Quarter" = a different "start TO end" each day), so the value
  /// stored in the link goes stale. Using the date-independent [SelectedFilter.id]:
  /// - quick ranges (id = display name) are matched against the current config
  ///   and their value is swapped to today's `identifier_key`;
  /// - custom range (id = `custom_range`) keeps its absolute value as-is.
  /// In both cases [selectedDateRange] is rebuilt so the option highlights.
  ///
  /// Filters without an [SelectedFilter.id] (legacy links, non-date filters)
  /// are left untouched — preserving existing behaviour.
  void _remapDeeplinkDateRangeFilters() {
    final configFilters = sortAndFilterResponseData?.filter;
    if (configFilters == null || configFilters.isEmpty) return;

    SelectedFilter remap(SelectedFilter filter) {
      if (filter.id == null || filter.id!.isEmpty) return filter;
      final config =
          configFilters.firstWhereOrNull((c) => c.identifierKey == filter.column);
      if (config == null) return filter;
      if (_getFilterType(config.filterType) != FilterType.dateRange) {
        return filter;
      }

      if (filter.id == _customRangeKey) {
        final value = filter.values.isNotEmpty ? filter.values.first : '';
        final parts = value.split(' TO ');
        selectedDateRange[filter.column] = {
          if (parts.length == 2) 'from': parts[0],
          if (parts.length == 2) 'to': parts[1],
          'range': _customRangeKey,
        };
        return filter;
      }

      final option =
          config.values?.firstWhereOrNull((v) => v.displayName == filter.id);
      if (option == null) return filter;
      selectedDateRange[filter.column] = {'range': option.identifierKey};
      return SelectedFilter(
        column: filter.column,
        operator: filter.operator,
        isDefault: filter.isDefault,
        values: [option.identifierKey],
        id: filter.id,
      );
    }

    selectedFilters = selectedFilters.map(remap).toList();
    appliedFilters = appliedFilters.map(remap).toList();
  }

  /// Filters JSON for the deeplink token — same shape as [appliedFiltersString]
  /// but augmented with the date-independent `id` on date-range entries so the
  /// link can be re-resolved later. Kept separate from [appliedFiltersString]
  /// because that string is sent verbatim to list APIs, which must not receive
  /// the extra `id` key.
  String? _deeplinkFiltersString() {
    final filtersList = <Map<String, dynamic>>[];
    for (final filter in appliedFilters) {
      final map = <String, dynamic>{
        "column": filter.column,
        "operator": filter.operator,
        "values": filter.values,
      };
      if (filter.id != null && filter.id!.isNotEmpty) {
        map["id"] = filter.id;
      }
      filtersList.add(map);
    }
    // Mirror updateAppliedFilterString: chips etc. ride along unchanged.
    if (customFilterMap != null && customFilterMap!.isNotEmpty) {
      filtersList.addAll(customFilterMap!);
    }
    return filtersList.isNotEmpty ? jsonEncode(filtersList) : null;
  }

  /// True when [appliedFilters] differ from API default filter selections.
  bool _appliedFiltersDifferFromDefaults() {
    if (appliedFilters.isEmpty) return false;
    final responseFilters = sortAndFilterResponseData?.filter;
    if (responseFilters == null) {
      return appliedFilters.any((filter) => !filter.isDefault);
    }
    final eq = const ListEquality<String>().equals;
    for (final applied in appliedFilters) {
      if (!applied.isDefault) return true;
      for (final filter in responseFilters) {
        if (applied.column == filter.identifierKey && filter.isDefault) {
          final defaultValues = filter.defaultValue != null
              ? filter.defaultValue!.split(',')
              : <String>[];
          if (!eq(applied.values, defaultValues)) return true;
        }
      }
    }
    return false;
  }

  /// Raw (un-wrapped) sort/filter payload after the user taps **Apply** —
  /// matches what list APIs receive (includes defaults when the user confirmed
  /// them). Meant to be merged with other deeplink-state keys before wrapping.
  Map<String, String> appliedSortFilterPayload() {
    final payload = <String, String>{};
    if (appliedSortBy != null &&
        appliedSortBy!.isNotEmpty &&
        appliedSortOrder != null &&
        appliedSortOrder!.isNotEmpty) {
      payload['sort_by'] = appliedSortBy!;
      payload['sort_order'] = appliedSortOrder!;
    }
    final filtersString = _deeplinkFiltersString();
    if (filtersString != null && filtersString.isNotEmpty) {
      payload['filters'] = filtersString;
    }
    return payload;
  }

  /// Raw (un-wrapped) sort/filter payload for URL sync on screen/tab init.
  /// Omits API defaults so landing does not pollute the URL.
  Map<String, String> deeplinkSortFilterPayload() {
    if (!isUserSelectedSortOrFilterApplied.value) {
      return {};
    }
    final payload = <String, String>{};
    if (!isDefaultSortSelected &&
        appliedSortBy != null &&
        appliedSortBy!.isNotEmpty &&
        appliedSortOrder != null &&
        appliedSortOrder!.isNotEmpty) {
      payload['sort_by'] = appliedSortBy!;
      payload['sort_order'] = appliedSortOrder!;
    }
    final filtersString = _deeplinkFiltersString();
    if (_appliedFiltersDifferFromDefaults() &&
        filtersString != null &&
        filtersString.isNotEmpty) {
      payload['filters'] = filtersString;
    }
    return payload;
  }

  /// Full applied sort/filter collapsed into the single opaque query param
  /// (used by sort/filter-only screens without tabs/chips).
  Map<String, String> toAppliedSortFilterQueryParams() =>
      DeeplinkSortFilterParams.wrapPayload(appliedSortFilterPayload());

  /// Non-default sort/filter collapsed into the single opaque query param
  /// (used by sort/filter-only screens without tabs/chips).
  Map<String, String> toDeeplinkQueryParams() =>
      DeeplinkSortFilterParams.wrapPayload(deeplinkSortFilterPayload());

  void updateSelectedSortAndFilter({bool updateAppliedFilter = true}) {
    if (sortAndFilterResponseData!.sort.isNotEmpty) {
      isSortSelected = true;
      userSelectedFilterIndex = null;
      for (final sort in sortAndFilterResponseData!.sort) {
        if (sort.isDefault) {
          isDefaultSortSelected = true;
          sortBy = sort.identifierKey;
          sortOrder = sort.defaultValue;
          if (updateAppliedFilter) {
            appliedSortBy = sort.identifierKey;
            appliedSortOrder = sort.defaultValue;
          }
        }
      }
    } else {
      isSortSelected = false;
      userSelectedFilterIndex = 0;
    }
    for (final filter in sortAndFilterResponseData!.filter) {
      if (filter.isDefault) {
        selectedFilters = [
          SelectedFilter(
            column: filter.identifierKey,
            operator: filter.operator ?? '',
            isDefault: filter.isDefault,
            values: filter.defaultValue != null ? filter.defaultValue!.split(',') : [],
          )
        ];
        if (updateAppliedFilter) {
          appliedFilters = [
            SelectedFilter(
              column: filter.identifierKey,
              operator: filter.operator ?? '',
              isDefault: filter.isDefault,
              values: filter.defaultValue != null ? filter.defaultValue!.split(',') : [],
            )
          ];
        }
      }
    }
    updateAppliedFilterString();
  }

  void updateAppliedFilterString() {
    final filtersList = <Map<String, dynamic>>[];
    for (final filter in appliedFilters) {
      filtersList.add({
        "column": filter.column,
        "operator": filter.operator,
        "values": filter.values,
      });
    }

    // Add custom filter map if it exists
    // TODO: Update this customFilterMaps to NOT be a part of applied filters, need to have a separate property for that. for eg. chips
    if (customFilterMap != null && customFilterMap!.isNotEmpty) {
      filtersList.addAll(customFilterMap!);
    }

    appliedFiltersString = filtersList.isNotEmpty ? jsonEncode(filtersList) : null;
  }

  void updateAppliedExtraParamsString() {
    final extraParamsList = <Map<String, dynamic>>[];
    if (extraParams != null && extraParams!.isNotEmpty) {
      for (final extraParam in extraParams!) {
        extraParamsList.add({
          "identifier_key": extraParam.identifierKey,
          "identifier_value": extraParam.identifierValue,
        });

        appliedExtraParamsString = extraParamsList.isNotEmpty ? jsonEncode(extraParamsList) : null;
      }
    }
  }

  Future<void> loadFilterValues({bool makeListEmpty = true}) async {
    if (makeListEmpty) filterValuesListState.value = ListViewStates.loading;
    isFilterValuesError = false;
    isLoading = true;
    if (makeListEmpty) offset = 0;
    if (makeListEmpty) filterValuesCount = 0;
    if (makeListEmpty) filterValuesList = List<SortAndFilterValues>.from([]);
    await SharpsellApiService()
        .restClient
        .getRdFilterValues(
          limit: limit,
          apiService: apiService ?? '${RestClient.pyService}plugins',
          offset: offset,
          search: filterSearchString,
          filterName: filterName,
          identifierValue: identifierValue,
          view: filterView,
          filterPlugin: filterPlugin,
          extraParams: appliedExtraParamsString,
        )
        .then(
      (FilterValueResponse filterValueResponse) {
        if (filterValueResponse.isSuccess && filterValueResponse.data.values != null) {
          filterValuesCount = filterValueResponse.data.count;

          filterValuesList.addAll(filterValueResponse.data.values!);
          filterValuesCount == filterValuesList.length ? hasMore = false : hasMore = true;
          offset += limit;
          if (filterValuesList.isEmpty) {
            if (filterSearchString.isNotEmpty) {
              filterValuesListState.value = ListViewStates.emptySearch;
            } else {
              filterValuesListState.value = ListViewStates.emptyState;
            }
          } else {
            if (filterValuesListState != ListViewStates.showData) {
              filterValuesListState.value = ListViewStates.showData;
            }
          }
        } else {
          if (makeListEmpty) {
            filterValuesList = List<SortAndFilterValues>.from([]);
            isFilterValuesError = true;
            filterValuesListState.value = ListViewStates.emptyState;
          } else {
            filterValuesListState.value = ListViewStates.showData;
          }
        }
        isLoading = false;
        if (!makeListEmpty && filterValuesList.isNotEmpty) {
          _refreshFilterValuesList();
        }
      },
    ).onError(
      (error, stackTrace) {
        Log.e(
            "Sharpsell - Failed to load roleplay list. Get roleplay list api failed in reviewer dashboard");
        if (filterValuesList.isEmpty) {
          isFilterValuesError = true;
          filterValuesListState.value = ListViewStates.emptyState;
        } else {
          if (filterValuesListState != ListViewStates.showData) {
            filterValuesListState.value = ListViewStates.showData;
          }
        }
        isLoading = false;
        if (!makeListEmpty && filterValuesList.isNotEmpty) {
          _refreshFilterValuesList();
        }
      },
    );
  }

  void _refreshFilterValuesList() {
    filterValuesListState.value = ListViewStates.loading;
    filterValuesListState.value = ListViewStates.showData;
  }

  //endregion API calls

  // region Getter & Setter Property Declaration

  String get filterSearchString => filterSearchQuery.hasValue ? filterSearchQuery.value : "";

  SortAndFilter get selectedFilter =>
      sortAndFilterResponseData!.filter.elementAt(userSelectedFilterIndex ?? 0);

  // endregion Getter & Setter Property Declaration

  // region Common Function

  void setInitialData(
      {required String filterPluginView,
      required String id,
      required String filterPluginApiPath,
      String? apiService,
      List<ExtraParams>? extraParams}) {
    filterView = filterPluginView;
    identifierValue = id;
    filterPlugin = filterPluginApiPath;
    this.extraParams = extraParams;
    this.apiService = apiService;
  }

  void setInitialSortAndFilter() {
    sortOrder = null;
    sortBy = null;
    selectedFilters = [];
    if (sortAndFilterResponseData != null) {
      // Prefer Sort when definitions exist; otherwise land on the first filter
      // (Agenda and other filter-only screens preload without sort).
      isSortSelected = sortAndFilterResponseData!.sort.isNotEmpty;
      userSelectedFilterIndex = isSortSelected ? null : 0;
      // updateSelectedSortAndFilter(updateAppliedFilter: false);
      if (appliedFilters.isNotEmpty) {
        selectedFilters = List<SelectedFilter>.from(appliedFilters);
        // Restore operator range values from applied filters
        _restoreOperatorRangeFromAppliedFilters();
      }
      if (appliedSortBy != null && appliedSortOrder != null) {
        sortBy = appliedSortBy;
        sortOrder = appliedSortOrder;
      }
      // Filter-value list is otherwise only filled when the user switches
      // tiles (via [filterSearch]). Preload the initially selected filter.
      if (!isSortSelected && sortAndFilterResponseData!.filter.isNotEmpty) {
        filterName = selectedFilter.identifierKey;
        if (selectedFilter.isDynamic) {
          loadFilterValues();
        } else {
          fetchFilterData();
        }
      }
    } else if (filterPlugin.isEmpty && filterView.isEmpty) {
      // Not configured for the plugins/filters API (e.g. Agenda preloads
      // definitions via its own endpoint). Avoid
      // `plugins/filters?identifier_value=&view=`.
      isSortSelected = false;
      userSelectedFilterIndex = null;
      sortAndFilterState.value = ScreenStates.emptyState;
    } else {
      isSortSelected = true;
      userSelectedFilterIndex = null;
      loadSortAndFilterData();
    }
  }

  void _restoreOperatorRangeFromAppliedFilters() {
    for (final filter in appliedFilters) {
      if (filter.values.isNotEmpty) {
        // Initialize the map entry if it doesn't exist
        if (!selectedOperatorRange.containsKey(filter.column)) {
          selectedOperatorRange[filter.column] = {};
        }
        selectedOperatorRange[filter.column]!['operator'] = filter.operator;
        selectedOperatorRange[filter.column]!['value'] = filter.values.first;
      }
    }
  }

  void filterSearch(String query) {
    filterSearchQuery.add(query);
  }

  void resetFilterData() {
    selectedDateRange = {};
    selectedOperatorRange = {};
    appliedFilters = [];
    selectedFilters = [];
    appliedSortOrder = null;
    appliedSortBy = null;
    sortBy = null;
    sortOrder = null;
  }

  void setSelectedFilterWithAppliedFilters() {
    selectedFilters = [];
    appliedFilters.forEach((appliedFilter) {
      selectedFilters = [appliedFilter];
    });
  }

  void fetchFilterData() {
    filterValuesListState.value = ListViewStates.loading;
    isFilterValuesError = false;
    final SortAndFilter filter = selectedFilter;
    final filterType = _getFilterType(filter.filterType);

    switch (filterType) {
      case FilterType.dateRange:
        // Date range filter doesn't need to load values from API
        // It's handled directly in the UI
        filterValuesListState.value = ListViewStates.showData;
        return;
      case FilterType.sliderRange:
        // Slider range filter doesn't need to load values from API
        // It's handled directly in the UI
        filterValuesListState.value = ListViewStates.showData;
        return;
      case FilterType.integerRange:
        // Integer range filter doesn't need to load values from API
        // It's handled directly in the UI
        filterValuesListState.value = ListViewStates.showData;
        return;
      case FilterType.multiSelect:
        if (filter.isDynamic) {
          hasMore = true;
        } else if (filter.values != null) {
          hasMore = false;
          if (filterSearchString.isNotEmpty) {
            filterValuesList = List<SortAndFilterValues>.from(filter.values!
                .where((filter) =>
                    filter.displayName.toLowerCase().contains(filterSearchString.toLowerCase()))
                .toList());
          } else {
            filterValuesList = List<SortAndFilterValues>.from(filter.values!);
          }
        }
        break;
    }

    if (filterValuesList.isNotEmpty) {
      filterValuesListState.value = ListViewStates.showData;
    } else {
      filterValuesListState.value = ListViewStates.emptySearch;
    }
  }

  FilterType _getFilterType(String? filterTypeString) {
    if (filterTypeString == null) return FilterType.multiSelect;

    for (final filterType in FilterType.values) {
      if (filterType.value == filterTypeString) {
        return filterType;
      }
    }
    return FilterType.multiSelect;
  }

  void updateSelectedFilters(
      {required FilterType filterType,
      required String identifierKey,
      required String operator,
      required String selectedFilterValue,
      required bool isDefault,
      String? id}) {
    final List<SelectedFilter> filters =
        selectedFilters.where((filter) => filter.column == identifierKey).toList();
    if (filters.isNotEmpty) {
      final SelectedFilter filter = filters.first;
      selectedFilters.remove(filter);
      List<String> values = List<String>.from(filter.values);

      if (filterType == FilterType.dateRange || filterType == FilterType.integerRange) {
        // If user entered the empty value then don't add the filter
        if (selectedFilterValue.trim().isEmpty) {
          values = [];
        } else {
          // add the only one selected value incase of date range or integer range filter
          values = [selectedFilterValue];
        }
      } else {
        if (values.contains(selectedFilterValue)) {
          values.remove(selectedFilterValue);
        } else {
          values.add(selectedFilterValue);
        }
      }

      if (values.isNotEmpty) {
        selectedFilters.add(SelectedFilter(
          column: identifierKey,
          operator: operator,
          values: values,
          isDefault: isDefault,
          id: id,
        ));
      }
    } else {
      selectedFilters.add(
        SelectedFilter(
          column: identifierKey,
          operator: operator,
          values: [selectedFilterValue],
          isDefault: isDefault,
          id: id,
        ),
      );
    }
  }

  void removeAllSelection({
    required String identifierKey,
  }) {
    selectedFilters.removeWhere((filter) => filter.column == identifierKey);
  }

  void updateSelectedFilterFromRangeSlider(
      {required String identifierKey,
      required String Operator,
      required List<String> values,
      required bool isDefault}) {
    final List<SelectedFilter> filters =
        selectedFilters.where((filter) => filter.column == identifierKey).toList();
    if (filters.isNotEmpty) {
      final SelectedFilter filter = filters.first;
      selectedFilters.remove(filter);
    }
    selectedFilters.add(
      SelectedFilter(
        column: identifierKey,
        operator: Operator,
        values: values,
        isDefault: isDefault,
      ),
    );
  }

  void selectedSortAndFiltersAreDefault() {
    bool nonDefaultFilterApplied = false;
    if (selectedFilters.isNotEmpty) {
      for (final sortOrFilter in selectedFilters) {
        if (sortOrFilter.isDefault) {
          for (final filter in sortAndFilterResponseData!.filter) {
            final eq = const ListEquality().equals;
            if (sortOrFilter.column == filter.identifierKey &&
                filter.isDefault &&
                !eq(sortOrFilter.values,
                    (filter.defaultValue != null ? filter.defaultValue!.split(',') : []))) {
              nonDefaultFilterApplied = true;
            }
          }
        } else if (!sortOrFilter.isDefault) {
          nonDefaultFilterApplied = true;
        }
      }
    }
    isUserSelectedSortOrFilterApplied.value = nonDefaultFilterApplied || !isDefaultSortSelected;
  }

  bool isFilterValueSelected({required String identifierKey, required String filterValue}) {
    final List<SelectedFilter> filters =
        selectedFilters.where((filter) => filter.column == identifierKey).toList();
    if (filters.isNotEmpty) {
      final SelectedFilter filter = filters.first;
      final List<String> values = filter.values;
      if (values.contains(filterValue)) {
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  bool isFilterApplied({
    required String identifierKey,
  }) {
    final List<SelectedFilter> filters =
        selectedFilters.where((filter) => filter.column == identifierKey).toList();
    if (filters.isNotEmpty) {
      return true;
    }
    return false;
  }

  int noOfFilterValuesSelected({
    required String identifierKey,
  }) {
    final List<SelectedFilter> filters =
        selectedFilters.where((filter) => filter.column == identifierKey).toList();
    if (filters.isNotEmpty) {
      return filters.first.values.length;
    }
    return 0;
  }

  void updateSort(
      {required String sortOrderData, required String sortByData, required bool isDefault}) {
    sortOrder = sortOrderData;
    sortBy = sortByData;
    isDefaultSortSelected = isDefault;
  }

  void setCustomFilterMap(List<Map<String, dynamic>>? customFilters) {
    customFilterMap = customFilters;
    updateAppliedFilterString();
  }

// endregion Common Function

// region Analytics Function

// endregion Analytics Function
}
