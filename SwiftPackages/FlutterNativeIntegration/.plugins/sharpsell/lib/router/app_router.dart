import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sharpsell/components/sharpsell_pdf_viewer.dart';
import 'package:sharpsell/module/module_registry.dart';
// Launchpad screen/model imports removed — routes now provided by sharpsell_launchpad module.
import 'package:sharpsell/screens/home_screen.dart';
import 'package:sharpsell/screens/invalid_path_screen.dart';
import 'package:sharpsell/screens/login_screen.dart';
import 'package:sharpsell/screens/otp_screen.dart';
import 'package:sharpsell/screens/process_sso.dart';
import 'package:sharpsell/screens/splash_screen.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/navigator/app_route_observer.dart';
import 'package:sharpsell/smartsell/app/navigator/draggable_button_route_observer.dart';
import 'package:sharpsell/smartsell/app/navigator/smartsell_route_observer.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/features/admin_preview/branding/admin_preview_branding_home_screen_shell.dart';
import 'package:sharpsell/smartsell/features/admin_preview/home_screen/admin_preview_home_screen_shell.dart';
import 'package:sharpsell/smartsell/features/admin_preview/login_screen/admin_preview_login_screen.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversation_screen.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_shell.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/view_models/conversation_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/view_models/conversations_view_model.dart';
import 'package:sharpsell/smartsell/features/dpe_product_list/dpe_product_list_view_model.dart';
import 'package:sharpsell/smartsell/features/dpe_product_list/dpe_products_list.dart';
import 'package:sharpsell/smartsell/features/dpe_product_list/dpe_tools_list.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/manager_dashboard/manager_dashboard_view_model.dart';
import 'package:sharpsell/smartsell/features/manager_dashboard/widgets/manager_dashboard.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/profile/profile_details_screen.dart';
import 'package:sharpsell/smartsell/features/profile/profile_model.dart';
import 'package:sharpsell/smartsell/features/profile/profile_screen.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_login_page.dart';
import 'package:sharpsell/smartsell/features/button_migration/button_leftover_occurrences_screen.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/digital_visiting_card/dvc_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/digital_visiting_card/dvc_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directories_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/pdf/pdf_view_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/poster_personalisation/personalise_and_share_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/video_player/videos_view_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/zoom_image_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/models/mf_products_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/widgets/mf_products_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/customer_presentation_input.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/product_presentation_output_route_args.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/poster_with_info.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/product_presentation_output.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/potd/potd_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/potd/potd_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/product_presentation.dart'
    as product_presentation;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/quick_links/quick_links_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/quick_links/quick_links_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_web_view/sharpsell_web_view.dart';
import 'package:sharpsell/smartsell/features/splash_login/app_to_app_login.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/otp_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/sso_login.dart';
import 'package:sharpsell/smartsell/features/sync/sync_dialog.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

final globalNavigationKey = GlobalKey<NavigatorState>();

extension GoRouterExt on GoRouter {
  String get _currentRoute => routerDelegate.currentConfiguration.matches.last.matchedLocation;

  /// Pop until the route with the given [path] is reached.
  /// Example
  /// ``` dart
  ///  GoRouter.of(context).popUntil(SettingsScreen.route);
  /// ```

  void popUntil(String path) {
    var currentRoute = _currentRoute;
    Log.d('currentRoute1: $currentRoute');
    while (canPop()) {
      // Check for exact match
      if (currentRoute == path) {
        break;
      }
      // Check for pattern match (route starts with path followed by '/')
      // e.g., '/coPilot' matches '/coPilot/123'
      if (currentRoute.startsWith('$path/')) {
        break;
      }
      // Also check reverse (for backward compatibility)
      if (currentRoute.endsWith(path) || path.endsWith(currentRoute)) {
        break;
      }
      Log.d('currentRoute2: $currentRoute');
      pop();
      currentRoute = _currentRoute;
    }
  }

  /// Check if a route with the given [path] exists in the navigation stack.
  /// Returns true if the route is found in the backstack, false otherwise.
  /// Supports pattern matching for routes with dynamic parameters.
  ///
  /// For routes with dynamic parameters (e.g., /coPilot/:id), use pattern matching:
  /// - Exact match: '/coPilot/123' matches '/coPilot/123'
  /// - Pattern match: '/coPilot' matches any route starting with '/coPilot/'
  ///
  /// Example:
  /// ``` dart
  /// bool isCoPilotInStack = GoRouter.of(context).isRouteInStack('/coPilot');
  /// ```
  bool isRouteInStack(String path) {
    try {
      final matches = routerDelegate.currentConfiguration.matches;
      for (final match in matches) {
        final matchedLocation = match.matchedLocation;
        // Exact match
        if (matchedLocation == path) {
          return true;
        }
        // Pattern match: check if route starts with path followed by '/' (for dynamic params)
        // e.g., '/coPilot' matches '/coPilot/123'
        if (matchedLocation.startsWith('$path/')) {
          return true;
        }
        // Also check reverse (for backward compatibility)
        if (matchedLocation.endsWith(path) || path.endsWith(matchedLocation)) {
          return true;
        }
      }
      return false;
    } catch (e) {
      Log.e('Error checking route in stack: $e');
      return false;
    }
  }

  /// Check if co-pilot route is in the navigation stack.
  /// Handles dynamic co_pilot_id parameter in the route path.
  /// Returns true if any co-pilot route (with any ID) is found in the backstack.
  /// Example:
  /// ``` dart
  /// bool isCoPilotInStack = GoRouter.of(context).isCoPilotInStack();
  /// ```
  bool isCoPilotInStack() {
    return isRouteInStack('/${AppRouter.coPilot}');
  }
}

class AppRouter {
  static final AppRouter _singleton = AppRouter._internal();
  GoRouter? _router;

