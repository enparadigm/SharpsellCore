import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/product.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/product_category.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/product_presentation_output_route_args.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/poster_with_info.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/product_presentation_output.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/string_constants.dart';

class RouterCommands {
  static void goToSplash(BuildContext context) {
    context.goNamed(AppRouter.splash);
  }

  static void goToSdkLogin(BuildContext context, {bool reLogin = false}) {
    context.goNamed(
      AppRouter.sdkLogin,
      queryParameters: {
        AppRouter.argSdkReLogin: reLogin.toString(),
      },
    );
  }

  static void goToLogin(BuildContext context,
      {String? loginType, String? loginIdentifier, bool replace = false}) {
    if (loginIdentifier != null) {
      loginType ??=
          SharpsellPreference().getLoginTypeDetails(loginIdentifier: loginIdentifier)?.loginType;
    }
    if (replace) {
      context.replaceNamed(
        AppRouter.login,
        pathParameters: {
          AppRouter.argLoginType: loginType ?? SharpsellStringConstants.defaultLoginType
        },
      );
    } else {
      context.goNamed(
        AppRouter.login,
        pathParameters: {
          AppRouter.argLoginType: loginType ?? SharpsellStringConstants.defaultLoginType
        },
      );
    }
  }

  static void goToAppLogin({required BuildContext context, required String encryptedClientData}) {
    context.goNamed(
      AppRouter.appToAppLogin,
      queryParameters: {AppRouter.argAuthPayload: encryptedClientData},
    );
  }

  static void pushToAppLogin({
    required BuildContext context,
    required String encryptedClientData,
  }) {
    context.goNamed(
      AppRouter.appToAppLogin,
      queryParameters: {
        AppRouter.argAuthPayload: encryptedClientData,
      },
    );
  }

  static void goToDPEProductList({required BuildContext context}) {
    context.goNamed(
      AppRouter.dpeProductListing,
    );
  }

  static void pushToDPEProductList({
    required BuildContext context,
  }) {
    context.pushNamed(
      AppRouter.dpeProductListing,
    );
  }

  static void goToDPEFeatureList({required BuildContext context, required String productId}) {
    context.goNamed(
      AppRouter.dpeFeatureListing,
      queryParameters: {
        AppRouter.argProductId: productId,
      },
    );
  }

  static void pushToDPEFeatureList({required BuildContext context, required String productId}) {
    context.pushNamed(
      AppRouter.dpeFeatureListing,
      queryParameters: {
        AppRouter.argProductId: productId,
      },
    );
  }

  static void goToOtp({
    required BuildContext context,
    required String loginType,
    required String userInput,
    required String countryCode,
    required LoginViewModel loginViewModel,
    bool? isGoogleSignEnabled,
    String? redirectionUrl,
  }) {
    final String? encodedRedirectionUrl = (redirectionUrl != null && redirectionUrl.isNotEmpty)
        ? Uri.encodeComponent(redirectionUrl)
        : null;
    context.goNamed(
      AppRouter.otp,
      pathParameters: {AppRouter.argLoginType: loginType},
      queryParameters: {
        AppRouter.argLoginUserInput: userInput,
        AppRouter.argCountryCode: countryCode,
        if (isGoogleSignEnabled != null)
          AppRouter.argIsGoogleSignEnabled: isGoogleSignEnabled.toString(),
        if (encodedRedirectionUrl != null)
          AppRouter.argOtpGoogleRedirectionUrl: encodedRedirectionUrl,
      },
      extra: loginViewModel,
    );
  }

  static void goToHome(
    BuildContext context, {
    String? notificationJson,
  }) {
    context.goNamed(AppRouter.home, extra: notificationJson);
  }

  static void pushDvc(BuildContext context) {
    context.pushNamed(AppRouter.dvc);
  }

  static void pushToCommwiz(BuildContext context) {
    context.pushNamed(AppRouter.conversations);
  }

