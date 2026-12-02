import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart' as cupertino;
import 'package:retrofit/retrofit.dart';
import 'package:sharpsell/dio_export.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/models/network/s3_presigned_url.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/recent_conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_recipient_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_templates_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_upload_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/send_share_message_response.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_dialogs.dart';
import 'package:sharpsell/smartsell/models/network/app_exception_request.dart';
import 'package:sharpsell/smartsell/models/network/app_links_response.dart';
import 'package:sharpsell/smartsell/models/network/banners_response.dart';
import 'package:sharpsell/smartsell/models/network/common_response.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/company_with_plugins_response.dart';
import 'package:sharpsell/smartsell/models/network/consent_response.dart';
import 'package:sharpsell/smartsell/models/network/plugin_consent_response.dart';
import 'package:sharpsell/smartsell/models/network/content_url_response.dart';
import 'package:sharpsell/smartsell/models/network/dashboard_response.dart';
import 'package:sharpsell/smartsell/models/network/deeplink_response.dart';
import 'package:sharpsell/smartsell/models/network/filter_values_response.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/smartsell/models/network/highlights_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_compare_fund_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_fund_performance_response.dart';
import 'package:sharpsell/smartsell/models/network/mf_pc_config_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/private_share_response.dart';
import 'package:sharpsell/smartsell/models/network/refresh_response.dart';
import 'package:sharpsell/smartsell/models/network/sip_calculator_response.dart';
import 'package:sharpsell/smartsell/models/network/smartsell_configs.dart';
import 'package:sharpsell/smartsell/models/network/sort_and_filter_response.dart';
import 'package:sharpsell/smartsell/models/network/swp_calculator_response.dart';
import 'package:sharpsell/smartsell/models/network/user_response.dart';
import 'package:sharpsell/smartsell/models/network/otp_response.dart';
import 'package:sharpsell/smartsell/network/dio_client.dart';
import 'package:sharpsell/smartsell/network/timer_challenge_models/quiz_type.dart';
import 'package:sharpsell/smartsell/network/timer_challenge_models/request.dart';
import 'package:sharpsell/smartsell/network/timer_challenge_models/response.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

part 'sharpsell_api_service.g.dart';

@RestApi()
abstract class RestClient {
  // Plugin APIs
  static const String coreService = "/core/v1/";
  static const String smartsellService = "/smartsell-api/public/index.php/v2/";
  static const String launchpadService = "/launchpad-api/public/index.php/v1/";
  static const String analyticService = "/analytics-backend-app/";
  static const String pyService = "/pyapi/";
  static const String convergence = "/convergence/";
  static const String lmsService = "/lms/";

  //Convergence APIs
  static const String _privateShare = "${convergence}v2/privateshare";
  static const String _deeplinkList = "${convergence}v2/deeplinks";
  static const String _pushErrorDetails = "${convergence}v2/push_error_details";

  //Core Service APIs
  static const String loginApi = "${coreService}login";
  static const String _company = "${coreService}encrypted/company";
  static const String _user = "${coreService}user";
  static const String s3 = "/upload/v1/s3";

  //Smartsell APIs
  static const String _getCountries = "${smartsellService}countries/";
  static const String _getAppContentVersion = "${smartsellService}get-content-version-details/";
  static const String _sync = "${pyService}sync";
  static const String _getDailyPosters = "${smartsellService}getDailyPosters/";
  static const String _getDvcData = "${smartsellService}get-vc-templates/";
  static const String _updateFcmAndroid = "${smartsellService}update-fcm/";
  static const String _updateFcmIos = "${smartsellService}update-apn/";
  static const String _smartsellSdkLogin = "${smartsellService}smartsell-sdk-login/";
  static const String _generateS3PreSignedUrl = "${smartsellService}generate-url/";
  static const String _getPreSignedUrlProfileImage =
      "${smartsellService}get-presigned-url-profile-image/";
  static const String _updateProfileImage = "${smartsellService}updateProfileImage/";
  static const String _getAppConfigs = "${smartsellService}configs/";
  static const String sharpsellAnalyticsTrack = "${smartsellService}track-v2";
  static const String _deleteUserApi = "${pyService}external/user/delete";