  // smartsell web compatible routes
  static const String splash = 'splash';
  static const String login = 'login';
  static const String appToAppLogin = 'appToAppLogin';
  static const String otp = 'otp';
  static const String home = 'home';
  static const String externalPlugin = 'externalplugin';
  static const String dvc = 'dvc';
  static const String lms = 'lmsx';
  static const String agenda = 'agenda';
  static const String potd = 'potd';
  static const String quickLinks = 'quickLinks';
  static const String productPresentationInput = 'productPresentationInput';
  static const String productPresentationOutput = 'productPresentationOutput';
  static const String productBundle = 'productBundle';
  static const String mfSalesBundle = 'mfSalesBundle';
  static const String bundleCategoryId = 'bundleCategoryId';
  static const String productDetails = 'productDetails';
  static const String mfProductDetails = 'mfProductDetails';
  static const String mcDirectory = 'mcDirectory';
  static const String mcVideo = 'mcVideo';
  static const String mcPdf = 'mcPdf';
  static const String mcPoster = 'mcPoster';
  static const String pdfViewer = 'pdfViewer';
  static const String dummyHome = 'dummyHome';
  static const String dummyBranding = 'dummyBranding';
  static const String dummyLogin = 'dummyLogin';
  static const String textFieldMigration = 'textFieldMigration';
  static const String radioCheckboxMigration = 'radioCheckboxMigration';
  static const String dropdownMigration = 'dropdownMigration';
  static const String buttonLeftoverOccurrences = 'buttonLeftoverOccurrences';
  static const String customAppURL = 'customAppURL';
  static const String pitchwizList = 'pitchWiz';
  static const String pitchwizDetails = 'pitchWizDetails';
  static const String pitchwizChat = 'pitchWizChat';
  static const String pitchwizChatHistory = 'pitchWizChatHistory';

  static const String managerDashboard = 'managerDashboard';
  static const String webView = 'web';
  static const String biPlanList = 'biPlanlist';
  static const String biPlan = 'biPlan';
  static const String biMultiPagePresentation = 'presentation';
  static const String biPdfPresentation = 'pdfPresentation';
  static const String biPlayGround = 'biPlayGround';

  static const String dpeProductListing = 'productListing';
  static const String dpeFeatureListing = 'featureProductListing';

  // Commwiz — list is `/conversations`; a thread is the same prefix with a
  // path id: `/conversations/:conversationId`.
  //
  // The URL path is a **separate constant**, not derived from the route name.
  // The names below are what `goNamed`/`pushNamed` and `StandardLayout`'s
  // `currentRoute` reference, so they stay feature-prefixed and stable; the path
  // is what users see and is deliberately short. Deriving one from the other is
  // what previously forced the two to change together.

  static const String conversation = 'conversation';
  static const String conversations = 'conversations';
  static const String argConversationId = 'conversationId';

  static const String elevenLabsVoiceBot = 'coPilot';

  // smartsell routes
  static const String mcZoom = 'mcZoom';
  static const String sdkLogin = 'sdkLogin';
  static const String sdkSync = 'sdkSync';

  // roleplay routes
  static const String rcHome = 'rcHome';
  static const String rcVideoDetail = 'rcVideoDetail';
  static const String rcVideoDetailReviewed = 'rcVideoDetailReviewed';
  static const String rcVideoPlayer = 'rcVideoPlayer';
  static const String rcVideoCapture = 'rcVideoCapture';
  static const String rcVideoSubmission = 'rcVideoSubmission';
  static const String rcDummyUpload = 'rcDummyUpload';

  // timer challenge routes
  static const String tcHome = 'tcHome';
  static const String tcQuizIntro = 'tcQuizIntro';
  static const String tcQuizPlay = 'tcQuizPlay';
  static const String tcQuizScore = 'tcQuizScore';
  static const String tcViewRightAnswer = 'tcViewRightAnswer';
  static const String tcLeaderboard = 'tcLeaderboard';
  // static const String tcTimer = 'tcTimer';
  // static const String tcPlay = 'tcPlay';

  // new routes for launchpad migration
  static const String courses = 'courses';
  static const String topics = 'topics';
  static const String profile = 'profile';
  static const String profileDetails = 'profileDetails';
  static const String dvcProfileDetails = 'dvcProfileDetails';

  static const String leadDetails = 'leadDetails';
  static const String productHistory = 'productHistory';
  static const String leadActivities = 'leadActivities';
  static const String productActivity = 'productActivity';
  static const String productDetail = 'productDetail';
  static const String activityDetails = 'activityDetails';
  static const String taskDetails = 'taskDetails';
  static const String argLeadId = 'leadId';
  static const String argLmsProductId = 'lmsProductId';
  static const String argLmsProductDetailId = 'lmsProductDetailId';
  static const String argLMSQuoteId = 'quoteId';
  static const String argLeadProductId = 'leadProductId';
  static const String argLmsPipelineId = 'pipelineId';
  static const String argLeadUserActivityId = 'leadUserActivityId';
  static const String argTaskId = 'taskId';

  static const String subtopic = 'subtopic';
  static const String independentSubtopic = 'iSubtopic';
  static const String yourProgress = 'yourProgress';
  static const String myCertificates = 'myCertificates';
  static const String certificateDetails = 'certificateDetails';

  // Insights Routes

  //Creator Screens
  static const String insightsHome = 'insightsHome';
  static const String insightsCreateCategory = 'insightCreateCategory';

  static const String insightLandingScreen = 'insightLandingScreen';

  static const String recordInsight = 'recordInsight';

  static const String playBackInsight = 'playBackInsight';

  static const String uploadInsight = 'uploadInsight';

  static const String myInsightsList = 'myInsightsList';

  static const String creatorInsightDetail = 'creatorInsightDetail';

  //Approval Screens
  static const String approvalInsightsList = 'approvalInsightsList';

  static const String approvalInsightsDetail = 'approvalInsightsDetail';

  //Viewer Screens
  static const String insightsViewer = 'insightsViewer';

  static const String insightsDetail = 'insightsDetail';
  // Co-pilot
  static const String coPilot = 'coPilot';
  static const String argCoPilotId = 'co_pilot_id';

  // reviewer dashboard routes
  static const String rdListScreen = 'rdListScreen';
  static const String rdMappedUsersMappingList = 'rdMappedUsersList';
  static const String rdRoleplayMappingsList = 'rdRoleplayMappingsList';
  static const String rdReviewUser = 'rdReviewUser';

