// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MetaDataImpl _$$MetaDataImplFromJson(Map<String, dynamic> json) =>
    _$MetaDataImpl(
      batches: (json['batches'] as List<dynamic>)
          .map((e) => Batch.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseSequence: (json['course_sequence'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      lockedCourses: (json['courses_locked'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      lockedSubtopics: (json['subtopics_locked'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      subtopicsWithoutReplayOption:
          (json['subtopics_unreplay'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
      certificateTemplate: (json['company_certificate_templates']
              as List<dynamic>)
          .map((e) => CertificateTemplate.fromJson(e as Map<String, dynamic>))
          .toList(),
      certificateTextElements:
          (json['company_certificate_text_elements'] as List<dynamic>)
              .map((e) =>
                  CertificateTextElements.fromJson(e as Map<String, dynamic>))
              .toList(),
      certificateImageElements:
          (json['company_certificate_image_elements'] as List<dynamic>)
              .map((e) =>
                  CertificateImageElements.fromJson(e as Map<String, dynamic>))
              .toList(),
      courseDependents: (json['course_dependent'] as List<dynamic>)
          .map((e) => CourseDependent.fromJson(e as Map<String, dynamic>))
          .toList(),
      topicDependent: (json['topic_dependent'] as List<dynamic>)
          .map((e) => TopicDependent.fromJson(e as Map<String, dynamic>))
          .toList(),
      subTopicDependent: (json['subtopic_dependent'] as List<dynamic>)
          .map((e) => SubTopicDependent.fromJson(e as Map<String, dynamic>))
          .toList(),
      categoryWiseCourseSequence:
          (json['category_wise_course_sequence'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            k, (e as List<dynamic>).map((e) => (e as num).toInt()).toList()),
      ),
      course_type_sequence: (json['course_type_sequence'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$$MetaDataImplToJson(_$MetaDataImpl instance) =>
    <String, dynamic>{
      'batches': instance.batches,
      'course_sequence': instance.courseSequence,
      'courses_locked': instance.lockedCourses,
      'subtopics_locked': instance.lockedSubtopics,
      'subtopics_unreplay': instance.subtopicsWithoutReplayOption,
      'company_certificate_templates': instance.certificateTemplate,
      'company_certificate_text_elements': instance.certificateTextElements,
      'company_certificate_image_elements': instance.certificateImageElements,
      'course_dependent': instance.courseDependents,
      'topic_dependent': instance.topicDependent,
      'subtopic_dependent': instance.subTopicDependent,
      'category_wise_course_sequence': instance.categoryWiseCourseSequence,
      'course_type_sequence': instance.course_type_sequence,
    };

_$BatchImpl _$$BatchImplFromJson(Map<String, dynamic> json) => _$BatchImpl(
      posters: (json['meta_posters'] as List<dynamic>)
          .map((e) => Poster.fromJson(e as Map<String, dynamic>))
          .toList(),
      topics: (json['meta_topic'] as List<dynamic>)
          .map((e) => Topic.fromJson(e as Map<String, dynamic>))
          .toList(),
      subTopics: (json['meta_sub_topic'] as List<dynamic>)
          .map((e) => SubTopic.fromJson(e as Map<String, dynamic>))
          .toList(),
      courses: (json['meta_course'] as List<dynamic>)
          .map((e) => Course.fromJson(e as Map<String, dynamic>))
          .toList(),
      quizUnits: (json['meta_quiz_unit'] as List<dynamic>)
          .map((e) => QuizUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      quizQuestions: (json['meta_quiz_questions'] as List<dynamic>)
          .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      videos: (json['meta_videos'] as List<dynamic>)
          .map((e) => Video.fromJson(e as Map<String, dynamic>))
          .toList(),
      topicToCourseMappings: (json['mapping_topic_to_course'] as List<dynamic>)
          .map((e) => TopicToCourseMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      subTopicToTopicMappings: (json['mapping_sub_topic_to_topic']
              as List<dynamic>)
          .map(
              (e) => SubTopicToTopicMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      contentToUnitMappings: (json['mapping_content_to_unit'] as List<dynamic>)
          .map((e) => ContentToUnitMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      unitToSubTopicMappings: (json['mapping_unit_to_sub_topic']
              as List<dynamic>)
          .map((e) => UnitToSubTopicMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      pdfs: (json['meta_pdfs'] as List<dynamic>)
          .map((e) => Pdf.fromJson(e as Map<String, dynamic>))
          .toList(),
      feedbackForms: (json['meta_feedback_form'] as List<dynamic>)
          .map((e) => FeedbackForm.fromJson(e as Map<String, dynamic>))
          .toList(),
      feedbackQuestions: (json['meta_feedback_questions'] as List<dynamic>)
          .map((e) => FeedbackQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      scormUnits: (json['meta_scorm_units'] as List<dynamic>)
          .map((e) => ScormUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseTypes: (json['meta_course_type'] as List<dynamic>)
          .map((e) => CourseType.fromJson(e as Map<String, dynamic>))
          .toList(),
      activeContents: (json['meta_active_content'] as List<dynamic>)
          .map((e) => ActiveContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      activeContentStyles: (json['meta_active_content_styles'] as List<dynamic>)
          .map((e) => ActiveContentStyle.fromJson(e as Map<String, dynamic>))
          .toList(),
      webLinks: (json['meta_web_link'] as List<dynamic>)
          .map((e) => WebLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      gifs: (json['meta_gifs'] as List<dynamic>)
          .map((e) => Gif.fromJson(e as Map<String, dynamic>))
          .toList(),
      appConfigs: (json['app_configs'] as List<dynamic>)
          .map((e) => AppConfigParent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BatchImplToJson(_$BatchImpl instance) =>
    <String, dynamic>{
      'meta_posters': instance.posters,
      'meta_topic': instance.topics,
      'meta_sub_topic': instance.subTopics,
      'meta_course': instance.courses,
      'meta_quiz_unit': instance.quizUnits,
      'meta_quiz_questions': instance.quizQuestions,
      'meta_videos': instance.videos,
      'mapping_topic_to_course': instance.topicToCourseMappings,
      'mapping_sub_topic_to_topic': instance.subTopicToTopicMappings,
      'mapping_content_to_unit': instance.contentToUnitMappings,
      'mapping_unit_to_sub_topic': instance.unitToSubTopicMappings,
      'meta_pdfs': instance.pdfs,
      'meta_feedback_form': instance.feedbackForms,
      'meta_feedback_questions': instance.feedbackQuestions,
      'meta_scorm_units': instance.scormUnits,
      'meta_course_type': instance.courseTypes,
      'meta_active_content': instance.activeContents,
      'meta_active_content_styles': instance.activeContentStyles,
      'meta_web_link': instance.webLinks,
      'meta_gifs': instance.gifs,
      'app_configs': instance.appConfigs,
    };

_$CourseDependentImpl _$$CourseDependentImplFromJson(
        Map<String, dynamic> json) =>
    _$CourseDependentImpl(
      courseId: (json['course_id'] as num).toInt(),
      courseDependent: (json['course_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      topicDependent: (json['topic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      subtopicDependent: (json['subtopic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$$CourseDependentImplToJson(
        _$CourseDependentImpl instance) =>
    <String, dynamic>{
      'course_id': instance.courseId,
      'course_dependent': instance.courseDependent,
      'topic_dependent': instance.topicDependent,
      'subtopic_dependent': instance.subtopicDependent,
    };

_$TopicDependentImpl _$$TopicDependentImplFromJson(Map<String, dynamic> json) =>
    _$TopicDependentImpl(
      topicId: (json['topic_id'] as num).toInt(),
      courseDependent: (json['course_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      topicDependent: (json['topic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      subtopicDependent: (json['subtopic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$$TopicDependentImplToJson(
        _$TopicDependentImpl instance) =>
    <String, dynamic>{
      'topic_id': instance.topicId,
      'course_dependent': instance.courseDependent,
      'topic_dependent': instance.topicDependent,
      'subtopic_dependent': instance.subtopicDependent,
    };

_$SubTopicDependentImpl _$$SubTopicDependentImplFromJson(
        Map<String, dynamic> json) =>
    _$SubTopicDependentImpl(
      subTopicId: (json['subtopic_id'] as num).toInt(),
      courseDependent: (json['course_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      topicDependent: (json['topic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      subtopicDependent: (json['subtopic_dependent'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$$SubTopicDependentImplToJson(
        _$SubTopicDependentImpl instance) =>
    <String, dynamic>{
      'subtopic_id': instance.subTopicId,
      'course_dependent': instance.courseDependent,
      'topic_dependent': instance.topicDependent,
      'subtopic_dependent': instance.subtopicDependent,
    };

_$AppConfigParentImpl _$$AppConfigParentImplFromJson(
        Map<String, dynamic> json) =>
    _$AppConfigParentImpl(
      appConfig:
          AppConfig.fromJson(json['app_configs'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AppConfigParentImplToJson(
        _$AppConfigParentImpl instance) =>
    <String, dynamic>{
      'app_configs': instance.appConfig,
    };

_$AppConfigImpl _$$AppConfigImplFromJson(Map<String, dynamic> json) =>
    _$AppConfigImpl(
      shouldShowContentShareOrDownloadButton:
          json['share_button_for_poster'] as bool,
      isScreenshotEnabled: json['screenshot_enabled'] as bool,
      shouldEnableVideoscrollBar: json['enable_videoscroll_bar'] as bool,
      shouldUseBestScore: json['is_best_score'] == null
          ? true
          : _fromIntToBool((json['is_best_score'] as num?)?.toInt()),
    );

Map<String, dynamic> _$$AppConfigImplToJson(_$AppConfigImpl instance) =>
    <String, dynamic>{
      'share_button_for_poster':
          instance.shouldShowContentShareOrDownloadButton,
      'screenshot_enabled': instance.isScreenshotEnabled,
      'enable_videoscroll_bar': instance.shouldEnableVideoscrollBar,
      'is_best_score': _toBool(instance.shouldUseBestScore),
    };

_$GifImpl _$$GifImplFromJson(Map<String, dynamic> json) => _$GifImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      isDownloadable:
          _fromIntToBool((json['is_downloadable'] as num?)?.toInt()),
      display: (json['display'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      imageUrl: json['image_url'] as String,
      imageMd5Hash: json['image_md5_hash'] as String,
      imageVersion: (json['image_version'] as num).toInt(),
      voiceOriginalUrl: json['voice_url'] as String?,
      voiceVersion: (json['voice_version'] as num).toInt(),
    );

Map<String, dynamic> _$$GifImplToJson(_$GifImpl instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'is_downloadable': _toBool(instance.isDownloadable),
      'display': instance.display,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'image_url': instance.imageUrl,
      'image_md5_hash': instance.imageMd5Hash,
      'image_version': instance.imageVersion,
      'voice_url': instance.voiceOriginalUrl,
      'voice_version': instance.voiceVersion,
    };

_$WebLinkImpl _$$WebLinkImplFromJson(Map<String, dynamic> json) =>
    _$WebLinkImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      link: json['link'] as String,
    );

Map<String, dynamic> _$$WebLinkImplToJson(_$WebLinkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'link': instance.link,
    };

_$ActiveContentStyleImpl _$$ActiveContentStyleImplFromJson(
        Map<String, dynamic> json) =>
    _$ActiveContentStyleImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      textColor: json['text_color'] as String,
      highlightTextColor: json['highlight_text_color'] as String,
      otherTextColor: json['other_text_color'] as String,
      fontFamily: json['font_family'] as String,
      otherFontFamily: json['other_font_family'] as String,
      backgroundColor: json['bg_color'] as String,
      backgroundFullImage: json['bg_full_image'] as String,
      backgroundHalfImage: json['bg_half_image'] as String,
      backgroundQuarterImage: json['bg_quarter_image'] as String,
      imageBaseUrl: json['image_base_url'] as String,
      imageFolder: json['image_folder'] as String,
    );

Map<String, dynamic> _$$ActiveContentStyleImplToJson(
        _$ActiveContentStyleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'text_color': instance.textColor,
      'highlight_text_color': instance.highlightTextColor,
      'other_text_color': instance.otherTextColor,
      'font_family': instance.fontFamily,
      'other_font_family': instance.otherFontFamily,
      'bg_color': instance.backgroundColor,
      'bg_full_image': instance.backgroundFullImage,
      'bg_half_image': instance.backgroundHalfImage,
      'bg_quarter_image': instance.backgroundQuarterImage,
      'image_base_url': instance.imageBaseUrl,
      'image_folder': instance.imageFolder,
    };

_$ActiveContentImpl _$$ActiveContentImplFromJson(Map<String, dynamic> json) =>
    _$ActiveContentImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      templateTypeId: (json['template_type_id'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      heading: json['heading'] as String,
      headline: json['headline'] as String,
      subHeading: json['sub_heading'] as String,
      text1: json['text1'] as String,
      text2: json['text2'] as String,
      text3: json['text3'] as String,
      text4: json['text4'] as String,
      text5: json['text5'] as String,
      text6: json['text6'] as String,
      text7: json['text7'] as String,
      text8: json['text8'] as String,
      text9: json['text9'] as String,
      footerText: json['footer_text'] as String,
      image1: json['image1'] as String,
      image2: json['image2'] as String,
      image3: json['image3'] as String,
      image4: json['image4'] as String,
      image5: json['image5'] as String,
      disclaimer: json['disclaimer'] as String,
      keyTexts: json['key_texts'] as String,
      bulletImage: json['bullet_image'] as String,
      companyLogo: json['company_logo'] as String,
      backgroundType: (json['background_type'] as num).toInt(),
      voiceUrl: json['voice_url'] as String,
      voiceVersion: (json['voice_version'] as num).toInt(),
    );

Map<String, dynamic> _$$ActiveContentImplToJson(_$ActiveContentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'template_type_id': instance.templateTypeId,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'heading': instance.heading,
      'headline': instance.headline,
      'sub_heading': instance.subHeading,
      'text1': instance.text1,
      'text2': instance.text2,
      'text3': instance.text3,
      'text4': instance.text4,
      'text5': instance.text5,
      'text6': instance.text6,
      'text7': instance.text7,
      'text8': instance.text8,
      'text9': instance.text9,
      'footer_text': instance.footerText,
      'image1': instance.image1,
      'image2': instance.image2,
      'image3': instance.image3,
      'image4': instance.image4,
      'image5': instance.image5,
      'disclaimer': instance.disclaimer,
      'key_texts': instance.keyTexts,
      'bullet_image': instance.bulletImage,
      'company_logo': instance.companyLogo,
      'background_type': instance.backgroundType,
      'voice_url': instance.voiceUrl,
      'voice_version': instance.voiceVersion,
    };

_$CourseTypeImpl _$$CourseTypeImplFromJson(Map<String, dynamic> json) =>
    _$CourseTypeImpl(
      id: (json['id_course_type'] as num).toInt(),
      title: json['title'] as String,
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$CourseTypeImplToJson(_$CourseTypeImpl instance) =>
    <String, dynamic>{
      'id_course_type': instance.id,
      'title': instance.title,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$PdfImpl _$$PdfImplFromJson(Map<String, dynamic> json) => _$PdfImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      shareText: json['share_text'] as String,
      thumbnailUrl: json['thumbnail_url'] as String,
      thumbnailMd5Hash: json['thumbnail_md5_hash'] as String,
      pdfOriginalUrl: json['pdf_url'] as String,
      pdfMd5Hash: json['pdf_md5_hash'] as String,
      pdfVersion: (json['pdf_version'] as num).toInt(),
      imageVersion: (json['image_version'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$PdfImplToJson(_$PdfImpl instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'share_text': instance.shareText,
      'thumbnail_url': instance.thumbnailUrl,
      'thumbnail_md5_hash': instance.thumbnailMd5Hash,
      'pdf_url': instance.pdfOriginalUrl,
      'pdf_md5_hash': instance.pdfMd5Hash,
      'pdf_version': instance.pdfVersion,
      'image_version': instance.imageVersion,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$UnitToSubTopicMappingImpl _$$UnitToSubTopicMappingImplFromJson(
        Map<String, dynamic> json) =>
    _$UnitToSubTopicMappingImpl(
      unitId: (json['unit_id'] as num).toInt(),
      subTopicId: (json['sub_topic_id'] as num).toInt(),
      unitType: $enumDecode(_$UnitTypeEnumMap, json['unit_type'],
          unknownValue: UnitType.unknown),
      sequence: (json['sequence'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$UnitToSubTopicMappingImplToJson(
        _$UnitToSubTopicMappingImpl instance) =>
    <String, dynamic>{
      'unit_id': instance.unitId,
      'sub_topic_id': instance.subTopicId,
      'unit_type': _$UnitTypeEnumMap[instance.unitType]!,
      'sequence': instance.sequence,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

const _$UnitTypeEnumMap = {
  UnitType.content: 1,
  UnitType.quiz: 2,
  UnitType.feedback: 3,
  UnitType.scorm: 4,
  UnitType.subtopicEnd: 100,
  UnitType.unknown: -1,
};

_$ContentToUnitMappingImpl _$$ContentToUnitMappingImplFromJson(
        Map<String, dynamic> json) =>
    _$ContentToUnitMappingImpl(
      contentId: (json['content_id'] as num).toInt(),
      contentType: $enumDecode(_$ContentTypeEnumMap, json['content_type'],
          unknownValue: ContentType.unknown),
      unitId: (json['unit_id'] as num).toInt(),
      sequence: (json['sequence'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$ContentToUnitMappingImplToJson(
        _$ContentToUnitMappingImpl instance) =>
    <String, dynamic>{
      'content_id': instance.contentId,
      'content_type': _$ContentTypeEnumMap[instance.contentType]!,
      'unit_id': instance.unitId,
      'sequence': instance.sequence,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

const _$ContentTypeEnumMap = {
  ContentType.poster: 1,
  ContentType.pdf: 2,
  ContentType.video: 3,
  ContentType.activeContent: 4,
  ContentType.webLink: 5,
  ContentType.gif: 6,
  ContentType.unknown: -1,
};

_$SubTopicToTopicMappingImpl _$$SubTopicToTopicMappingImplFromJson(
        Map<String, dynamic> json) =>
    _$SubTopicToTopicMappingImpl(
      subTopicId: (json['sub_topic_id'] as num).toInt(),
      topicId: (json['topic_id'] as num).toInt(),
      isLocked: _fromIntToBool((json['locked'] as num?)?.toInt()),
      isReplayable: _fromIntToBool((json['replay'] as num?)?.toInt()),
      sequence: (json['sequence'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$SubTopicToTopicMappingImplToJson(
        _$SubTopicToTopicMappingImpl instance) =>
    <String, dynamic>{
      'sub_topic_id': instance.subTopicId,
      'topic_id': instance.topicId,
      'locked': _toBool(instance.isLocked),
      'replay': _toBool(instance.isReplayable),
      'sequence': instance.sequence,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$TopicToCourseMappingImpl _$$TopicToCourseMappingImplFromJson(
        Map<String, dynamic> json) =>
    _$TopicToCourseMappingImpl(
      topicId: (json['topic_id'] as num).toInt(),
      courseId: (json['course_id'] as num).toInt(),
      sequence: (json['sequence'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$TopicToCourseMappingImplToJson(
        _$TopicToCourseMappingImpl instance) =>
    <String, dynamic>{
      'topic_id': instance.topicId,
      'course_id': instance.courseId,
      'sequence': instance.sequence,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$VideoImpl _$$VideoImplFromJson(Map<String, dynamic> json) => _$VideoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      videoData: _videoDataFromJson(json['url'] as String),
    );

Map<String, dynamic> _$$VideoImplToJson(_$VideoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'url': _videoDataToJson(instance.videoData),
    };

_$VideoDataImpl _$$VideoDataImplFromJson(Map<String, dynamic> json) =>
    _$VideoDataImpl(
      url: json['topVideo'] as String,
      heading: json['heading'] as String?,
      paragraph: json['paragraph'] as String?,
      thumbnailUrl: json['topImage'] as String?,
      thumbnailUrlSelected: json['topImage_url_selected'] as bool?,
    );

Map<String, dynamic> _$$VideoDataImplToJson(_$VideoDataImpl instance) =>
    <String, dynamic>{
      'topVideo': instance.url,
      'heading': instance.heading,
      'paragraph': instance.paragraph,
      'topImage': instance.thumbnailUrl,
      'topImage_url_selected': instance.thumbnailUrlSelected,
    };

_$QuizQuestionImpl _$$QuizQuestionImplFromJson(Map<String, dynamic> json) =>
    _$QuizQuestionImpl(
      id: (json['id_meta_quiz_questions'] as num).toInt(),
      questionId: (json['question_id'] as num).toInt(),
      quizId: (json['quiz_id'] as num).toInt(),
      languageId: (json['id_language'] as num).toInt(),
      question: json['question'] as String,
      shortQuestion: json['short_question'] as String,
      answerId: (json['answer'] as num).toInt(),
      answerLine: json['answer_line'] as String,
      explanation: json['explanation'] as String,
      options: _questionOptionFromJson(json['choices'] as String?),
      choiceType: (json['choice_type'] as num).toInt(),
      imageUrl: json['image_url'] as String,
      selectCount: (json['select_count'] as num).toInt(),
      bucket1Text: json['bucket_1_text'] as String,
      bucket2Text: json['bucket_2_text'] as String,
      contribution: (json['contribution'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$QuizQuestionImplToJson(_$QuizQuestionImpl instance) =>
    <String, dynamic>{
      'id_meta_quiz_questions': instance.id,
      'question_id': instance.questionId,
      'quiz_id': instance.quizId,
      'id_language': instance.languageId,
      'question': instance.question,
      'short_question': instance.shortQuestion,
      'answer': instance.answerId,
      'answer_line': instance.answerLine,
      'explanation': instance.explanation,
      'choices': _questionOptionToJson(instance.options),
      'choice_type': instance.choiceType,
      'image_url': instance.imageUrl,
      'select_count': instance.selectCount,
      'bucket_1_text': instance.bucket1Text,
      'bucket_2_text': instance.bucket2Text,
      'contribution': instance.contribution,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$QuizUnitImpl _$$QuizUnitImplFromJson(Map<String, dynamic> json) =>
    _$QuizUnitImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      quizType: $enumDecode(_$QuizTypeEnumMap, json['quiz_type'],
          unknownValue: QuizType.unknown),
      description: json['description'] as String,
      questionJson: json['question_json'] as String,
      jsonUpdatedFlag:
          _fromIntToBool((json['json_updated_flag'] as num?)?.toInt()),
      contribution: (json['contribution'] as num).toInt(),
      url: json['url'] as String,
      jsonUrlVersion: (json['json_url_version'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      questionTopic: json['question_topic'] as String,
      videoUrl: json['video_url'] as String,
      intro: json['intro'] as String,
      introHeading: json['intro_heading'] as String,
      passage: json['passage'] as String,
      quizRandomizationEnabled:
          json['is_randomization_enabled'] as bool? ?? false,
      randomizationAllAttempts:
          json['randomize_all_attempts'] as bool? ?? false,
      randomQuestionLimit: (json['random_questions_limit'] as num).toInt(),
    );

Map<String, dynamic> _$$QuizUnitImplToJson(_$QuizUnitImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quiz_type': _$QuizTypeEnumMap[instance.quizType]!,
      'description': instance.description,
      'question_json': instance.questionJson,
      'json_updated_flag': _toBool(instance.jsonUpdatedFlag),
      'contribution': instance.contribution,
      'url': instance.url,
      'json_url_version': instance.jsonUrlVersion,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'question_topic': instance.questionTopic,
      'video_url': instance.videoUrl,
      'intro': instance.intro,
      'intro_heading': instance.introHeading,
      'passage': instance.passage,
      'is_randomization_enabled': instance.quizRandomizationEnabled,
      'randomize_all_attempts': instance.randomizationAllAttempts,
      'random_questions_limit': instance.randomQuestionLimit,
    };

const _$QuizTypeEnumMap = {
  QuizType.learningQuiz: 1,
  QuizType.taskQuiz: 18,
  QuizType.basketBallQuiz: 20,
  QuizType.carQuiz: 21,
  QuizType.gameQuiz: 22,
  QuizType.unknown: -1,
};

_$CourseImpl _$$CourseImplFromJson(Map<String, dynamic> json) => _$CourseImpl(
      id: (json['id'] as num).toInt(),
      doesCourseHaveCertificate:
          _fromIntToBool((json['is_certificate_active'] as num?)?.toInt()),
      certificateId: (json['certificate_id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String,
      description: json['description'] as String,
      imageName: json['image_name'] as String,
      courseTypeId: (json['course_type'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      islocked: _fromIntToBool((json['locked'] as num?)?.toInt()),
      sequence: (json['sequence'] as num).toInt(),
    );

Map<String, dynamic> _$$CourseImplToJson(_$CourseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'is_certificate_active': _toBool(instance.doesCourseHaveCertificate),
      'certificate_id': instance.certificateId,
      'name': instance.name,
      'description': instance.description,
      'image_name': instance.imageName,
      'course_type': instance.courseTypeId,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'locked': _toBool(instance.islocked),
      'sequence': instance.sequence,
    };

_$SubTopicImpl _$$SubTopicImplFromJson(Map<String, dynamic> json) =>
    _$SubTopicImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['image_name'] as String,
      imageVersion: (json['image_version'] as num).toInt(),
      showExplanationType: $enumDecodeNullable(
              _$ShowExplanationTypeEnumMap, json['show_explanation'],
              unknownValue: ShowExplanationType.donotShowExplanation) ??
          ShowExplanationType.donotShowExplanation,
      showAnswerType: $enumDecodeNullable(
              _$ShowAnswerTypeEnumMap, json['answer_result'],
              unknownValue: ShowAnswerType.donotShowAnswer) ??
          ShowAnswerType.donotShowAnswer,
      passPercentage: (json['pass_percentage'] as num?)?.toInt() ?? 0,
      isPassFailedEnabled: json['pass_failed_enabled'] == null
          ? false
          : _fromIntToBool((json['pass_failed_enabled'] as num?)?.toInt()),
      shouldShowScore: json['show_score'] == null
          ? true
          : _fromIntToBool((json['show_score'] as num?)?.toInt()),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      styleId: (json['style_id'] as num).toInt(),
      replayType: $enumDecodeNullable(_$ReplayTypeEnumMap, json['replay_type'],
              unknownValue: ReplayType.infinite) ??
          ReplayType.infinite,
      noOfReplays: (json['no_of_replays'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SubTopicImplToJson(_$SubTopicImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'image_name': instance.imageUrl,
      'image_version': instance.imageVersion,
      'show_explanation':
          _$ShowExplanationTypeEnumMap[instance.showExplanationType]!,
      'answer_result': _$ShowAnswerTypeEnumMap[instance.showAnswerType]!,
      'pass_percentage': instance.passPercentage,
      'pass_failed_enabled': _toBool(instance.isPassFailedEnabled),
      'show_score': _toBool(instance.shouldShowScore),
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'style_id': instance.styleId,
      'replay_type': _$ReplayTypeEnumMap[instance.replayType]!,
      'no_of_replays': instance.noOfReplays,
    };

const _$ShowExplanationTypeEnumMap = {
  ShowExplanationType.donotShowExplanation: 0,
  ShowExplanationType.showExplanationForIncorrectAnswer: 1,
  ShowExplanationType.showExplanationForCorrectAnswer: 2,
  ShowExplanationType.showExplanationForAnyAnswer: 3,
};

const _$ShowAnswerTypeEnumMap = {
  ShowAnswerType.donotShowAnswer: 0,
  ShowAnswerType.showCorrectAnswerOnly: 1,
  ShowAnswerType.showAnyAnswer: 2,
  ShowAnswerType.showWrongAnswerOnly: 3,
};

const _$ReplayTypeEnumMap = {
  ReplayType.infinite: 0,
  ReplayType.finite: 1,
};

_$TopicImpl _$$TopicImplFromJson(Map<String, dynamic> json) => _$TopicImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      shouldShowName: _fromIntToBool((json['show_name'] as num?)?.toInt()),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$TopicImplToJson(_$TopicImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'show_name': _toBool(instance.shouldShowName),
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$PosterImpl _$$PosterImplFromJson(Map<String, dynamic> json) => _$PosterImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      isDownloadable:
          _fromIntToBool((json['is_downloadable'] as num?)?.toInt()),
      display: (json['display'] as num).toInt(),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
      imageUrl: json['image_url'] as String,
      imageMd5Hash: json['image_md5_hash'] as String,
      imageVersion: (json['image_version'] as num).toInt(),
      voiceOriginalUrl: json['voice_url'] as String?,
      voiceVersion: (json['voice_version'] as num).toInt(),
    );

Map<String, dynamic> _$$PosterImplToJson(_$PosterImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'is_downloadable': _toBool(instance.isDownloadable),
      'display': instance.display,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
      'image_url': instance.imageUrl,
      'image_md5_hash': instance.imageMd5Hash,
      'image_version': instance.imageVersion,
      'voice_url': instance.voiceOriginalUrl,
      'voice_version': instance.voiceVersion,
    };

_$FeedbackFormImpl _$$FeedbackFormImplFromJson(Map<String, dynamic> json) =>
    _$FeedbackFormImpl(
      id: (json['id_feedback_form'] as num).toInt(),
      name: json['name'] as String,
      formHeader: json['form_header'] as String,
      formDescription: json['form_description'] as String,
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$FeedbackFormImplToJson(_$FeedbackFormImpl instance) =>
    <String, dynamic>{
      'id_feedback_form': instance.id,
      'name': instance.name,
      'form_header': instance.formHeader,
      'form_description': instance.formDescription,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$FeedbackQuestionImpl _$$FeedbackQuestionImplFromJson(
        Map<String, dynamic> json) =>
    _$FeedbackQuestionImpl(
      id: (json['question_id'] as num).toInt(),
      idFeedbackForm: (json['id_feedback_form'] as num).toInt(),
      idLanguage: (json['id_language'] as num).toInt(),
      question: json['question'] as String,
      options: _questionOptionFromJson(json['options'] as String?),
      questionType: $enumDecode(
          _$FeedbackQuestionTypeEnumMap, json['question_type'],
          unknownValue: FeedbackQuestionType.text),
      isMandatory: _fromIntToBool((json['is_mandatory'] as num?)?.toInt()),
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$FeedbackQuestionImplToJson(
        _$FeedbackQuestionImpl instance) =>
    <String, dynamic>{
      'question_id': instance.id,
      'id_feedback_form': instance.idFeedbackForm,
      'id_language': instance.idLanguage,
      'question': instance.question,
      'options': _questionOptionToJson(instance.options),
      'question_type': _$FeedbackQuestionTypeEnumMap[instance.questionType]!,
      'is_mandatory': _toBool(instance.isMandatory),
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

const _$FeedbackQuestionTypeEnumMap = {
  FeedbackQuestionType.mcq: 1,
  FeedbackQuestionType.rating: 2,
  FeedbackQuestionType.text: 3,
};

_$ScormUnitImpl _$$ScormUnitImplFromJson(Map<String, dynamic> json) =>
    _$ScormUnitImpl(
      id: (json['scorm_unit_id'] as num).toInt(),
      title: json['scorm_title'] as String,
      createdAt: _fromTimestamp(json['created_at'] as String?),
      updatedAt: _fromTimestamp(json['updated_at'] as String?),
    );

Map<String, dynamic> _$$ScormUnitImplToJson(_$ScormUnitImpl instance) =>
    <String, dynamic>{
      'scorm_unit_id': instance.id,
      'scorm_title': instance.title,
      'created_at': _toTimestamp(instance.createdAt),
      'updated_at': _toTimestamp(instance.updatedAt),
    };

_$QuestionOptionImpl _$$QuestionOptionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionOptionImpl(
      id: (json['index'] as num?)?.toInt() ?? 0,
      optionText: json['option'] as String,
    );

Map<String, dynamic> _$$QuestionOptionImplToJson(
        _$QuestionOptionImpl instance) =>
    <String, dynamic>{
      'index': instance.id,
      'option': instance.optionText,
    };

_$CertificateTemplateImpl _$$CertificateTemplateImplFromJson(
        Map<String, dynamic> json) =>
    _$CertificateTemplateImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      shareText: json['share_text'] as String?,
      imageUrl: json['image_url'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );

Map<String, dynamic> _$$CertificateTemplateImplToJson(
        _$CertificateTemplateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'share_text': instance.shareText,
      'image_url': instance.imageUrl,
      'width': instance.width,
      'height': instance.height,
    };

_$CertificateTextElementsImpl _$$CertificateTextElementsImplFromJson(
        Map<String, dynamic> json) =>
    _$CertificateTextElementsImpl(
      id: (json['id'] as num).toInt(),
      certificateID: (json['certificate_id'] as num).toInt(),
      defaultText: json['default_value'] as String,
      topMargin: (json['top_margin'] as num).toInt(),
      leftMargin: (json['left_margin'] as num).toInt(),
      rightMargin: (json['right_margin'] as num).toInt(),
      textAlignment: json['text_alignment'] as String,
      fontFamily: json['font_family'] as String,
      fontSize: (json['font_size'] as num).toInt(),
      fontColor: json['font_color'] as String,
      fontStyle: json['font_style'] as String,
      fontWeight: json['font_weight'] as String,
    );

Map<String, dynamic> _$$CertificateTextElementsImplToJson(
        _$CertificateTextElementsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'certificate_id': instance.certificateID,
      'default_value': instance.defaultText,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'right_margin': instance.rightMargin,
      'text_alignment': instance.textAlignment,
      'font_family': instance.fontFamily,
      'font_size': instance.fontSize,
      'font_color': instance.fontColor,
      'font_style': instance.fontStyle,
      'font_weight': instance.fontWeight,
    };

_$CertificateImageElementsImpl _$$CertificateImageElementsImplFromJson(
        Map<String, dynamic> json) =>
    _$CertificateImageElementsImpl(
      id: (json['id'] as num).toInt(),
      certificateID: (json['certificate_id'] as num).toInt(),
      topMargin: (json['top_margin'] as num).toInt(),
      leftMargin: (json['left_margin'] as num).toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      shape: json['shape'] as String,
      aspectRatio: (json['keep_aspect_ratio'] as num).toInt(),
      showProfileImage:
          _fromIntToBool((json['profile_image'] as num?)?.toInt()),
    );

Map<String, dynamic> _$$CertificateImageElementsImplToJson(
        _$CertificateImageElementsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'certificate_id': instance.certificateID,
      'top_margin': instance.topMargin,
      'left_margin': instance.leftMargin,
      'width': instance.width,
      'height': instance.height,
      'shape': instance.shape,
      'keep_aspect_ratio': instance.aspectRatio,
      'profile_image': _toBool(instance.showProfileImage),
    };
