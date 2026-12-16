import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:moengage_flutter/moengage_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_analytics/sharpsell_analytics.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:universal_platform/universal_platform.dart';

class Analytics {
  //Properties
  static const String propertyDirectoryId = "directory_id";
  static const String propertyContentId = "content_id";
  static const String propertyContentUrl = "content_url";
  static const String propertyVideoId = "video_id";
  static const String propertyPosterId = "poster_id";
  static const String propertyUserId = "user_id";
  static const String propertyUserName = "user_name";
  static const String propertyLoginType = "login_type";
  static const String propertySignatureUpdateSource = "signature_update_source";
  static const String propertyPresentationName = "presentation_name";
  static const String propertyPresentationCategory = "presentation_category";
  static const String propertyProspectName = "prospect_name";
  static const String propertyProspectNumber = "prospect_number";
  static const String propertySource = "source";
  static const String propertyProductName = "product_name";
  static const String propertyPageName = "page_name";
  static const String propertyPageType = "page_type";
  static const String propertyQuestionId = "question_id";
  static const String propertyProductCategory = "product_category";
  static const String propertyPageIsDefault = "page_is_default";
  static const String propertyAttemptNumber = "attempt_number";
  static const String propertyParameterClicked = "parameter_clicked";
  static const String propertyNetworkQuality = "network_quality";
  static const String propertyAudioInputDevice = "audio_input_device";

  // Content Types
  static const String contentTypePdf = "pdf";
  static const String contentTypeVideo = "video";
  static const String contentTypePoster = "poster";

  static const String contentFromPoster = "posters";
  static const String contentFromPosterOfTheDay = "POTD";
  static const String contentFromPushNotification = "push_notification";

  //Login and Signup
  static const String eventLogin = "login";

  static const String eventDebugTime = "debug_time";

  //POTD
  static const String eventPOTD = "potd";
  static const String eventLandOnPOTDFlagChanged = "land_on_potd_flag_changed";

  //Presentation
  static const String eventCustomerPresentation = "customer_presentation";
  static const String eventCreateCustomerPresentation = "create_customer_presentation";
  static const String eventShareCustomerPresentation = "share_customer_presentation";
  static const String eventSendCustomerPresentationWhatsapp =
      "send_customer_presentation_whatsapp_msg";
  static const String eventSkipCustomerPresentationWhatsapp =
      "skip_customer_presentation_whatsapp_msg";
  static const String eventDownloadCustomerPresentation = "download_customer_presentation";

  //BI Form Automation
  static const String eventBiPlanView = "plan_input";
  static const String eventBiPlanCta = "plan_cta";
  static const String eventBiPlanShare = "plan_share";
  static const String eventBiPlanOutputView = "plan_output_view";
  static const String eventBiPlanDownload = "plan_download";
  static const String eventBIPlanConfirm = "plan_confirm";
  static const String eventBIWhatsappSendMessageStep1 = "bi_whatsapp_step1";
  static const String eventBIWhatsappSendMessageStep2 = "bi_whatsapp_step2";

  //BI Form Automation Properties
  static const String propertyBiPlanName = "planName";
  static const String propertyBiCtaType = "ctaType";
  static const String propertyBiPlanId = "id";
  static const String propertyBiPlanCode = "plan_code";

  //Sales Bundle
  static const String eventSalesBundle = "sales_bundle";
  static const String eventMfSalesBundle = "mf_sales_bundle";
  static const String eventBundleViewProduct = "bundle_view_product";
  static const String eventBundleViewProductPage = "bundle_view_product_page";
  static const String eventBundleShareFab = "bundle_share_fab";
  static const String eventBundleIntentShareViaApps = "bundle_intent_share_via_apps";
  static const String eventBundleWhatsappShareUnsavedContact =
      "bundle_intent_whatsapp_share_unsaved_contact";
  static const String eventBundleAutofillFromContact = "bundle_autofill_from_contact";
  static const String eventBundleWhatsappSendMessage = "bundle_whatsapp_send_message";
  static const String eventBundleShare = "bundle_share";
  static const String eventMfBundleShare = "mf_bundle_share";

  //Mf Sales Bundle
  static const String eventSbClick = "sb_click";
  static const String eventSbProductClick = "sb_product_click";
  static const String eventSbPageClick = "sb_page_click";
  static const String eventSbPageActionClick = "sb_page_action_click";
  static const String eventSbShare = "sb_share";
  static const String eventSbWhatsappShareStep1 = "sb_whatsapp_share";
  static const String eventSbWhatsappShareStep2 = "sb_whatsapp_unsaved_contact";
  static const String eventSbSearch = "sb_search";
  static const String eventSbAutofillFromContact = "sb_bundle_autofill_from_contact";

  static const String propertyClickSource = "click_source";
  static const String propertyViaSource = "via_source";
  static const String propertyCategorySelect = "category_select";
  static const String propertySubCategorySelect = "sub_category_select";
  static const String propertyActionType = "action_type";
  static const String propertyCompareParameters = "compare_parameters";
  static const String propertyCompareFund = "compare_fund";
  static const String propertyCompareDuration = "compare_duration";
  static const String propertyCreateParameter = "create_parameter";
  static const String propertyCreateDuration = "create_duration";
  static const String propertyShareType = "share_type";
  static const String propertyShareContentName = "share_content_name";
  static const String propertyShareContentType = "share_content_type";
  static const String propertyPluginHeader = "plugin_header";
  static const String propertyPluginName = "plugin_name";
  static const String propertyGeneratedUrl = "generated_url";
  static const String propertyProspectDataFlag = "prospect_data_flag";
  static const String propertyNetworkQualityHistory = "network_quality_history";
  static const String propertyVideoFileName = "video_file_name";

  //Home
  static const String eventHomeScreen = "home_screen";
  static const String eventProfile = "profile";
  static const String eventSignatureUpdate = "signature_update";
  static const String eventProfilePictureUpdate = "profile_picture_update";
  static const String eventLogout = "logout";
  static const String eventViewDirectory = "view_directory";
  static const String eventViewContent = "view_content";
  static const String eventShareContent = "share_content";
  static const String eventDownloadContent = "download_content";
  static const String eventContentWASendMessage = "content_whatsapp_send_message";
  static const String eventContentIntentShareViaApps = "content_intent_share_via_apps";
  static const String eventContentIntentShareViaWhatsapp = "content_intent_share_via_whatsapp";
  static const String eventPlayVideo = "play_video";
  static const String eventPersonalizePoster = "personalize_poster";

  // static const String eventPushNotification = "push_notification";
  // static const String eventReadPushNotification = "read_push_notification";
  static const String eventUpdateNow = "update_now";
  static const String eventUpdateLater = "update_later";