  // smartsell arguments
  static const String argLoginType = 'loginType';
  static const String argAuthPayload = 'authPayload';
  static const String argPageId = 'page_id';
  static const String argLoginUserInput = 'loginUserInput';
  static const String argCountryCode = 'countryCode';
  static const String argIsGoogleSignEnabled = 'isGoogleSignEnabled';
  static const String argOtpGoogleRedirectionUrl = 'otpGoogleRedirectionUrl';
  static const String argMcDirectoryId = 'mcDirectoryId';
  static const String argMcDirectoryConfidentiality = 'mcDirectoryConfidentiality';
  static const String argMcVideoId = 'mcVideoId';
  static const String argIsTwoTierDirectory = 'isTwoTierDirectory';
  static const String argIsFirstDirectoryPage = 'isFirstDirectoryPage';
  static const String argIsScreenShotEnabled = 'isScreenShotEnabled';
  static const String argPresentationInputData = 'presentationInputData';
  static const String argProduct = 'argProduct';
  static const String argPosterId = 'posterId';
  static const String argId = 'id';
  static const String argPresentationCategoryId = 'presentationCategoryId';
  static const String argPresentationId = 'presentationId';
  static const String argPresentationName = 'presentationName';
  static const String argInputOne = 'inputOne';
  static const String argInputTwo = 'inputTwo';
  static const String argProductCategory = 'argProductCategory';
  static const String argSdkReLogin = 'sdkReLogin';
  static const String argSdkRoute = 'sdkRoute';
  static const String argSdkData = 'sdkData';
  static const String argComingFrom = 'comingFrom';
  static const String argOnlyForSharing = 'onlyForSharing';
  static const String argOnlyForDownload = 'onlyForDownload';
  static const String argOnlyForPersonalisation = 'onlyForPersonalisation';
  static const String argContentSource = 'contentSource';
  static const String argSdkMcEntryPoint = 'entry_point';
  static const String argAppUrl = 'app_url';
  static const String argEmbedId = 'embed_id';
  static const String argWebDashboard = 'web';
  static const String argName = 'name';
  static const String argIsCustomSdkEntryPoint = 'isCustomEntryPoint';
  static const String argPdfName = 'pdfName';
  static const String argPdfShareText = 'pdfShareText';
  static const String argPdfUrl = 'pdfUrl';
  static const String argIsPdfConfidential = 'isPdfConfidential';
  static const String argShowPdfShareButton = 'showShareButton';
  static const String argWidgetName = 'widgetName';
  static const String argContentLanguage = 'contentLanguage';
  static const String argIsFromTcLeaderBoard = 'isFromTcLeaderBoard';
  static const String argLeaderboardWinner = 'leaderboardWinner';
  static const String argShowAnswer = 'showAnswer';

  // arguments for launchpad
  static const String argCourseId = 'courseId';
  static const String argTopicId = 'topicId';
  static const String argSubtopicId = 'subtopicId';
  static const String argIsCurrentCourseCompleted = 'isCurrentCourseCompleted';
  static const String argProductId = 'productId';
  static const String argCategoryId = 'categoryId';
  static const String argSectionId = 'sectionId';
  static const String argFundId = 'fundId';
  static const String argFundName = 'fundName';
  static const String argSectionIndex = 'sectionIndex';

  //  arguments for video rolePlay
  static const String argChallengeId = 'challengeId';
  static const String argChallengeIsReviewed = 'challengeIsReviewed';
  static const String argChallengeIsOpen = 'challengeIsOpen';
  static const String argIsChallengeUploadFailed = 'isChallengeUploadFailed';
  static const String argVideoDetails = 'videoDetails';
  static const String argProgressScreenInitialTabIndex = 'progressScreenInitialTabIndex';
  static const String argIsFromRoleplayScreen = 'isFromRoleplayScreen';
  static const String invalidPath = 'invalid_path';

  //  arguments for conversation rolePlay
  static const String argConvRoleplayId = 'convRoleplayId';
  static const String argConvRoleplaySelectedLanguage = 'convRoleplaySelectedLang';
  static const String argPitchChatHistFromChat = 'fromChat';

  /// Query parameter key for passing attempt number in Pitchwiz chat routes
  static const String argPitchChatAttemptNumber = 'an';

  /// Query parameter key for indicating pending video reupload in Pitchwiz chat
  static const String argIsReuploadPendingVideos = 'reupload';

  /// Query parameter key for indicating pending audio reupload in Pitchwiz chat
  static const String argIsReuploadPendingAudio = 'reuploadAudio';
  static const String argIsGalleryUpload = 'galleryUpload';

  //  arguments for Reviewer Dashboard
  static const String argReviewerDashboardUserId = 'rdUserId';
  static const String argReviewerDashboardRoleplayId = 'reviewerDashboardRoleplayId';
  static const String argReviewerDashboardReviewUser = 'reviewerDashboardReviewUser';

  // arguments for BI Automation
  static const String argData = 'data';
  static const String argAnalytics = 'analytics';
  static const String argType = 'type';
  static const String argPath = 'path';
  static const String argSource = 'source'; //(plan, quote, external, playground)
  static const String argQuoteId = 'quoteId';
  static const String argDeeplinkRedirection = 'deeplinkRedirection';
  static const String argFormData = 'formData';
  static const String argAutoTrigger = 'autoTrigger';

  // SSO Login
  static const String processSso = 'processSso';
  static const String ssoLogin = 'ssoLogin';

  //insights

  static const String argInsightsId = 'insightsId';
  static const String argInsightsTopics = 'insightsTopics';
  static const String argInsightsLanguages = 'insightsLanguages';
  static const String argDuration = 'insightsDuration';
  static const String argInsightsTitle = 'argInsightsTitle';
  static const String argInsightsHorizontalUrl = 'argInsightsHorizontalUrl';
  static const String argInsightsVerticalUrl = 'argInsightsVerticalUrl';
  static const String argInsightsTopicsNames = 'insightsTopicNames';
  static const String argInsightsIndex = 'index';
  static const String argInsightsBgImageEnabled = 'bgImageEnabled';

  factory AppRouter() {
    return _singleton;
  }

  AppRouter._internal();

