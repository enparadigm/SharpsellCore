import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum DirectoryState {
  loading, // state when the page is running any query
  noContent, // state when no content in directory
  noContentOnSearch, // state when no content in directory after applying a search
  showContent, // state when there is content available to display
  error, // state when the directory for the entry point is not available
}

class DirectoryViewModel {
  ValueNotifier<List<Content>> contentForDisplay = ValueNotifier([]);
  ValueNotifier<Language?> selectedLanguage = ValueNotifier(null);
  ValueNotifier<bool> showLanguageFilter = ValueNotifier(false);
  ValueNotifier<DirectoryState> state = ValueNotifier(DirectoryState.loading);
  ValueNotifier<LinkedHashMap<int, Language>> languages = ValueNotifier(LinkedHashMap());
  ValueNotifier<DirectoryWithInfo?> currDirectory = ValueNotifier(null);
  ValueNotifier<bool> showClearSearchIcon = ValueNotifier(false);

  Map<String, TabController> chipsControllerMap = {};

  String currentCategory = "All";

  final int directoryId;
  final bool isTwoTierDirectory;
  final bool isFirstDirectoryPage;
  final bool isCustomSdkEntryPoint;
  final SmartsellDatabase db;
  final SharpsellPreference pref;
  final Analytics analytics;
  final _searchQuery = BehaviorSubject<String>();
  bool _containsChildDirectory = false;
  int _currentAppLanguageId = -1;
  int _searchResultCountFor2Tier = 0;
  List<Content> _contentForAllLanguages = [];

  List<Content> tempContentForAllLanguages = [];
  List<Content> _contentForSelectedLanguage = [];
  TextEditingController searchController = TextEditingController();

  int get searchResultCountFor2Tier => _searchResultCountFor2Tier;

  DirectoryViewModel({
    required this.directoryId,
    required this.isTwoTierDirectory,
    required this.db,
    required this.pref,
    required this.analytics,
    required this.isFirstDirectoryPage,
    required this.isCustomSdkEntryPoint,
  }) {
    // debounce : Filter loop will run only after query is unchanged for 250 ms
    // switchMap & yield : Ignore all intermediary results. UI will be updated only for the final result
    _searchQuery.debounce((_) => TimerStream(true, const Duration(milliseconds: 250))).switchMap((query) async* {
      yield await _filterData(query);
    }).listen((contentList) {
      _updateStateForContent(contentList);
    });
  }

  void search(String query) {
    _searchQuery.add(query);
    if (query.length >= 2) {
      showClearSearchIcon.value = true;
    } else {
      showClearSearchIcon.value = false;
    }
  }

  Future<void> loadDirectoryData() async {
    state.value = DirectoryState.loading;

    // current language is english by default
    _currentAppLanguageId = 1;

    currDirectory.value = await db.directoryDao.getDirectoryById(
      directoryId: directoryId,
    );

    if (currDirectory.value != null) {
      _sendViewDirectoryEvent(currDirectory.value!);

      _contentForAllLanguages = await db.directoryDao.getAllDirectoryContent(
        directoryId: directoryId,
      );

      if (tempContentForAllLanguages.isEmpty) {
        tempContentForAllLanguages = _contentForAllLanguages.where((element) => true).toList();
      }

      if (currentCategory != "" && currentCategory.toLowerCase() != "all") {
        _contentForAllLanguages = _contentForAllLanguages
            .where((element) => currentCategory == element.getNameForLanguage(element.getLanguageId()))
            .toList();
      }

      final HashSet<int> languageIds = HashSet();
      languageIds.add(_currentAppLanguageId);

      for (final element in _contentForAllLanguages) {
        switch (element.getType()) {
          case ContentType.directory:
            _containsChildDirectory = true;
            break;
          case ContentType.poster:
          case ContentType.video:
          case ContentType.pdf:
            languageIds.add(element.getLanguageId());
            break;
        }
      }

      languages.value = await db.directoryDao.getLanguages(languageIds);
      selectedLanguage.value = languages.value[_currentAppLanguageId];
      showLanguageFilter.value = _shouldShowLanguageFilter();

      if (isTwoTierDirectory) {
        for (int i = _contentForAllLanguages.length - 1; i >= 0; i--) {
          final obj = _contentForAllLanguages[i];
          if (obj is DirectoryWithInfo) {
            obj.childContent = await db.directoryDao.getAllDirectoryContent(
              directoryId: obj.directory.id,
            );
            if (obj.childContent.isEmpty) {
              _contentForAllLanguages.removeAt(i);
            }
          } else {
            _contentForAllLanguages.removeAt(i);
          }
        }
      }
      _prepareContentForSelectedLanguage();
      _updateStateForContent(List.from(_contentForSelectedLanguage));
    } else if (directoryId == -1 || isCustomSdkEntryPoint) {
      state.value = DirectoryState.error;
    } else {
      state.value = DirectoryState.noContent;
    }
  }