  /// Agenda (cross-pipeline) — full screen, no pipelineId.
  static void pushAgenda(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.lms)) return;
    context.pushNamed(AppRouter.agenda);
  }

  static void goToDvc(BuildContext context) {
    context.goNamed(AppRouter.dvc);
  }

  static void goToProfile(BuildContext context) {
    context.goNamed(AppRouter.profile);
  }

  static void goToProfileDetails(BuildContext context) {
    context.goNamed(AppRouter.profileDetails);
  }

  static void goToYourProgress(BuildContext context) {
    //Your progress is currently available for launchpad only
    if (!_requireModule(context, SharpsellModuleName.launchpad)) return;
    context.pushNamed(AppRouter.yourProgress);
  }

  static void pushProfile(BuildContext context) {
    context.pushNamed(AppRouter.profile);
  }

  static void pushPotd(BuildContext context) {
    context.pushNamed(AppRouter.potd);
  }

  static void goToPotd(BuildContext context) {
    context.goNamed(AppRouter.potd);
  }

  static void pushToLocation({required BuildContext context, required String location}) {
    context.push(location);
  }

  static void goToLocation({required BuildContext context, required String location}) {
    context.go(location);
  }

  static void pushToURL({
    required BuildContext context,
    required String url,
    required String widgetName,
    AppLinkResponse? appLinks,
    String? id,
  }) {
    context.pushNamed(
      AppRouter.webView,
      pathParameters: {
        AppRouter.argName: widgetName,
      },
      queryParameters: {
        AppRouter.argAppUrl: url,
        AppRouter.argId: id ?? "",
      },
      extra: appLinks,
    );
  }

  static void goToURL({
    required BuildContext context,
    required String url,
    required String widgetName,
    AppLinkResponse? appLinks,
    String? id,
  }) {
    context.goNamed(
      AppRouter.webView,
      pathParameters: {
        AppRouter.argName: widgetName,
      },
      queryParameters: {
        AppRouter.argAppUrl: url,
        AppRouter.argId: id ?? "",
      },
      extra: appLinks,
    );
  }

  static void pushMcDirectory({
    required BuildContext context,
    required int directoryId,
    required bool isTwoTier,
    required bool isFirstPage,
    Object? extra,
  }) {
    const String route = AppRouter.mcDirectory;
    final Map<String, String> pathParameters = {AppRouter.argMcDirectoryId: directoryId.toString()};
    final Map<String, String> queryParameters = {
      AppRouter.argIsTwoTierDirectory: isTwoTier.toString(),
      AppRouter.argIsFirstDirectoryPage: isFirstPage.toString(),
    };
    context.pushNamed(route,
        pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  static void goToMcDirectory({
    required BuildContext context,
    required int directoryId,
    required bool isTwoTier,
    required bool isFirstPage,
    bool isCustomEntryPoint = false,
  }) {
    const String route = AppRouter.mcDirectory;
    final Map<String, String> pathParameters = {AppRouter.argMcDirectoryId: directoryId.toString()};
    final Map<String, String> queryParameters = {
      AppRouter.argIsTwoTierDirectory: isTwoTier.toString(),
      AppRouter.argIsFirstDirectoryPage: isFirstPage.toString(),
      AppRouter.argIsCustomSdkEntryPoint: isCustomEntryPoint.toString(),
    };
    context.goNamed(route, pathParameters: pathParameters, queryParameters: queryParameters);
  }

  /// [extra] is forwarded to the route (e.g. [SkipPluginSync] from
  /// `package:sharpsell/smartsell/app/navigation/plugin_sync.dart` when pushing
  /// from another marketing-collateral screen so [PluginBootstrapBody] does not re-sync).
  static void pushMcVideo({
    required BuildContext context,
    required String id,
    required String contentSource,
    String directoryId = '0',
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.mcVideo,
      pathParameters: {
        AppRouter.argId: id,
      },
      queryParameters: {
        AppRouter.argContentSource: contentSource,
        AppRouter.argMcDirectoryId: directoryId,
      },
      extra: extra,
    );
  }

  /// See [pushMcVideo] for [extra].
  static void pushMcPdf({
    required BuildContext context,
    required String id,
    required String contentSource,
    String directoryId = '0',
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.mcPdf,
      pathParameters: {
        AppRouter.argId: id,
      },
      queryParameters: {
        AppRouter.argContentSource: contentSource,
        AppRouter.argMcDirectoryId: directoryId,
      },
      extra: extra,
    );
  }

  /// See [pushMcVideo] for [extra].
  static void pushMcPoster({
    required BuildContext context,
    required String? posterId,
    required String onlyForSharing,
    required String onlyForPersonalisation,
    required String contentSource,
    String comingFrom = AppRouter.mcDirectory,
    String onlyForDownload = 'false',
    String directoryId = '0',
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.mcPoster,
      queryParameters: {
        AppRouter.argPosterId: posterId,
        AppRouter.argComingFrom: comingFrom,
        AppRouter.argOnlyForSharing: onlyForSharing,
        AppRouter.argOnlyForDownload: onlyForDownload,
        AppRouter.argOnlyForPersonalisation: onlyForPersonalisation,
        AppRouter.argContentSource: contentSource,
        AppRouter.argMcDirectoryId: directoryId,
      },
      extra: extra,
    );
  }

  static void pushMcZoom({
    required BuildContext context,
    required PosterWithInfo posterWithInfo,
    required bool isScreenShotEnabled,
  }) {
    context.pushNamed(
      AppRouter.mcZoom,
      queryParameters: {
        AppRouter.argIsScreenShotEnabled: isScreenShotEnabled.toString(),
      },
      extra: posterWithInfo,
    );
  }

  static void pushQuickLinks(BuildContext context) {
    context.pushNamed(AppRouter.quickLinks);
  }

  static void goToQuickLinks(BuildContext context) {
    context.goNamed(AppRouter.quickLinks);
  }

  static void goToProductPresentationInput({
    required BuildContext context,
    String? presentationInput,
    String presentationCategoryId = "-1", //PresentationCategory.dummyAll().id.toString(),
    Object? extra,
  }) {
    context.goNamed(
      AppRouter.productPresentationInput,
      pathParameters: {
        AppRouter.argPresentationCategoryId: presentationCategoryId,
      },
      queryParameters:
          presentationInput != null ? {AppRouter.argPresentationInputData: presentationInput} : {},
      extra: extra,
    );
  }

  static void pushProductPresentationInput({
    required BuildContext context,
    String? presentationInput,
    String presentationCategoryId = "-1", //PresentationCategory.dummyAll().id.toString(),
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.productPresentationInput,
      pathParameters: {
        AppRouter.argPresentationCategoryId: presentationCategoryId,
      },
      queryParameters:
          presentationInput != null ? {AppRouter.argPresentationInputData: presentationInput} : {},
      extra: extra,
    );
  }

  static void pushProductPresentationOutput({
    required BuildContext context,
    required ProductPresentationOutput presentationOutput,
    String? presentationCategoryId,
  }) {
    context.pushNamed(
      AppRouter.productPresentationOutput,
      extra: ProductPresentationOutputRouteArgs(presentationOutput),
      pathParameters: {
        AppRouter.argPresentationCategoryId: presentationCategoryId ?? "-1",
      },
    );
  }

  static void pushProductBundle(BuildContext context, {String id = "-1"}) {
    context.pushNamed(AppRouter.productBundle, pathParameters: {AppRouter.bundleCategoryId: id});
  }

  static void pushMfSalesBundle(BuildContext context, {String id = "-1"}) {
    context.pushNamed(AppRouter.mfSalesBundle, pathParameters: {AppRouter.bundleCategoryId: id});
  }

  static void goToProductBundle(BuildContext context, {String id = "-1"}) {
    context.goNamed(AppRouter.productBundle, pathParameters: {AppRouter.bundleCategoryId: id});
  }

  static void pushProductDetails({
    required BuildContext context,
    required Product product,
    required ProductCategory category,
    required String sectionId,
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.productDetails,
      pathParameters: {
        AppRouter.bundleCategoryId: product.categoryId.toString(),
        AppRouter.argProductId: product.id.toString(),
        AppRouter.argCategoryId: category.id.toString(),
        AppRouter.argSectionId: sectionId,
      },
      extra: extra,
    );
  }

  static void pushMfProductDetails({
    required BuildContext context,
    required String fundId,
    required String fundName,
  }) {
    context.pushNamed(
      AppRouter.mfProductDetails,
      pathParameters: {
        AppRouter.bundleCategoryId: "-1",
        AppRouter.argFundId: fundId,
        AppRouter.argSectionIndex: "0",
        AppRouter.argFundName: fundName,
      },
    );
  }

  static void pushRcHome(BuildContext context) {
    context.pushNamed(AppRouter.rcHome);
  }

  static void pushAndRemoveUntilRcHome(
    BuildContext context, {
    int tabIndex = 0,
  }) {
    if (Navigator.of(context).canPop()) {
      while (AppRouter().router.routerDelegate.currentConfiguration.last.route.path !=
          '/${AppRouter.home}') {
        RouterCommands.pop(context);
      }
      context.pushNamed(AppRouter.rcHome, extra: tabIndex);
    } else {
      context.pushNamed(AppRouter.rcHome, extra: tabIndex);
    }
  }

  static void goToSdkSync(BuildContext context, {String? route, String? arg}) {
    context.goNamed(
      AppRouter.sdkSync,
      queryParameters: {
        AppRouter.argSdkRoute: route,
        AppRouter.argSdkData: arg,
      },
    );
  }

  /// Opens the manager dashboard.
  ///
  /// [forceWebView] adds `web=1`, which `_managerDashboard` reads back into
  /// `ManagerDashboardViewModel.forceWebView` to render the old WebView instead
  /// of the native Superset renderer. Absent means native.
  static void goToManagerDashboards(
    BuildContext context, {
    bool forceWebView = false,
  }) {
    context.pushNamed(
      AppRouter.managerDashboard,
      queryParameters: {
        if (forceWebView) AppRouter.argWebDashboard: '1',
      },
    );
  }

  static void pushToLaunchPadCourses(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.launchpad)) return;
    context.pushNamed(AppRouter.courses);
  }

  // Timer Challenge
  static void pushTcHome(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.timerChallenge)) return;
    context.pushNamed(AppRouter.tcHome);
  }

  static void goToTcHome(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.timerChallenge)) return;
    context.goNamed(AppRouter.tcHome);
  }

  static void pushTcQuizIntro({
    required BuildContext context,
    required String challengeId,
  }) {
    context.pushNamed(
      AppRouter.tcQuizIntro,
      pathParameters: {
        AppRouter.argId: challengeId,
      },
    );
  }

  static void pushTcQuizPlay({
    required BuildContext context,
    required Object challenge,
  }) {
    context.pushNamed(
      AppRouter.tcQuizPlay,
      extra: challenge,
    );
  }

  static void pushTcQuizScore({
    required BuildContext context,
    required String challengeId,
    required bool isFromTcLeaderboard,
    Object? extra,
  }) {
    context.pushNamed(
      AppRouter.tcQuizScore,
      pathParameters: {
        AppRouter.argId: challengeId,
        AppRouter.argIsFromTcLeaderBoard: isFromTcLeaderboard.toString(),
      },
      extra: extra,
    );
  }

  static void pushTcViewRightAnswer({
    required BuildContext context,
    required String challengeId,
  }) {
    context.pushNamed(
      AppRouter.tcViewRightAnswer,
      pathParameters: {
        AppRouter.argId: challengeId,
      },
    );
  }

  static void pushTcLeaderboard({
    required BuildContext context,
    required String challengeId,
  }) {
    context.pushNamed(
      AppRouter.tcLeaderboard,
      pathParameters: {
        AppRouter.argId: challengeId,
      },
    );
  }

  static void pushToPdfView({
    required BuildContext context,
    required String pdfName,
    required String pdfShareText,
    required String isConfidential,
    String? pdfUrl,
    Uint8List? pdfData,
    bool showShareButton = true,
  }) {
    const String route = AppRouter.pdfViewer;

    final Map<String, String> queryParameters = {
      AppRouter.argPdfName: pdfName,
      AppRouter.argPdfUrl: pdfUrl ?? "",
      AppRouter.argPdfShareText: pdfShareText,
      AppRouter.argIsPdfConfidential: isConfidential,
      AppRouter.argShowPdfShareButton: showShareButton.toString(),
    };
    context.pushNamed(route, queryParameters: queryParameters, extra: pdfData);
  }

  static void pushToConvRoleplay(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(AppRouter.pitchwizList);
  }

  // Co-pilot
  static void pushCoPilot(BuildContext context, {required String coPilotId}) {
    if (!_requireModule(context, SharpsellModuleName.copilot)) return;
    context.push('/${AppRouter.coPilot}/$coPilotId');
  }

  static void goToCoPilot(BuildContext context, {required String coPilotId}) {
    if (!_requireModule(context, SharpsellModuleName.copilot)) return;
    context.go('/${AppRouter.coPilot}/$coPilotId');
  }

  static void pushToConvRoleplayDetails({
    required BuildContext context,
    required String convRoleplayId,
    required Function onBack,
  }) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(AppRouter.pitchwizDetails,
        pathParameters: {AppRouter.argConvRoleplayId: convRoleplayId}).then((value) {
      onBack.call();
    });
  }

  /// Navigates to the Pitchwiz chat screen with attempt number support.
  ///
  /// This method navigates to the conversational roleplay chat interface
  /// with the specified roleplay ID, language, and attempt number.
  ///
  /// [context] - Build context for navigation
  /// [convRoleplayId] - The unique identifier for the roleplay session
  /// [selectedLanguage] - The selected language for the roleplay session
  /// [attemptNumber] - The attempt number for this roleplay session
  /// [isReuploadPendingVideos] - Flag to indicate if pending videos should be uploaded immediately
  /// [isReuploadPendingAudio] - Flag to indicate if pending audio should be uploaded immediately
  /// [onBack] - Callback function to execute when returning from the chat screen
  ///
  /// Completes with the value the chat route popped with, so callers can react
  /// to how the screen was closed.
  static Future<Object?> pushToConvRoleplayChat({
    required BuildContext context,
    required String convRoleplayId,
    required String selectedLanguage,
    required String attemptNumber,
    required Function onBack,
    bool isReuploadPendingVideos = false,
    bool isReuploadPendingAudio = false,
    bool isGalleryUpload = false,
    Object? extra,
  }) {
    return context
        .pushNamed<Object?>(AppRouter.pitchwizChat,
            queryParameters: {
              AppRouter.argPitchChatAttemptNumber: attemptNumber,
              AppRouter.argIsReuploadPendingVideos: isReuploadPendingVideos.toString(),
      AppRouter.argIsReuploadPendingAudio: isReuploadPendingAudio.toString(),
              AppRouter.argIsGalleryUpload: isGalleryUpload.toString(),
            },
            pathParameters: {
              AppRouter.argConvRoleplayId: convRoleplayId,
              AppRouter.argConvRoleplaySelectedLanguage: selectedLanguage,
            },
            extra: extra)
        .then((value) {
      onBack.call();
      return value;
    });
  }

  /// Navigates to the Pitchwiz chat history screen with attempt number support.
  ///
  /// This method navigates to the chat history interface for a specific
  /// roleplay attempt, allowing users to view previous conversations.
  ///
  /// [context] - Build context for navigation
  /// [isFromChatScreen] - Indicates whether navigation is from the chat screen
  /// [convRoleplayId] - The unique identifier for the roleplay session
  /// [attemptNumber] - The attempt number for which to show chat history
  /// [onBack] - Callback function to execute when returning from the history screen
  static void pushToPitchwizChatHistory({
    required BuildContext context,
    required String convRoleplayId,
    required String attemptNumber,
    required Function onBack,
    String isFromChatScreen = 'false',
  }) {
    context.pushNamed(
      AppRouter.pitchwizChatHistory,
      pathParameters: {
        AppRouter.argConvRoleplayId: convRoleplayId,
      },
      queryParameters: {
        AppRouter.argPitchChatHistFromChat: isFromChatScreen,
        AppRouter.argPitchChatAttemptNumber: attemptNumber,
      },
    ).then((value) {
      onBack.call();
    });
  }

  static void goToSSOLogin(BuildContext context) {
    context.goNamed(AppRouter.ssoLogin);
  }

  static void pushHome(
    BuildContext context, {
    String? notificationJson,
  }) {
    //todo: Check with Garvit why are we pushing - surya. We can use goToHome here
    context.pushNamed(AppRouter.home, extra: notificationJson);
  }

  static void pushInsightsDetails(
    BuildContext context, {
    required String insightId,
  }) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(
      AppRouter.insightsDetail,
      pathParameters: {AppRouter.argInsightsId: insightId},
      extra: {AppRouter.argInsightsId: insightId},
    );
  }

  static void pushInsightLandingScreen(
    BuildContext context, {
    required List<String> topics,
    required List<String> topicsNames,
  }) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(AppRouter.insightLandingScreen, queryParameters: {
      AppRouter.argInsightsTopics: topics.join(','),
      AppRouter.argInsightsTopicsNames: topicsNames.join(','),
    });
  }

  static void pushRecordInsightScreen(
    BuildContext context, {
    required List<String> topics,
    required List<String> topicsNames,
    required String language,
  }) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(AppRouter.recordInsight, queryParameters: {
      AppRouter.argInsightsTopics: topics.join(','),
      AppRouter.argInsightsTopicsNames: topicsNames.join(','),
      AppRouter.argInsightsLanguages: language,
    });
  }

  static Future<void> goPlayBackInsightScreen(
    BuildContext context, {
    required List<String> topics,
    required List<String> topicsNames,
    required String language,
    required XFile? file,
    required int duration,
    required bool bgImageEnabled,
  }) async {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    await context.pushNamed(
      AppRouter.playBackInsight,
      queryParameters: {
        AppRouter.argInsightsTopics: topics.join(','),
        AppRouter.argInsightsTopicsNames: topicsNames.join(','),
        AppRouter.argInsightsLanguages: language,
        AppRouter.argDuration: duration.toString(),
        AppRouter.argInsightsBgImageEnabled: bgImageEnabled.toString(),
      },
      extra: file,
    );
  }

  static void pushUploadInsightScreen(
    BuildContext context, {
    required List<String> topics,
    required String language,
    required String title,
    required XFile? file,
    String? horizontalImageUrl,
    String? verticalImageUrl,
  }) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(
      AppRouter.uploadInsight,
      queryParameters: {
        AppRouter.argInsightsTopics: topics.join(','),
        AppRouter.argInsightsLanguages: language,
        AppRouter.argInsightsTitle: title,
        AppRouter.argInsightsHorizontalUrl: horizontalImageUrl,
        AppRouter.argInsightsVerticalUrl: verticalImageUrl,
      },
      extra: file,
    );
  }

  static Future<void> pushCreatorInsightDetail(
    BuildContext context, {
    required String id,
  }) async {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    await context.pushNamed(
      AppRouter.creatorInsightDetail,
      queryParameters: {AppRouter.argInsightsId: id},
    );
  }

  static Future<void> pushApproverInsightDetail(
    BuildContext context, {
    required String id,
  }) async {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    await context.pushNamed(
      AppRouter.approvalInsightsDetail,
      pathParameters: {AppRouter.argInsightsId: id},
    );
  }

  static void goToInsightsHome(BuildContext context, {String? index}) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.goNamed(AppRouter.insightsHome, queryParameters: {AppRouter.argInsightsIndex: index});
  }

  static void pushToInsightsHome(BuildContext context, {String? index}) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(AppRouter.insightsHome, queryParameters: {AppRouter.argInsightsIndex: index});
  }

  static void pushCreateCategory(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.pushNamed(AppRouter.insightsCreateCategory);
  }

  static void goCreateCategory(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.insights)) return;
    context.goNamed(AppRouter.insightsCreateCategory);
  }

  /// Returns `true` if [module] is available, otherwise shows a toast and returns `false`.
  static bool _requireModule(BuildContext context, SharpsellModuleName module) {
    if (ModuleRegistry.isAvailable(module)) return true;
    ToastNew.show(
      message: 'Module is not integrated',
      context: context,
      type: ToastType.grey,
    );
    return false;
  }

  //region Reviewer Dashboard
  static void pushToReviewerDashboardListScreen(BuildContext context) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(AppRouter.rdListScreen);
  }

  static void pushToReviewerDashboardUserList(
      {required BuildContext context, required int roleplayId}) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(AppRouter.rdMappedUsersMappingList, pathParameters: {
      AppRouter.argReviewerDashboardRoleplayId: roleplayId.toString(),
    });
  }

  static void pushToReviewerDashboardRoleplayList(
      {required BuildContext context, required String userId}) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(AppRouter.rdRoleplayMappingsList, pathParameters: {
      AppRouter.argReviewerDashboardUserId: userId,
    });
  }

  static void pushToReviewerDashboardReviewUser(
      {required BuildContext context,
      required String userId,
      required int roleplayId,
      required Function onBack}) {
    if (!_requireModule(context, SharpsellModuleName.pitchwiz)) return;
    context.pushNamed(
      AppRouter.rdReviewUser,
      pathParameters: {
        AppRouter.argReviewerDashboardRoleplayId: roleplayId.toString(),
      },
      queryParameters: {
        AppRouter.argReviewerDashboardUserId: userId,
      },
    ).then((value) {
      onBack.call();
    });
  }

  //endregion
  static void popUntilHome(
    BuildContext context, {
    String? notificationJson,
  }) {
    if (context.canPop()) {
      while (AppRouter().router.routerDelegate.currentConfiguration.last.route.path !=
          '/${AppRouter.home}') {
        context.pop();
      }
    }
  }

  static void pop(BuildContext context,
      {dynamic pathParameters, bool maybePop = false, bool popSdk = false}) {
    if (globalNavigationKey.currentContext != null &&
        globalNavigationKey.currentContext!.canPop() &&
        ActionIntent.isPWA()) {
      AppRouter().router.pop(context);
    } else if (globalNavigationKey.currentContext != null &&
        !globalNavigationKey.currentContext!.canPop() &&
        ActionIntent.isPWA()) {
      NativeChannel.popSdk();
    } else if (!Navigator.canPop(context) &&
        !Navigator.of(context, rootNavigator: true).canPop() &&
        !ActionIntent.isPWA()) {
      // The condition of !Navigator.of(context,rootNavigator: true).canPop() is added because we are using ShellRoute and when we use ShellRoute
      // it attaches it's own navigator

      if (context.isBrowser) {
        RouterCommands.goToHome(context);
      } else {
        NativeChannel.popSdk();
      }
    } else if (popSdk) {
      NativeChannel.popSdk();
    } else {
      // Doing maybe pop due to async call happening on the will pop scope. In following routes we are using will pop scope, so added maybe pop
      if (maybePop) {
        Navigator.maybePop(context, pathParameters);
      } else {
        Navigator.pop(context, pathParameters);
      }
    }
  }
}