  void init({String? route, String? arg}) {
    // if (_router == null) {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    Log.i("Sharpsell - is loading SDK screen for SDK - ${Config.isSdk}");
    _router = GoRouter(
      navigatorKey: globalNavigationKey,
      observers: [
        SmartsellRouteObserver(),
        AppRouteObserver(),
        SentryNavigatorObserver(),
        ...Sharpsell().navigationObservers,
        DraggableButtonRouteObserver()..initialize(), // Initialize to listen to routerDelegate
      ],
      redirect: (_, GoRouterState state) {
        String location = state.uri.path;
        Log.i("Current Location : ${state.uri.path}");
        sharpSellEventBus.fire(OnScreenRedirect(location));
        final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
        if (loginResponse == null &&
            UniversalPlatform.isWeb &&
            !location.toLowerCase().contains('splash') &&
            !location.toLowerCase().contains('login') &&
            !location.toLowerCase().contains('dummyhome') &&
            !location.toLowerCase().contains('dummyform') &&
            !location.toLowerCase().contains('uiconfigscreenpreview') &&
            !location.toLowerCase().contains('dummybranding') &&
            !location.toLowerCase().contains('dummylogin') &&
            !location.toLowerCase().contains('textfieldmigration') &&
            !location.toLowerCase().contains('radiocheckboxmigration') &&
            !location.toLowerCase().contains('dropdownmigration') &&
            !location.toLowerCase().contains('buttonmigration') &&
            !location.toLowerCase().contains('sso')) {
          DeepLinking.stashPostLoginDeepLink(Uri.base.toString());
          return '/$splash';
        } else if (loginResponse != null) {
          if ((loginResponse.user.isSignupRequired ?? false) &&
              !location.toLowerCase().contains('splash') &&
              !location.toLowerCase().contains('dummyhome') &&
              !location.toLowerCase().contains('dummyform') &&
              !location.toLowerCase().contains('uiconfigscreenpreview') &&
              !location.toLowerCase().contains('dummybranding') &&
              !location.toLowerCase().contains('dummylogin') &&
              !location.toLowerCase().contains('textfieldmigration') &&
              !location.toLowerCase().contains('radiocheckboxmigration') &&
              !location.toLowerCase().contains('dropdownmigration') &&
              !location.toLowerCase().contains('buttonmigration') &&
              !location.toLowerCase().contains('sso') &&
              !location.toLowerCase().contains(profileDetails)) {
            return '/$profile/$profileDetails';
          }
        }
        return null;
        // return null;
      },
      initialLocation: Config.isSdk ? _getSdkLoginPath(route: route, arg: arg) : '/$splash',
      errorBuilder: (context, state) => _invalidPath(context, state),
      routes: [
        GoRoute(name: splash, path: '/$splash', builder: _splash),
        GoRoute(name: sdkLogin, path: '/$sdkLogin', builder: _sdkLogin),
        GoRoute(name: sdkSync, path: '/$sdkSync', builder: _sdkSync),
        // yourProgress route moved to sharpsell_launchpad module.
        // GoRoute(name: customAppURL, path: '/$customAppURL', builder: _customWebView),
        GoRoute(name: pdfViewer, path: '/$pdfViewer', builder: _pdfView),
        GoRoute(
          name: login,
          path: '/$login/:$argLoginType',
          builder: _login,
          routes: [
            GoRoute(name: otp, path: otp, builder: _otp),
          ],
        ),
        GoRoute(
          name: appToAppLogin,
          path: '/$appToAppLogin',
          builder: _appToAppLogin,
        ),
        GoRoute(
          name: home,
          path: '/$home',
          builder: _home,
        ),
        GoRoute(
          name: externalPlugin,
          path: '/$externalPlugin/:plugin_name',
          builder: _home,
        ),
        GoRoute(
          name: profile,
          path: '/$profile',
          builder: _profile,
          routes: [
            GoRoute(name: profileDetails, path: profileDetails, builder: _profileDetails),
            // myCertificates + certificateDetails routes moved to sharpsell_launchpad module.
          ],
        ),
        GoRoute(name: mcDirectory, path: '/$mcDirectory/:$argMcDirectoryId', builder: _mcDirectory),
        GoRoute(name: mcVideo, path: '/$mcVideo/:$argId', builder: _mcVideo),
        GoRoute(name: mcPdf, path: '/$mcPdf/:$argId', builder: _mcPdf),
        GoRoute(name: mcPoster, path: '/$mcPoster', builder: _mcPoster),
        GoRoute(name: potd, path: '/$potd', builder: _potd),
        GoRoute(name: quickLinks, path: '/$quickLinks', builder: _quickLinks),
        GoRoute(name: dvc, path: '/$dvc', builder: _dvc),
        GoRoute(name: dvcProfileDetails, path: '/$dvcProfileDetails', builder: _profileDetails),
        GoRoute(name: mcZoom, path: '/$mcZoom', builder: _mcZoom),
        GoRoute(
          name: productPresentationInput,
          path: '/$productPresentationInput/:$argPresentationCategoryId',
          builder: _productPresentationInput,
          routes: [
            GoRoute(
              name: productPresentationOutput,
              path: productPresentationOutput,
              builder: _productPresentationOutput,
            ),
          ],
        ),
        GoRoute(
          name: productBundle,
          path: '/$productBundle/:$bundleCategoryId',
          builder: _productBundle,
          routes: [
            GoRoute(
                name: productDetails,
                path: '$productDetails/:$argProductId/:$argCategoryId/:$argSectionId',
                builder: _productDetails),
          ],
        ),
        GoRoute(
          name: mfSalesBundle,
          path: '/$mfSalesBundle/:$bundleCategoryId',
          builder: _mfProductBundle,
          routes: [
            GoRoute(
              name: mfProductDetails,
              path: '$mfProductDetails/:$argFundId/:$argFundName/:$argSectionIndex',
              builder: _mfProductDetails,
            ),
          ],
        ),
        // courses, topics, subtopic, independentSubtopic routes moved to sharpsell_launchpad module.
        GoRoute(name: processSso, path: '/$processSso', builder: _processSso),
        GoRoute(name: ssoLogin, path: '/$ssoLogin', builder: _ssoLogin),
        GoRoute(name: dummyHome, path: '/$dummyHome', builder: _dummyHomePreview),
        GoRoute(name: dummyBranding, path: '/$dummyBranding', builder: _dummyBranding),
        GoRoute(name: dummyLogin, path: '/$dummyLogin', builder: _dummyLoginPreview),
        GoRoute(
          name: buttonLeftoverOccurrences,
          path: '/$buttonLeftoverOccurrences',
          builder: _buttonLeftoverOccurrences,
        ),
        GoRoute(name: managerDashboard, path: '/$managerDashboard', builder: _managerDashboard),
        GoRoute(name: webView, path: '/$webView/:$argName', builder: _webView),
        GoRoute(name: dpeProductListing, path: '/$dpeProductListing', builder: _dpeProductListing),
        GoRoute(name: dpeFeatureListing, path: '/$dpeFeatureListing', builder: _dpeFeatureListing),
        ShellRoute(
          builder: _commwizShell,
          routes: [
            GoRoute(
              name: conversations,
              path: '/$conversations',
              builder: (_, __) => const ConversationsListPathPage(),
            ),
            GoRoute(
              name: conversation,
              path: '/$conversations/:$argConversationId',
              builder: _commwizConversation,
            ),
          ],
        ),
        // Module-contributed routes (pitchwiz, reviewer dashboard, etc.)
        ...ModuleRegistry.allRoutes,
      ],
    );
    // }
  }