  // static const String eventDailyChallengeStart = "daily_challenge_start";
  // static const String eventDailyChallengeEnd = "daily_challenge_end";
  // static const String eventViewCorrectAnswers = "view_correct_answers";
  /// OLTP / warehouse sync lifecycle — split by surface (homescreen / enablement / learning).
  static const String eventHomescreenSyncStart = "homescreen_sync_start";
  static const String eventHomescreenSyncEnd = "homescreen_sync_end";
  static const String eventHomescreenSyncFailed = "homescreen_sync_failed";
  static const String eventEnablementSyncStart = "enablement_sync_start";
  static const String eventEnablementSyncEnd = "enablement_sync_end";
  static const String eventEnablementSyncFailed = "enablement_sync_failed";
  static const String eventLearningSyncStart = "learning_sync_start";
  static const String eventLearningSyncEnd = "learning_sync_end";
  static const String eventLearningSyncFailed = "learning_sync_failed";
  static const String eventDVCViewCard = "view_dvc";
  static const String eventDVCShareCard = "dvc_share";
  static const String eventDVCDownload = "dvc_download";
  static const String eventDVCSendMessage = "dvc_whatsapp_send_message";
  static const String eventDVCAutoFillContact = "dvc_autofill_from_contact";
  static const String eventDVCShareViaApps = "dvc_intent_share_via_apps";
  static const String eventDVCShareViaWhatsapp = "dvc_intent_share_via_whatsapp";
  static const String eventDVCPersonalizeCard = "personalize_card";
  static const String eventMarketingCollateral = "marketing_collateral";

  // static const String eventLeadGen = "leadgen_login";

  static const String propertyCompanyId = "company_id";
  static const String propertyPlanName = "plan_name";
  static const String propertyCombinationPlans = "combination_plans";
  static const String propertyDirectoryName = "directory_name";
  static const String propertyContentName = "content_name";
  static const String propertyContentType = "content_type";
  static const String propertyContentLanguage = "content_language";
  static const String propertyLanguageId = "language_id";
  static const String propertyViewContentSource = "view_content_source";
  static const String propertyShareContentSource = "share_content_source";
  static const String propertyVideoName = "video_name";
  static const String propertyPosterName = "poster_name";
  static const String propertyPushNotificationId = "push_notification_id";
  static const String propertyPushNotificationTitle = "push_notification_title";
  static const String propertyPushNotificationActionTarget = "push_notification_action_target";
  static const String propertyPopupType = "popup_type";
  static const String propertyDailyChallengeDay = "daily_challenge_day";
  static const String propertyDailyChallengeScore = "daily_challenge_score";
  static const String propertySyncType = "sync_type";
  static const String propertyServerLookupDbVersion = "server_lookup_db_version";
  static const String propertyServerMetaDbVersion = "server_meta_db_version";
  static const String propertySyncJobId = "sync_job_id";
  static const String propertyDeviceLookupDbVersion = "device_lookup_db_version";
  static const String propertyDeviceMetaDbVersion = "device_meta_db_version";
  static const String propertyDeviceNavDbVersion = "device_nav_db_version";
  static const String propertyLastSuccessfulSync = "last_successful_sync";
  static const String propertySyncFailureError = "sync_failure_error";
  static const String propertyShareMedium = "share_medium";
  static const String propertyPOTDPropertyFlagStatus = "status";

  static const String analyticManualSync = "Manual";
  static const String analyticForceSync = "Force";
  static const String analyticSalesBundleHomeScrnSeeAllBtn = "home_screen_button";
  static const String analyticSalesBundleNoSearchResultBtn = "search_result_button";
  static const String analyticSalesBundleProductSearchClick = "Search";
  static const String analyticSalesBundleProductClick = "bundle_home";

  static const int analyticBulletListWithCollateral = 1;
  static const int analyticMultipleBullets = 2;
  static const int analyticFAQs = 3;
  static const int analyticPerformanceReport = 4;

  static const int analyticsDefaultPageID = 1;
  static const int analyticsNotDefaultPageID = 0;

  static const String analyticsWhatsappUnsavedContactID = "WhatsappUnsavedContact";
  static const String analyticsShareViaAppsID = "ShareViaApps";
  static const String analyticsShareViaCommwiz = "Commwiz";

  static const String analyticOnePagerContentID = '1';
  static const String analyticBrochureContentID = '2';
  static const String analyticVideoContentID = '3';
  static const String analyticBulletedListContentID = '4';

  static const String analyticLpPosterContentID = 'poster';
  static const String analyticLpVideoContentID = 'video';
  static const String analyticLpGifContentID = 'gif';
  static const String analyticLpPdfContentID = 'pdf';
  static const String analyticLpWebLinkContentID = 'weblink';

  // launchpad events
  static const String eventLpLanguageSelected = "lp_language_selected";
  static const String eventLpLaunchedHomeScreen = "lp_launched_home_screen";
  static const String eventLpStartedCourse = "lp_started_course";
  static const String eventLpFinishedCourse = "lp_finished_course";
  static const String eventLpStartedSubTopic = "lp_started_subtopic";
  static const String eventLpPosterShared = "lp_poster_shared";
  static const String eventLpGifShared = "lp_gif_shared";
  static const String eventLpPdfShared = "lp_pdf_shared";
  static const String eventLpVideoShared = "lp_video_shared";
  static const String eventLpVideoViewed = "lp_video_viewed";
  static const String eventLpFinishedSubTopic = "lp_finished_subtopic";
  static const String eventLpQuitSubTopic = "lp_quit_subtopic";
  static const String eventLpCertificateGenerated = "lp_generated_certificate";
  static const String eventLpCertificateViewed = "lp_view_certificate";
  static const String eventLpCertificateShare = "lp_certificate_share";
  static const String eventLpCertificateDownload = "lp_certificate_download";
  static const String eventLpContentViewed = "lp_content_viewed";
  static const String eventLpScormOpened = "lp_scorm_opened";
  static const String eventLpScormExited = "lp_scorm_exited";