  // Launchpad APIs moved to sharpsell_launchpad module (LaunchpadRestClient).

  // Pitchwiz upload URLs (used by sharpsell_pitchwiz for file uploads)
  static const String convRoleplayUserAudioUpload =
      "${pyService}media/upload/t2s_service_user_response_audio";
  static const String convRoleplayUserVideoUpload =
      "${pyService}media/upload/t2s_service_user_response_video";

  // MF Sales Bundle APIs
  static const String _getBundle = "${pyService}bundle/";
  static const String _getFunds = "${_getBundle}funds";
  static const String _getCompareFunds = "$_getFunds/competitor-funds";
  static const String _getFund = "${_getBundle}fund/";
  static const String _getMFBundlePCConfig = "${_getBundle}pc-config";
  static const String _getCategory = "${_getBundle}category";
  static const String _getCompareFund = "${_getBundle}compare/";
  static const String _getFundPerformance = "${_getBundle}performance/";

  static const String mfCalculator = "${_getBundle}calculator/";
  static const String sip = "/sip";
  static const String swp = "/swp";
  static const String getMFBundlePCConfig = "${_getBundle}pc-config";
  static const String getCategory = "${pyService}bundle/category";

  //Bi- Automation

  //Timer Challenge APIs
  static const String _getOpenTimerChallenge = "${smartsellService}get-open-timer-challenges-v2/";
  static const String _getExpiredTimerChallenge =
      "${smartsellService}get-expired-timer-challenges-v2/";
  static const String _getLeaderBoardData = "${smartsellService}get-leaderboard-data/";
  static const String _setUserTimerChallenge = "${smartsellService}set-users-timer-challenge/";
  static const String _getCheckTimerChallengeStatus =
      "${smartsellService}check-timer-challenges-status/";

  // Smartsell Quiz Type API (pyapi) — used by timer challenge for dynamic layouts
  static const String _listQuizTypes = "${pyService}smartsell/quiz-type/";

  // Manager Dashboard APIs
  static const String _getManagerDashboards = "${analyticService}embed-app-dashboards";

  // Banner and highlights
  static const String getBanners = '${pyService}banners/';
  static const String getHighlights = '${pyService}highlights/';
  static const String _pyApiPlugins = "$pyService/plugins/";

  // Common
  static const String _appLinks = "${_pyApiPlugins}app-link/";
  static const String customLogin = '${pyService}user/v2/login';
  static const String getOtpApi = "${pyService}user/get-otp";
  static const String _logout = "${pyService}user/logout";
  static const String refreshTokenApi = "${pyService}user/refreshtoken";
  static const String contentUrlApi = "${pyService}url-shortener";
  static const String _consentMessageRequired = "${pyService}consent";

  // Commwiz APIs
  static const String _commwizConversations = "${pyService}commwiz/conversations";
  static const String _commwizMessages =
      "${pyService}commwiz/conversations/{conversation_id}/messages";
  static const String _commwizSendMessage = "${pyService}commwiz/messages";
  static const String _commwizRecipient = "${pyService}commwiz/{recipient_id}/recipient";
  static const String _commwizShareRecentConversations =
      "${pyService}commwiz/share/recent-conversations";
  static const String _commwizShareRecipient = "${pyService}commwiz/share/recipient";
  static const String _commwizShareTemplates = "${pyService}commwiz/share/templates";
  static const String _commwizShareUploads = "${pyService}commwiz/share/uploads";
  static const String _commwizShareConfig = "${pyService}commwiz/share_config";

  // remove the / after filters in the below api and its .g.dart file
  // Request Props
  static const String _id = "id";
  static const String propClientData = "client_data";
  static const String propToken = "token";
  static const String propAccessToken = "access_token";
  static const String propRefreshToken = "refresh_token";
  static const String propLoginType = "type";
  static const String userDetails = "user_details";

  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // region Commwiz APIs