  String _getSdkLoginPath({String? route, String? arg}) {
    final Map<String, String> map = {};
    if (route != null) map[argSdkRoute] = route;
    if (arg != null) map[argSdkData] = arg;
    if (map.isNotEmpty) {
      return Uri(path: '/$sdkLogin', queryParameters: map).toString();
    } else {
      return '/$sdkLogin';
    }
  }

  GoRouter get router {
    return AppRouter()._router!;
  }

  Widget _splash(BuildContext context, GoRouterState state) {
    return SplashScreen(key: state.pageKey);
  }

  Widget _invalidPath(BuildContext context, GoRouterState state) {
    if (state.uri.toString() == "/home") {
      return _home(context, state);
    }
    return InvalidPathPage();
  }

  Widget _sdkLogin(BuildContext context, GoRouterState state) {
    final bool sdkReLogin = state.uri.queryParameters[argSdkReLogin] == 'true';
    final String? route = state.uri.queryParameters[argSdkRoute];
    final String? data = state.uri.queryParameters[argSdkData];
    return Provider<SyncViewModel>(
      create: (c) => SyncViewModel(
        db: c.db,
        pref: c.preferences,
        api: c.api,
        analytics: c.analytics,
      ),
      child: SdkLoginPage(
        key: sdkReLogin ? UniqueKey() : state.pageKey,
        shouldRelogin: sdkReLogin,
        route: route,
        arg: data,
      ),
    );
  }

  Widget _sdkSync(BuildContext context, GoRouterState state) {
    final String? route = state.uri.queryParameters[argSdkRoute];
    final String? data = state.uri.queryParameters[argSdkData];
    return Provider<SyncViewModel>(
      create: (c) => SyncViewModel(
        db: c.db,
        pref: c.preferences,
        api: c.api,
        analytics: c.analytics,
      ),
      child: SyncDialog(
        isAutoSync: true,
        onSyncEnd: (state, message) {
          if (message.isNotEmpty) {
            final toastDuration = state == SyncState.apiCallFail
                ? const Duration(seconds: 4)
                : const Duration(seconds: 2);
            Toast.show(context: context, text: message, duration: toastDuration);
          }
          SharpsellMoEngageNotification().initialise();
          LoginHelper.updateThemeAndStartSdk(
            context: context,
            route: route,
            arg: data,
          );
        },
        showDownloadList: false,
      ),
    );
  }

  Widget _login(BuildContext context, GoRouterState state) {
    final String loginType = state.pathParameters[argLoginType]!;
    return Provider<LoginViewModel>(
      key: ValueKey<String>("/$login/$loginType"),
      create: (c) => LoginViewModel(
        loginType: loginType,
        api: c.api,
        pref: c.preferences,
      ),
      child: const LoginScreen(),
    );
  }

  Widget _appToAppLogin(BuildContext context, GoRouterState state) {
    final String data = state.uri.queryParameters[argAuthPayload] ?? "";
    Sharpsell().deepLinkPath = DeepLinking.cleanseDeepLinkUrl(state.uri.toString());
    return Provider<LoginViewModel>(
      key: const ValueKey<String>("/$appToAppLogin"),
      create: (c) => LoginViewModel(
        loginType: SharpsellStringConstants.clientLoginType,
        api: c.api,
        pref: c.preferences,
        encryptedClientData: data,
      ),
      child: const AppToAppLogin(),
    );
  }

  Widget _processSso(BuildContext context, GoRouterState state) {
    String token = "";
    String redirectionUrl = "";
    if (state.uri.queryParameters["token"] != null) {
      token = state.uri.queryParameters["token"] ?? "";
    }
    if (state.uri.queryParameters["deeplink_url"] != null) {
      String location = state.uri.toString();
      redirectionUrl = Uri.decodeFull(location.split("deeplink_url=")[1]);
      Sharpsell().deepLinkPath = DeepLinking.cleanseDeepLinkUrl(redirectionUrl);
    }
    return ProcessSSOPage(
      accessToken: token,
    );
  }

  Widget _ssoLogin(BuildContext context, GoRouterState state) {
    return Provider<LoginViewModel>(
      key: const ValueKey<String>("/$login/sso"),
      create: (c) => LoginViewModel(
        loginType: SharpsellStringConstants.ssoLoginType,
        api: c.api,
        pref: c.preferences,
      ),
      child: const SsoLogin(),
    );
  }

  Widget _otp(BuildContext context, GoRouterState state) {
    final String loginType = state.pathParameters[argLoginType]!;
    final String userInput = state.uri.queryParameters[argLoginUserInput]!;
    final String countryCode = state.uri.queryParameters[argCountryCode]!;
    final bool? isGoogleSignEnabled = state.uri.queryParameters[argIsGoogleSignEnabled] != null
        ? state.uri.queryParameters[argIsGoogleSignEnabled] == 'true'
        : null;
    final String? redirectionUrl = state.uri.queryParameters[argOtpGoogleRedirectionUrl] != null
        ? Uri.decodeComponent(
            state.uri.queryParameters[argOtpGoogleRedirectionUrl]!,
          )
        : null;
    final LoginViewModel loginViewModel = state.extra! as LoginViewModel;
    return MultiProvider(
      providers: [
        Provider<LoginViewModel>.value(value: loginViewModel),
        Provider<OtpViewModel>(
          create: (c) => OtpViewModel(
            loginType: loginType,
            api: c.api,
            pref: c.preferences,
            analytics: c.analytics,
            userInputMobileOrEmail: userInput,
            countryCode: countryCode,
            isGoogleSignEnabled: isGoogleSignEnabled,
            redirectionUrl: redirectionUrl,
          ),
        ),
      ],
      child: const OtpScreen(),
    );
  }