  // PitchWiz - Conversational Roleplay Events
  static const String eventPitchwizRpClicked = "pitchwiz_rp_clicked";
  static const String eventPitchwizSearch = "pitchwiz_search";
  static const String eventPitchwizRpDetailScreen = "pitchwiz_rp_detail_screen";
  static const String eventPitchwizSkillClick = "pitchwiz_skill_click";
  static const String eventPitchwizConvIntelligenceClick = "pitchwiz_conv_intelligence_click";
  static const String eventPitchwizSampleClick = "pitchwiz_sample_click";
  static const String eventPitchwizViewDetail = "pitchwiz_view_details";
  static const String eventPitchwizViewInstruction = "pitchwiz_view_instructions";
  static const String eventPitchwizViewHistory = "pitchwiz_view_history";
  static const String eventPitchwizStartCall = "pitchwiz_start_call";
  static const String eventPitchwizStartRecording = "pitchwiz_start_recording";
  static const String eventPitchwizSubmitRecording = "pitchwiz_submit_recording";
  static const String eventPitchwizListSortFilter = "pitchwiz_list_sort_filter";
  static const String eventPitchwizRpTypeInfo = "pitchwiz_rp_type_info";
  static const String eventPitchwizAboutRpPopup = "pitchwiz_about_this_rp_popup_click";
  static const String eventPitchwizProctoringInfoClick = "pitchwiz_proctoring_info_click";
  static const String eventPitchwizReattemptClick = "pitchwiz_reattempt_click";
  static const String eventPitchwizAttemptToggle = "pitchwiz_attempt_toggle";
  static const String eventPitchwizGoToLatestAttemptClick = "pitchwiz_go_to_latest_attempt";
  static const String eventPitchwizReasonForThisAttemptInfoClick =
      "pitchwiz_reason_for_this_attempt_info_click";
  static const String eventPitchwizStartConversation = "pitchwiz_start_conversation";
  static const String eventPitchwizContinueConversation = "pitchwiz_continue_conversation";
  static const String eventPitchwizViewConversation = "pitchwiz_view_conversation";
  static const String eventPitchwizGetLatestConfiguration = "pitchwiz_get_latest_conversation";
  static const String eventPitchwizDeleteRecording = "pitchwiz_delete_recording";
  static const String eventPitchwizVideoUploadSuccessDetail = "pitchwiz_video_upload_success";
  static const String eventPitchwizVideoUploadState = "pitchwiz_video_upload_state";
  static const String eventPitchwizViewOriginalContent = "pitchwiz_view_original_content";
  static const String eventPitchwizViewReviewHistory = "pitchwiz_view_review_history";
  static const String eventPitchwizStartVideoUpload = "pitchwiz_start_video_upload";
  static const String eventPitchwizStartAudioUpload = "pitchwiz_start_audio_upload";
  static const String eventPitchwizAudioUploadState = "pitchwiz_audio_upload_state";
  static const String eventPitchwizAudioUploadSuccess = "pitchwiz_audio_upload_success";
  static const String eventPitchwizAudioUploadSpeed = "pitchwiz_audio_upload_speed";
  static const String eventPitchwizAudioReuploadClick = "pitchwiz_audio_reupload_click";
  static const String eventPitchwizReuploadDialogCancelClick =
      "pitchwiz_reupload_dialog_cancel_click";
  static const String eventPitchwizReuploadDialogReuploadClick =
      "pitchwiz_reupload_dialog_reupload_click";
  static const String eventPitchwizSaveAsDraftClick = "pitchwiz_save_as_draft_click";
  static const String eventPitchwizChatHistoryFirstAudioPlayed =
      "pitchwiz_chat_history_audio_played";
  static const String eventPitchwizChatHistoryFirstVideoPlayed =
      "pitchwiz_chat_history_video_played";

  // Pitchwiz camera & recording lifecycle failure diagnostic events
  static const String eventPitchwizCameraInitFailed = "pitchwiz_camera_init_failed";
  static const String eventPitchwizVideoRecordStartFailed = "pitchwiz_video_record_start_failed";
  static const String eventPitchwizVideoRecordStopFailed = "pitchwiz_video_record_stop_failed";
  static const String eventPitchwizVideoSaved = "pitchwiz_video_saved";
  static const String eventPitchwizCompressionFailed = "pitchwiz_video_compression_failed";

  // Reviewer Dashboard Events
  static const String eventReviewerDashboardSearch = "reviewer_db_search";
  static const String eventReviewerDashboardRoleplay = "reviewer_rp_clicked";
  static const String eventReviewerDashboardUser = "reviewer_user_clicked";
  static const String eventReviewerDashboardToolTip = "reviewer_db_tool_tip";
  static const String eventReviewerDashboardFilter = "reviewer_db_filter";
  static const String eventReviewerDashboardReview = "reviewer_db_review_click";
  static const String eventReviewerDashboardNudge = "reviewer_db_nudge";
  static const String eventReviewerDashboardReviewAction = "reviewer_db_review_action";
  static const String eventReviewerRpSessionDetails = "reviewer_rp_session_details";
  static const String eventReviewerActions = "reviewer_actions";
  static const String eventReviewerAttemptToggle = "reviewer_attempt_toggle";
  static const String eventReviewerDashboardFirstAudioPlayed = "reviewer_db_audio_played";
  static const String eventReviewerDashboardFirstVideoPlayed = "reviewer_db_video_played";

  // LMS Opportunity Dashboard Events
  static const String eventLmsFilterClick = "filter_click";
  static const String eventLmsLeadsTabClick = "leads_tab_click";
  static const String eventLmsActivitiesTabClick = "activities_tab_click";
  static const String eventLmsLeadCardClick = "lead_card_click";
  static const String eventLmsLeadCardActivityClick = "lead_card_activity_click";
  static const String eventLmsLeadCardProductClick = "lead_card_product_click";
  static const String eventLmsQuoteTabClick = "quote_tab_click";
  static const String eventLmsActivityTabClick = "activity_tab_click";
  static const String eventLmsProductPageActivityClick = "product_page_activity_click";
  static const String eventLmsLeadDetailPageActivityClick = "lead_detail_page_activity_click";
  static const String eventLmsProductHistoryClick = "product_history_click";
  static const String eventLmsProductHistoryCardClick = "product_history_card_click";
  static const String eventLmsProductHistoryActivityClick = "product_history_activity_click";
  static const String eventLmsQuoteDeeplinkClick = "quote_deeplink_click";
  static const String eventLmsQuoteDetailView = "quote_detail_view";
  static const String eventLmsQuoteDetailActivity = "quote_detail_activity";
  static const String eventLmsActivityLogRedirection = "activity_log_redirection";
  static const String eventLmsFilterAndSearch = "filter_and_search";
  static const String eventLmsContactActivityTrigger = "contact_activity_trigger";
  static const String eventLmsActivityStatusUpdate = "activity_status_update";
  static const String eventLmsVoiceMicClick = "voice_mic_click";
  static const String eventLmsVoiceSessionStart = "voice_session_start";
  static const String eventLmsVoiceSessionEnd = "voice_session_end";
  static const String eventLmsVoiceSheetClose = "voice_sheet_close";
  static const String eventLmsVoiceOptionClick = "voice_option_click";

  // Agenda Events
  static const String eventAgendaActivityCardClick = "agenda_activity_card_click";
  static const String eventAgendaTaskCardClick = "agenda_task_card_click";
  static const String eventAgendaActivityClick = "agenda_activity_click";
  static const String eventAgendaTaskClick = "agenda_task_click";
  static const String eventAgendaCreateTaskClick = "agenda_create_task_click";
  static const String eventAgendaFilterAndSearch = "agenda_filter_and_search";
  static const String eventAgendaCalendarDayClick = "agenda_calendar_day_click";
  static const String eventAgendaCalendarFormatToggle = "agenda_calendar_format_toggle";
  static const String eventAgendaCalendarNavClick = "agenda_calendar_nav_click";
  static const String eventAgendaTaskDetailActionClick =
      "agenda_task_detail_action_click";

