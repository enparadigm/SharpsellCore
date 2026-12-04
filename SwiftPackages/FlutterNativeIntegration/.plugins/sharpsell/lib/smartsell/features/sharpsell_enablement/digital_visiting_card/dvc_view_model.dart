import 'dart:collection';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sharpsell/util/get_saved_profile_image_command.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/dvc_response.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

enum DvcPageState { loading, fail, success, notFound }

class DvcViewModel {
  final RestClient api;
  final SharpsellPreference pref;
  final Analytics analytics;
  final ValueNotifier<DvcPageState> state = ValueNotifier(DvcPageState.loading);
  late UserSignature _signature;
  late DvcResponse _dvcData;
  ProfilePicInfo? _profilePicInfo;

  double _actualCardWidth = 0;
  double _actualCardHeight = 0;
  double _cardTopOffset = 0;
  double _heightMultiplier = 0;
  double _widthMultiplier = 0;

  DvcViewModel({required this.api, required this.pref, required this.analytics});

  Future<void> loadDvcData() async {
    state.value = DvcPageState.loading;
    _signature = pref.getSignature();
    await _loadProfilePicInfo(_signature);
    api.getDvcData().then((value) {
      pref.setDvcData(value);
      _dvcData = value;
      state.value = DvcPageState.success;
    }).catchError((error) {
      state.value = DvcPageState.notFound;
    });
  }

  Future<void> _loadProfilePicInfo(UserSignature signature) async {
    _profilePicInfo = await GetSavedProfileImageCommand().run(signature);
  }

  Future<void> refreshOnProfileEdit() async {
    if (state.value == DvcPageState.fail) {
      loadDvcData();
    } else if (state.value == DvcPageState.success) {
      state.value = DvcPageState.loading;
      _signature = pref.getSignature();
      await _loadProfilePicInfo(_signature);
      state.value = DvcPageState.success;
    }
  }

  void calculateCardConstraints({
    required double maxHeight,
    required double maxWidth,
  }) {
    if(_dvcData.cardData.cardHeight > _dvcData.cardData.cardWidth) {
      _actualCardHeight = maxHeight;
      final double ratio = _dvcData.cardData.cardHeight /
          _dvcData.cardData.cardWidth;
      // because card height should not exceed the max available height
      _actualCardWidth = math.min(maxWidth, _actualCardHeight / ratio);

      final double heightLeft = maxHeight - _actualCardHeight;
      if (heightLeft > 0) {
        _cardTopOffset = heightLeft / 2;
      } else {
        _cardTopOffset = 0;
      }

      _heightMultiplier = _actualCardHeight / _dvcData.cardData.cardHeight;
      _widthMultiplier = _actualCardWidth / _dvcData.cardData.cardWidth;
    }
    else
      {
        _actualCardWidth = maxWidth;
        final double ratio = _dvcData.cardData.cardWidth / _dvcData.cardData.cardHeight;
        // because card height should not exceed the max available height
        _actualCardHeight = math.min(maxHeight, _actualCardWidth / ratio);

        final double heightLeft = maxHeight - _actualCardHeight;
        if (heightLeft > 0) {
          _cardTopOffset = heightLeft / 2;
        } else {
          _cardTopOffset = 0;
        }

        _heightMultiplier = _actualCardHeight / _dvcData.cardData.cardHeight;
        _widthMultiplier = _actualCardWidth / _dvcData.cardData.cardWidth;
      }
  }

  String getFormattedText(final String text) {
    return _signature.replaceSignaturePlaceHolders(text);
  }

  double get cardWidth => _actualCardWidth;

  double get cardHeight => _actualCardHeight;

  double get cardTopOffset => _cardTopOffset;

  double getTop(double top) => _heightMultiplier * top;

  double getLeft(double left) => _widthMultiplier * left;

  double getRight(double right) => _widthMultiplier * right;

  double getHeight(double height) => _heightMultiplier * height;

  double getWidth(double width) => _widthMultiplier * width;

  double getFont(double font) => _widthMultiplier * font;

  String get bgUrl => _dvcData.cardData.bgUrl;

  String? get shareText => _dvcData.cardData.shareText;

  List<DvcImageElement> get imageElements => _dvcData.cardData.imageElements;

  List<DvcTextElement> get textElements => _dvcData.cardData.textElements;

  ProfilePicInfo? get profilePicInfo => _profilePicInfo;

  void sendDigitalVisitingCardEvent(
    String eventType, [
    HashMap<String, dynamic>? eventProperty,
  ]) =>
      analytics.sendEvent(eventType, eventProperty);

  bool get prospectCollectionConfigForDvc => SharpsellPreference().getProspectCollectionConfig().collectProspectDataDvc;
}