  Widget _home(BuildContext context, GoRouterState state) {
    if (!UniversalPlatform.isWeb) {
      // ignore: unused_local_variable
      final String? notificationJson = state.extra as String?;
      // This is kept for backward compatibility; Home screen may read it from elsewhere.
    }
    return MultiProvider(
      providers: [
        Provider<ProductsViewModel>(
          create: (c) => ProductsViewModel(
            db: c.db,
            analytics: c.analytics,
          ),
        ),
        Provider<MfProductsViewModel>(
          create: (c) => MfProductsViewModel(),
        ),
        Provider<SyncViewModel>(
          create: (c) => SyncViewModel(
            db: c.db,
            pref: c.preferences,
            api: c.api,
            analytics: c.analytics,
          ),
        ),
        Provider<HomeViewModel>(
          create: (c) => HomeViewModel(
            api: c.api,
            db: c.db,
            analytics: c.analytics,
            productsDelegate: c.read<ProductsViewModel>(),
            mfProductsDelegate: c.read<MfProductsViewModel>(),
            pref: c.preferences,
          ),
        ),
      ],
      child: HomeScreen(),
    );
  }

  Widget _dvc(BuildContext context, GoRouterState state) {
    return Provider<DvcViewModel>(
      create: (c) => DvcViewModel(
        api: c.api,
        pref: c.preferences,
        analytics: c.analytics,
      ),
      child: const DvcPage(),
    );
  }

  Widget _profile(BuildContext context, GoRouterState state) {
    return Provider<ProfileModel>(
      create: (c) => ProfileModel(),
      child: const ProfileScreen(),
    );
  }

  Widget _profileDetails(BuildContext context, GoRouterState state) {
    return Provider<ProfileModel>(
      create: (c) => ProfileModel(),
      child: const ProfileDetailsScreen(),
    );
  }

  Widget _potd(BuildContext context, GoRouterState state) {
    return ChangeNotifierProvider<PotdViewModel>(
      create: (c) => PotdViewModel(
        api: c.api,
        pref: c.preferences,
        analytics: c.analytics,
      ),
      child: const PotdPage(),
    );
  }

  // Widget _customWebView(BuildContext context, GoRouterState state) {
  //   final String webUrl = state.params[argAppUrl]!;
  //   return OpenWebView(url: webUrl, widgetName: "");
  // }

  Widget _mcDirectory(BuildContext context, GoRouterState state) {
    final String directorId = state.pathParameters[argMcDirectoryId]!;
    final String isTwoTier = state.uri.queryParameters[argIsTwoTierDirectory] ?? 'false';
    final String isFirstPage = state.uri.queryParameters[argIsFirstDirectoryPage] ?? 'false';
    final String isCustomEntryPoint =
        state.uri.queryParameters[argIsCustomSdkEntryPoint] ?? 'false';
    return Provider<DirectoryViewModel>(
      key: ValueKey<String>("$mcDirectory/$directorId"),
      create: (c) => DirectoryViewModel(
        directoryId: int.parse(directorId),
        isTwoTierDirectory: isTwoTier == 'true',
        isFirstDirectoryPage: isFirstPage == 'true',
        db: c.db,
        pref: c.preferences,
        analytics: c.analytics,
        isCustomSdkEntryPoint: isCustomEntryPoint == 'true',
      ),
      child: const DirectoriesPage(),
    );
  }

  Widget _mcVideo(BuildContext context, GoRouterState state) {
    final int? id = int.tryParse(state.pathParameters[argId] ?? "0");
    final int? directoryId = int.tryParse(state.uri.queryParameters[argMcDirectoryId] ?? "0");
    if (id != null) {
      return VideoViewPage(
        videoId: id,
        directoryId: directoryId!,
        contentSource: state.uri.queryParameters[argContentSource] ?? "",
      );
    }
    return InvalidPathPage();
  }

  Widget _mcPdf(BuildContext context, GoRouterState state) {
    final int? id = int.tryParse(state.pathParameters[argId] ?? "0");
    final int? directoryId = int.tryParse(state.uri.queryParameters[argMcDirectoryId] ?? "0");
    if (id != null) {
      return PdfViewPage(
        pdfId: id,
        directoryId: directoryId!,
        contentSource: state.uri.queryParameters[argContentSource] ?? "",
      );
    }
    return InvalidPathPage();
  }

  Widget _mcPoster(BuildContext context, GoRouterState state) {
//    final PosterPersonalisationInfo arg = state.extra! as PosterPersonalisationInfo;
    final int? id = int.tryParse(state.uri.queryParameters[argPosterId] ?? "0");
    final int? directoryId = int.tryParse(state.uri.queryParameters[argMcDirectoryId] ?? "0");
    if (id != null) {
      return PersonaliseAndSharePage(
        id: id,
        comingFrom: state.uri.queryParameters[argComingFrom] ?? "",
        contentSource: state.uri.queryParameters[argContentSource] ?? "",
        onlyForPersonalisation:
            state.uri.queryParameters[argOnlyForPersonalisation]?.toLowerCase() == "true",
        directoryId: directoryId!,
        onlyForSharing: state.uri.queryParameters[argOnlyForSharing]?.toLowerCase() == "true",
        onlyForDownload: state.uri.queryParameters[argOnlyForDownload]?.toLowerCase() == "true",
      );
    }
    return InvalidPathPage();
  }

  Widget _mcZoom(BuildContext context, GoRouterState state) {
    final PosterWithInfo arg = state.extra! as PosterWithInfo;
    final String screenShot = state.uri.queryParameters[argIsScreenShotEnabled]!;
    final language = SharpsellPreference().getPotdCurrentLanguage();
    return ZoomImagePage(
      poster: arg,
      isScreenshotEnabled: screenShot == 'true',
      contentLanguageForPOTD: language,
    );
  }

  Widget _quickLinks(BuildContext context, GoRouterState state) {
    return Provider<QuickLinksViewModel>(
      create: (c) => QuickLinksViewModel(db: c.db),
      child: const QuickLinksPage(),
    );
  }