  // LMS Opportunity Dashboard Properties
  static const String propertyLmsTabName = "tab_name";
  static const String propertyLmsLeadId = "lead_id";
  static const String propertyLmsContactId = "contact_id";
  static const String propertyLmsProductId = "product_id";
  static const String propertyLmsLeadProductId = "lead_product_id";
  static const String propertyLmsQuoteId = "quote_id";
  static const String propertyLmsActivityConfigId = "activity_config_id";
  static const String propertyLmsSectionOfPage = "section_of_page";
  static const String propertyLmsRedirection = "redirection";
  static const String propertyLmsActivityStatus = "activity_status";
  static const String propertyLmsActivityName = "activity_name";
  static const String propertyLmsCtaName = "cta_name";
  static const String propertyLmsEntity = "entity";
  static const String propertyLmsActivityOrder = "activity_order";
  static const String propertyLmsRedirectUrl = "redirect_url";
  static const String propertyLmsLeadName = "lead_name";
  static const String propertyLmsLeadContactName = "lead_contact_name";
  static const String propertyLmsLeadNumber = "lead_number";
  static const String propertyLmsExternalLeadId = "external_lead_id";
  static const String propertyLmsCorrelationId = "correlation_id";
  static const String propertyLmsScreen = "screen";
  static const String propertyLmsSessionId = "session_id";
  static const String propertyLmsLeadUserActivityId = "lead_user_activity_id";
  static const String propertyLmsPipelineId = "pipeline_id";

  // Voice Bot Properties
  static const String propertyVoiceBotStateAtClose = "state_at_close";
  static const String propertyVoiceBotSecondsOpen = "seconds_open";
  static const String propertyVoiceBotClosedBy = "closed_by";
  static const String propertyVoiceBotEndedBy = "ended_by";
  static const String propertyVoiceBotErrorMessage = "error_message";
  static const String propertyVoiceBotErrorCode = "error_code";
  static const String propertyVoiceBotOptionType = "option_type";
  static const String propertyVoiceBotOptionLabel = "option_label";
  static const String propertyVoiceBotOptionId = "option_id";
  static const String propertyVoiceBotOptionPosition = "option_position";
  static const String propertyVoiceBotOptionsShown = "options_shown";

  // Agenda Properties
  static const String propertyAgendaItemType = "item_type";
  static const String propertyAgendaAssignmentId = "assignment_id";
  static const String propertyAgendaActivityStageId = "activity_stage_id";
  static const String propertyAgendaScheduledAt = "scheduled_at";
  static const String propertyAgendaDisplayStatus = "display_status";
  static const String propertyAgendaPrimaryUserId = "primary_user_id";
  static const String propertyAgendaActionId = "action_id";
  static const String propertyAgendaCalendarDate = "calendar_date";
  static const String propertyAgendaCalendarFormat = "calendar_format";
  static const String propertyAgendaNavDirection = "nav_direction";

  // launchpad properties
  static const String propertyLpUserLanguage = "lp_language";
  static const String propertyLpCourseId = "lp_course_id";
  static const String propertyLpCourseName = "lp_course_name";
  static const String propertyLpCourseScore = "lp_course_score";
  static const String propertyLpSubtopicName = "lp_subtopic_name";
  static const String propertyLpTopicName = "lp_topic_name";
  static const String propertyLpPosterName = "lp_poster_name";
  static const String propertyLpGifName = "lp_gif_name";
  static const String propertyLpPdfName = "lp_pdf_name";
  static const String propertyLpVideoName = "lp_video_name";
  static const String propertyLpTimeSpent = "lp_time_spent";
  static const String propertyLpPostersAvailable = "lp_posters_available";
  static const String propertyLpVideosAvailable = "lp_videos_available";
  static const String propertyLpPdfsAvailable = "lp_pdfs_available";
  static const String propertyLpQuizzesAvailable = "lp_quizzes_available";
  static const String propertyLpQuestionsAvailable = "lp_questions_available";
  static const String propertyLpPostersVisited = "lp_posters_visited";
  static const String propertyLpVideosPlayed = "lp_videos_played";
  static const String propertyLpPdfsVisited = "lp_pdfs_visited";
  static const String propertyLpQuizzesFinished = "lp_quizzes_finished";
  static const String propertyLpQuestionsFinished = "lp_questions_finished";
  static const String propertyLpScormName = "lp_scorm_name";
  static const String propertyLpScormId = "lp_scorm_id";
  static const String propertyLpCertificateName = "lp_certificate_name";
  static const String propertyLpCertificateId = "lp_certificate_id";

  //insights Events
  static const String eventCreatorLandingpageView = "creator_landingpage_view";
  static const String eventCreatorCreatenow = "creator_createnow";
  static const String eventMylibraryClick = "mylibrary_click";
  static const String eventTopicSelect = "topic_select";
  static const String eventSampleVideoWatch = "sample_video_watch";
  static const String eventRecord = "record";
  static const String eventLanguageSelector = "language_selector";
  static const String eventVideoSubmit = "video_submit";
  static const String eventUpload = "upload";
  static const String eventViewDetail = "view_detail";
  static const String eventViewList = "view_list";
  static const String eventViewVideo = "view_video";
  static const String eventApproveContent = "approve_content";
  static const String eventRejectContent = "reject_content";
  static const String eventUpdateContent = "update_content";
  static const String eventChangeStatus = "change_status";
  static const String eventViewerList = "viewer_list";
  static const String eventViewerFilter = "viewer_filter";
  static const String eventLikeContent = "like_content";
  static const String eventUnlikeContent = "unlike_content";
  static const String eventViewInfo = "view_info";
  static const String eventCopyContent = "copy_content";

  static const String propertyCategories = "categories";
  static const String propertySampleVideoUrl = "sample_video_url";
  static const String propertyLanguage = "language";
  static const String propertyId = "id";
  static const String propertyTitle = "title";
  static const String propertyUrl = "url";
  static const String propertyState = "state";
  static const String propertyCreatedAt = "created_at";
  static const String propertyType = "type";
  static const String propertySummary = "summary";
  static const String propertyAiTags = "ai_tags";
  static const String propertyApproverComments = "approver_comments";
  static const String propertyDuration = "duration";
  static const String propertyCreatedBy = "created_by";
  static const String propertyUserType = "user_type";
  static const String propertyApprovedAt = "approved_at";
  static const String propertyRejectedAt = "rejected_at";
  static const String propertySortBy = "sort_by";
  static const String propertyShareRoute = "share_route";
  static const String propertySortOrder = "sort_order";
  static const String propertySearchInsight = "search";
  static const String propertyFilters = "filters";

