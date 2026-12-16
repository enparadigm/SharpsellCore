import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/components/sharpsell_swiper_view_widget/src/swiper_controller.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum PotdPageState { loading, fail, showPosters, empty }

class PotdViewModel extends ChangeNotifier {
  late List<PotdResponsePoster> _posters = [];
  late List<LanguageData> _languageData = [];
  List<LanguageData> selectedLanguageList = [];
  Map<String, List<PotdResponsePoster>> _languagePosterMap = {};
  final RestClient api;
  final SharpsellPreference pref;
  final Analytics analytics;
  ValueNotifier<PotdPageState> state = ValueNotifier(PotdPageState.loading);
  ValueNotifier<int> selectedLanguageId = ValueNotifier(1);
  ValueNotifier<bool> canPersonalise = ValueNotifier(true);

  ValueNotifier<int> selectedIndex = ValueNotifier(0);

  SharpsellSwiperController swipeController = SharpsellSwiperController();
  Map<String, ScreenshotController> screenshotMap = {};
  // int selectedLanguageId = 1;

  // late int selectedIndex;

  PotdViewModel({required this.api, required this.pref, required this.analytics});

  List<LanguageData> get languageData => _languageData;

  Future<void> getPotd() async {
    _sendPotdEvent();
    state.value = PotdPageState.loading;
    api
        .getDailyPosters()
        .then((value) {
          _languageData = [];
          _languageData = value.languageData;
          // selectedLanguageId = _languageData[0].id;
          // _allPostersFromServer = value.posters;
          // _posters = value.posters.where((element) => element.languageId == selectedLanguageId).toList().reversed.toList();
          for (final element in value.posters) {
            List<PotdResponsePoster> posters = [];
            if (_languagePosterMap.containsKey(element.posterDate)) {
              _languagePosterMap.update(element.posterDate, (value) {
                posters.addAll(value);
                posters.add(element);
                return posters;
              });
            } else {
              _languagePosterMap.putIfAbsent(element.posterDate, () {
                posters.add(element);
                return posters;
              });
            }
          }
          _languagePosterMap.forEach((key, value) {
            final posterList = value.where(
              (element) => element.languageId == pref.getPotdLanguageId(),
            );
            if (posterList.isNotEmpty) {
              _posters.add(posterList.first);
            } else {
              value.sort((a, b) => a.languageId.compareTo(b.languageId));
              _posters.add(value.first);
            }
          });
          _posters.sort((a, b) => a.posterDate.compareTo(b.posterDate));
          pref.setPOTDData(value);
          _setSuccessState();
        })
        .catchError((error) {
          final PotdResponse? potdData = pref.getPOTDData();
          if (potdData != null) {
            _posters = potdData.posters.reversed.toList();
            _setSuccessState();
          } else {
            state.value = PotdPageState.fail;
          }
        });
  }

  void _setSuccessState() {
    if (_posters.isEmpty) {
      selectedIndex.value = 0;
      state.value = PotdPageState.empty;
    } else {
      selectedIndex.value = _posters.length - 1;
      togglePersonalize(_posters.last);
      state.value = PotdPageState.showPosters;
    }
  }

  void togglePersonalize(PotdResponsePoster poster) {
    bool personalize = false;
    for (final element in poster.posterTextElements) {
      if (element.defaultValue.toLowerCase() != "#signature#") {
        personalize = true;
      } else {
        personalize = false;
      }
    }
    canPersonalise.value = personalize;
    selectedLanguageList = [];
    _languagePosterMap.forEach((key, value) {
      if (key == poster.posterDate) {
        value.sort((a, b) => a.languageId.compareTo(b.languageId));
        selectedLanguageId.value = pref.getPotdLanguageId();
        for (final element in value) {
          final selectedLanguage = _languageData
              .where((language) => language.id == element.languageId)
              .first;
          if (!selectedLanguageList.contains(selectedLanguage)) {
            selectedLanguageList.add(selectedLanguage);
          }
        }
      }
    });
    selectedLanguageList.sort((a, b) => a.id.compareTo(b.id));
  }

