import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:sharpsell/util/get_youtube_thumbnail_url_command.dart';
import 'package:sharpsell/smartsell/models/network/db_key.dart';

part 'meta_data.freezed.dart';
part 'meta_data.g.dart';

@freezed
class MetaData with _$MetaData {
  factory MetaData({
    @JsonKey(name: "batches") required List<Batch> batches,
    @JsonKey(name: "course_sequence") required List<int> courseSequence,
    @JsonKey(name: "courses_locked") required List<int> lockedCourses,
    @JsonKey(name: "subtopics_locked") required List<int> lockedSubtopics,
    @JsonKey(name: "subtopics_unreplay")
    required List<int> subtopicsWithoutReplayOption,
    //expected single object in array, company wise single template
    @JsonKey(name: "company_certificate_templates")
    required List<CertificateTemplate> certificateTemplate,
    @JsonKey(name: "company_certificate_text_elements")
    required List<CertificateTextElements> certificateTextElements,
    @JsonKey(name: "company_certificate_image_elements")
    required List<CertificateImageElements> certificateImageElements,
    @JsonKey(name: "course_dependent")
    required List<CourseDependent> courseDependents,
    @JsonKey(name: "topic_dependent")
    required List<TopicDependent> topicDependent,
    @JsonKey(name: "subtopic_dependent")
    required List<SubTopicDependent> subTopicDependent,
    @JsonKey(name: "category_wise_course_sequence")
    required Map<String, List<int>> categoryWiseCourseSequence,
    @JsonKey(name: "course_type_sequence")
    required List<int> course_type_sequence,
  }) = _MetaData;

  factory MetaData.fromJson(Map<String, dynamic> json) =>
      _$MetaDataFromJson(json);
}

@freezed
class Batch with _$Batch {
  factory Batch({
    @JsonKey(name: "meta_posters") required List<Poster> posters,
    @JsonKey(name: "meta_topic") required List<Topic> topics,
    @JsonKey(name: "meta_sub_topic") required List<SubTopic> subTopics,
    @JsonKey(name: "meta_course") required List<Course> courses,
    @JsonKey(name: "meta_quiz_unit") required List<QuizUnit> quizUnits,
    @JsonKey(name: "meta_quiz_questions")
    required List<QuizQuestion> quizQuestions,
    @JsonKey(name: "meta_videos") required List<Video> videos,
    @JsonKey(name: "mapping_topic_to_course")
    required List<TopicToCourseMapping> topicToCourseMappings,
    @JsonKey(name: "mapping_sub_topic_to_topic")
    required List<SubTopicToTopicMapping> subTopicToTopicMappings,
    @JsonKey(name: "mapping_content_to_unit")
    required List<ContentToUnitMapping> contentToUnitMappings,
    @JsonKey(name: "mapping_unit_to_sub_topic")
    required List<UnitToSubTopicMapping> unitToSubTopicMappings,
    @JsonKey(name: "meta_pdfs") required List<Pdf> pdfs,
    @JsonKey(name: "meta_feedback_form")
    required List<FeedbackForm> feedbackForms,
    @JsonKey(name: "meta_feedback_questions")
    required List<FeedbackQuestion> feedbackQuestions,
    @JsonKey(name: "meta_scorm_units") required List<ScormUnit> scormUnits,
    @JsonKey(name: "meta_course_type") required List<CourseType> courseTypes,
    @JsonKey(name: "meta_active_content")
    required List<ActiveContent> activeContents,
    @JsonKey(name: "meta_active_content_styles")
    required List<ActiveContentStyle> activeContentStyles,
    @JsonKey(name: "meta_web_link") required List<WebLink> webLinks,
    @JsonKey(name: "meta_gifs") required List<Gif> gifs,
    @JsonKey(name: "app_configs") required List<AppConfigParent> appConfigs,
  }) = _Batch;

  factory Batch.fromJson(Map<String, dynamic> json) => _$BatchFromJson(json);
}

@freezed
class CourseDependent with _$CourseDependent, DbKeyInt {
  factory CourseDependent({
    @JsonKey(name: "course_id") required int courseId,
    @JsonKey(name: "course_dependent") required List<int> courseDependent,
    @JsonKey(name: "topic_dependent") required List<int> topicDependent,
    @JsonKey(name: "subtopic_dependent") required List<int> subtopicDependent,
  }) = _CourseDependent;

  const CourseDependent._();