  void _updateStateForContent(List<Content> contentToDisplay) {
    if (_contentForAllLanguages.isEmpty) {
      state.value = DirectoryState.noContent;
    } else if (currDirectory.value == null || contentToDisplay.isEmpty) {
      state.value = DirectoryState.noContentOnSearch;
    } else {
      state.value = DirectoryState.showContent;
      contentForDisplay.value = contentToDisplay;
    }
  }

  void _prepareContentForSelectedLanguage() {
    final List<Content> list = [];
    if (_shouldShowLanguageFilter()) {
      for (final obj in _contentForAllLanguages) {
        if (obj.getLanguageId() == selectedLanguage.value?.id) {
          list.add(obj);
        }
      }
    } else {
      list.addAll(_contentForAllLanguages);
    }
    _contentForSelectedLanguage = list;
  }

  Future<List<Content>> _filterData(String? query) async {
    List<Content> result = [];
    if (query == null || query.trim().length < 2) {
      result = List.from(_contentForSelectedLanguage);
    } else {
      if (isTwoTierDirectory) {
        _searchResultCountFor2Tier = 0;
        for (final parent in _contentForSelectedLanguage) {
          if (parent is DirectoryWithInfo) {
            final List<Content> childContent = [];
            for (final child in parent.childContent) {
              if (child.getName().containsIgnoreCase(query)) {
                childContent.add(child);
              }
              if(child is DirectoryWithInfo){
                await getDirectoryData(childContent, child.directory.id, query);
              }
            }
            if (childContent.isNotEmpty) {
              final DirectoryWithInfo pojo = parent.copyWithFilteredList(
                childContent: childContent,
              );
              _searchResultCountFor2Tier += childContent.length;
              result.add(pojo);
            }
          }
        }
      } else {
        for (final obj in _contentForSelectedLanguage) {
          if (obj.getName().containsIgnoreCase(query)) result.add(obj);
          if(obj is DirectoryWithInfo){
            await getDirectoryData(result, obj.directory.id, query);
          }
        }
      }
    }
    return result;
  }

  Future<List<Content>> getDirectoryData(List<Content> childContent, int directoryId, String query) async{
    final content = await db.directoryDao.getAllDirectoryContent(
      directoryId: directoryId,
    );
    for(final child in content){
      if (child.getName().containsIgnoreCase(query)) {
        childContent.add(child);
      }
      if(child is DirectoryWithInfo){
        await getDirectoryData(childContent, child.directory.id, query);
      }
    }
    return childContent;
  }

  void clearSearch() {
    search("");
    showClearSearchIcon.value = false;
  }

  bool _shouldShowLanguageFilter() {
    return false;
    // if (isTwoTierDirectory) return false;
    // return !_containsChildDirectory && _contentForAllLanguages.length > 0;
  }

  Future<void> changeSelectedLanguage(Language value) async {
    selectedLanguage.value = value;
    _prepareContentForSelectedLanguage();
    if (_searchQuery.hasValue) search(_searchQuery.value);
  }

  String getDropDownText(Language language) {
    if (language.language == language.regLanguage) {
      return language.language;
    } else {
      return "${language.language} (${language.regLanguage})";
    }
  }

  String getDropDownButtonText(Language? language) {
    if (language == null) return "";
    if (language.id == _currentAppLanguageId) {
      return language.regLanguage ?? language.language;
    } else {
      return language.language;
    }
  }

  String getName(Content pojo) {
    return pojo.getNameForLanguage(_currentAppLanguageId);
  }

  bool isSearchActive() {
    if (_searchQuery.hasValue) {
      return _searchQuery.value.length >= 2;
    } else {
      return false;
    }
  }

  String getLanguage(int languageId) {
    final Language? obj = languages.value[languageId];
    return obj?.language ?? "Other";
  }

  void _sendViewDirectoryEvent(DirectoryWithInfo directoryWithInfo) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyDirectoryName] = directoryWithInfo.directory.name;
    eventProperty[Analytics.propertyDirectoryId] = directoryWithInfo.directory.id.toString();
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.marketing_collateral.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.marketing_collateral.name);
    analytics.sendEvent(Analytics.eventViewDirectory, eventProperty);
  }
}