  //roleplay events
  static const rcClickedOnRoleplayChallengeEvent = "rc_clicked_on_roleplay_challenge";
  static const rcRecordedVideoEvent = "rc_recorded_video";
  static const rcViewOpenChallenge = "rc_view_open_challenge";
  static const rcSubmittedVideoEvent = "rc_submitted_video";
  static const rcVideoUploadSuccessEvent = "rc_video_upload_sucess";
  static const rcVideoUploadStartEvent = "rc_video_upload_start";
  static const rcVideoUploadFailedEvent = "rc_video_upload_failed";
  static const rcVideoRetryUploadEvent = "rc_retry_video_upload";
  static const rcVideoCompressionFailedEvent = "rc_video_compression_failed";

  // static const rcViewedCategoriesRoleplayEvent = "rc_viewed_categories_roleplay";
  // static const rcViewedOpenTabCategoriesEvent = "rc_viewed_open_tab_categories";
  // static const rcViewedExpiredTabCategoriesEvent = "rc_viewed_expired_tab_categories";
  // static const rcViewedMyVideosCategoriesEvent = "rc_viewed_my_videos_categories";
  // static const rcViewedMyVideosRoleplayEvent = "rc_viewed_my_videos_roleplay";
  // static const rcClickedRoleplayNotificationEvent = "rc_clicked_roleplay_notification";
  static const rcReceivedInAppNotificationEvent = "rc_received_in_app_notification";

  // static const rcEnterAppThroughInAppNotificationEvent = "rc_enter_app_through_in_app_notification";
  static const rcCategorySelected = "rc_category_selected";
  static const rcViewSampleVideo = "rc_view_sample_video";
  static const rcStartRecording = "rc_start_recording";
  static const rcPreviewVideo = "rc_preview_video";
  static const rcRecordAgain = "rc_record_again";

  // static const rcViewMyVideosTab = "rc_view_my_videos_tab";
  static const rcViewYourProgress = "rc_view_your_progress";
  static const rcViewSubmittedChallenge = "rc_view_submitted_challenge";
  static const rcWatchYourVideo = "rc_watch_your_video";
  static const rcTopRatedVideo = "rc_top_rated_video";
  static const rcWatchTopRatedVideo = "rc_watch_top_rated_video";
  static const rcViewExpiredChallengesTab = "rc_view_expired_challenges_tab";
  static const rcViewExpiredChallenge = "rc_view_expired_challenge";

  // roleplay event properties
  static const rcChallengeNameProp = "challenge_name";
  static const rcChallengeIdProp = "challenge_id";
  static const rcFromCardProp = "from_card";
  static const rcChallengeDetailProp = "challenge_detail";

  // timer challenge events
  static const String tcHome = "timer_challenge";
  static const String tcStart = "timer_challenge_start";
  static const String tcEnd = "timer_challenge_end";
  static const String tcViewCorrectAnswers = "view_correct_answers";
  static const String tcViewLeaderboard = "view_leaderboard";

  // timer challenge properties
  static const String tcChallengeNameProp = "timer_challenge_name";
  static const String tcChallengeIdProp = "timer_challenge_id";
  static const String tcChallengeScoreProp = "timer_challenge_score";
  static const String tcChallengeQuizTypeProp = "timer_challenge_quiz_type";

  // quick link event
  static const eventQuickLinks = "quick_links";
  static const eventQuickLinkOpen = "quick_link_open";

  //quick link property
  static const String propertyQuickLinkName = "quick_link_name";

  // banners event
  static const eventBannerClick = "banner_click";

  // highlights event
  static const eventHighlightClick = "highlight_click";

  // content url event
  static const eventContentGenerationFailed = "content_generation_failed";
  static const eventName = "event_name";

  // banners & highlights properties
  static const String propertyBannerName = "banner_name";
  static const String propertyBannerId = "banner_id";
  static const String propertyBannerDescription = "description";
  static const String propertyBannerCtaText = "cta_text";
  static const String propertyBannerSwipe = "banner_swipe";
  static const String propertyHighlightName = "highlight_name";
  static const String propertyHighlightId = "highlight_id";
  static const String propertyHighlightScroll = "highlight_scroll";
  static const String propertyHnBTargetUrl = "target_url";
  static const String propertyHnBHeadline = "headline";
  static const String propertyHnBPriority = "priority";
  static const String propertyHnBValidity = "validity";
  static const String propertyHnBTags = "tags";

  // PitchWiz reupload properties
  static const String propertyPitchWizIsReuploadAvailable = "is_reupload_available";
  static const String propertyPitchWizIsReupload = "is_reupload";
  static const String propertyPitchWizIsAudioReupload = "is_audio_reupload";

  /// Which surface the save-as-draft action was triggered from.
  static const String propertyPitchWizSaveDraftSource = "save_draft_source";

  // CommWiz Share
  static const String eventCommwizShareIntent = "commwiz_share_intent";
  static const String eventCommwizShareConfirmRecipient = "commwiz_share_confirm_recipient";
  static const String eventCommwizShareConfirmTemplate = "commwiz_share_confirm_template";
  static const String eventCommwizShare = "commwiz_share";
  static const String eventCommwizSellerConfirmedConsent = "commwiz_seller_confirmed_consent";
  static const String eventCommwizFailedShare = "commwiz_failed_share";

  static const String commwizPluginSuffixSalesBundle = "sb";
  static const String commwizPluginSuffixMfSalesBundle = "mf_sb";
  static const String commwizPluginSuffixPosterOfTheDay = "potd";
  static const String commwizPluginSuffixMarketingCollateral = "marketing_collateral";
  static const String commwizPluginSuffixBiPlan = "bi_plan";
  static const String commwizPluginSuffixReels = "reels";
  static const String commwizPluginSuffixAppLink = "applink";
  static const String commwizPluginSuffixLaunchpad = "lp";
  static const String commwizPluginSuffixLaunchpadCertificate = "lp_certificate";
  static const String commwizPluginSuffixDigitalVisitingCard = "dvc";
  static const String commwizPluginSuffixCustomerPresentation = "cp";

  static const String propertyCommwizSessionId = "commwiz_session_id";
  static const String propertyRecipientId = "recipient_id";
  static const String propertyRecipientConversationName = "recipient_conversation_name";
  static const String propertyRecipientConsentLevel = "recipient_consent_level";
  static const String propertyRecipientSource = "recipient_source";
  static const String propertyRecipientMode = "recipient_mode";
  static const String propertyRecipientAliasEditable = "recipient_alias_editable";
  static const String propertyTemplateId = "template_id";
  static const String propertyErrorCode = "error_code";
  static const String propertyErrorReason = "error_reason";

  // CommWiz Conversations
  static const String eventCommwizConversationListOpened = "commwiz_conversation_list_opened";
  static const String eventCommwizConversationOpened = "commwiz_conversation_opened";
  static const String eventCommwizRecipientConversationNameEdited =
      "commwiz_recipient_conversation_name_edited";
  static const String eventCommwizFreeformMessageSent = "commwiz_freeform_message_sent";