  Widget _productPresentationInput(BuildContext context, GoRouterState state) {
    final int? id = int.tryParse(state.pathParameters[argPresentationCategoryId] ?? "-1");
    final int? presentationId = int.tryParse(state.uri.queryParameters[argPresentationId] ?? "");
    final String presentationName = state.uri.queryParameters[argPresentationName] ?? "";
    final String inputOne = state.uri.queryParameters[argInputOne] ?? "";
    final String inputTwo = state.uri.queryParameters[argInputTwo] ?? "";

    final String? inputString = state.uri.queryParameters[argPresentationInputData];
    CustomerPresentationInput? input;
    if (inputString != null) {
      try {
        input = CustomerPresentationInput.fromString(inputString);
      } catch (e) {
        input = null;
        Log.e(e);
      }
    }
    if (presentationId != null ||
        inputOne.isNotEmpty ||
        inputTwo.isNotEmpty ||
        presentationName.isNotEmpty) {
      input ??= CustomerPresentationInput();
      input = input.copyWith(
        presentationId: presentationId ?? input.presentationId,
        presentationName: presentationName.isNotEmpty ? presentationName : input.presentationName,
        inputOne: inputOne.isNotEmpty ? inputOne : input.inputOne,
        inputTwo: inputTwo.isNotEmpty ? inputTwo : input.inputTwo,
      );
    }

    return Provider<product_presentation.InputViewModel>(
      create: (c) => product_presentation.InputViewModel(
        db: c.db,
        analytics: c.analytics,
        signature: c.preferences.getSignature(),
        initialInput: input,
        initialLeadContext: c.read<LeadContextNotifier>().contextPayload,
        presentationCategoryId: id,
      ),
      child: const product_presentation.InputPage(),
    );
  }

  Widget _productPresentationOutput(BuildContext context, GoRouterState state) {
    final extra = state.extra;
    final arg = extra is ProductPresentationOutputRouteArgs
        ? extra.presentationOutput
        : extra! as ProductPresentationOutput;
    return Provider<product_presentation.OutputViewModel>(
      create: (c) => product_presentation.OutputViewModel(
        presentationOutput: arg,
        signature: c.preferences.getSignature(),
        analytics: c.analytics,
      ),
      child: const product_presentation.OutputPage(),
    );
  }

  Widget _productBundle(BuildContext context, GoRouterState state) {
    final String categoryId = state.pathParameters[bundleCategoryId] ?? "-1";
    return Provider<ProductsViewModel>(
      create: (c) => ProductsViewModel(db: c.db, analytics: c.analytics),
      child: ProductsPage(categoryId),
    );
  }

  Widget _mfProductBundle(BuildContext context, GoRouterState state) {
    final String categoryId = state.pathParameters[bundleCategoryId] ?? "-1";
    return MultiProvider(
      providers: [
        Provider<ProductsViewModel>(
          create: (c) => ProductsViewModel(
            db: c.db,
            analytics: c.analytics,
          ),
        ),
        Provider<MfProductsViewModel>(
          create: (c) => MfProductsViewModel(),
        ),
        Provider<HomeViewModel>(
          create: (c) => HomeViewModel(
            api: c.api,
            db: c.db,
            analytics: c.analytics,
            productsDelegate: c.read<ProductsViewModel>(),
            mfProductsDelegate: c.read<MfProductsViewModel>(),
            pref: c.preferences,
          ),
        ),
      ],
      child: MfProductsPage(categoryId),
    );
  }

  Widget _productDetails(BuildContext context, GoRouterState state) {
    final String productId = state.pathParameters[argProductId]!;
    final String categoryId = state.pathParameters[argCategoryId]!;
    final String? sectionId = state.pathParameters[argSectionId];

    return Provider<ProductDetailViewModel>(
      key: ValueKey("category_id${categoryId}_product_id$productId"),
      create: (c) => ProductDetailViewModel(
        db: c.db,
        categoryId: categoryId,
        productId: productId,
        sectionId: sectionId,
        analytics: c.analytics,
      ),
      child: const ProductDetailsPage(),
    );
  }

  Widget _mfProductDetails(BuildContext context, GoRouterState state) {
    final String fundId = state.pathParameters[argFundId]!;
    final String sectionIndex = state.pathParameters[argSectionIndex]!;
    final String fundName = state.pathParameters[argFundName]!;

    return Provider<MfProductDetailViewModel>(
      key: ValueKey("fund_id$fundId"),
      create: (c) => MfProductDetailViewModel(
        fundId: fundId,
        fundName: fundName,
        sectionIndex: sectionIndex,
        analytics: c.analytics,
      ),
      child: const MfProductDetailsPage(),
    );
  }

  // Launchpad route builders (_courseListing, _topicListing, _subtopic,
  // _myCertificates, _certificateDetails, _progress) moved to
  // sharpsell_launchpad module (launchpad_routes.dart).

  Widget _pdfView(BuildContext context, GoRouterState state) {
    final String pdfUrl = state.uri.queryParameters[argPdfUrl] ?? '';
    final String pdfName = state.uri.queryParameters[argPdfName] ?? "";
    final String pdfShareText = state.uri.queryParameters[argPdfShareText] ?? "";
    final String pdfIsConfidential = state.uri.queryParameters[argIsPdfConfidential] ?? "false";
    bool isPdfConfidential = false;
    if (pdfIsConfidential == "true") {
      isPdfConfidential = true;
    }
    final bool showShareButton =
        (state.uri.queryParameters[argShowPdfShareButton] ?? 'true') != 'false';
    return SharpsellPdfViewer(
      pdfUrl: pdfUrl,
      pdfName: pdfName,
      pdfShareText: pdfShareText,
      isConfidential: isPdfConfidential,
      showShareButton: showShareButton,
    );
  }

