import 'package:flutter/cupertino.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';

class SmartsellAppTexts extends ChangeNotifier {
  String featureHomePrimary = "Search for\nproduct here";
  String featureHomeSecondary = "You can find <custom1>, <custom2>, <custom3> etc. for any product here.";
  String homeSearchHint = "Type product name here…";
  String presentationModuleDescription = "Create product presentations to share with customers";
  String presentationStep1Name = "Choose Presentation";
  String presentationStep2Name = "Choose Section";
  String presentationStep3Name = "Reorder Chosen Section";
  String presentationNamePrefix = "presentation name";

  SmartsellAppTexts(BuildContext context) {
    final SmartsellConfigs? config = context.preferences.getSmartsellConfigsData();
    if (config != null) {
      setValuesFromServer(config);
    }
  }

  void setValuesFromServer(SmartsellConfigs config) {
    featureHomePrimary = config.textConfiguration.featureHomePrimary;
    featureHomeSecondary = config.textConfiguration.featureHomeSecondary;
    homeSearchHint = "Type product name here…";
    presentationModuleDescription = config.textConfiguration.presentationModuleDescription;
    presentationStep1Name = config.textConfiguration.presentationStep1Name;
    presentationStep2Name = config.textConfiguration.presentationStep2Name;
    presentationStep3Name = config.textConfiguration.presentationStep3Name;
    presentationNamePrefix = config.textConfiguration.presentationNamePrefix;
    notifyListeners();
  }
}
