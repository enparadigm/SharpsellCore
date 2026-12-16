import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';

class WatermarkStateNotifier extends ChangeNotifier {
  final SharpsellPreference _preferences;
  late StreamSubscription _loginEventSubscription;
  late StreamSubscription _logoutEventSubscription;

  bool _showWatermark = false;
  String _watermarkText = '';

  WatermarkStateNotifier(this._preferences) {
    _updateState();
    _setupEventListeners();
  }

  bool get showWatermark => _showWatermark;
  String get watermarkText => _watermarkText;

  void _updateState() {
    final loginData = _preferences.getLoginNewData();
    final user = loginData?.user.toJson();

    if (user != null) {
      _showWatermark = _preferences.getCompanyInfo()?.global.watermark != null && _preferences.getCompanyInfo()!.global.watermark!.isNotEmpty;
      _watermarkText = _preferences.getCompanyInfo()?.global.watermark ?? '';
      for (final fieldId in extractBraceValues(_watermarkText)) {
        String? replacementValue;
        
        // Handle nested field access like "user_meta_data.channel"
        if (fieldId.contains('.')) {
          final parts = fieldId.split('.');
          if (parts.length == 2) {
            final parentKey = parts[0];
            final childKey = parts[1];
            
            if (user.containsKey(parentKey) && user[parentKey] is Map) {
              final parentMap = user[parentKey] as Map<String, dynamic>;
              if (parentMap.containsKey(childKey)) {
                replacementValue = parentMap[childKey]?.toString();
              }
            }
          }
        } else {
          // Handle direct field access
          if (user.containsKey(fieldId)) {
            replacementValue = ((user[fieldId] is Map) ? user[fieldId] as String : user[fieldId].toString());
          }
        }
        
        if (replacementValue != null) {
          _watermarkText = _watermarkText.replaceAll(
            "{$fieldId}",
            replacementValue,
          );
        }
      }
    } else {
      _showWatermark = false;
      _watermarkText = "";
    }

    notifyListeners();
  }

  List<String> extractBraceValues(String input) {
    final RegExp regex = RegExp(r'\{([^{}]+)\}');
    final Iterable<Match> matches = regex.allMatches(input);
    final List<String> results = matches.map((match) => match.group(1)!).toList();
    return results;
  }

  // Method to manually refresh the watermark state
  void refreshWatermark(String calledFrom) {
    _updateState();
  }

  void _setupEventListeners() {
    _loginEventSubscription = sharpSellEventBus.on<OnLogin>().listen((_) {
      refreshWatermark("login");
    });

    _logoutEventSubscription = sharpSellEventBus.on<OnLogout>().listen((_) {
      refreshWatermark("logout");
    });
  }

  @override
  void dispose() {
    _loginEventSubscription.cancel();
    _logoutEventSubscription.cancel();
    super.dispose();
  }
}
