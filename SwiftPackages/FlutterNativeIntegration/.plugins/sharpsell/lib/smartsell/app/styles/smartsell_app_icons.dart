import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

class SmartsellAppIcons {
  late SmartSellIcon iconBack;
  late SmartSellIcon iconSearch;
  late SmartSellIcon iconShare;
  late SmartSellIcon iconDownload;
  late SmartSellIcon iconFilter;
  late SmartSellIcon iconTimerChallengesScore;
  late SmartSellIcon iconTimerChallengesDuration;
  late SmartSellIcon iconTimerChallengesEndTime;
  late SmartSellIcon iconTimerChallengesQuestion;
  final String iconBackDefaultValue = "https://s3.amazonaws.com/smartsell_test/icons/back.png";
  final String iconDownloadDefaultValue = "https://s3.amazonaws.com/smartsell_test/branding_2/wshaztmedownload.png";
  final String iconSearchDefaultValue = "https://s3.amazonaws.com/smartsell_test/icons/search.png";
  final String iconShareDefaultValue = "https://s3.amazonaws.com/smartsell_test/icons/share.png";
  final String iconFilterDefaultValue = "https://s3.amazonaws.com/smartsell_test/icons/filter.png";
  final String iconTimerChallengesScoreDefaultValue = "https://s3.amazonaws.com/smartsell_test/branding_23/xgbgcubcFlat.png";
  final String iconTimerChallengesDurationDefaultValue = "https://s3.amazonaws.com/smartsell_test/branding_23/evgbiwvxduration.png";
  final String iconTimerChallengesEndTimeDefaultValue = "https://s3.amazonaws.com/smartsell_test/branding_23/vfqzsuebclock.png";
  final String iconTimerChallengesQuestionDefaultValue = "https://s3.amazonaws.com/smartsell_test/branding_23/ofemcvbylightning-bolt.png";

  SmartsellAppIcons({required IconConfig? sharpsellIcons}) {
    if (sharpsellIcons != null) {
      _setValuesFromServerForIcons(sharpsellIcons);
    } else {
      _setDefaultValuesForIcons();
    }
  }

  void _setValuesFromServerForIcons(IconConfig sharpsellIcons) {
    iconBack = getSmartSellIcon(icon: sharpsellIcons.backIconUrl ?? iconBackDefaultValue, text: sharpsellIcons.backIconText ?? "Back");
    iconDownload = getSmartSellIcon(icon: sharpsellIcons.downloadIconUrl ?? iconDownloadDefaultValue, text: "Download");
    iconSearch = getSmartSellIcon(icon: sharpsellIcons.searchIconUrl ?? iconSearchDefaultValue, text: sharpsellIcons.searchIconText ?? "");
    iconShare = getSmartSellIcon(icon: sharpsellIcons.shareIconUrl ?? iconShareDefaultValue, text: sharpsellIcons.shareIconText ?? "Share");
    iconFilter = getSmartSellIcon(icon: sharpsellIcons.filterIconUrl ?? iconFilterDefaultValue, text: sharpsellIcons.filterIconText ?? "Filter");
    iconTimerChallengesScore = getSmartSellIcon(icon: sharpsellIcons.scoreIconUrl ?? iconTimerChallengesScoreDefaultValue, text: "Score");
    iconTimerChallengesDuration = getSmartSellIcon(icon: sharpsellIcons.durationIconUrl ?? iconTimerChallengesDurationDefaultValue, text: "");
    iconTimerChallengesEndTime = getSmartSellIcon(icon: sharpsellIcons.endTimeIconUrl ?? iconTimerChallengesEndTimeDefaultValue, text: "");
    iconTimerChallengesQuestion = getSmartSellIcon(icon: sharpsellIcons.questionIconUrl ?? iconTimerChallengesQuestionDefaultValue, text: "");
  }

  void _setDefaultValuesForIcons() {
    iconBack = getSmartSellIcon(icon: iconBackDefaultValue, text: "Back");
    iconDownload = getSmartSellIcon(icon: iconDownloadDefaultValue, text: "Download");
    iconSearch = getSmartSellIcon(icon: iconSearchDefaultValue, text: "Search");
    iconShare = getSmartSellIcon(icon: iconShareDefaultValue, text: "Share");
    iconFilter = getSmartSellIcon(icon: iconFilterDefaultValue, text: "Filter");
    iconTimerChallengesScore = getSmartSellIcon(icon: iconTimerChallengesScoreDefaultValue, text: "Score");
    iconTimerChallengesDuration = getSmartSellIcon(icon: iconTimerChallengesDurationDefaultValue, text: "");
    iconTimerChallengesEndTime = getSmartSellIcon(icon: iconTimerChallengesEndTimeDefaultValue, text: "");
    iconTimerChallengesQuestion = getSmartSellIcon(icon: iconTimerChallengesQuestionDefaultValue, text: "");
  }

  SmartSellIcon getSmartSellIcon({required String icon, required String text}) {
    return SmartSellIcon(icon: icon, text: text);
  }
}