  void updatePoster(LanguageData selectedLanguage) {
    _posters = [];
    _languagePosterMap.forEach((key, value) {
      final selectedLanguagePoster = value
          .where((element) => element.languageId == selectedLanguageId.value)
          .toList();
      if (selectedLanguagePoster.isNotEmpty) {
        _posters.add(selectedLanguagePoster.first);
      } else {
        value.sort((a, b) => a.languageId.compareTo(b.languageId));
        _posters.add(value.first);
      }
    });
    _posters.sort((a, b) => a.posterDate.compareTo(b.posterDate));
    state.value = PotdPageState.loading;
    togglePersonalize(_posters[selectedIndex.value]);
    state.value = PotdPageState.showPosters;
  }

  String getFormattedDate(String dateStr) {
    final now = DateTime.now();
    final posterDate = DateTime.parse(dateStr);
    if (posterDate.difference(now).inDays == 0) {
      return "Today";
    } else if (posterDate.difference(now).inDays == -1) {
      return "Yesterday";
    } else {
      return DateFormat("dd MMM yyyy").format(posterDate);
    }
  }

  void personaliseImage(BuildContext context) {
    final poster = posters[selectedIndex.value];
    final selectedLanguage = _languageData
        .where((language) => language.id == poster.languageId)
        .first;
    pref.setPotdCurrentLanguage(languageName: selectedLanguage.language);
    RouterCommands.pushMcPoster(
      comingFrom: AppRouter.potd,
      context: context,
      posterId: poster.id.toString(),
      onlyForSharing: "false",
      onlyForPersonalisation: "true",
      contentSource: Analytics.contentFromPosterOfTheDay,
    );
  }

  Map<String, dynamic> _getPluginAnalyticsProperties({
    required PotdResponsePoster poster,
    required String selectedLanguageName,
  }) {
    return <String, dynamic>{
      Analytics.propertyContentId: poster.id.toString(),
      Analytics.propertyContentName: poster.imageName,
      Analytics.propertyContentType: 'poster',
      Analytics.propertyContentLanguage: selectedLanguageName,
      Analytics.propertyShareContentSource: 'POTD',
    };
  }

  Future<void> shareImage(BuildContext context, {bool isForDownload = false}) async {
    // Download keeps the legacy personalise/share path.
    if (!isForDownload && CommwizShareConfigHelper.isShareEnabled) {
      final PotdResponsePoster poster = posters[selectedIndex.value];
      final String selectedLanguageName =
          _languageData
              .where((language) => language.id == poster.languageId)
              .firstOrNull
              ?.language ??
          '';
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.poster_of_the_day.name),
          contentType: CommwizShareContentType.image,
          contentTypeUrl: poster.imageUrl,
          thumbnailUrl: poster.getThumbnailUrl(),
          shareText: poster.shareText,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixPosterOfTheDay,
        pluginProperties: _getPluginAnalyticsProperties(
          poster: poster,
          selectedLanguageName: selectedLanguageName,
        ),
      );
      return;
    }

    final poster = posters[selectedIndex.value];
    final selectedLanguage = _languageData
        .where((language) => language.id == poster.languageId)
        .first;
    pref.setPotdCurrentLanguage(languageName: selectedLanguage.language);
    RouterCommands.pushMcPoster(
      comingFrom: AppRouter.potd,
      context: context,
      posterId: poster.id.toString(),
      onlyForSharing: "true",
      onlyForDownload: isForDownload ? "true" : "false",
      onlyForPersonalisation: "false",
      contentSource: Analytics.contentFromPosterOfTheDay,
    );
  }

  void _sendPotdEvent() {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
      WidgetName.poster_of_the_day.name,
    );
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
      WidgetName.poster_of_the_day.name,
    );
    analytics.sendEvent(Analytics.eventPOTD, eventProperty);
  }

  List<PotdResponsePoster> get posters => _posters;

  Map<String, List<PotdResponsePoster>> get postersMap => _languagePosterMap;
}