  static const String propertyConversationId = "conversation_id";
  static const String propertyOldRecipientConversationName = "old_recipient_conversation_name";
  static const String propertyNewRecipientConversationName = "new_recipient_conversation_name";

  //AppLink
  static const String propertyAppLinkName = "applink_name";
  static const String propertyAppLinkDisplayName = "applink_display_name";

  // manager dashboard events
  static const eventMDHome = "manager_dashboard";
  static const eventMDClick = "dashboard_click";
  static const eventDashboardCsvDownload = "dashboard_csv_download";
  static const eventDashboardPngDownload = "dashboard_png_download";
  static const eventDashboardCsvEmail = "dashboard_csv_email";

  // manager dashboard properties
  static const String propertyMDDashboardName = "dashboard_name";
  static const String propertyMDDashboardCategory = "dashboard_category";
  static const String propertyDashboardId = "dashboard_id";
  static const String propertyChartName = "chart_name";
  static const String propertyChartId = "chart_id";
  static const String propertyStatus = "status";
  static const String propertyFileSizeMb = "file_size_mb";
  static const String propertyDeliveryType = "delivery_type";

  // custom plugin event
  static const String eventCustomPluginClick = "plugin_click";

  // external plugin event
  static const String eventExternalPluginClick = "externalplugin_click";
  static const String eventApplinkDownloadEvent = "applink_download_event";
  static const String eventApplinkWhatsappEvent = "applink_whatsapp_share";
  static const String eventApplinkWhatsappStep1Event = "applink_whatsapp_step1";
  static const String eventApplinkWhatsappStep2Event = "applink_whatsapp_step2";
  static const String eventApplinkShareViaEvent = "applink_share_via_apps";
  static const String eventApplinkAnalyticsEvent = "applink_analytics_event";

  // draggable navigation events
  static const String eventNavFabOpen = "nav_fab_open"; //draggable events
  static const String eventNavFabClose = "nav_fab_close"; //draggable events
  static const String eventNavBackToParent = "nav_back_to_parent"; //draggable events
  static const String eventNavFwdButton1 = "nav_fwd_button_1"; //draggable events
  static const String eventNavFwdButton2 = "nav_fwd_button_2"; //draggable events
  static const String eventNavFwdButton3 = "nav_fwd_button_3"; //draggable events
  static const String eventNavFailedOrigin = "nav_failed"; //draggable events

  // custom plugin properties
  static const String propertyExternalPluginName = "externalplugin_name";
  static const String propertyExternalPluginId = "plugin_id";

  // custom plugin properties
  static const String propertyCustomPluginName = "plugin_name";
  static const String propertyCustomPluginUrl = "plugin_url";
  static const String propertyCustomPluginToolId = "tool_id";

  // draggable navigation properties
  static const String propertyOnPageUrl = "on_page_url"; //draggable properties
  static const String propertyButtonTitle = "button_title"; //draggable properties
  static const String propertyFwdUrl = "fwd_url"; //draggable properties
  static const String propertyOriginUrl = "origin_url"; //draggable properties
  static const String propertyFailureReason = "failure_reason"; //draggable properties

  // Common properties
  static const String propertySearch = "keyword_searched";
  static const String propertyRoleplayId = "roleplay_id";
  static const String propertyRoleplayName = "roleplay_name";
  static const String propertyRoleplayType = "roleplay_type";
  static const String propertyAction = "action";

  // Reviewer Dashboard properties
  static const String propertyNudgeAction = "nudge_action";
  static const String propertyNudgeScreen = "nudge_screen";
  static const String propertyNudgeAdditionalProp = "nudge_additional_prop";
  static const String propertySelectedFilters = "selected_filters";

  // Pitchwiz - conversational roleplay properties
  static const String propertyPitchWizSource = "source";
  static const String propertyPitchWizRoleplayDesc = "roleplay_description";
  static const String propertyPitchWizRoleplaySearched = "roleplay_searched";
  static const String propertyPitchWizRoleplayStatus = "roleplay_status";
  static const String propertyPitchWizRoleplayStepNum = "roleplay_step_num";
  static const String propertyPitchWizConversationStepId = "conversation_step_id";
  static const String propertyPitchWizCurrentRecordingStep = "conversation_step#";
  static const String propertyPitchWizRecordingAction = "recorder_action";
  static const String propertyPitchWizChatAction = "action";
  static const String propertyPitchWizRoleplayExpiryDate = "expiry_date";
  static const String propertyPitchWizRoleplaySubmittedDate = "submitted_date";
  static const String propertyPitchWizRoleplaySampleType = "sample_type";
  static const String propertyPitchWizRoleplaySampleName = "sample_name";
  static const String propertyPitchWizRoleplayUserLanguage = "user_language";
  static const String propertyPitchWizRoleplayUserSelectedLanguage = "user_language_selected";
  static const String propertyPitchWizRoleplayConversationSteps = "conversation_steps";
  static const String propertyPitchWizOverallConversationStepsStatus =
      "conversation_step_status_array";
  static const String propertyPitchWizRoleplayReviewedDate = "reviewed_date";
  static const String propertyPitchWizRoleplayPointsToBeCovered = "points_to_be_covered";
  static const String propertyPitchWizRoleplaySelectedSkill = "selected_skill";
  static const String propertyPitchWizRoleplayCoverageScore = "coverage_score";
  static const String propertyPitchWizRoleplayAIReviewFeedback = "ai_review_feedback";
  static const String propertyPitchWizRoleplaySkillsEvaluation = "skills_evaluation";
  static const String propertyPitchWizRoleplaySkillsToBeEvaluated = "skills_to_be_evaluated";
  static const String propertyPitchWizRoleplayPointsToBeCoveredEvaluation =
      "point_to_be_covered_evaluation";
  static const String propertyPitchWizRoleplayEmpathyValue = "empathy_value";
  static const String propertyPitchWizRoleplayEnergyValue = "energy_value";
  static const String propertyPitchWizRoleplayConfidenceValue = "confidence_value";
  static const String propertyPitchWizRoleplayPaceValue = "pace_value";
  static const String propertyPitchWizVideoCompressed = "compressed";
  static const String propertyPitchWizVideoDetails = "video_details";
  static const String propertyPitchWizVideoFileName = "video_file_name";
  static const String propertyPitchWizVideoOriginalSize = "video_original_size";
  static const String propertyPitchWizVideoCompressedSize = "video_upload_size";
  static const String propertyPitchWizVideoUploadQuality = "video_upload_quality";
  static const String propertyPitchWizFirstFileUploadTimeInSeconds =
      "first_file_upload_time_in_seconds";
  static const String propertyPitchWizAudioFileName = "audio_file_name";
  static const String propertyPitchWizAudioDuration = "audio_duration";
  static const String propertyPitchWizAudioSize = "audio_size";
  static const String propertyPitchWizUploadProgressPercent = "upload_progress_percent";
  static const String propertyPitchWizUploadLifeCycleStatus = "app_staus";
  static const String propertyPitchWizUploadSpeed = "upload_speed";
  static const String propertyPitchWizCurrentState = "current_state";