  factory CourseDependent.fromJson(Map<String, dynamic> json) =>
      _$CourseDependentFromJson(json);

  @override
  int get key => courseId;
}

@freezed
class TopicDependent with _$TopicDependent, DbKeyInt {
  factory TopicDependent({
    @JsonKey(name: "topic_id") required int topicId,
    @JsonKey(name: "course_dependent") required List<int> courseDependent,
    @JsonKey(name: "topic_dependent") required List<int> topicDependent,
    @JsonKey(name: "subtopic_dependent") required List<int> subtopicDependent,
  }) = _TopicDependent;

  const TopicDependent._();

  factory TopicDependent.fromJson(Map<String, dynamic> json) =>
      _$TopicDependentFromJson(json);

  @override
  int get key => topicId;
}

@freezed
class SubTopicDependent with _$SubTopicDependent, DbKeyInt {
  factory SubTopicDependent({
    @JsonKey(name: "subtopic_id") required int subTopicId,
    @JsonKey(name: "course_dependent") required List<int> courseDependent,
    @JsonKey(name: "topic_dependent") required List<int> topicDependent,
    @JsonKey(name: "subtopic_dependent") required List<int> subtopicDependent,
  }) = _SubTopicDependent;

  const SubTopicDependent._();

  factory SubTopicDependent.fromJson(Map<String, dynamic> json) =>
      _$SubTopicDependentFromJson(json);

  @override
  int get key => subTopicId;
}

@freezed
class AppConfigParent with _$AppConfigParent {
  factory AppConfigParent({
    @JsonKey(name: "app_configs") required AppConfig appConfig,
  }) = _AppConfigParent;

  factory AppConfigParent.fromJson(Map<String, dynamic> json) =>
      _$AppConfigParentFromJson(json);
}

@freezed
class AppConfig with _$AppConfig {
  factory AppConfig({
    @JsonKey(name: "share_button_for_poster")
    required bool shouldShowContentShareOrDownloadButton,
    @JsonKey(name: "screenshot_enabled") required bool isScreenshotEnabled,
    @JsonKey(name: "enable_videoscroll_bar")
    required bool shouldEnableVideoscrollBar,
    @JsonKey(
        name: "is_best_score",
        fromJson: _fromIntToBool,
        toJson: _toBool,
        defaultValue: true)
    required bool shouldUseBestScore,
  }) = _AppConfig;

  factory AppConfig.fromJson(Map<String, dynamic> json) =>
      _$AppConfigFromJson(json);

  const AppConfig._();

  String toJsonString() => json.encode(toJson());

  factory AppConfig.fromJsonString(String appConfig) => AppConfig.fromJson(
        json.decode(appConfig) as Map<String, dynamic>,
      );
}

@freezed
class Gif with _$Gif, DbKeyInt {
  factory Gif({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
    required bool isDownloadable,
    @JsonKey(name: "display") required int display,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "image_url") required String imageUrl,
    @JsonKey(name: "image_md5_hash") required String imageMd5Hash,
    @JsonKey(name: "image_version") required int imageVersion,
    @JsonKey(name: "voice_url") String? voiceOriginalUrl,
    @JsonKey(name: "voice_version") required int voiceVersion,
  }) = _Gif;

  factory Gif.fromJson(Map<String, dynamic> json) => _$GifFromJson(json);

  const Gif._();

  @override
  int get key => id;

  String get gifUrl => "$imageUrl?version=$imageVersion";

  String? get voiceUrl {
    if (voiceOriginalUrl == null || voiceOriginalUrl!.isEmpty) {
      return null;
    }
    return "$voiceOriginalUrl?version=$voiceVersion";
  }
}

@freezed
class WebLink with _$WebLink, DbKeyInt {
  factory WebLink({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "link") required String link,
  }) = _WebLink;

  factory WebLink.fromJson(Map<String, dynamic> json) =>
      _$WebLinkFromJson(json);

  const WebLink._();

  @override
  int get key => id;
}