  /// ⚠️ Note - This Route is only used on webview, to showcase home screen preview on admin panel ⚠️
  Widget _dummyHomePreview(BuildContext context, GoRouterState state) {
    return MultiProvider(
      key: UniqueKey(),
      providers: [
        Provider<ProductsViewModel>(
          create: (c) => ProductsViewModel(
            db: c.db,
            analytics: c.analytics,
          ),
        ),
        Provider<MfProductsViewModel>(
          create: (c) => MfProductsViewModel(),
        ),
        ChangeNotifierProvider<SmartsellAppTheme>(
          create: (c) => SmartsellAppTheme(companyInfo: c.preferences.getCompanyInfo()),
        ),
        Provider<HomeViewModel>(
          create: (c) => HomeViewModel(
            api: c.api,
            db: c.db,
            analytics: c.analytics,
            productsDelegate: c.read<ProductsViewModel>(),
            mfProductsDelegate: c.read<MfProductsViewModel>(),
            pref: c.preferences,
          ),
        ),
      ],
      child: const AdminHomeScreenPreviewShell(),
    );
  }

  /// ⚠️ Note - This Route is only used on webview, to showcase home screen preview on admin panel ⚠️
  Widget _dummyBranding(BuildContext context, GoRouterState state) {
    return MultiProvider(
      key: UniqueKey(),
      providers: [
        Provider<ProductsViewModel>(
          create: (c) => ProductsViewModel(
            db: c.db,
            analytics: c.analytics,
          ),
        ),
        Provider<MfProductsViewModel>(
          create: (c) => MfProductsViewModel(),
        ),
        ChangeNotifierProvider<SmartsellAppTheme>(
          create: (c) => SmartsellAppTheme(companyInfo: c.preferences.getCompanyInfo()),
        ),
        Provider<HomeViewModel>(
          create: (c) => HomeViewModel(
            api: c.api,
            db: c.db,
            analytics: c.analytics,
            productsDelegate: c.read<ProductsViewModel>(),
            mfProductsDelegate: c.read<MfProductsViewModel>(),
            pref: c.preferences,
          ),
        ),
      ],
      child: const AdminHomeBrandingScreenPreviewShell(),
    );
  }

  /// One card per leftover button constructor. Not linked from any menu.
  Widget _buttonLeftoverOccurrences(BuildContext context, GoRouterState state) {
    return const ButtonLeftoverOccurrencesScreen();
  }

  ///⚠️ Note - This Route is only used on webview, to showcase Login screen preview on admin panel ⚠️
  Widget _dummyLoginPreview(BuildContext context, GoRouterState state) {
    return Provider<LoginViewModel>(
      key: UniqueKey(),
      create: (c) => LoginViewModel(
        loginType: SharpsellStringConstants.defaultLoginType,
        api: c.api,
        pref: c.preferences,
      ),
      child: const AdminLoginScreenPreview(),
    );
  }

  Widget _managerDashboard(BuildContext context, GoRouterState state) {
    String embedId = state.uri.queryParameters[argEmbedId] ?? '';
    final bool forceWebView = state.uri.queryParameters[argWebDashboard] == '1';
    return ListenableProvider<ManagerDashboardViewModel>(
      // key: UniqueKey(),
      create: (c) => ManagerDashboardViewModel(
        api: c.api,
        pref: c.preferences,
        embedId: embedId,
        forceWebView: forceWebView,
      ),
      child: const ManagerDashboard(),
    );
  }

  Widget _commwizShell(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return ChangeNotifierProvider<ConversationsViewModel>(
      create: (c) => ConversationsViewModel(
        api: c.api,
        analytics: c.analytics,
      ),
      child: ConversationsShell(detail: child),
    );
  }

  Widget _commwizConversation(BuildContext context, GoRouterState state) {
    final String conversationId = state.pathParameters[argConversationId] ?? '';
    // Set when arriving from a search hit — the thread scrolls to it.
    final String? targetMessageId = state.uri.queryParameters['msg'];
    final BreakPoint breakPoint = context.getBreakPoint;
    final bool twoPane = ConversationsShell.isTwoPane(breakPoint);
    final bool isMobile = breakPoint == BreakPoint.mobile;

    return ChangeNotifierProvider<ConversationViewModel>(
      key: ValueKey('$conversationId::${targetMessageId ?? ''}'),
      create: (c) => ConversationViewModel(
        api: c.api,
        analytics: c.analytics,
        conversationId: conversationId,
        targetMessageId: targetMessageId,
        onRecipientNameChanged: (String id, String name) {
          c.read<ConversationsViewModel>().updateRecipientName(
                conversationId: id,
                name: name,
              );
        },
      ),
      child: ConversationScreen(
        useMobileAppBar: isMobile,
        showBack: !isMobile && !twoPane,
      ),
    );
  }

  Widget _dpeProductListing(BuildContext context, GoRouterState state) {
    return ChangeNotifierProvider<DPEProductListViewModel>(
      create: (c) => DPEProductListViewModel(
        api: c.api,
        pref: c.preferences,
        analytics: c.analytics,
      ),
      child: const DPEProductsList(),
    );
  }

  Widget _dpeFeatureListing(BuildContext context, GoRouterState state) {
    String id = state.uri.queryParameters[argProductId] ?? '';
    return ChangeNotifierProvider<DPEProductListViewModel>(
      create: (c) => DPEProductListViewModel(
        api: c.api,
        pref: c.preferences,
        analytics: c.analytics,
        productId: id,
      ),
      child: const DPEToolsList(),
    );
  }

  Widget _webView(BuildContext context, GoRouterState state) {
    final dynamic extra = state.extra;
    AppLinkResponse? appLinkResponse;
    if (extra is AppLinkResponse) {
      appLinkResponse = extra;
    } else if (extra is Map<String, dynamic>) {
      appLinkResponse = AppLinkResponse.fromJson(extra);
    } else if (extra is Map) {
      appLinkResponse = AppLinkResponse.fromJson(Map<String, dynamic>.from(extra));
    }
    final String name = state.pathParameters[argName] ?? appLinkResponse?.displayName ?? '';
    String url = state.uri.queryParameters[argAppUrl] ?? '';

    state.uri.queryParameters.forEach((key, value) {
      if (key != argAppUrl) {
        if (!url.contains("?")) {
          url = "$url?$key=$value";
        } else {
          url = "$url&$key=$value";
        }
      }
    });
    final String id = state.uri.queryParameters[argId] ?? '';
    return SharpsellWebView(
      key: UniversalPlatform.isWeb ? UniqueKey() : null,
      url: url,
      widgetName: name,
      id: id,
      appLinkResponse: appLinkResponse,
    );
  }
}