  /// Conversation list for the Commwiz chat feature.
  ///
  /// [kind] filters the list (`Unread` / `Blocked` / `Opted Out`). For the
  /// `All` tab pass null — the parameter must be **omitted**, not sent empty,
  /// and Retrofit drops null query params.
  ///
  /// When [query] is set the response also carries `recipients` and
  /// `message_hits` alongside the conversations.
  @GET(_commwizConversations)
  Future<ConversationsResponse> getCommwizConversations({
    @Query("limit") int limit = 20,
    @Query("offset") int offset = 0,
    @Query("sort_by") String sortBy = "last_message_at",
    @Query("sort_order") String sortOrder = "desc",
    @Query("query") String? query,
    @Query("kind") String? kind,
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Full message thread for a conversation.
  ///
  /// Called without a cursor: the server default (`limit=50`) returns the whole
  /// thread for almost every conversation, and live updates then arrive over
  /// SSE. [beforeId] / [afterId] / [aroundId] are wired for future scroll-up
  /// and for jumping to a search hit — they are mutually exclusive, and sending
  /// more than one is a `422`.
  @GET(_commwizMessages)
  Future<MessagesResponse> getCommwizMessages({
    @Path("conversation_id") required String conversationId,
    @Query("limit") int? limit,
    @Query("before_id") String? beforeId,
    @Query("after_id") String? afterId,
    @Query("around_id") String? aroundId,
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Sends an outbound message.
  ///
  /// Body shape depends on `type` (`text` / `media` / `template` / `reaction` /
  /// `remove_reaction`), so it is passed as a map rather than a typed request —
  /// see the contract. On success, [SendCommwizMessageResponse.sentMessage] is
  /// the full message (`data.message`) for immediate UI append; later SSE
  /// events merge status onto the same id.
  @POST(_commwizSendMessage)
  Future<SendCommwizMessageResponse> sendCommwizMessage(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Updates the seller-assigned alias for a recipient.
  @PATCH(_commwizRecipient)
  Future<CommonValidationErrorResponse> updateCommwizRecipient({
    @Path('recipient_id') required String recipientId,
    @Body() required Map<String, dynamic> body,
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Recent conversations for the CommWiz share picker.
  @GET(_commwizShareRecentConversations)
  Future<RecentConversationsResponse> getCommwizShareRecentConversations({
    @Query("limit") int limit = 20,
    @Query("offset") int offset = 0,
    @Query("search") String? search,
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Looks up whether [phoneNumber] is an existing CommWiz share recipient.
  ///
  /// `data.recipient` is null when the number is not in the database.
  @GET(_commwizShareRecipient)
  Future<ShareRecipientResponse> getCommwizShareRecipient({
    @Query("phone_number") required String phoneNumber,
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// WhatsApp templates available for this recipient + share content.
  @POST(_commwizShareTemplates)
  Future<ShareTemplatesResponse> postCommwizShareTemplates(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Presigned S3 URL for CommWiz share media (image / pdf).
  @POST(_commwizShareUploads)
  Future<ShareUploadResponse> postCommwizShareUploads(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Sends a CommWiz WhatsApp template message.
  @POST(_commwizSendMessage)
  Future<SendShareMessageResponse> postCommwizMessage(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  /// Company-level CommWiz / share configuration for the logged-in tenant.
  @GET(_commwizShareConfig)
  Future<ShareConfigResponse> getCommwizShareConfig({
    @Header('Content-Type') String contentType = 'application/json',
  });

  // endregion Commwiz APIs

  // homepage banners by tags
  @GET(getBanners)
  Future<BannersResponse> getBannersByTags({
    @Query("tags") required String tags,
    @Header('Content-Type') String contentType = 'application/json',
    @Header('Follow-Redirects') bool followRedirects = true,
  });

  /// Sends a client exception to convergence. Device headers come from [DioClient].
  @POST(_pushErrorDetails)
  Future<void> pushErrorDetails(
    @Body() AppExceptionRequest body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

// homepage highlights by tags
  @GET(getHighlights)
  Future<HighlightsResponse> getHighlightsByTags({
    @Query("tags") required String tags,
    @Header('Content-Type') String contentType = 'application/json',
    @Header('Follow-Redirects') bool followRedirects = true,
  });

  // region Core Service APIs
  @POST(refreshTokenApi)
  Future<RefreshApiResponse> refreshToken(
    @Body() Map<String, dynamic> map, {
    @Query("include") String include = "home_screen_layout,meta_rules,active_plugins",
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(getOtpApi)
  Future<OtpResponse> getOtp(
    @Body() Map<String, dynamic> map, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(customLogin)
  Future<LoginResponseNew> doLogin(
    @Body() Map<String, dynamic> map, {
    @Query("include") String include = "home_screen_layout,meta_rules,active_plugins",
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(customLogin)
  Future<LoginResponseNew> doSDKLogin(
    @Body() Map<String, dynamic> map, {
    @Query("include") String include = "home_screen_layout,meta_rules,active_plugins",
    @Header('Content-Type') String contentType = 'application/json',
    @Header('X-SHARPSELL-API-KEY') required String sharpsellApikey,
    @Header('X-SHARPSELL-ID') required String userUniqueId,
  });

  @POST(customLogin)
  Future<LoginResponseNew> doCustomLogin(
    @Body() Map<String, dynamic> map, {
    @Query("include") String include = "home_screen_layout,meta_rules,active_plugins",
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(_logout)
  Future<CommonResponse> doLogout(
    @Body() Map<String, dynamic> map, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  @GET(_company)
  Future<CompanyResponse> getCompany(
      {@Query("include") String include = "app_login,templates,branding"});

  @GET(_company)
  Future<CompanyWithPluginsResponseAdminPreview> getCompanyWithPlugins({
    @Query("include") String include = "app_login,templates,branding,active_plugins",
  });

  @GET("$mfCalculator{$_id}$sip")
  Future<SipCalculatorResponse> getSipCalculation(
    @Path(_id) int id, {
    @Query("start_date") String startDate = "",
    @Query("end_date") String endDate = "",
    @Query("as_on_date") String asOnDate = "",
    @Query("initial_investment") String initialInvestment = "",
    @Query("sip_amount") String sipAmount = "",
    @Query("step_up_percent") String stepUpPercent = "",
    @Query("top_up_value") String topUpValue = "",
  });

  @GET("$mfCalculator{$_id}$swp")
  Future<SwpCalculatorResponse> getSwpCalculation(
    @Path(_id) int id, {
    @Query("start_date") String startDate = "",
    @Query("end_date") String endDate = "",
    @Query("as_on_date") String asOnDate = "",
    @Query("initial_investment") String initialInvestment = "",
    @Query("swp_amount") String swpAmount = "",
    @Query("swp_frequency") String swpFrequency = "",
  });

  @GET(_user)
  @FormUrlEncoded()
  Future<GetUserResponse> getUser({
    @Query("include") String include = "home_screen_layout,meta_rules,active_plugins",
    @Header('Content-Type') String contentType = 'application/json',
  });

  @PATCH(_user)
  Future<CommonMessageResponse> userPatch(
    @Body() Map<String, dynamic> userUpdatedValues, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  // @POST(_s3)
  // @MultiPart()
  // Future<CommonResponse> uploadFile(@Part(name: "file") File fileTobeUploaded);

  @POST(s3)
  Future<CommonResponse> uploadFileImage(@Body() Uint8List fileTobeUploaded);

  // endregion

  // region Smartsell API's
  @POST(_getAppContentVersion)
  @FormUrlEncoded()
  Future<AppDataResponse> getAppContentVersion();

  @POST(_getDailyPosters)
  @FormUrlEncoded()
  Future<PotdResponse> getDailyPosters();

  @POST(_getCountries)
  @FormUrlEncoded()
  Future<List<Country>> getCountries();

  @POST(_getAppConfigs)
  @FormUrlEncoded()
  Future<SmartsellConfigs> getConfigs();

  @POST(_getAppConfigs)
  @FormUrlEncoded()
  Future<LoginResponseData> getSsoAppConfigs({
    @Field("access_token") required String accessToken,
    @Field("refresh_token") required String refreshToken,
  });

  @POST(contentUrlApi)
  @FormUrlEncoded()
  Future<ContentUrlResponse> getContentUrl({
    @Field("source_type") required String sourceType,
    @Field("url") String? url,
    @Field("share_cta_type") String? shareCtaType,
    @Field("file") String? bytes,
    @Field("file_name") String? fileName,
  });

  @GET(_sync)
  @FormUrlEncoded()
  Future<SyncResponse> sync();

  @POST(_getDvcData)
  @FormUrlEncoded()
  Future<DvcResponse> getDvcData();

  @GET("{url}")
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> downloadFile(@Path() String url);

  @POST(_updateFcmAndroid)
  @FormUrlEncoded()
  Future<MsgResponse> updateFcmAndroid({
    @Field("fcm") required String fcm,
  });

  @POST(_updateFcmIos)
  @FormUrlEncoded()
  Future<MsgResponse> updateFcmIos({
    @Field("apn") required String fcm,
  });

  @POST(_smartsellSdkLogin)
  @FormUrlEncoded()
  Future<LoginResponseData> smartsellSdkLogin({
    @Field("company_unique_id") required String companyUniqueId,
    @Field("user_unique_id") required String userUniqueId,
    @Field("user_group_id") required int userGroupId,
    @Field("country_code") String? countryCode,
    @Field("user_meta") String? userMeta,
    @Field("name") String? name,
    @Field("mobile_number") String? mobileNumber,
    @Field("email") String? email,
    @Field("device_id") required String deviceId,
  });

  @POST(_generateS3PreSignedUrl)
  @FormUrlEncoded()
  Future<S3PreSignedUrl> generateS3PreSignedUrl({
    @Field("type") required String type,
    @Field("name") required String fileName,
  });

  @POST(_getPreSignedUrlProfileImage)
  @FormUrlEncoded()
  Future<S3PreSignedUrl> getPreSignedUrlProfileImage({@Field("type") required String type});

  @POST(_updateProfileImage)
  @FormUrlEncoded()
  Future<MsgResponse> updateProfileImage({@Field("image_url") required String? imageUrl});

  @POST(_consentMessageRequired)
  Future<ConsentResponse> consent(
    @Body() Map<String, dynamic> map, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  @GET(_consentMessageRequired)
  Future<PluginConsentResponse> getPluginConsent(
    @Query('plugin_name') String pluginName,
  );

  @PATCH(_consentMessageRequired)
  Future<CommonMessageResponse> patchPluginConsent(
    @Body() PatchPluginConsentRequest body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(_deleteUserApi)
  @FormUrlEncoded()
  Future<CommonResponse> deleteUser(@Body() Map<String, dynamic> map);

  // endregion

  // region Launchpad API's — moved to sharpsell_launchpad module
  // See LaunchpadRestClient in sharpsell_feature_modules/sharpsell_launchpad/

  // Timer challenge
  @POST(_getOpenTimerChallenge)
  @FormUrlEncoded()
  Future<GetOpenChallengesResponse> openChallenges();

  @POST(_getExpiredTimerChallenge)
  @FormUrlEncoded()
  Future<GetExpiredChallengesResponse> expiredChallenges();

  @POST(_getLeaderBoardData)
  @FormUrlEncoded()
  Future<GetLeaderboardResponse> leaderboard(@Field("id") String id);

  @POST(_setUserTimerChallenge)
  @FormUrlEncoded()
  Future updateChallengeData(@Body() UpdateUserTimerChallengeData data);

  @POST(_getCheckTimerChallengeStatus)
  @FormUrlEncoded()
  Future checkTimerChallengesStatus(@Field("id") String id);

  @GET(_listQuizTypes)
  Future<QuizTypeListResponse> listQuizTypes({
    @Query("include") String? include,
    @Query("active_only") bool? activeOnly,
    @Header('Content-Type') String contentType = 'application/json',
  });

  @GET(_getManagerDashboards)
  @FormUrlEncoded()
  Future<DashboardResponse> getAnalyticsDashboard();

// endregion

  // region MF Sales Bundle API's
  @GET(_getCategory)
  Future<CategoryResponse> getFundCategory();

  @GET(_getFunds)
  Future<FundListResponse> getFundList({
    @Query("category") String category = "",
    @Query("sub_category") String subCategory = "",
    @Query("query") String query = "",
  });

  @GET(_getCompareFunds)
  Future<FundListResponse> getCompareFunds({
    @Query("category") String category = "",
    @Query("sub_category") String subCategory = "",
    @Query("query") String query = "",
  });

  @GET(_getMFBundlePCConfig)
  Future<MFPCConfigResponse> getMFBundlePCConfigs();

  @GET("$_getFund{$_id}")
  Future<FundResponse> getFundDetails(@Path(_id) int id);

  @GET("$_getCompareFund{$_id}")
  Future<MFCompareFundResponse> getCompareFundData({
    @Path(_id) required int id,
    @Query("fund_ids") String selectedFundIds = "",
    @Query("parameters") String parameters = "",
    @Query("performance_duration") String performanceDuration = "",
  });

  @GET("$_getFundPerformance{$_id}")
  Future<MFFundPerformanceResponse> getFundPerformanceData({
    @Path(_id) required int id,
    @Query("parameters") String parameters = "",
    @Query("performance_duration") String performanceDuration = "",
  });

  // endregion MF Sales Bundle API's

  //region App Links API Declaration
  @GET("$_appLinks{$_id}")
  @FormUrlEncoded()
  Future<AppLinksResponse> getAppLinkDetails(@Path(_id) int id);

//endregion App Links API Declaration

  //region Convergence API Declaration
  @POST(_privateShare)
  Future<PrivateShareResponse> privateShare(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

  @POST(_deeplinkList)
  Future<DeeplinkResponse> getDeepLinkList(
    @Body() Map<String, dynamic> body, {
    @Header('Content-Type') String contentType = 'application/json',
  });

//endregion Convergence API Declaration

  // Filter/sort (used by sort_and_filter and plugins e.g. reviewer_dashboard)
  static const String _filters = "{api_service}/{filter_plugin}/filters";
  static const String _rdFilterValues = "{api_service}/{filter_plugin}/filters/values";

  @GET(_filters)
  Future<SortAndFilterResponse> getFilter({
    @Path('filter_plugin') required String filterPlugin,
    @Query("identifier_value") required String identifierValue,
    @Query("view") required String view,
    @Query("extra_params") String? extraParams,
    @Header('Content-Type') String contentType = 'application/json',
    @Path('api_service') String? apiService = "${pyService}plugins",
  });

  @GET(_rdFilterValues)
  Future<FilterValueResponse> getRdFilterValues({
    @Path('filter_plugin') required String filterPlugin,
    @Query("filter_name") required String filterName,
    @Query("view") required String view,
    @Query("identifier_value") required String identifierValue,
    @Query("limit") int limit = 10,
    @Query("offset") int offset = 0,
    @Query("search") String? search,
    @Query("extra_params") String? extraParams,
    @Header('Content-Type') String contentType = 'application/json',
    @Path('api_service') String? apiService = "${pyService}plugins",
  });
}

class SharpsellApiService {
  // region Property  Declaration(s)
  static final SharpsellApiService _singleton = SharpsellApiService._internal();
  late RestClient _restClient;

  // endregion

  // region Function Declaration(s)
  factory SharpsellApiService() {
    return _singleton;
  }

  SharpsellApiService._internal() {
    final String pitchwizUrl = SharpsellPreference().getCompanyInfo()?.global.pitchwizUrl ?? "";
    final Config? config = SharpsellPreference().getConfig();
    if (config != null) {
      _restClient = RestClient(
        DioClient.dio,
        baseUrl: config.baseUrl,
      );
    } else {
      Log.e("Sharpsell - Base url not set");
      throw Exception('Base url not set');
    }
  }

  void update(String baseUrl) {
    String pitchwizUrl = SharpsellPreference().getCompanyInfo()?.global.pitchwizUrl ?? "";
    _restClient = RestClient(
      DioClient.dio,
      baseUrl: baseUrl,
    );
  }

  Future<bool> isInternetConnected() async {
    final List<ConnectivityResult> results = await Connectivity().checkConnectivity();

    return results
        .where(
          (element) => element == ConnectivityResult.wifi || element == ConnectivityResult.mobile,
        )
        .toList()
        .isNotEmpty;
  }

  Future<void> showNoInternetPopUp({required cupertino.BuildContext context}) async {
    Log.e("Sharpsell - No internet connection");
    showLoginFailedDialog(
      context: context,
      errorTitle: "No Internet Connection",
      errorMessage: "Please check your internet connection or connect to wifi",
      onClickOk: () {
        // RouterCommands.pop(context);
      },
    );
  }

  Future<void> postFileBytesToFormData({
    required List<int> bytes,
    required String filePath,
    required String fileName,
    required String baseUrl,
    required String uploadKey,
    required DioMediaType? contentType,
    required Function(double) onSendProgress,
    required Function(Response) onSuccess,
    required Function(int, String?, String?) onFail,
    Map<String, dynamic> body = const {},

    /// Optional callback that receives bytes information (sent, total) for speed calculation
    Function(int sent, int total)? onSendProgressWithBytes,

    /// Optional Dio CancelToken to allow request cancellation.
    CancelToken? cancelToken,
  }) async {
    try {
      late FormData formData;
      if (UniversalPlatform.isWeb) {
        // Uploading in byte for web since fromFile won't be supported in web
        formData = FormData.fromMap({
          uploadKey: MultipartFile.fromBytes(bytes, filename: fileName, contentType: contentType),
          ...body
        });
      } else {
        // Using fromFile for mobile to get the precise onSendProgress result to show the output UI in the FE.
        // Caution before changing this to fromBytes, It will affect the Indicator UI progress.
        formData = FormData.fromMap({
          uploadKey:
              await MultipartFile.fromFile(filePath, filename: fileName, contentType: contentType),
          ...body
        });
      }
      DioClient.dio.options.headers['Authorization'] =
          'Bearer ${SharpsellPreference().getAccessToken()!}';

      await DioClient.dio.post(
        baseUrl,
        data: formData,
        cancelToken: cancelToken,
        onSendProgress: (int sent, int total) {
          // This will convert the values to 0 to 100 based on sent
          double progress = double.parse((sent / total).toStringAsFixed(1));
          Log.d('sharpsell - progress - ${(progress * 100).toStringAsFixed(1)}%');
          onSendProgress(double.parse((progress * 100).toStringAsFixed(1)));
          // Call optional bytes callback for speed calculation
          if (onSendProgressWithBytes != null) {
            onSendProgressWithBytes(sent, total);
          }
        },
      ).then((Response response) {
        if (response.statusCode == 200) {
          onSuccess(response);
        } else {
          onFail(response.statusCode ?? 0, null, null);
        }
      }).onError((DioError dioError, stackTrace) {
        final error = dioError.response?.data["error"] as String?;
        final message = dioError.response?.data["details"] as String?;
        // If the request was cancelled, propagate as a 0 status code fail.
        if (dioError.type == DioErrorType.cancel) {
          return;
        }
        if (dioError.response != null && (error != null || message != null)) {
          onFail(dioError.response!.statusCode ?? 0, error, message);
        } else {
          onFail(0, null, null);
        }
      });
    } catch (error, stackTrace) {
      onFail(0, null, null);
      await SentryService()
          .captureException(error, stackTrace: stackTrace, tag: FeatureTag.pitchwiz);
      Log.e('Sharpsell - Uploading file through multipart failed for $baseUrl with error - $error');
    }
  }

  // endregion Function Declaration(s)

  // region Property  Getters(s)
  RestClient get restClient => _restClient;
// endregion
}
