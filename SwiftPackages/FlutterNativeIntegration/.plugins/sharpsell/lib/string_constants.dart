import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';

class SharpsellStringConstants {
  //Common
  static const String whatsappButtonText = 'Unsaved Contact';
  static const String shareButtonTextWeb = 'Share Via';
  static const String shareButtonTextApp = 'Share Via Apps';

  static const String confirmButtonText = 'Confirm Quote';

  static const String copyUrlButtonText = 'Copy Url';
  static const String privateShareText = 'Share';
  static const String downloadButtonText = 'Download';
  static const String defaultAPIErrorMessage = 'Something Went Wrong!';
  static const String defaultNoInternetConnectionMessage = 'No Internet connection';
  static const String stringRupeeSymbol = '\u{20B9}';
  static const String profileChangesSaved = "Changes Saved";
  static const String notificationSentSuccessful = "Notification sent successfully";

  //PitchWiz
  static const String oneWayInfo = "Record your submission as a single video and submit it for review";
  static const String twoWayInfo = "Engage in a step-wise conversation with AI";
  static const String scriptedTwoWayInfo = "Engage in a step-wise conversation";
  static const String aiLiveInfo = "Engage in a continuous, live conversation with AI";
  static const String oneWayInstruction = "Once you complete your recording, submit it. While recording your response, if you answer a phone call, or switch to another app, your recording will be discarded and you'll need to re-attempt the challenge.";
  static const String twoWayInstruction = "Once you complete your recording, submit to get a response. While recording your response, if you answer a phone call, or switch to another app, your current step will be discarded and you'll need to re-record your response.";
  static const String scriptedTwoWayInstruction = "Once you complete your recording, submit to get a response. While recording your response, if you answer a phone call, or switch to another app, your current step will be discarded and you'll need to re-record your response.";
  static const String aiLiveInstruction = "This conversation is live. Your response will get submitted automatically when you stop speaking. During the conversation, if you answer a phone call, or switch to another app, the conversation may end and be submitted for evaluation.";
  static const String aiLiveLowPowerInformation = "For the best experience, please disable Low Power Mode or Battery Saver if enabled.";

  // pitchwiz reviewer dashboard view constants for filter
  static const String userListView = "user_list_view";
  static const String roleplayListView = "roleplay_list_view";
  static const String userRoleplayListView = "user_roleplay_list_view";
  static const String rdReviewScreen = "rp_review_screen";
  static const String roleplayUserListView = "roleplay_user_list_view";
  static const String reviewerDashboardPluginApiPath = "reviewer_dashboard";
  static const String pitchwizPluginApiPath = "roleplays/session";
  static const String pitchwizPluginView = "roleplay_session_list_view";

  /// LMS opportunity dashboard sort/filter view and plugin path.
  static const String lmsLeadsListDashboardView = "lead_list_view";
  static const String lmsActivityListDashboardView = "activities_list_view";
  static const String opportunityDashboardPluginApiPath = "lms/v1";

  /// LMS Lead's Activity screens — sort/filter plugin view identifiers.
  static const String leadActivitiesListView = "lead_activities_list_view";

  //Insights
  static const String creatorListView = "creator_list_view";
  static const String viewerListView = "viewer_list_view";
  static const String approverListView = "approver_list_view";
  static const String internetMessage = "Please check your internet connection or connect to wifi";
  static const String appBarBackButtonKey = 'showBackButton';

  static String getShareButtonText() => ActionIntent.isMobileOrTabletBrowser()
      ? shareButtonTextWeb
      : shareButtonTextApp;

  static const String phoneLoginIdentifier = "phone";
  static const String emailLoginIdentifier = "email";
  static const String externalUniqueIdLoginIdentifier = "external_unique_id";

  static const String usernameLoginType = "username_password";
  static const String ssoLoginType = "sso";
  static const String sdkLoginType = "sdk";
  static const String clientLoginType = "client";
  static const String defaultLoginType = "default";
  static const String guestLoginType = "guest";

}