  // Pitchwiz camera & recording lifecycle diagnostic properties
  static const String propertyPitchWizCameraIsNull = "camera_is_null";
  static const String propertyPitchWizCameraIsRecording = "camera_is_recording";
  static const String propertyPitchWizCameraIsInitialized = "camera_is_initialized";
  static const String propertyPitchWizVideoStepNumber = "video_step_number";
  static const String propertyPitchWizVideoSavedPath = "video_saved_file_name";
  static const String propertyPitchWizVideoErrorReason = "video_error_reason";
  static const String propertyPitchWizCompressionFileCount = "compression_file_count";

  //todo: - sign_up and bundle_share needs to handled in futue as per discussion with nikunj and srijani
  static const List<String> moEngageEvents = [
    "sign_up",
    //todo: first time login / Aditya post core service - pre core service - need to connect with other team ?? /
    eventProfilePictureUpdate,
    eventCustomerPresentation,
    eventCreateCustomerPresentation,
    eventShareCustomerPresentation,
    eventDownloadCustomerPresentation,
    eventSalesBundle,
    eventBundleViewProductPage,
    eventBundleShare,
    eventPOTD,
    eventMarketingCollateral,
    eventShareContent,
    eventDVCViewCard,
    eventDVCShareCard,
    tcHome,
    tcEnd,
    rcClickedOnRoleplayChallengeEvent,
    rcSubmittedVideoEvent,
    eventLpLaunchedHomeScreen,
    eventLpStartedCourse,
    eventLpFinishedCourse,
    eventQuickLinks,
    eventQuickLinkOpen,
    eventExternalPluginClick,
    eventApplinkDownloadEvent,
    eventApplinkWhatsappEvent,
    eventApplinkWhatsappStep1Event,
    eventApplinkWhatsappStep2Event,
    eventApplinkShareViaEvent,
    eventPitchwizRpClicked,
    eventPitchwizSearch,
    eventPitchwizRpDetailScreen,
    eventPitchwizSkillClick,
    eventPitchwizConvIntelligenceClick,
    eventPitchwizSampleClick,
    eventPitchwizSubmitRecording,
    eventPitchwizStartRecording,
    eventPitchwizStartCall,
    eventPitchwizViewHistory,
    eventPitchwizViewDetail,
    eventPitchwizViewInstruction,
    eventBiPlanCta,
    eventBiPlanShare,
    eventBiPlanDownload,
    eventReviewerDashboardSearch,
    eventReviewerDashboardRoleplay,
    eventReviewerDashboardUser,
    eventReviewerDashboardToolTip,
    eventReviewerDashboardFilter,
    eventReviewerDashboardReview,
    eventReviewerDashboardNudge,
    eventReviewerDashboardReviewAction,
    eventPitchwizListSortFilter,
    eventPitchwizRpTypeInfo,
    eventPitchwizAboutRpPopup,
    eventPitchwizProctoringInfoClick,
    eventPitchwizReattemptClick,
    eventPitchwizAttemptToggle,
    eventPitchwizGoToLatestAttemptClick,
    eventPitchwizReasonForThisAttemptInfoClick,
    eventPitchwizStartConversation,
    eventPitchwizContinueConversation,
    eventPitchwizViewConversation,
    eventPitchwizGetLatestConfiguration,
    eventPitchwizDeleteRecording,
    eventPitchwizChatHistoryFirstAudioPlayed,
    eventPitchwizChatHistoryFirstVideoPlayed,
    eventPitchwizCameraInitFailed,
    eventPitchwizVideoRecordStartFailed,
    eventPitchwizVideoRecordStopFailed,
    eventPitchwizVideoSaved,
    eventPitchwizCompressionFailed,
    eventReviewerRpSessionDetails,
    eventReviewerActions,
    eventReviewerAttemptToggle,
    eventReviewerDashboardFirstAudioPlayed,
    eventReviewerDashboardFirstVideoPlayed,
    // eventLmsFilterClick,
    // eventLmsActiveTabClick,
    // eventLmsInactiveTabClick,
    // eventLmsTeamTabClick,
    // eventLmsLeadCardClick,
    // eventLmsLeadCardActivityClick,
    // eventLmsLeadCardProductClick,
    // eventLmsQuoteTabClick,
    // eventLmsActivityTabClick,
    // eventLmsProductPageActivityClick,
    // eventLmsLeadDetailPageActivityClick,
    // eventLmsProductHistoryClick,
    // eventLmsProductHistoryCardClick,
    // eventLmsProductHistoryActivityClick,
    // eventLmsQuoteDeeplinkClick,
    // eventLmsQuoteDetailView,
    // eventLmsQuoteDetailActivity,
    // eventLmsActivityLogRedirection,
    // eventLmsFilterAndSearch,
    // eventLmsContactActivityTrigger,
    // eventLmsActivityStatusUpdate,
  ];

  int? companyId;

  static final Analytics _singleton = Analytics._internal();
  late SharpsellAnalytics _sharpsellAnalytics;

  factory Analytics() {
    return _singleton;
  }

  // this events will be directly sent to server rather than 1 min interval
  List<String> directEvents = [
    eventHomescreenSyncStart,
    eventHomescreenSyncEnd,
    eventHomescreenSyncFailed,
    eventEnablementSyncStart,
    eventEnablementSyncEnd,
    eventEnablementSyncFailed,
    eventLearningSyncStart,
    eventLearningSyncEnd,
    eventLearningSyncFailed,
    eventDebugTime,
    eventCreateCustomerPresentation,
    eventSkipCustomerPresentationWhatsapp,
    eventDVCSendMessage,
    eventDVCShareCard,
    eventDVCDownload,
    eventDVCAutoFillContact,
    eventBundleWhatsappSendMessage,
    eventBundleWhatsappShareUnsavedContact,
    eventBundleShare,
    eventShareContent,
    eventDownloadContent,
    eventShareCustomerPresentation, // required for LMS
    eventDownloadCustomerPresentation, // required for LMS
    eventContentWASendMessage,
    eventSbShare,
    eventSbWhatsappShareStep1,
    eventSbWhatsappShareStep2,
    eventBiPlanView,
    eventBiPlanCta,
    eventBiPlanShare,
    eventBiPlanOutputView,
    eventBiPlanDownload,
    eventBIPlanConfirm,
    eventBIWhatsappSendMessageStep1,
    eventBIWhatsappSendMessageStep2,
    eventApplinkShareViaEvent, // required for LMS
    eventApplinkWhatsappEvent, // required for LMS
    eventApplinkDownloadEvent, // required for LMS
    eventLmsFilterClick,
    eventLmsLeadsTabClick,
    eventLmsActivitiesTabClick,
    eventLmsLeadCardClick,
    eventLmsLeadCardActivityClick,
    eventLmsLeadCardProductClick,
    eventLmsQuoteTabClick,
    eventLmsActivityTabClick,
    eventLmsProductPageActivityClick,
    eventLmsLeadDetailPageActivityClick,
    eventLmsProductHistoryClick,
    eventLmsProductHistoryCardClick,
    eventLmsProductHistoryActivityClick,
    eventLmsQuoteDeeplinkClick,
    eventLmsQuoteDetailView,
    eventLmsQuoteDetailActivity,
    eventLmsActivityLogRedirection,
    eventLmsFilterAndSearch,
    eventLmsContactActivityTrigger,
    eventLmsActivityStatusUpdate,
    eventLmsVoiceMicClick,
    eventLmsVoiceSessionStart,
    eventLmsVoiceSessionEnd,
    eventLmsVoiceSheetClose,
    eventLmsVoiceOptionClick,
    eventAgendaActivityCardClick,
    eventAgendaTaskCardClick,
    eventAgendaActivityClick,
    eventAgendaTaskClick,
    eventAgendaCreateTaskClick,
    eventAgendaFilterAndSearch,
    eventAgendaCalendarDayClick,
    eventAgendaCalendarFormatToggle,
    eventAgendaCalendarNavClick,
    eventAgendaTaskDetailActionClick,
  ];