@freezed
class ActiveContentStyle with _$ActiveContentStyle, DbKeyInt {
  factory ActiveContentStyle({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "text_color") required String textColor,
    @JsonKey(name: "highlight_text_color") required String highlightTextColor,
    @JsonKey(name: "other_text_color") required String otherTextColor,
    @JsonKey(name: "font_family") required String fontFamily,
    @JsonKey(name: "other_font_family") required String otherFontFamily,
    @JsonKey(name: "bg_color") required String backgroundColor,
    @JsonKey(name: "bg_full_image") required String backgroundFullImage,
    @JsonKey(name: "bg_half_image") required String backgroundHalfImage,
    @JsonKey(name: "bg_quarter_image") required String backgroundQuarterImage,
    @JsonKey(name: "image_base_url") required String imageBaseUrl,
    @JsonKey(name: "image_folder") required String imageFolder,
  }) = _ActiveContentStyle;

  factory ActiveContentStyle.fromJson(Map<String, dynamic> json) =>
      _$ActiveContentStyleFromJson(json);

  const ActiveContentStyle._();

  @override
  int get key => id;
}

@freezed
class ActiveContent with _$ActiveContent, DbKeyInt {
  factory ActiveContent({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "template_type_id") required int templateTypeId,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "heading") required String heading,
    @JsonKey(name: "headline") required String headline,
    @JsonKey(name: "sub_heading") required String subHeading,
    @JsonKey(name: "text1") required String text1,
    @JsonKey(name: "text2") required String text2,
    @JsonKey(name: "text3") required String text3,
    @JsonKey(name: "text4") required String text4,
    @JsonKey(name: "text5") required String text5,
    @JsonKey(name: "text6") required String text6,
    @JsonKey(name: "text7") required String text7,
    @JsonKey(name: "text8") required String text8,
    @JsonKey(name: "text9") required String text9,
    @JsonKey(name: "footer_text") required String footerText,
    @JsonKey(name: "image1") required String image1,
    @JsonKey(name: "image2") required String image2,
    @JsonKey(name: "image3") required String image3,
    @JsonKey(name: "image4") required String image4,
    @JsonKey(name: "image5") required String image5,
    @JsonKey(name: "disclaimer") required String disclaimer,
    @JsonKey(name: "key_texts") required String keyTexts,
    @JsonKey(name: "bullet_image") required String bulletImage,
    @JsonKey(name: "company_logo") required String companyLogo,
    @JsonKey(name: "background_type") required int backgroundType,
    @JsonKey(name: "voice_url") required String voiceUrl,
    @JsonKey(name: "voice_version") required int voiceVersion,
  }) = _ActiveContent;

  factory ActiveContent.fromJson(Map<String, dynamic> json) =>
      _$ActiveContentFromJson(json);

  const ActiveContent._();

  @override
  int get key => id;
}

@freezed
class CourseType with _$CourseType, DbKeyInt {
  factory CourseType({
    @JsonKey(name: "id_course_type") required int id,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _CourseType;

  factory CourseType.fromJson(Map<String, dynamic> json) =>
      _$CourseTypeFromJson(json);

  const CourseType._();

  @override
  int get key => id;
}

@freezed
class Pdf with _$Pdf, DbKeyInt {
  factory Pdf({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "share_text") required String shareText,
    @JsonKey(name: "thumbnail_url") required String thumbnailUrl,
    @JsonKey(name: "thumbnail_md5_hash") required String thumbnailMd5Hash,
    @JsonKey(name: "pdf_url") required String pdfOriginalUrl,
    @JsonKey(name: "pdf_md5_hash") required String pdfMd5Hash,
    @JsonKey(name: "pdf_version") required int pdfVersion,
    @JsonKey(name: "image_version") required int imageVersion,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _Pdf;

  factory Pdf.fromJson(Map<String, dynamic> json) => _$PdfFromJson(json);

  const Pdf._();

  @override
  int get key => id;

  String get pdfUrl => "$pdfOriginalUrl?version=$pdfVersion";
}

@freezed
class UnitToSubTopicMapping with _$UnitToSubTopicMapping, DbKeyString {
  factory UnitToSubTopicMapping({
    @JsonKey(name: "unit_id") required int unitId,
    @JsonKey(name: "sub_topic_id") required int subTopicId,
    @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
    required UnitType unitType,
    @JsonKey(name: "sequence") required int sequence,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _UnitToSubTopicMapping;

  factory UnitToSubTopicMapping.fromJson(Map<String, dynamic> json) =>
      _$UnitToSubTopicMappingFromJson(json);

  const UnitToSubTopicMapping._();

  @override
  String get key =>
      "unitId${unitId}_subTopicId${subTopicId}_unitType${unitType.name}";
}

@freezed
class ContentToUnitMapping with _$ContentToUnitMapping, DbKeyString {
  factory ContentToUnitMapping({
    @JsonKey(name: "content_id") required int contentId,
    @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
    required ContentType contentType,
    @JsonKey(name: "unit_id") required int unitId,
    @JsonKey(name: "sequence") required int sequence,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _ContentToUnitMapping;

  const ContentToUnitMapping._();

  factory ContentToUnitMapping.fromJson(Map<String, dynamic> json) =>
      _$ContentToUnitMappingFromJson(json);

  @override
  String get key =>
      "contentId${contentId}_contentType${contentType.name}_unitId$unitId";
}

@freezed
class SubTopicToTopicMapping with _$SubTopicToTopicMapping, DbKeyString {
  factory SubTopicToTopicMapping({
    @JsonKey(name: "sub_topic_id") required int subTopicId,
    @JsonKey(name: "topic_id") required int topicId,
    @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
    required bool isLocked,
    @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
    required bool isReplayable,
    @JsonKey(name: "sequence") required int sequence,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _SubTopicToTopicMapping;

  factory SubTopicToTopicMapping.fromJson(Map<String, dynamic> json) =>
      _$SubTopicToTopicMappingFromJson(json);

  const SubTopicToTopicMapping._();

  @override
  String get key => "subTopicId${subTopicId}_topicId$topicId";
}

@freezed
class TopicToCourseMapping with _$TopicToCourseMapping, DbKeyString {
  factory TopicToCourseMapping({
    @JsonKey(name: "topic_id") required int topicId,
    @JsonKey(name: "course_id") required int courseId,
    @JsonKey(name: "sequence") required int sequence,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _TopicToCourseMapping;

  factory TopicToCourseMapping.fromJson(Map<String, dynamic> json) =>
      _$TopicToCourseMappingFromJson(json);

  const TopicToCourseMapping._();

  @override
  String get key => "topicId${topicId}_courseId$courseId";
}

@freezed
class Video with _$Video, DbKeyInt {
  factory Video({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(
        name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
    required VideoData videoData,
  }) = _Video;

  factory Video.fromJson(Map<String, dynamic> json) => _$VideoFromJson(json);

  const Video._();

  @override
  int get key => id;

  String? get videoThumbnailUrl {
    // Check if it is a youtube video
    if (videoData.url.toLowerCase().contains("youtube.com") ||
        videoData.url.toLowerCase().contains("youtu.be") ||
        !videoData.url.contains("http")) {
      return GetYoutubeThumbnailUrlCommand().run(videoData.url);
    }

    return videoData.thumbnailUrl;
  }
}

@freezed
class VideoData with _$VideoData {
  factory VideoData({
    @JsonKey(name: "topVideo") required String url,
    @JsonKey(name: "heading") String? heading,
    @JsonKey(name: "paragraph") String? paragraph,
    @JsonKey(name: "topImage") String? thumbnailUrl,
    @JsonKey(name: "topImage_url_selected") bool? thumbnailUrlSelected,
  }) = _VideoData;

  factory VideoData.fromJson(Map<String, dynamic> json) =>
      _$VideoDataFromJson(json);
}

@freezed
class QuizQuestion with _$QuizQuestion, DbKeyInt {
  factory QuizQuestion({
    @JsonKey(name: "id_meta_quiz_questions") required int id,
    @JsonKey(name: "question_id") required int questionId,
    @JsonKey(name: "quiz_id") required int quizId,
    @JsonKey(name: "id_language") required int languageId,
    @JsonKey(name: "question") required String question,
    @JsonKey(name: "short_question") required String shortQuestion,
    @JsonKey(name: "answer") required int answerId,
    @JsonKey(name: "answer_line") required String answerLine,
    @JsonKey(name: "explanation") required String explanation,
    @JsonKey(
        name: "choices",
        fromJson: _questionOptionFromJson,
        toJson: _questionOptionToJson)
    required List<QuestionOption> options,
    @JsonKey(name: "choice_type") required int choiceType,
    @JsonKey(name: "image_url") required String imageUrl,
    @JsonKey(name: "select_count") required int selectCount,
    @JsonKey(name: "bucket_1_text") required String bucket1Text,
    @JsonKey(name: "bucket_2_text") required String bucket2Text,
    @JsonKey(name: "contribution") required int contribution,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _QuizQuestion;

  factory QuizQuestion.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionFromJson(json);

  const QuizQuestion._();

  @override
  int get key => id;
}

@freezed
class QuizUnit with _$QuizUnit, DbKeyInt {
  factory QuizUnit({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
    required QuizType quizType,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "question_json") required String questionJson,
    @JsonKey(
        name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
    required bool jsonUpdatedFlag,
    @JsonKey(name: "contribution") required int contribution,
    @JsonKey(name: "url") required String url,
    @JsonKey(name: "json_url_version") required int jsonUrlVersion,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "question_topic") required String questionTopic,
    @JsonKey(name: "video_url") required String videoUrl,
    @JsonKey(name: "intro") required String intro,
    @JsonKey(name: "intro_heading") required String introHeading,
    @JsonKey(name: "passage") required String passage,
    @JsonKey(name: "is_randomization_enabled", defaultValue: false)
    required bool quizRandomizationEnabled,
    @JsonKey(name: "randomize_all_attempts", defaultValue: false)
    required bool randomizationAllAttempts,
    @JsonKey(name: "random_questions_limit") required int randomQuestionLimit,
  }) = _QuizUnit;

  factory QuizUnit.fromJson(Map<String, dynamic> json) =>
      _$QuizUnitFromJson(json);

  const QuizUnit._();

  @override
  int get key => id;
}

@freezed
class Course with _$Course, DbKeyInt {
  factory Course({
    @JsonKey(name: "id") required int id,
    @JsonKey(
        name: "is_certificate_active",
        fromJson: _fromIntToBool,
        toJson: _toBool)
    required bool doesCourseHaveCertificate,
    @JsonKey(name: "certificate_id", defaultValue: 0)
    required int certificateId,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "image_name") required String imageName,
    @JsonKey(name: "course_type") required int courseTypeId,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
    required bool islocked,
    @JsonKey(name: "sequence") required int sequence,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);

  const Course._();

  @override
  int get key => id;
}

@freezed
class SubTopic with _$SubTopic, DbKeyInt {
  factory SubTopic(
      {@JsonKey(name: "id") required int id,
      @JsonKey(name: "name") required String name,
      @JsonKey(name: "description") required String description,
      @JsonKey(name: "image_name") required String imageUrl,
      @JsonKey(name: "image_version") required int imageVersion,
      @JsonKey(
          name: "show_explanation",
          unknownEnumValue: ShowExplanationType.donotShowExplanation,
          defaultValue: ShowExplanationType.donotShowExplanation)
      required ShowExplanationType showExplanationType,
      @JsonKey(
          name: "answer_result",
          unknownEnumValue: ShowAnswerType.donotShowAnswer,
          defaultValue: ShowAnswerType.donotShowAnswer)
      required ShowAnswerType showAnswerType,
      @JsonKey(name: "pass_percentage", defaultValue: 0)
      required int passPercentage,
      @JsonKey(
          name: "pass_failed_enabled",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: false)
      required bool isPassFailedEnabled,
      @JsonKey(
          name: "show_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      required bool shouldShowScore,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "style_id") required int styleId,
      @JsonKey(
          name: "replay_type",
          unknownEnumValue: ReplayType.infinite,
          defaultValue: ReplayType.infinite)
      required ReplayType replayType,
      @JsonKey(name: "no_of_replays", defaultValue: 0)
      required int noOfReplays}) = _SubTopic;

  factory SubTopic.fromJson(Map<String, dynamic> json) =>
      _$SubTopicFromJson(json);

  const SubTopic._();

  @override
  int get key => id;

  String get thumbnailUrl => "$imageUrl?version=$imageVersion";
}

@freezed
class Topic with _$Topic, DbKeyInt {
  factory Topic({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
    required bool shouldShowName,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _Topic;

  factory Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);

  const Topic._();

  @override
  int get key => id;
}

@freezed
class Poster with _$Poster, DbKeyInt {
  factory Poster({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
    required bool isDownloadable,
    @JsonKey(name: "display") required int display,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
    @JsonKey(name: "image_url") required String imageUrl,
    @JsonKey(name: "image_md5_hash") required String imageMd5Hash,
    @JsonKey(name: "image_version") required int imageVersion,
    @JsonKey(name: "voice_url") String? voiceOriginalUrl,
    @JsonKey(name: "voice_version") required int voiceVersion,
  }) = _Poster;

  const Poster._();

  factory Poster.fromJson(Map<String, dynamic> json) => _$PosterFromJson(json);

  @override
  int get key => id;

  String get posterUrl => "$imageUrl?version=$imageVersion";

  String? get voiceUrl {
    if (voiceOriginalUrl == null || voiceOriginalUrl!.isEmpty) {
      return null;
    }
    return "$voiceOriginalUrl?version=$voiceVersion";
  }
}

@freezed
class FeedbackForm with _$FeedbackForm, DbKeyInt {
  factory FeedbackForm({
    @JsonKey(name: "id_feedback_form") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "form_header") required String formHeader,
    @JsonKey(name: "form_description") required String formDescription,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _FeedbackForm;

  const FeedbackForm._();

  factory FeedbackForm.fromJson(Map<String, dynamic> json) =>
      _$FeedbackFormFromJson(json);

  @override
  int get key => id;
}

@freezed
class FeedbackQuestion with _$FeedbackQuestion, DbKeyInt {
  factory FeedbackQuestion({
    @JsonKey(name: "question_id") required int id,
    @JsonKey(name: "id_feedback_form") required int idFeedbackForm,
    @JsonKey(name: "id_language") required int idLanguage,
    @JsonKey(name: "question") required String question,
    @JsonKey(
        name: "options",
        fromJson: _questionOptionFromJson,
        toJson: _questionOptionToJson)
    required List<QuestionOption> options,
    @JsonKey(name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
    required FeedbackQuestionType questionType,
    @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
    required bool isMandatory,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _FeedbackQuestion;

  const FeedbackQuestion._();

  factory FeedbackQuestion.fromJson(Map<String, dynamic> json) =>
      _$FeedbackQuestionFromJson(json);

  @override
  int get key => id;
}

@freezed
class ScormUnit with _$ScormUnit, DbKeyInt {
  factory ScormUnit({
    @JsonKey(name: "scorm_unit_id") required int id,
    @JsonKey(name: "scorm_title") required String title,
    @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? createdAt,
    @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
    DateTime? updatedAt,
  }) = _ScormUnit;

  const ScormUnit._();

  factory ScormUnit.fromJson(Map<String, dynamic> json) =>
      _$ScormUnitFromJson(json);

  @override
  int get key => id;
}

@freezed
class QuestionOption with _$QuestionOption {
  factory QuestionOption({
    // default 0 for feedbacks
    @JsonKey(name: "index", defaultValue: 0) required int id,
    @JsonKey(name: "option") required String optionText,
  }) = _QuestionOption;

  factory QuestionOption.fromJson(Map<String, dynamic> json) =>
      _$QuestionOptionFromJson(json);
}

@freezed
class CertificateTemplate with _$CertificateTemplate, DbKeyInt {
  factory CertificateTemplate({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "share_text") String? shareText,
    @JsonKey(name: "image_url") required String imageUrl,
    @JsonKey(name: "width") required int width,
    @JsonKey(name: "height") required int height,
  }) = _CertificateTemplate;

  const CertificateTemplate._();

  factory CertificateTemplate.fromJson(Map<String, dynamic> json) =>
      _$CertificateTemplateFromJson(json);

  @override
  int get key => id;
}

@freezed
class CertificateTextElements with _$CertificateTextElements, DbKeyInt {
  factory CertificateTextElements({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "certificate_id") required int certificateID,
    @JsonKey(name: "default_value") required String defaultText,
    @JsonKey(name: "top_margin") required int topMargin,
    @JsonKey(name: "left_margin") required int leftMargin,
    @JsonKey(name: "right_margin") required int rightMargin,
    @JsonKey(name: "text_alignment") required String textAlignment,
    @JsonKey(name: "font_family") required String fontFamily,
    @JsonKey(name: "font_size") required int fontSize,
    @JsonKey(name: "font_color") required String fontColor,
    @JsonKey(name: "font_style") required String fontStyle,
    @JsonKey(name: "font_weight") required String fontWeight,
  }) = _CertificateTextElements;

  const CertificateTextElements._();

  factory CertificateTextElements.fromJson(Map<String, dynamic> json) =>
      _$CertificateTextElementsFromJson(json);

  @override
  int get key => id;
}

@freezed
class CertificateImageElements with _$CertificateImageElements, DbKeyInt {
  factory CertificateImageElements({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "certificate_id") required int certificateID,
    @JsonKey(name: "top_margin") required int topMargin,
    @JsonKey(name: "left_margin") required int leftMargin,
    @JsonKey(name: "width") required int width,
    @JsonKey(name: "height") required int height,
    @JsonKey(name: "shape") required String shape,
    @JsonKey(name: "keep_aspect_ratio") required int aspectRatio,
    @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
    required bool showProfileImage,
  }) = _CertificateImageElements;

  const CertificateImageElements._();

  factory CertificateImageElements.fromJson(Map<String, dynamic> json) =>
      _$CertificateImageElementsFromJson(json);

  @override
  int get key => id;
}

int getUnitTypeJsonValue(UnitType unitType) {
  return _$UnitTypeEnumMap[unitType]!;
}

enum UnitType {
  @JsonValue(1)
  content,
  @JsonValue(2)
  quiz,
  @JsonValue(3)
  feedback,
  @JsonValue(4)
  scorm,
// only used in local, does not come server
  @JsonValue(100)
  subtopicEnd,
  @JsonValue(-1)
  unknown,
}

enum ContentType {
  @JsonValue(1)
  poster,
  @JsonValue(2)
  pdf,
  @JsonValue(3)
  video,
  @JsonValue(4)
  activeContent,
  @JsonValue(5)
  webLink,
  @JsonValue(6)
  gif,
  @JsonValue(-1)
  unknown,
}

enum QuizType {
  @JsonValue(1)
  learningQuiz,
  @JsonValue(18)
  taskQuiz,
  @JsonValue(20)
  basketBallQuiz,
  @JsonValue(21)
  carQuiz,
  @JsonValue(22)
  gameQuiz,
  @JsonValue(-1)
  unknown,
}

enum FeedbackQuestionType {
  @JsonValue(1)
  mcq,
  @JsonValue(2)
  rating,
  @JsonValue(3)
  text,
}

enum ShowExplanationType {
  @JsonValue(0)
  donotShowExplanation,
  @JsonValue(1)
  showExplanationForIncorrectAnswer,
  @JsonValue(2)
  showExplanationForCorrectAnswer,
  @JsonValue(3)
  showExplanationForAnyAnswer;

  int get apiValue => switch (this) {
        ShowExplanationType.donotShowExplanation => 0,
        ShowExplanationType.showExplanationForIncorrectAnswer => 1,
        ShowExplanationType.showExplanationForCorrectAnswer => 2,
        ShowExplanationType.showExplanationForAnyAnswer => 3,
      };
}

enum ShowAnswerType {
  @JsonValue(0)
  donotShowAnswer,
  @JsonValue(1)
  showCorrectAnswerOnly,
  @JsonValue(2)
  showAnyAnswer,
  @JsonValue(3)
  showWrongAnswerOnly;

  int get apiValue => switch (this) {
        ShowAnswerType.donotShowAnswer => 0,
        ShowAnswerType.showCorrectAnswerOnly => 1,
        ShowAnswerType.showAnyAnswer => 2,
        ShowAnswerType.showWrongAnswerOnly => 3,
      };
}

enum ReplayType {
  @JsonValue(0)
  infinite,
  @JsonValue(1)
  finite,
}

enum CompletionStatus {
  @JsonValue('unknown')
  unknown,
  @JsonValue('incomplete')
  incomplete,
  @JsonValue('complete')
  complete,
}

DateTime? _fromTimestamp(String? timestamp) {
  if (timestamp != null) {
    return DateFormat("yyyy-MM-dd HH:mm:ss").parse(timestamp);
  } else {
    return null;
  }
}

String? _toTimestamp(DateTime? time) {
  if (time != null) {
    return DateFormat("yyyy-MM-dd HH:mm:ss").format(time);
  } else {
    return null;
  }
}

bool _fromIntToBool(int? data) {
  if (data == null || data == 0) {
    return false;
  } else {
    return true;
  }
}

int _toBool(bool? data) {
  if (data == null || data == false) {
    return 0;
  } else {
    return 1;
  }
}

VideoData _videoDataFromJson(String data) {
  return VideoData.fromJson(json.decode(data) as Map<String, dynamic>);
}

String _videoDataToJson(VideoData data) {
  return json.encode(data.toJson());
}

List<QuestionOption> _questionOptionFromJson(String? data) {
  if (data == null || data.isEmpty) return [];
  return (json.decode(data) as List<dynamic>)
      .map((e) => QuestionOption.fromJson(e as Map<String, dynamic>))
      .toList();
}

String _questionOptionToJson(List<QuestionOption>? data) {
  if (data == null || data.isEmpty) return "";
  return json.encode(data.map((e) => e.toJson()).toList());
}