  Analytics._internal() {
    _sharpsellAnalytics = SharpsellAnalytics();
  }

  void addId(LoginResponseData? response) {
    if (response != null) {
      final User userDetails = response.user;
      if (isAnalyticsEnabled) {
        _sharpsellAnalytics.setUserId(id: userDetails.id);
        final userMetaDetails = userDetails.toJson();
        final customUserMetas = userMetaDetails.remove("user_meta_data") as Map;
        for (final MapEntry userMeta in userMetaDetails.entries) {
          setUserProperty(name: "user_${userMeta.key}", value: userMeta.value.toString());
        }
        for (final MapEntry userMeta in customUserMetas.entries) {
          setUserProperty(name: "user_${userMeta.key}", value: userMeta.value.toString());
        }
      }
    } else {
      Log.e("Sharpsell - LoginResponse is null in analytics add ID");
    }
  }

  Future<void> sendEvent(
    String eventName,
    HashMap<String, dynamic>? eventProperty,
  ) async {
    if (isAnalyticsEnabled) {
      final HashMap<String, dynamic> eventPropertyLocal = eventProperty ?? HashMap();
      _appendLmsContextIfAvailable(eventPropertyLocal);
      eventPropertyLocal[Analytics.propertyCompanyId] =
          SharpsellPreference().getCompanyInfo()?.code ?? "";
      if (directEvents.contains(eventName) ||
          checkAppLinksEvents(eventName) ||
          checkCommwizEvents(eventName)) {
        _sharpsellAnalytics.sendEvent(eventName, eventPropertyLocal);
      } else {
        _sharpsellAnalytics.logEvent(eventName, eventPropertyLocal);
      }
      sendMoEngageEvent(eventName, eventPropertyLocal);
      sendUpshotEvent(eventName, eventPropertyLocal);
    }
  }

  /// Adds LMS context map to analytics event properties when available.
  ///
  /// Output shape:
  /// `{ "lms_context": { ...lead context payload... } }`
  void _appendLmsContextIfAvailable(HashMap<String, dynamic> eventProperty) {
    try {
      final BuildContext? currentContext = globalNavigationKey.currentContext;
      if (currentContext == null) return;
      final LeadContextNotifier leadContext =
          Provider.of<LeadContextNotifier>(currentContext, listen: false);
      final LeadContextPayload? payload = leadContext.contextPayload;
      if (payload == null) return;
      eventProperty['lms_context'] = payload.toMap();
    } catch (e) {
      Log.e("Analytics - Unable to append lms_context: $e");
    }
  }

  void sendDebugEvent(String feature) {
    String date = DateTime.now().toIso8601String();
    HashMap<String, dynamic>? eventProperty = HashMap();
    eventProperty["feature"] = feature;
    eventProperty["time"] = date;
    Analytics().sendEvent(Analytics.eventLogin, eventProperty);
  }

  bool checkCommwizEvents(String eventName) {
    return eventName.startsWith('commwiz_');
  }

  bool checkAppLinksEvents(String eventName) {
    if (eventName.toLowerCase().endsWith("_share_via_apps") ||
        eventName.toLowerCase().endsWith("_download_event") ||
        eventName.toLowerCase().endsWith("_whatsapp_share")) {
      return true;
    }

    return false;
  }

  static void sendMoEngageEvent(
    String eventName,
    HashMap<String, dynamic> eventPropertyLocal,
  ) {
    if (SharpsellPreference().getCompanyInfo()?.global.moEngageConfig?.moEngageEnabled ?? false) {
      if (moEngageEvents.contains(eventName)) {
        if (UniversalPlatform.isWeb && ActionIntent.isNotPWA()) {
          ActionIntent.sendMoEngageWebEvent(eventName, eventPropertyLocal);
        } else if (ActionIntent.isNotPWA()) {
          final properties = MoEProperties();
          if (eventPropertyLocal.isNotEmpty) {
            for (final key in eventPropertyLocal.keys) {
              properties.addAttribute(key, eventPropertyLocal[key]);
            }
          }
          SharpsellMoEngageNotification().moEngagePlugin?.trackEvent(eventName, properties);
        } else {
          ActionIntent.sendMoEngageEvent(eventName, eventPropertyLocal);
        }
      }
    }
  }

  Future<void> setUserProperty({required String name, required String value}) async {
    if (isAnalyticsEnabled) {
      //TODO: Uncomment this code when moengage support for web is added
      // if (UniversalPlatform.isWeb && ActionIntent.isNotPWA()) {
      //   ActionIntent.sendMoengageWebUserProperty(name, value);
      // } else {
      try {
        _sharpsellAnalytics.setUserProperty(name: name, property: value);
      } catch (e) {
        Log.e("Sharpsell Analytics : $e");
      }
      // }
    }
  }

  static bool get isAnalyticsEnabled => kReleaseMode;

  void sendUpshotEvent(String eventName, HashMap<String, dynamic> properties) {
    final map = HashMap<String, dynamic>();
    map['eventName'] = eventName;
    map['properties'] = properties;
    sharpSellEventBus.fire(OnSharpSellSendUpshotEvent(map));
  }
}

class OnSharpSellSendUpshotEvent {
  HashMap<String, dynamic>? map;

  OnSharpSellSendUpshotEvent(this.map);
}

class OnLogin {}

class OnLogout {}

class OnScreenRedirect {
  String routePath;

  OnScreenRedirect(this.routePath);
}

class GlobalNavStateChange {
  final bool show; //to show -> true, to hide -> false

  GlobalNavStateChange(this.show);
}
