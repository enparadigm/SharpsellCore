// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meta_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MetaData _$MetaDataFromJson(Map<String, dynamic> json) {
  return _MetaData.fromJson(json);
}

/// @nodoc
mixin _$MetaData {
  @JsonKey(name: "batches")
  List<Batch> get batches => throw _privateConstructorUsedError;
  @JsonKey(name: "course_sequence")
  List<int> get courseSequence => throw _privateConstructorUsedError;
  @JsonKey(name: "courses_locked")
  List<int> get lockedCourses => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopics_locked")
  List<int> get lockedSubtopics => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopics_unreplay")
  List<int> get subtopicsWithoutReplayOption =>
      throw _privateConstructorUsedError; //expected single object in array, company wise single template
  @JsonKey(name: "company_certificate_templates")
  List<CertificateTemplate> get certificateTemplate =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "company_certificate_text_elements")
  List<CertificateTextElements> get certificateTextElements =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "company_certificate_image_elements")
  List<CertificateImageElements> get certificateImageElements =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "course_dependent")
  List<CourseDependent> get courseDependents =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "topic_dependent")
  List<TopicDependent> get topicDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopic_dependent")
  List<SubTopicDependent> get subTopicDependent =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "category_wise_course_sequence")
  Map<String, List<int>> get categoryWiseCourseSequence =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "course_type_sequence")
  List<int> get course_type_sequence => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MetaDataCopyWith<MetaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaDataCopyWith<$Res> {
  factory $MetaDataCopyWith(MetaData value, $Res Function(MetaData) then) =
      _$MetaDataCopyWithImpl<$Res, MetaData>;
  @useResult
  $Res call(
      {@JsonKey(name: "batches") List<Batch> batches,
      @JsonKey(name: "course_sequence") List<int> courseSequence,
      @JsonKey(name: "courses_locked") List<int> lockedCourses,
      @JsonKey(name: "subtopics_locked") List<int> lockedSubtopics,
      @JsonKey(name: "subtopics_unreplay")
      List<int> subtopicsWithoutReplayOption,
      @JsonKey(name: "company_certificate_templates")
      List<CertificateTemplate> certificateTemplate,
      @JsonKey(name: "company_certificate_text_elements")
      List<CertificateTextElements> certificateTextElements,
      @JsonKey(name: "company_certificate_image_elements")
      List<CertificateImageElements> certificateImageElements,
      @JsonKey(name: "course_dependent") List<CourseDependent> courseDependents,
      @JsonKey(name: "topic_dependent") List<TopicDependent> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      List<SubTopicDependent> subTopicDependent,
      @JsonKey(name: "category_wise_course_sequence")
      Map<String, List<int>> categoryWiseCourseSequence,
      @JsonKey(name: "course_type_sequence") List<int> course_type_sequence});
}

/// @nodoc
class _$MetaDataCopyWithImpl<$Res, $Val extends MetaData>
    implements $MetaDataCopyWith<$Res> {
  _$MetaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batches = null,
    Object? courseSequence = null,
    Object? lockedCourses = null,
    Object? lockedSubtopics = null,
    Object? subtopicsWithoutReplayOption = null,
    Object? certificateTemplate = null,
    Object? certificateTextElements = null,
    Object? certificateImageElements = null,
    Object? courseDependents = null,
    Object? topicDependent = null,
    Object? subTopicDependent = null,
    Object? categoryWiseCourseSequence = null,
    Object? course_type_sequence = null,
  }) {
    return _then(_value.copyWith(
      batches: null == batches
          ? _value.batches
          : batches // ignore: cast_nullable_to_non_nullable
              as List<Batch>,
      courseSequence: null == courseSequence
          ? _value.courseSequence
          : courseSequence // ignore: cast_nullable_to_non_nullable
              as List<int>,
      lockedCourses: null == lockedCourses
          ? _value.lockedCourses
          : lockedCourses // ignore: cast_nullable_to_non_nullable
              as List<int>,
      lockedSubtopics: null == lockedSubtopics
          ? _value.lockedSubtopics
          : lockedSubtopics // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicsWithoutReplayOption: null == subtopicsWithoutReplayOption
          ? _value.subtopicsWithoutReplayOption
          : subtopicsWithoutReplayOption // ignore: cast_nullable_to_non_nullable
              as List<int>,
      certificateTemplate: null == certificateTemplate
          ? _value.certificateTemplate
          : certificateTemplate // ignore: cast_nullable_to_non_nullable
              as List<CertificateTemplate>,
      certificateTextElements: null == certificateTextElements
          ? _value.certificateTextElements
          : certificateTextElements // ignore: cast_nullable_to_non_nullable
              as List<CertificateTextElements>,
      certificateImageElements: null == certificateImageElements
          ? _value.certificateImageElements
          : certificateImageElements // ignore: cast_nullable_to_non_nullable
              as List<CertificateImageElements>,
      courseDependents: null == courseDependents
          ? _value.courseDependents
          : courseDependents // ignore: cast_nullable_to_non_nullable
              as List<CourseDependent>,
      topicDependent: null == topicDependent
          ? _value.topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<TopicDependent>,
      subTopicDependent: null == subTopicDependent
          ? _value.subTopicDependent
          : subTopicDependent // ignore: cast_nullable_to_non_nullable
              as List<SubTopicDependent>,
      categoryWiseCourseSequence: null == categoryWiseCourseSequence
          ? _value.categoryWiseCourseSequence
          : categoryWiseCourseSequence // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      course_type_sequence: null == course_type_sequence
          ? _value.course_type_sequence
          : course_type_sequence // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaDataImplCopyWith<$Res>
    implements $MetaDataCopyWith<$Res> {
  factory _$$MetaDataImplCopyWith(
          _$MetaDataImpl value, $Res Function(_$MetaDataImpl) then) =
      __$$MetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "batches") List<Batch> batches,
      @JsonKey(name: "course_sequence") List<int> courseSequence,
      @JsonKey(name: "courses_locked") List<int> lockedCourses,
      @JsonKey(name: "subtopics_locked") List<int> lockedSubtopics,
      @JsonKey(name: "subtopics_unreplay")
      List<int> subtopicsWithoutReplayOption,
      @JsonKey(name: "company_certificate_templates")
      List<CertificateTemplate> certificateTemplate,
      @JsonKey(name: "company_certificate_text_elements")
      List<CertificateTextElements> certificateTextElements,
      @JsonKey(name: "company_certificate_image_elements")
      List<CertificateImageElements> certificateImageElements,
      @JsonKey(name: "course_dependent") List<CourseDependent> courseDependents,
      @JsonKey(name: "topic_dependent") List<TopicDependent> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      List<SubTopicDependent> subTopicDependent,
      @JsonKey(name: "category_wise_course_sequence")
      Map<String, List<int>> categoryWiseCourseSequence,
      @JsonKey(name: "course_type_sequence") List<int> course_type_sequence});
}

/// @nodoc
class __$$MetaDataImplCopyWithImpl<$Res>
    extends _$MetaDataCopyWithImpl<$Res, _$MetaDataImpl>
    implements _$$MetaDataImplCopyWith<$Res> {
  __$$MetaDataImplCopyWithImpl(
      _$MetaDataImpl _value, $Res Function(_$MetaDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batches = null,
    Object? courseSequence = null,
    Object? lockedCourses = null,
    Object? lockedSubtopics = null,
    Object? subtopicsWithoutReplayOption = null,
    Object? certificateTemplate = null,
    Object? certificateTextElements = null,
    Object? certificateImageElements = null,
    Object? courseDependents = null,
    Object? topicDependent = null,
    Object? subTopicDependent = null,
    Object? categoryWiseCourseSequence = null,
    Object? course_type_sequence = null,
  }) {
    return _then(_$MetaDataImpl(
      batches: null == batches
          ? _value._batches
          : batches // ignore: cast_nullable_to_non_nullable
              as List<Batch>,
      courseSequence: null == courseSequence
          ? _value._courseSequence
          : courseSequence // ignore: cast_nullable_to_non_nullable
              as List<int>,
      lockedCourses: null == lockedCourses
          ? _value._lockedCourses
          : lockedCourses // ignore: cast_nullable_to_non_nullable
              as List<int>,
      lockedSubtopics: null == lockedSubtopics
          ? _value._lockedSubtopics
          : lockedSubtopics // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicsWithoutReplayOption: null == subtopicsWithoutReplayOption
          ? _value._subtopicsWithoutReplayOption
          : subtopicsWithoutReplayOption // ignore: cast_nullable_to_non_nullable
              as List<int>,
      certificateTemplate: null == certificateTemplate
          ? _value._certificateTemplate
          : certificateTemplate // ignore: cast_nullable_to_non_nullable
              as List<CertificateTemplate>,
      certificateTextElements: null == certificateTextElements
          ? _value._certificateTextElements
          : certificateTextElements // ignore: cast_nullable_to_non_nullable
              as List<CertificateTextElements>,
      certificateImageElements: null == certificateImageElements
          ? _value._certificateImageElements
          : certificateImageElements // ignore: cast_nullable_to_non_nullable
              as List<CertificateImageElements>,
      courseDependents: null == courseDependents
          ? _value._courseDependents
          : courseDependents // ignore: cast_nullable_to_non_nullable
              as List<CourseDependent>,
      topicDependent: null == topicDependent
          ? _value._topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<TopicDependent>,
      subTopicDependent: null == subTopicDependent
          ? _value._subTopicDependent
          : subTopicDependent // ignore: cast_nullable_to_non_nullable
              as List<SubTopicDependent>,
      categoryWiseCourseSequence: null == categoryWiseCourseSequence
          ? _value._categoryWiseCourseSequence
          : categoryWiseCourseSequence // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      course_type_sequence: null == course_type_sequence
          ? _value._course_type_sequence
          : course_type_sequence // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetaDataImpl implements _MetaData {
  _$MetaDataImpl(
      {@JsonKey(name: "batches") required final List<Batch> batches,
      @JsonKey(name: "course_sequence") required final List<int> courseSequence,
      @JsonKey(name: "courses_locked") required final List<int> lockedCourses,
      @JsonKey(name: "subtopics_locked")
      required final List<int> lockedSubtopics,
      @JsonKey(name: "subtopics_unreplay")
      required final List<int> subtopicsWithoutReplayOption,
      @JsonKey(name: "company_certificate_templates")
      required final List<CertificateTemplate> certificateTemplate,
      @JsonKey(name: "company_certificate_text_elements")
      required final List<CertificateTextElements> certificateTextElements,
      @JsonKey(name: "company_certificate_image_elements")
      required final List<CertificateImageElements> certificateImageElements,
      @JsonKey(name: "course_dependent")
      required final List<CourseDependent> courseDependents,
      @JsonKey(name: "topic_dependent")
      required final List<TopicDependent> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<SubTopicDependent> subTopicDependent,
      @JsonKey(name: "category_wise_course_sequence")
      required final Map<String, List<int>> categoryWiseCourseSequence,
      @JsonKey(name: "course_type_sequence")
      required final List<int> course_type_sequence})
      : _batches = batches,
        _courseSequence = courseSequence,
        _lockedCourses = lockedCourses,
        _lockedSubtopics = lockedSubtopics,
        _subtopicsWithoutReplayOption = subtopicsWithoutReplayOption,
        _certificateTemplate = certificateTemplate,
        _certificateTextElements = certificateTextElements,
        _certificateImageElements = certificateImageElements,
        _courseDependents = courseDependents,
        _topicDependent = topicDependent,
        _subTopicDependent = subTopicDependent,
        _categoryWiseCourseSequence = categoryWiseCourseSequence,
        _course_type_sequence = course_type_sequence;

  factory _$MetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaDataImplFromJson(json);

  final List<Batch> _batches;
  @override
  @JsonKey(name: "batches")
  List<Batch> get batches {
    if (_batches is EqualUnmodifiableListView) return _batches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_batches);
  }

  final List<int> _courseSequence;
  @override
  @JsonKey(name: "course_sequence")
  List<int> get courseSequence {
    if (_courseSequence is EqualUnmodifiableListView) return _courseSequence;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseSequence);
  }

  final List<int> _lockedCourses;
  @override
  @JsonKey(name: "courses_locked")
  List<int> get lockedCourses {
    if (_lockedCourses is EqualUnmodifiableListView) return _lockedCourses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lockedCourses);
  }

  final List<int> _lockedSubtopics;
  @override
  @JsonKey(name: "subtopics_locked")
  List<int> get lockedSubtopics {
    if (_lockedSubtopics is EqualUnmodifiableListView) return _lockedSubtopics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lockedSubtopics);
  }

  final List<int> _subtopicsWithoutReplayOption;
  @override
  @JsonKey(name: "subtopics_unreplay")
  List<int> get subtopicsWithoutReplayOption {
    if (_subtopicsWithoutReplayOption is EqualUnmodifiableListView)
      return _subtopicsWithoutReplayOption;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subtopicsWithoutReplayOption);
  }

//expected single object in array, company wise single template
  final List<CertificateTemplate> _certificateTemplate;
//expected single object in array, company wise single template
  @override
  @JsonKey(name: "company_certificate_templates")
  List<CertificateTemplate> get certificateTemplate {
    if (_certificateTemplate is EqualUnmodifiableListView)
      return _certificateTemplate;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_certificateTemplate);
  }

  final List<CertificateTextElements> _certificateTextElements;
  @override
  @JsonKey(name: "company_certificate_text_elements")
  List<CertificateTextElements> get certificateTextElements {
    if (_certificateTextElements is EqualUnmodifiableListView)
      return _certificateTextElements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_certificateTextElements);
  }

  final List<CertificateImageElements> _certificateImageElements;
  @override
  @JsonKey(name: "company_certificate_image_elements")
  List<CertificateImageElements> get certificateImageElements {
    if (_certificateImageElements is EqualUnmodifiableListView)
      return _certificateImageElements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_certificateImageElements);
  }

  final List<CourseDependent> _courseDependents;
  @override
  @JsonKey(name: "course_dependent")
  List<CourseDependent> get courseDependents {
    if (_courseDependents is EqualUnmodifiableListView)
      return _courseDependents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseDependents);
  }

  final List<TopicDependent> _topicDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<TopicDependent> get topicDependent {
    if (_topicDependent is EqualUnmodifiableListView) return _topicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topicDependent);
  }

  final List<SubTopicDependent> _subTopicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<SubTopicDependent> get subTopicDependent {
    if (_subTopicDependent is EqualUnmodifiableListView)
      return _subTopicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subTopicDependent);
  }

  final Map<String, List<int>> _categoryWiseCourseSequence;
  @override
  @JsonKey(name: "category_wise_course_sequence")
  Map<String, List<int>> get categoryWiseCourseSequence {
    if (_categoryWiseCourseSequence is EqualUnmodifiableMapView)
      return _categoryWiseCourseSequence;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categoryWiseCourseSequence);
  }

  final List<int> _course_type_sequence;
  @override
  @JsonKey(name: "course_type_sequence")
  List<int> get course_type_sequence {
    if (_course_type_sequence is EqualUnmodifiableListView)
      return _course_type_sequence;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_course_type_sequence);
  }

  @override
  String toString() {
    return 'MetaData(batches: $batches, courseSequence: $courseSequence, lockedCourses: $lockedCourses, lockedSubtopics: $lockedSubtopics, subtopicsWithoutReplayOption: $subtopicsWithoutReplayOption, certificateTemplate: $certificateTemplate, certificateTextElements: $certificateTextElements, certificateImageElements: $certificateImageElements, courseDependents: $courseDependents, topicDependent: $topicDependent, subTopicDependent: $subTopicDependent, categoryWiseCourseSequence: $categoryWiseCourseSequence, course_type_sequence: $course_type_sequence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaDataImpl &&
            const DeepCollectionEquality().equals(other._batches, _batches) &&
            const DeepCollectionEquality()
                .equals(other._courseSequence, _courseSequence) &&
            const DeepCollectionEquality()
                .equals(other._lockedCourses, _lockedCourses) &&
            const DeepCollectionEquality()
                .equals(other._lockedSubtopics, _lockedSubtopics) &&
            const DeepCollectionEquality().equals(
                other._subtopicsWithoutReplayOption,
                _subtopicsWithoutReplayOption) &&
            const DeepCollectionEquality()
                .equals(other._certificateTemplate, _certificateTemplate) &&
            const DeepCollectionEquality().equals(
                other._certificateTextElements, _certificateTextElements) &&
            const DeepCollectionEquality().equals(
                other._certificateImageElements, _certificateImageElements) &&
            const DeepCollectionEquality()
                .equals(other._courseDependents, _courseDependents) &&
            const DeepCollectionEquality()
                .equals(other._topicDependent, _topicDependent) &&
            const DeepCollectionEquality()
                .equals(other._subTopicDependent, _subTopicDependent) &&
            const DeepCollectionEquality().equals(
                other._categoryWiseCourseSequence,
                _categoryWiseCourseSequence) &&
            const DeepCollectionEquality()
                .equals(other._course_type_sequence, _course_type_sequence));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_batches),
      const DeepCollectionEquality().hash(_courseSequence),
      const DeepCollectionEquality().hash(_lockedCourses),
      const DeepCollectionEquality().hash(_lockedSubtopics),
      const DeepCollectionEquality().hash(_subtopicsWithoutReplayOption),
      const DeepCollectionEquality().hash(_certificateTemplate),
      const DeepCollectionEquality().hash(_certificateTextElements),
      const DeepCollectionEquality().hash(_certificateImageElements),
      const DeepCollectionEquality().hash(_courseDependents),
      const DeepCollectionEquality().hash(_topicDependent),
      const DeepCollectionEquality().hash(_subTopicDependent),
      const DeepCollectionEquality().hash(_categoryWiseCourseSequence),
      const DeepCollectionEquality().hash(_course_type_sequence));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaDataImplCopyWith<_$MetaDataImpl> get copyWith =>
      __$$MetaDataImplCopyWithImpl<_$MetaDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaDataImplToJson(
      this,
    );
  }
}

abstract class _MetaData implements MetaData {
  factory _MetaData(
      {@JsonKey(name: "batches") required final List<Batch> batches,
      @JsonKey(name: "course_sequence") required final List<int> courseSequence,
      @JsonKey(name: "courses_locked") required final List<int> lockedCourses,
      @JsonKey(name: "subtopics_locked")
      required final List<int> lockedSubtopics,
      @JsonKey(name: "subtopics_unreplay")
      required final List<int> subtopicsWithoutReplayOption,
      @JsonKey(name: "company_certificate_templates")
      required final List<CertificateTemplate> certificateTemplate,
      @JsonKey(name: "company_certificate_text_elements")
      required final List<CertificateTextElements> certificateTextElements,
      @JsonKey(name: "company_certificate_image_elements")
      required final List<CertificateImageElements> certificateImageElements,
      @JsonKey(name: "course_dependent")
      required final List<CourseDependent> courseDependents,
      @JsonKey(name: "topic_dependent")
      required final List<TopicDependent> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<SubTopicDependent> subTopicDependent,
      @JsonKey(name: "category_wise_course_sequence")
      required final Map<String, List<int>> categoryWiseCourseSequence,
      @JsonKey(name: "course_type_sequence")
      required final List<int> course_type_sequence}) = _$MetaDataImpl;

  factory _MetaData.fromJson(Map<String, dynamic> json) =
      _$MetaDataImpl.fromJson;

  @override
  @JsonKey(name: "batches")
  List<Batch> get batches;
  @override
  @JsonKey(name: "course_sequence")
  List<int> get courseSequence;
  @override
  @JsonKey(name: "courses_locked")
  List<int> get lockedCourses;
  @override
  @JsonKey(name: "subtopics_locked")
  List<int> get lockedSubtopics;
  @override
  @JsonKey(name: "subtopics_unreplay")
  List<int> get subtopicsWithoutReplayOption;
  @override //expected single object in array, company wise single template
  @JsonKey(name: "company_certificate_templates")
  List<CertificateTemplate> get certificateTemplate;
  @override
  @JsonKey(name: "company_certificate_text_elements")
  List<CertificateTextElements> get certificateTextElements;
  @override
  @JsonKey(name: "company_certificate_image_elements")
  List<CertificateImageElements> get certificateImageElements;
  @override
  @JsonKey(name: "course_dependent")
  List<CourseDependent> get courseDependents;
  @override
  @JsonKey(name: "topic_dependent")
  List<TopicDependent> get topicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<SubTopicDependent> get subTopicDependent;
  @override
  @JsonKey(name: "category_wise_course_sequence")
  Map<String, List<int>> get categoryWiseCourseSequence;
  @override
  @JsonKey(name: "course_type_sequence")
  List<int> get course_type_sequence;
  @override
  @JsonKey(ignore: true)
  _$$MetaDataImplCopyWith<_$MetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Batch _$BatchFromJson(Map<String, dynamic> json) {
  return _Batch.fromJson(json);
}

/// @nodoc
mixin _$Batch {
  @JsonKey(name: "meta_posters")
  List<Poster> get posters => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_topic")
  List<Topic> get topics => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_sub_topic")
  List<SubTopic> get subTopics => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_course")
  List<Course> get courses => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_quiz_unit")
  List<QuizUnit> get quizUnits => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_quiz_questions")
  List<QuizQuestion> get quizQuestions => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_videos")
  List<Video> get videos => throw _privateConstructorUsedError;
  @JsonKey(name: "mapping_topic_to_course")
  List<TopicToCourseMapping> get topicToCourseMappings =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "mapping_sub_topic_to_topic")
  List<SubTopicToTopicMapping> get subTopicToTopicMappings =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "mapping_content_to_unit")
  List<ContentToUnitMapping> get contentToUnitMappings =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "mapping_unit_to_sub_topic")
  List<UnitToSubTopicMapping> get unitToSubTopicMappings =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "meta_pdfs")
  List<Pdf> get pdfs => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_feedback_form")
  List<FeedbackForm> get feedbackForms => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_feedback_questions")
  List<FeedbackQuestion> get feedbackQuestions =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "meta_scorm_units")
  List<ScormUnit> get scormUnits => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_course_type")
  List<CourseType> get courseTypes => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_active_content")
  List<ActiveContent> get activeContents => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_active_content_styles")
  List<ActiveContentStyle> get activeContentStyles =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "meta_web_link")
  List<WebLink> get webLinks => throw _privateConstructorUsedError;
  @JsonKey(name: "meta_gifs")
  List<Gif> get gifs => throw _privateConstructorUsedError;
  @JsonKey(name: "app_configs")
  List<AppConfigParent> get appConfigs => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BatchCopyWith<Batch> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BatchCopyWith<$Res> {
  factory $BatchCopyWith(Batch value, $Res Function(Batch) then) =
      _$BatchCopyWithImpl<$Res, Batch>;
  @useResult
  $Res call(
      {@JsonKey(name: "meta_posters") List<Poster> posters,
      @JsonKey(name: "meta_topic") List<Topic> topics,
      @JsonKey(name: "meta_sub_topic") List<SubTopic> subTopics,
      @JsonKey(name: "meta_course") List<Course> courses,
      @JsonKey(name: "meta_quiz_unit") List<QuizUnit> quizUnits,
      @JsonKey(name: "meta_quiz_questions") List<QuizQuestion> quizQuestions,
      @JsonKey(name: "meta_videos") List<Video> videos,
      @JsonKey(name: "mapping_topic_to_course")
      List<TopicToCourseMapping> topicToCourseMappings,
      @JsonKey(name: "mapping_sub_topic_to_topic")
      List<SubTopicToTopicMapping> subTopicToTopicMappings,
      @JsonKey(name: "mapping_content_to_unit")
      List<ContentToUnitMapping> contentToUnitMappings,
      @JsonKey(name: "mapping_unit_to_sub_topic")
      List<UnitToSubTopicMapping> unitToSubTopicMappings,
      @JsonKey(name: "meta_pdfs") List<Pdf> pdfs,
      @JsonKey(name: "meta_feedback_form") List<FeedbackForm> feedbackForms,
      @JsonKey(name: "meta_feedback_questions")
      List<FeedbackQuestion> feedbackQuestions,
      @JsonKey(name: "meta_scorm_units") List<ScormUnit> scormUnits,
      @JsonKey(name: "meta_course_type") List<CourseType> courseTypes,
      @JsonKey(name: "meta_active_content") List<ActiveContent> activeContents,
      @JsonKey(name: "meta_active_content_styles")
      List<ActiveContentStyle> activeContentStyles,
      @JsonKey(name: "meta_web_link") List<WebLink> webLinks,
      @JsonKey(name: "meta_gifs") List<Gif> gifs,
      @JsonKey(name: "app_configs") List<AppConfigParent> appConfigs});
}

/// @nodoc
class _$BatchCopyWithImpl<$Res, $Val extends Batch>
    implements $BatchCopyWith<$Res> {
  _$BatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? posters = null,
    Object? topics = null,
    Object? subTopics = null,
    Object? courses = null,
    Object? quizUnits = null,
    Object? quizQuestions = null,
    Object? videos = null,
    Object? topicToCourseMappings = null,
    Object? subTopicToTopicMappings = null,
    Object? contentToUnitMappings = null,
    Object? unitToSubTopicMappings = null,
    Object? pdfs = null,
    Object? feedbackForms = null,
    Object? feedbackQuestions = null,
    Object? scormUnits = null,
    Object? courseTypes = null,
    Object? activeContents = null,
    Object? activeContentStyles = null,
    Object? webLinks = null,
    Object? gifs = null,
    Object? appConfigs = null,
  }) {
    return _then(_value.copyWith(
      posters: null == posters
          ? _value.posters
          : posters // ignore: cast_nullable_to_non_nullable
              as List<Poster>,
      topics: null == topics
          ? _value.topics
          : topics // ignore: cast_nullable_to_non_nullable
              as List<Topic>,
      subTopics: null == subTopics
          ? _value.subTopics
          : subTopics // ignore: cast_nullable_to_non_nullable
              as List<SubTopic>,
      courses: null == courses
          ? _value.courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<Course>,
      quizUnits: null == quizUnits
          ? _value.quizUnits
          : quizUnits // ignore: cast_nullable_to_non_nullable
              as List<QuizUnit>,
      quizQuestions: null == quizQuestions
          ? _value.quizQuestions
          : quizQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuizQuestion>,
      videos: null == videos
          ? _value.videos
          : videos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      topicToCourseMappings: null == topicToCourseMappings
          ? _value.topicToCourseMappings
          : topicToCourseMappings // ignore: cast_nullable_to_non_nullable
              as List<TopicToCourseMapping>,
      subTopicToTopicMappings: null == subTopicToTopicMappings
          ? _value.subTopicToTopicMappings
          : subTopicToTopicMappings // ignore: cast_nullable_to_non_nullable
              as List<SubTopicToTopicMapping>,
      contentToUnitMappings: null == contentToUnitMappings
          ? _value.contentToUnitMappings
          : contentToUnitMappings // ignore: cast_nullable_to_non_nullable
              as List<ContentToUnitMapping>,
      unitToSubTopicMappings: null == unitToSubTopicMappings
          ? _value.unitToSubTopicMappings
          : unitToSubTopicMappings // ignore: cast_nullable_to_non_nullable
              as List<UnitToSubTopicMapping>,
      pdfs: null == pdfs
          ? _value.pdfs
          : pdfs // ignore: cast_nullable_to_non_nullable
              as List<Pdf>,
      feedbackForms: null == feedbackForms
          ? _value.feedbackForms
          : feedbackForms // ignore: cast_nullable_to_non_nullable
              as List<FeedbackForm>,
      feedbackQuestions: null == feedbackQuestions
          ? _value.feedbackQuestions
          : feedbackQuestions // ignore: cast_nullable_to_non_nullable
              as List<FeedbackQuestion>,
      scormUnits: null == scormUnits
          ? _value.scormUnits
          : scormUnits // ignore: cast_nullable_to_non_nullable
              as List<ScormUnit>,
      courseTypes: null == courseTypes
          ? _value.courseTypes
          : courseTypes // ignore: cast_nullable_to_non_nullable
              as List<CourseType>,
      activeContents: null == activeContents
          ? _value.activeContents
          : activeContents // ignore: cast_nullable_to_non_nullable
              as List<ActiveContent>,
      activeContentStyles: null == activeContentStyles
          ? _value.activeContentStyles
          : activeContentStyles // ignore: cast_nullable_to_non_nullable
              as List<ActiveContentStyle>,
      webLinks: null == webLinks
          ? _value.webLinks
          : webLinks // ignore: cast_nullable_to_non_nullable
              as List<WebLink>,
      gifs: null == gifs
          ? _value.gifs
          : gifs // ignore: cast_nullable_to_non_nullable
              as List<Gif>,
      appConfigs: null == appConfigs
          ? _value.appConfigs
          : appConfigs // ignore: cast_nullable_to_non_nullable
              as List<AppConfigParent>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BatchImplCopyWith<$Res> implements $BatchCopyWith<$Res> {
  factory _$$BatchImplCopyWith(
          _$BatchImpl value, $Res Function(_$BatchImpl) then) =
      __$$BatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "meta_posters") List<Poster> posters,
      @JsonKey(name: "meta_topic") List<Topic> topics,
      @JsonKey(name: "meta_sub_topic") List<SubTopic> subTopics,
      @JsonKey(name: "meta_course") List<Course> courses,
      @JsonKey(name: "meta_quiz_unit") List<QuizUnit> quizUnits,
      @JsonKey(name: "meta_quiz_questions") List<QuizQuestion> quizQuestions,
      @JsonKey(name: "meta_videos") List<Video> videos,
      @JsonKey(name: "mapping_topic_to_course")
      List<TopicToCourseMapping> topicToCourseMappings,
      @JsonKey(name: "mapping_sub_topic_to_topic")
      List<SubTopicToTopicMapping> subTopicToTopicMappings,
      @JsonKey(name: "mapping_content_to_unit")
      List<ContentToUnitMapping> contentToUnitMappings,
      @JsonKey(name: "mapping_unit_to_sub_topic")
      List<UnitToSubTopicMapping> unitToSubTopicMappings,
      @JsonKey(name: "meta_pdfs") List<Pdf> pdfs,
      @JsonKey(name: "meta_feedback_form") List<FeedbackForm> feedbackForms,
      @JsonKey(name: "meta_feedback_questions")
      List<FeedbackQuestion> feedbackQuestions,
      @JsonKey(name: "meta_scorm_units") List<ScormUnit> scormUnits,
      @JsonKey(name: "meta_course_type") List<CourseType> courseTypes,
      @JsonKey(name: "meta_active_content") List<ActiveContent> activeContents,
      @JsonKey(name: "meta_active_content_styles")
      List<ActiveContentStyle> activeContentStyles,
      @JsonKey(name: "meta_web_link") List<WebLink> webLinks,
      @JsonKey(name: "meta_gifs") List<Gif> gifs,
      @JsonKey(name: "app_configs") List<AppConfigParent> appConfigs});
}

/// @nodoc
class __$$BatchImplCopyWithImpl<$Res>
    extends _$BatchCopyWithImpl<$Res, _$BatchImpl>
    implements _$$BatchImplCopyWith<$Res> {
  __$$BatchImplCopyWithImpl(
      _$BatchImpl _value, $Res Function(_$BatchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? posters = null,
    Object? topics = null,
    Object? subTopics = null,
    Object? courses = null,
    Object? quizUnits = null,
    Object? quizQuestions = null,
    Object? videos = null,
    Object? topicToCourseMappings = null,
    Object? subTopicToTopicMappings = null,
    Object? contentToUnitMappings = null,
    Object? unitToSubTopicMappings = null,
    Object? pdfs = null,
    Object? feedbackForms = null,
    Object? feedbackQuestions = null,
    Object? scormUnits = null,
    Object? courseTypes = null,
    Object? activeContents = null,
    Object? activeContentStyles = null,
    Object? webLinks = null,
    Object? gifs = null,
    Object? appConfigs = null,
  }) {
    return _then(_$BatchImpl(
      posters: null == posters
          ? _value._posters
          : posters // ignore: cast_nullable_to_non_nullable
              as List<Poster>,
      topics: null == topics
          ? _value._topics
          : topics // ignore: cast_nullable_to_non_nullable
              as List<Topic>,
      subTopics: null == subTopics
          ? _value._subTopics
          : subTopics // ignore: cast_nullable_to_non_nullable
              as List<SubTopic>,
      courses: null == courses
          ? _value._courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<Course>,
      quizUnits: null == quizUnits
          ? _value._quizUnits
          : quizUnits // ignore: cast_nullable_to_non_nullable
              as List<QuizUnit>,
      quizQuestions: null == quizQuestions
          ? _value._quizQuestions
          : quizQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuizQuestion>,
      videos: null == videos
          ? _value._videos
          : videos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      topicToCourseMappings: null == topicToCourseMappings
          ? _value._topicToCourseMappings
          : topicToCourseMappings // ignore: cast_nullable_to_non_nullable
              as List<TopicToCourseMapping>,
      subTopicToTopicMappings: null == subTopicToTopicMappings
          ? _value._subTopicToTopicMappings
          : subTopicToTopicMappings // ignore: cast_nullable_to_non_nullable
              as List<SubTopicToTopicMapping>,
      contentToUnitMappings: null == contentToUnitMappings
          ? _value._contentToUnitMappings
          : contentToUnitMappings // ignore: cast_nullable_to_non_nullable
              as List<ContentToUnitMapping>,
      unitToSubTopicMappings: null == unitToSubTopicMappings
          ? _value._unitToSubTopicMappings
          : unitToSubTopicMappings // ignore: cast_nullable_to_non_nullable
              as List<UnitToSubTopicMapping>,
      pdfs: null == pdfs
          ? _value._pdfs
          : pdfs // ignore: cast_nullable_to_non_nullable
              as List<Pdf>,
      feedbackForms: null == feedbackForms
          ? _value._feedbackForms
          : feedbackForms // ignore: cast_nullable_to_non_nullable
              as List<FeedbackForm>,
      feedbackQuestions: null == feedbackQuestions
          ? _value._feedbackQuestions
          : feedbackQuestions // ignore: cast_nullable_to_non_nullable
              as List<FeedbackQuestion>,
      scormUnits: null == scormUnits
          ? _value._scormUnits
          : scormUnits // ignore: cast_nullable_to_non_nullable
              as List<ScormUnit>,
      courseTypes: null == courseTypes
          ? _value._courseTypes
          : courseTypes // ignore: cast_nullable_to_non_nullable
              as List<CourseType>,
      activeContents: null == activeContents
          ? _value._activeContents
          : activeContents // ignore: cast_nullable_to_non_nullable
              as List<ActiveContent>,
      activeContentStyles: null == activeContentStyles
          ? _value._activeContentStyles
          : activeContentStyles // ignore: cast_nullable_to_non_nullable
              as List<ActiveContentStyle>,
      webLinks: null == webLinks
          ? _value._webLinks
          : webLinks // ignore: cast_nullable_to_non_nullable
              as List<WebLink>,
      gifs: null == gifs
          ? _value._gifs
          : gifs // ignore: cast_nullable_to_non_nullable
              as List<Gif>,
      appConfigs: null == appConfigs
          ? _value._appConfigs
          : appConfigs // ignore: cast_nullable_to_non_nullable
              as List<AppConfigParent>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BatchImpl implements _Batch {
  _$BatchImpl(
      {@JsonKey(name: "meta_posters") required final List<Poster> posters,
      @JsonKey(name: "meta_topic") required final List<Topic> topics,
      @JsonKey(name: "meta_sub_topic") required final List<SubTopic> subTopics,
      @JsonKey(name: "meta_course") required final List<Course> courses,
      @JsonKey(name: "meta_quiz_unit") required final List<QuizUnit> quizUnits,
      @JsonKey(name: "meta_quiz_questions")
      required final List<QuizQuestion> quizQuestions,
      @JsonKey(name: "meta_videos") required final List<Video> videos,
      @JsonKey(name: "mapping_topic_to_course")
      required final List<TopicToCourseMapping> topicToCourseMappings,
      @JsonKey(name: "mapping_sub_topic_to_topic")
      required final List<SubTopicToTopicMapping> subTopicToTopicMappings,
      @JsonKey(name: "mapping_content_to_unit")
      required final List<ContentToUnitMapping> contentToUnitMappings,
      @JsonKey(name: "mapping_unit_to_sub_topic")
      required final List<UnitToSubTopicMapping> unitToSubTopicMappings,
      @JsonKey(name: "meta_pdfs") required final List<Pdf> pdfs,
      @JsonKey(name: "meta_feedback_form")
      required final List<FeedbackForm> feedbackForms,
      @JsonKey(name: "meta_feedback_questions")
      required final List<FeedbackQuestion> feedbackQuestions,
      @JsonKey(name: "meta_scorm_units")
      required final List<ScormUnit> scormUnits,
      @JsonKey(name: "meta_course_type")
      required final List<CourseType> courseTypes,
      @JsonKey(name: "meta_active_content")
      required final List<ActiveContent> activeContents,
      @JsonKey(name: "meta_active_content_styles")
      required final List<ActiveContentStyle> activeContentStyles,
      @JsonKey(name: "meta_web_link") required final List<WebLink> webLinks,
      @JsonKey(name: "meta_gifs") required final List<Gif> gifs,
      @JsonKey(name: "app_configs")
      required final List<AppConfigParent> appConfigs})
      : _posters = posters,
        _topics = topics,
        _subTopics = subTopics,
        _courses = courses,
        _quizUnits = quizUnits,
        _quizQuestions = quizQuestions,
        _videos = videos,
        _topicToCourseMappings = topicToCourseMappings,
        _subTopicToTopicMappings = subTopicToTopicMappings,
        _contentToUnitMappings = contentToUnitMappings,
        _unitToSubTopicMappings = unitToSubTopicMappings,
        _pdfs = pdfs,
        _feedbackForms = feedbackForms,
        _feedbackQuestions = feedbackQuestions,
        _scormUnits = scormUnits,
        _courseTypes = courseTypes,
        _activeContents = activeContents,
        _activeContentStyles = activeContentStyles,
        _webLinks = webLinks,
        _gifs = gifs,
        _appConfigs = appConfigs;

  factory _$BatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$BatchImplFromJson(json);

  final List<Poster> _posters;
  @override
  @JsonKey(name: "meta_posters")
  List<Poster> get posters {
    if (_posters is EqualUnmodifiableListView) return _posters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_posters);
  }

  final List<Topic> _topics;
  @override
  @JsonKey(name: "meta_topic")
  List<Topic> get topics {
    if (_topics is EqualUnmodifiableListView) return _topics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topics);
  }

  final List<SubTopic> _subTopics;
  @override
  @JsonKey(name: "meta_sub_topic")
  List<SubTopic> get subTopics {
    if (_subTopics is EqualUnmodifiableListView) return _subTopics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subTopics);
  }

  final List<Course> _courses;
  @override
  @JsonKey(name: "meta_course")
  List<Course> get courses {
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courses);
  }

  final List<QuizUnit> _quizUnits;
  @override
  @JsonKey(name: "meta_quiz_unit")
  List<QuizUnit> get quizUnits {
    if (_quizUnits is EqualUnmodifiableListView) return _quizUnits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quizUnits);
  }

  final List<QuizQuestion> _quizQuestions;
  @override
  @JsonKey(name: "meta_quiz_questions")
  List<QuizQuestion> get quizQuestions {
    if (_quizQuestions is EqualUnmodifiableListView) return _quizQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quizQuestions);
  }

  final List<Video> _videos;
  @override
  @JsonKey(name: "meta_videos")
  List<Video> get videos {
    if (_videos is EqualUnmodifiableListView) return _videos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videos);
  }

  final List<TopicToCourseMapping> _topicToCourseMappings;
  @override
  @JsonKey(name: "mapping_topic_to_course")
  List<TopicToCourseMapping> get topicToCourseMappings {
    if (_topicToCourseMappings is EqualUnmodifiableListView)
      return _topicToCourseMappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topicToCourseMappings);
  }

  final List<SubTopicToTopicMapping> _subTopicToTopicMappings;
  @override
  @JsonKey(name: "mapping_sub_topic_to_topic")
  List<SubTopicToTopicMapping> get subTopicToTopicMappings {
    if (_subTopicToTopicMappings is EqualUnmodifiableListView)
      return _subTopicToTopicMappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subTopicToTopicMappings);
  }

  final List<ContentToUnitMapping> _contentToUnitMappings;
  @override
  @JsonKey(name: "mapping_content_to_unit")
  List<ContentToUnitMapping> get contentToUnitMappings {
    if (_contentToUnitMappings is EqualUnmodifiableListView)
      return _contentToUnitMappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contentToUnitMappings);
  }

  final List<UnitToSubTopicMapping> _unitToSubTopicMappings;
  @override
  @JsonKey(name: "mapping_unit_to_sub_topic")
  List<UnitToSubTopicMapping> get unitToSubTopicMappings {
    if (_unitToSubTopicMappings is EqualUnmodifiableListView)
      return _unitToSubTopicMappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unitToSubTopicMappings);
  }

  final List<Pdf> _pdfs;
  @override
  @JsonKey(name: "meta_pdfs")
  List<Pdf> get pdfs {
    if (_pdfs is EqualUnmodifiableListView) return _pdfs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pdfs);
  }

  final List<FeedbackForm> _feedbackForms;
  @override
  @JsonKey(name: "meta_feedback_form")
  List<FeedbackForm> get feedbackForms {
    if (_feedbackForms is EqualUnmodifiableListView) return _feedbackForms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_feedbackForms);
  }

  final List<FeedbackQuestion> _feedbackQuestions;
  @override
  @JsonKey(name: "meta_feedback_questions")
  List<FeedbackQuestion> get feedbackQuestions {
    if (_feedbackQuestions is EqualUnmodifiableListView)
      return _feedbackQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_feedbackQuestions);
  }

  final List<ScormUnit> _scormUnits;
  @override
  @JsonKey(name: "meta_scorm_units")
  List<ScormUnit> get scormUnits {
    if (_scormUnits is EqualUnmodifiableListView) return _scormUnits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_scormUnits);
  }

  final List<CourseType> _courseTypes;
  @override
  @JsonKey(name: "meta_course_type")
  List<CourseType> get courseTypes {
    if (_courseTypes is EqualUnmodifiableListView) return _courseTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseTypes);
  }

  final List<ActiveContent> _activeContents;
  @override
  @JsonKey(name: "meta_active_content")
  List<ActiveContent> get activeContents {
    if (_activeContents is EqualUnmodifiableListView) return _activeContents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeContents);
  }

  final List<ActiveContentStyle> _activeContentStyles;
  @override
  @JsonKey(name: "meta_active_content_styles")
  List<ActiveContentStyle> get activeContentStyles {
    if (_activeContentStyles is EqualUnmodifiableListView)
      return _activeContentStyles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeContentStyles);
  }

  final List<WebLink> _webLinks;
  @override
  @JsonKey(name: "meta_web_link")
  List<WebLink> get webLinks {
    if (_webLinks is EqualUnmodifiableListView) return _webLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_webLinks);
  }

  final List<Gif> _gifs;
  @override
  @JsonKey(name: "meta_gifs")
  List<Gif> get gifs {
    if (_gifs is EqualUnmodifiableListView) return _gifs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_gifs);
  }

  final List<AppConfigParent> _appConfigs;
  @override
  @JsonKey(name: "app_configs")
  List<AppConfigParent> get appConfigs {
    if (_appConfigs is EqualUnmodifiableListView) return _appConfigs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appConfigs);
  }

  @override
  String toString() {
    return 'Batch(posters: $posters, topics: $topics, subTopics: $subTopics, courses: $courses, quizUnits: $quizUnits, quizQuestions: $quizQuestions, videos: $videos, topicToCourseMappings: $topicToCourseMappings, subTopicToTopicMappings: $subTopicToTopicMappings, contentToUnitMappings: $contentToUnitMappings, unitToSubTopicMappings: $unitToSubTopicMappings, pdfs: $pdfs, feedbackForms: $feedbackForms, feedbackQuestions: $feedbackQuestions, scormUnits: $scormUnits, courseTypes: $courseTypes, activeContents: $activeContents, activeContentStyles: $activeContentStyles, webLinks: $webLinks, gifs: $gifs, appConfigs: $appConfigs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BatchImpl &&
            const DeepCollectionEquality().equals(other._posters, _posters) &&
            const DeepCollectionEquality().equals(other._topics, _topics) &&
            const DeepCollectionEquality()
                .equals(other._subTopics, _subTopics) &&
            const DeepCollectionEquality().equals(other._courses, _courses) &&
            const DeepCollectionEquality()
                .equals(other._quizUnits, _quizUnits) &&
            const DeepCollectionEquality()
                .equals(other._quizQuestions, _quizQuestions) &&
            const DeepCollectionEquality().equals(other._videos, _videos) &&
            const DeepCollectionEquality()
                .equals(other._topicToCourseMappings, _topicToCourseMappings) &&
            const DeepCollectionEquality().equals(
                other._subTopicToTopicMappings, _subTopicToTopicMappings) &&
            const DeepCollectionEquality()
                .equals(other._contentToUnitMappings, _contentToUnitMappings) &&
            const DeepCollectionEquality().equals(
                other._unitToSubTopicMappings, _unitToSubTopicMappings) &&
            const DeepCollectionEquality().equals(other._pdfs, _pdfs) &&
            const DeepCollectionEquality()
                .equals(other._feedbackForms, _feedbackForms) &&
            const DeepCollectionEquality()
                .equals(other._feedbackQuestions, _feedbackQuestions) &&
            const DeepCollectionEquality()
                .equals(other._scormUnits, _scormUnits) &&
            const DeepCollectionEquality()
                .equals(other._courseTypes, _courseTypes) &&
            const DeepCollectionEquality()
                .equals(other._activeContents, _activeContents) &&
            const DeepCollectionEquality()
                .equals(other._activeContentStyles, _activeContentStyles) &&
            const DeepCollectionEquality().equals(other._webLinks, _webLinks) &&
            const DeepCollectionEquality().equals(other._gifs, _gifs) &&
            const DeepCollectionEquality()
                .equals(other._appConfigs, _appConfigs));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(_posters),
        const DeepCollectionEquality().hash(_topics),
        const DeepCollectionEquality().hash(_subTopics),
        const DeepCollectionEquality().hash(_courses),
        const DeepCollectionEquality().hash(_quizUnits),
        const DeepCollectionEquality().hash(_quizQuestions),
        const DeepCollectionEquality().hash(_videos),
        const DeepCollectionEquality().hash(_topicToCourseMappings),
        const DeepCollectionEquality().hash(_subTopicToTopicMappings),
        const DeepCollectionEquality().hash(_contentToUnitMappings),
        const DeepCollectionEquality().hash(_unitToSubTopicMappings),
        const DeepCollectionEquality().hash(_pdfs),
        const DeepCollectionEquality().hash(_feedbackForms),
        const DeepCollectionEquality().hash(_feedbackQuestions),
        const DeepCollectionEquality().hash(_scormUnits),
        const DeepCollectionEquality().hash(_courseTypes),
        const DeepCollectionEquality().hash(_activeContents),
        const DeepCollectionEquality().hash(_activeContentStyles),
        const DeepCollectionEquality().hash(_webLinks),
        const DeepCollectionEquality().hash(_gifs),
        const DeepCollectionEquality().hash(_appConfigs)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BatchImplCopyWith<_$BatchImpl> get copyWith =>
      __$$BatchImplCopyWithImpl<_$BatchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BatchImplToJson(
      this,
    );
  }
}

abstract class _Batch implements Batch {
  factory _Batch(
      {@JsonKey(name: "meta_posters") required final List<Poster> posters,
      @JsonKey(name: "meta_topic") required final List<Topic> topics,
      @JsonKey(name: "meta_sub_topic") required final List<SubTopic> subTopics,
      @JsonKey(name: "meta_course") required final List<Course> courses,
      @JsonKey(name: "meta_quiz_unit") required final List<QuizUnit> quizUnits,
      @JsonKey(name: "meta_quiz_questions")
      required final List<QuizQuestion> quizQuestions,
      @JsonKey(name: "meta_videos") required final List<Video> videos,
      @JsonKey(name: "mapping_topic_to_course")
      required final List<TopicToCourseMapping> topicToCourseMappings,
      @JsonKey(name: "mapping_sub_topic_to_topic")
      required final List<SubTopicToTopicMapping> subTopicToTopicMappings,
      @JsonKey(name: "mapping_content_to_unit")
      required final List<ContentToUnitMapping> contentToUnitMappings,
      @JsonKey(name: "mapping_unit_to_sub_topic")
      required final List<UnitToSubTopicMapping> unitToSubTopicMappings,
      @JsonKey(name: "meta_pdfs") required final List<Pdf> pdfs,
      @JsonKey(name: "meta_feedback_form")
      required final List<FeedbackForm> feedbackForms,
      @JsonKey(name: "meta_feedback_questions")
      required final List<FeedbackQuestion> feedbackQuestions,
      @JsonKey(name: "meta_scorm_units")
      required final List<ScormUnit> scormUnits,
      @JsonKey(name: "meta_course_type")
      required final List<CourseType> courseTypes,
      @JsonKey(name: "meta_active_content")
      required final List<ActiveContent> activeContents,
      @JsonKey(name: "meta_active_content_styles")
      required final List<ActiveContentStyle> activeContentStyles,
      @JsonKey(name: "meta_web_link") required final List<WebLink> webLinks,
      @JsonKey(name: "meta_gifs") required final List<Gif> gifs,
      @JsonKey(name: "app_configs")
      required final List<AppConfigParent> appConfigs}) = _$BatchImpl;

  factory _Batch.fromJson(Map<String, dynamic> json) = _$BatchImpl.fromJson;

  @override
  @JsonKey(name: "meta_posters")
  List<Poster> get posters;
  @override
  @JsonKey(name: "meta_topic")
  List<Topic> get topics;
  @override
  @JsonKey(name: "meta_sub_topic")
  List<SubTopic> get subTopics;
  @override
  @JsonKey(name: "meta_course")
  List<Course> get courses;
  @override
  @JsonKey(name: "meta_quiz_unit")
  List<QuizUnit> get quizUnits;
  @override
  @JsonKey(name: "meta_quiz_questions")
  List<QuizQuestion> get quizQuestions;
  @override
  @JsonKey(name: "meta_videos")
  List<Video> get videos;
  @override
  @JsonKey(name: "mapping_topic_to_course")
  List<TopicToCourseMapping> get topicToCourseMappings;
  @override
  @JsonKey(name: "mapping_sub_topic_to_topic")
  List<SubTopicToTopicMapping> get subTopicToTopicMappings;
  @override
  @JsonKey(name: "mapping_content_to_unit")
  List<ContentToUnitMapping> get contentToUnitMappings;
  @override
  @JsonKey(name: "mapping_unit_to_sub_topic")
  List<UnitToSubTopicMapping> get unitToSubTopicMappings;
  @override
  @JsonKey(name: "meta_pdfs")
  List<Pdf> get pdfs;
  @override
  @JsonKey(name: "meta_feedback_form")
  List<FeedbackForm> get feedbackForms;
  @override
  @JsonKey(name: "meta_feedback_questions")
  List<FeedbackQuestion> get feedbackQuestions;
  @override
  @JsonKey(name: "meta_scorm_units")
  List<ScormUnit> get scormUnits;
  @override
  @JsonKey(name: "meta_course_type")
  List<CourseType> get courseTypes;
  @override
  @JsonKey(name: "meta_active_content")
  List<ActiveContent> get activeContents;
  @override
  @JsonKey(name: "meta_active_content_styles")
  List<ActiveContentStyle> get activeContentStyles;
  @override
  @JsonKey(name: "meta_web_link")
  List<WebLink> get webLinks;
  @override
  @JsonKey(name: "meta_gifs")
  List<Gif> get gifs;
  @override
  @JsonKey(name: "app_configs")
  List<AppConfigParent> get appConfigs;
  @override
  @JsonKey(ignore: true)
  _$$BatchImplCopyWith<_$BatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CourseDependent _$CourseDependentFromJson(Map<String, dynamic> json) {
  return _CourseDependent.fromJson(json);
}

/// @nodoc
mixin _$CourseDependent {
  @JsonKey(name: "course_id")
  int get courseId => throw _privateConstructorUsedError;
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseDependentCopyWith<CourseDependent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseDependentCopyWith<$Res> {
  factory $CourseDependentCopyWith(
          CourseDependent value, $Res Function(CourseDependent) then) =
      _$CourseDependentCopyWithImpl<$Res, CourseDependent>;
  @useResult
  $Res call(
      {@JsonKey(name: "course_id") int courseId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class _$CourseDependentCopyWithImpl<$Res, $Val extends CourseDependent>
    implements $CourseDependentCopyWith<$Res> {
  _$CourseDependentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_value.copyWith(
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value.courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value.topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value.subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseDependentImplCopyWith<$Res>
    implements $CourseDependentCopyWith<$Res> {
  factory _$$CourseDependentImplCopyWith(_$CourseDependentImpl value,
          $Res Function(_$CourseDependentImpl) then) =
      __$$CourseDependentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "course_id") int courseId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class __$$CourseDependentImplCopyWithImpl<$Res>
    extends _$CourseDependentCopyWithImpl<$Res, _$CourseDependentImpl>
    implements _$$CourseDependentImplCopyWith<$Res> {
  __$$CourseDependentImplCopyWithImpl(
      _$CourseDependentImpl _value, $Res Function(_$CourseDependentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_$CourseDependentImpl(
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value._courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value._topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value._subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseDependentImpl extends _CourseDependent {
  _$CourseDependentImpl(
      {@JsonKey(name: "course_id") required this.courseId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent})
      : _courseDependent = courseDependent,
        _topicDependent = topicDependent,
        _subtopicDependent = subtopicDependent,
        super._();

  factory _$CourseDependentImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseDependentImplFromJson(json);

  @override
  @JsonKey(name: "course_id")
  final int courseId;
  final List<int> _courseDependent;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent {
    if (_courseDependent is EqualUnmodifiableListView) return _courseDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseDependent);
  }

  final List<int> _topicDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent {
    if (_topicDependent is EqualUnmodifiableListView) return _topicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topicDependent);
  }

  final List<int> _subtopicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent {
    if (_subtopicDependent is EqualUnmodifiableListView)
      return _subtopicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subtopicDependent);
  }

  @override
  String toString() {
    return 'CourseDependent(courseId: $courseId, courseDependent: $courseDependent, topicDependent: $topicDependent, subtopicDependent: $subtopicDependent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseDependentImpl &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            const DeepCollectionEquality()
                .equals(other._courseDependent, _courseDependent) &&
            const DeepCollectionEquality()
                .equals(other._topicDependent, _topicDependent) &&
            const DeepCollectionEquality()
                .equals(other._subtopicDependent, _subtopicDependent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      courseId,
      const DeepCollectionEquality().hash(_courseDependent),
      const DeepCollectionEquality().hash(_topicDependent),
      const DeepCollectionEquality().hash(_subtopicDependent));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseDependentImplCopyWith<_$CourseDependentImpl> get copyWith =>
      __$$CourseDependentImplCopyWithImpl<_$CourseDependentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseDependentImplToJson(
      this,
    );
  }
}

abstract class _CourseDependent extends CourseDependent {
  factory _CourseDependent(
      {@JsonKey(name: "course_id") required final int courseId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent}) = _$CourseDependentImpl;
  _CourseDependent._() : super._();

  factory _CourseDependent.fromJson(Map<String, dynamic> json) =
      _$CourseDependentImpl.fromJson;

  @override
  @JsonKey(name: "course_id")
  int get courseId;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent;
  @override
  @JsonKey(ignore: true)
  _$$CourseDependentImplCopyWith<_$CourseDependentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TopicDependent _$TopicDependentFromJson(Map<String, dynamic> json) {
  return _TopicDependent.fromJson(json);
}

/// @nodoc
mixin _$TopicDependent {
  @JsonKey(name: "topic_id")
  int get topicId => throw _privateConstructorUsedError;
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TopicDependentCopyWith<TopicDependent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopicDependentCopyWith<$Res> {
  factory $TopicDependentCopyWith(
          TopicDependent value, $Res Function(TopicDependent) then) =
      _$TopicDependentCopyWithImpl<$Res, TopicDependent>;
  @useResult
  $Res call(
      {@JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class _$TopicDependentCopyWithImpl<$Res, $Val extends TopicDependent>
    implements $TopicDependentCopyWith<$Res> {
  _$TopicDependentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_value.copyWith(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value.courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value.topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value.subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TopicDependentImplCopyWith<$Res>
    implements $TopicDependentCopyWith<$Res> {
  factory _$$TopicDependentImplCopyWith(_$TopicDependentImpl value,
          $Res Function(_$TopicDependentImpl) then) =
      __$$TopicDependentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class __$$TopicDependentImplCopyWithImpl<$Res>
    extends _$TopicDependentCopyWithImpl<$Res, _$TopicDependentImpl>
    implements _$$TopicDependentImplCopyWith<$Res> {
  __$$TopicDependentImplCopyWithImpl(
      _$TopicDependentImpl _value, $Res Function(_$TopicDependentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_$TopicDependentImpl(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value._courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value._topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value._subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TopicDependentImpl extends _TopicDependent {
  _$TopicDependentImpl(
      {@JsonKey(name: "topic_id") required this.topicId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent})
      : _courseDependent = courseDependent,
        _topicDependent = topicDependent,
        _subtopicDependent = subtopicDependent,
        super._();

  factory _$TopicDependentImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopicDependentImplFromJson(json);

  @override
  @JsonKey(name: "topic_id")
  final int topicId;
  final List<int> _courseDependent;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent {
    if (_courseDependent is EqualUnmodifiableListView) return _courseDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseDependent);
  }

  final List<int> _topicDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent {
    if (_topicDependent is EqualUnmodifiableListView) return _topicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topicDependent);
  }

  final List<int> _subtopicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent {
    if (_subtopicDependent is EqualUnmodifiableListView)
      return _subtopicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subtopicDependent);
  }

  @override
  String toString() {
    return 'TopicDependent(topicId: $topicId, courseDependent: $courseDependent, topicDependent: $topicDependent, subtopicDependent: $subtopicDependent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopicDependentImpl &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            const DeepCollectionEquality()
                .equals(other._courseDependent, _courseDependent) &&
            const DeepCollectionEquality()
                .equals(other._topicDependent, _topicDependent) &&
            const DeepCollectionEquality()
                .equals(other._subtopicDependent, _subtopicDependent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      topicId,
      const DeepCollectionEquality().hash(_courseDependent),
      const DeepCollectionEquality().hash(_topicDependent),
      const DeepCollectionEquality().hash(_subtopicDependent));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TopicDependentImplCopyWith<_$TopicDependentImpl> get copyWith =>
      __$$TopicDependentImplCopyWithImpl<_$TopicDependentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopicDependentImplToJson(
      this,
    );
  }
}

abstract class _TopicDependent extends TopicDependent {
  factory _TopicDependent(
      {@JsonKey(name: "topic_id") required final int topicId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent}) = _$TopicDependentImpl;
  _TopicDependent._() : super._();

  factory _TopicDependent.fromJson(Map<String, dynamic> json) =
      _$TopicDependentImpl.fromJson;

  @override
  @JsonKey(name: "topic_id")
  int get topicId;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent;
  @override
  @JsonKey(ignore: true)
  _$$TopicDependentImplCopyWith<_$TopicDependentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubTopicDependent _$SubTopicDependentFromJson(Map<String, dynamic> json) {
  return _SubTopicDependent.fromJson(json);
}

/// @nodoc
mixin _$SubTopicDependent {
  @JsonKey(name: "subtopic_id")
  int get subTopicId => throw _privateConstructorUsedError;
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent => throw _privateConstructorUsedError;
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubTopicDependentCopyWith<SubTopicDependent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTopicDependentCopyWith<$Res> {
  factory $SubTopicDependentCopyWith(
          SubTopicDependent value, $Res Function(SubTopicDependent) then) =
      _$SubTopicDependentCopyWithImpl<$Res, SubTopicDependent>;
  @useResult
  $Res call(
      {@JsonKey(name: "subtopic_id") int subTopicId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class _$SubTopicDependentCopyWithImpl<$Res, $Val extends SubTopicDependent>
    implements $SubTopicDependentCopyWith<$Res> {
  _$SubTopicDependentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subTopicId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_value.copyWith(
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value.courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value.topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value.subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTopicDependentImplCopyWith<$Res>
    implements $SubTopicDependentCopyWith<$Res> {
  factory _$$SubTopicDependentImplCopyWith(_$SubTopicDependentImpl value,
          $Res Function(_$SubTopicDependentImpl) then) =
      __$$SubTopicDependentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "subtopic_id") int subTopicId,
      @JsonKey(name: "course_dependent") List<int> courseDependent,
      @JsonKey(name: "topic_dependent") List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent") List<int> subtopicDependent});
}

/// @nodoc
class __$$SubTopicDependentImplCopyWithImpl<$Res>
    extends _$SubTopicDependentCopyWithImpl<$Res, _$SubTopicDependentImpl>
    implements _$$SubTopicDependentImplCopyWith<$Res> {
  __$$SubTopicDependentImplCopyWithImpl(_$SubTopicDependentImpl _value,
      $Res Function(_$SubTopicDependentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subTopicId = null,
    Object? courseDependent = null,
    Object? topicDependent = null,
    Object? subtopicDependent = null,
  }) {
    return _then(_$SubTopicDependentImpl(
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseDependent: null == courseDependent
          ? _value._courseDependent
          : courseDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      topicDependent: null == topicDependent
          ? _value._topicDependent
          : topicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
      subtopicDependent: null == subtopicDependent
          ? _value._subtopicDependent
          : subtopicDependent // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTopicDependentImpl extends _SubTopicDependent {
  _$SubTopicDependentImpl(
      {@JsonKey(name: "subtopic_id") required this.subTopicId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent})
      : _courseDependent = courseDependent,
        _topicDependent = topicDependent,
        _subtopicDependent = subtopicDependent,
        super._();

  factory _$SubTopicDependentImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTopicDependentImplFromJson(json);

  @override
  @JsonKey(name: "subtopic_id")
  final int subTopicId;
  final List<int> _courseDependent;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent {
    if (_courseDependent is EqualUnmodifiableListView) return _courseDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseDependent);
  }

  final List<int> _topicDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent {
    if (_topicDependent is EqualUnmodifiableListView) return _topicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topicDependent);
  }

  final List<int> _subtopicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent {
    if (_subtopicDependent is EqualUnmodifiableListView)
      return _subtopicDependent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subtopicDependent);
  }

  @override
  String toString() {
    return 'SubTopicDependent(subTopicId: $subTopicId, courseDependent: $courseDependent, topicDependent: $topicDependent, subtopicDependent: $subtopicDependent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTopicDependentImpl &&
            (identical(other.subTopicId, subTopicId) ||
                other.subTopicId == subTopicId) &&
            const DeepCollectionEquality()
                .equals(other._courseDependent, _courseDependent) &&
            const DeepCollectionEquality()
                .equals(other._topicDependent, _topicDependent) &&
            const DeepCollectionEquality()
                .equals(other._subtopicDependent, _subtopicDependent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      subTopicId,
      const DeepCollectionEquality().hash(_courseDependent),
      const DeepCollectionEquality().hash(_topicDependent),
      const DeepCollectionEquality().hash(_subtopicDependent));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTopicDependentImplCopyWith<_$SubTopicDependentImpl> get copyWith =>
      __$$SubTopicDependentImplCopyWithImpl<_$SubTopicDependentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTopicDependentImplToJson(
      this,
    );
  }
}

abstract class _SubTopicDependent extends SubTopicDependent {
  factory _SubTopicDependent(
      {@JsonKey(name: "subtopic_id") required final int subTopicId,
      @JsonKey(name: "course_dependent")
      required final List<int> courseDependent,
      @JsonKey(name: "topic_dependent") required final List<int> topicDependent,
      @JsonKey(name: "subtopic_dependent")
      required final List<int> subtopicDependent}) = _$SubTopicDependentImpl;
  _SubTopicDependent._() : super._();

  factory _SubTopicDependent.fromJson(Map<String, dynamic> json) =
      _$SubTopicDependentImpl.fromJson;

  @override
  @JsonKey(name: "subtopic_id")
  int get subTopicId;
  @override
  @JsonKey(name: "course_dependent")
  List<int> get courseDependent;
  @override
  @JsonKey(name: "topic_dependent")
  List<int> get topicDependent;
  @override
  @JsonKey(name: "subtopic_dependent")
  List<int> get subtopicDependent;
  @override
  @JsonKey(ignore: true)
  _$$SubTopicDependentImplCopyWith<_$SubTopicDependentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppConfigParent _$AppConfigParentFromJson(Map<String, dynamic> json) {
  return _AppConfigParent.fromJson(json);
}

/// @nodoc
mixin _$AppConfigParent {
  @JsonKey(name: "app_configs")
  AppConfig get appConfig => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AppConfigParentCopyWith<AppConfigParent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppConfigParentCopyWith<$Res> {
  factory $AppConfigParentCopyWith(
          AppConfigParent value, $Res Function(AppConfigParent) then) =
      _$AppConfigParentCopyWithImpl<$Res, AppConfigParent>;
  @useResult
  $Res call({@JsonKey(name: "app_configs") AppConfig appConfig});

  $AppConfigCopyWith<$Res> get appConfig;
}

/// @nodoc
class _$AppConfigParentCopyWithImpl<$Res, $Val extends AppConfigParent>
    implements $AppConfigParentCopyWith<$Res> {
  _$AppConfigParentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appConfig = null,
  }) {
    return _then(_value.copyWith(
      appConfig: null == appConfig
          ? _value.appConfig
          : appConfig // ignore: cast_nullable_to_non_nullable
              as AppConfig,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AppConfigCopyWith<$Res> get appConfig {
    return $AppConfigCopyWith<$Res>(_value.appConfig, (value) {
      return _then(_value.copyWith(appConfig: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppConfigParentImplCopyWith<$Res>
    implements $AppConfigParentCopyWith<$Res> {
  factory _$$AppConfigParentImplCopyWith(_$AppConfigParentImpl value,
          $Res Function(_$AppConfigParentImpl) then) =
      __$$AppConfigParentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "app_configs") AppConfig appConfig});

  @override
  $AppConfigCopyWith<$Res> get appConfig;
}

/// @nodoc
class __$$AppConfigParentImplCopyWithImpl<$Res>
    extends _$AppConfigParentCopyWithImpl<$Res, _$AppConfigParentImpl>
    implements _$$AppConfigParentImplCopyWith<$Res> {
  __$$AppConfigParentImplCopyWithImpl(
      _$AppConfigParentImpl _value, $Res Function(_$AppConfigParentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appConfig = null,
  }) {
    return _then(_$AppConfigParentImpl(
      appConfig: null == appConfig
          ? _value.appConfig
          : appConfig // ignore: cast_nullable_to_non_nullable
              as AppConfig,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppConfigParentImpl implements _AppConfigParent {
  _$AppConfigParentImpl(
      {@JsonKey(name: "app_configs") required this.appConfig});

  factory _$AppConfigParentImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppConfigParentImplFromJson(json);

  @override
  @JsonKey(name: "app_configs")
  final AppConfig appConfig;

  @override
  String toString() {
    return 'AppConfigParent(appConfig: $appConfig)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppConfigParentImpl &&
            (identical(other.appConfig, appConfig) ||
                other.appConfig == appConfig));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, appConfig);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AppConfigParentImplCopyWith<_$AppConfigParentImpl> get copyWith =>
      __$$AppConfigParentImplCopyWithImpl<_$AppConfigParentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppConfigParentImplToJson(
      this,
    );
  }
}

abstract class _AppConfigParent implements AppConfigParent {
  factory _AppConfigParent(
          {@JsonKey(name: "app_configs") required final AppConfig appConfig}) =
      _$AppConfigParentImpl;

  factory _AppConfigParent.fromJson(Map<String, dynamic> json) =
      _$AppConfigParentImpl.fromJson;

  @override
  @JsonKey(name: "app_configs")
  AppConfig get appConfig;
  @override
  @JsonKey(ignore: true)
  _$$AppConfigParentImplCopyWith<_$AppConfigParentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppConfig _$AppConfigFromJson(Map<String, dynamic> json) {
  return _AppConfig.fromJson(json);
}

/// @nodoc
mixin _$AppConfig {
  @JsonKey(name: "share_button_for_poster")
  bool get shouldShowContentShareOrDownloadButton =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "screenshot_enabled")
  bool get isScreenshotEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: "enable_videoscroll_bar")
  bool get shouldEnableVideoscrollBar => throw _privateConstructorUsedError;
  @JsonKey(
      name: "is_best_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  bool get shouldUseBestScore => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AppConfigCopyWith<AppConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppConfigCopyWith<$Res> {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) then) =
      _$AppConfigCopyWithImpl<$Res, AppConfig>;
  @useResult
  $Res call(
      {@JsonKey(name: "share_button_for_poster")
      bool shouldShowContentShareOrDownloadButton,
      @JsonKey(name: "screenshot_enabled") bool isScreenshotEnabled,
      @JsonKey(name: "enable_videoscroll_bar") bool shouldEnableVideoscrollBar,
      @JsonKey(
          name: "is_best_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      bool shouldUseBestScore});
}

/// @nodoc
class _$AppConfigCopyWithImpl<$Res, $Val extends AppConfig>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shouldShowContentShareOrDownloadButton = null,
    Object? isScreenshotEnabled = null,
    Object? shouldEnableVideoscrollBar = null,
    Object? shouldUseBestScore = null,
  }) {
    return _then(_value.copyWith(
      shouldShowContentShareOrDownloadButton: null ==
              shouldShowContentShareOrDownloadButton
          ? _value.shouldShowContentShareOrDownloadButton
          : shouldShowContentShareOrDownloadButton // ignore: cast_nullable_to_non_nullable
              as bool,
      isScreenshotEnabled: null == isScreenshotEnabled
          ? _value.isScreenshotEnabled
          : isScreenshotEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldEnableVideoscrollBar: null == shouldEnableVideoscrollBar
          ? _value.shouldEnableVideoscrollBar
          : shouldEnableVideoscrollBar // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldUseBestScore: null == shouldUseBestScore
          ? _value.shouldUseBestScore
          : shouldUseBestScore // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppConfigImplCopyWith<$Res>
    implements $AppConfigCopyWith<$Res> {
  factory _$$AppConfigImplCopyWith(
          _$AppConfigImpl value, $Res Function(_$AppConfigImpl) then) =
      __$$AppConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "share_button_for_poster")
      bool shouldShowContentShareOrDownloadButton,
      @JsonKey(name: "screenshot_enabled") bool isScreenshotEnabled,
      @JsonKey(name: "enable_videoscroll_bar") bool shouldEnableVideoscrollBar,
      @JsonKey(
          name: "is_best_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      bool shouldUseBestScore});
}

/// @nodoc
class __$$AppConfigImplCopyWithImpl<$Res>
    extends _$AppConfigCopyWithImpl<$Res, _$AppConfigImpl>
    implements _$$AppConfigImplCopyWith<$Res> {
  __$$AppConfigImplCopyWithImpl(
      _$AppConfigImpl _value, $Res Function(_$AppConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shouldShowContentShareOrDownloadButton = null,
    Object? isScreenshotEnabled = null,
    Object? shouldEnableVideoscrollBar = null,
    Object? shouldUseBestScore = null,
  }) {
    return _then(_$AppConfigImpl(
      shouldShowContentShareOrDownloadButton: null ==
              shouldShowContentShareOrDownloadButton
          ? _value.shouldShowContentShareOrDownloadButton
          : shouldShowContentShareOrDownloadButton // ignore: cast_nullable_to_non_nullable
              as bool,
      isScreenshotEnabled: null == isScreenshotEnabled
          ? _value.isScreenshotEnabled
          : isScreenshotEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldEnableVideoscrollBar: null == shouldEnableVideoscrollBar
          ? _value.shouldEnableVideoscrollBar
          : shouldEnableVideoscrollBar // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldUseBestScore: null == shouldUseBestScore
          ? _value.shouldUseBestScore
          : shouldUseBestScore // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppConfigImpl extends _AppConfig {
  _$AppConfigImpl(
      {@JsonKey(name: "share_button_for_poster")
      required this.shouldShowContentShareOrDownloadButton,
      @JsonKey(name: "screenshot_enabled") required this.isScreenshotEnabled,
      @JsonKey(name: "enable_videoscroll_bar")
      required this.shouldEnableVideoscrollBar,
      @JsonKey(
          name: "is_best_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      required this.shouldUseBestScore})
      : super._();

  factory _$AppConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppConfigImplFromJson(json);

  @override
  @JsonKey(name: "share_button_for_poster")
  final bool shouldShowContentShareOrDownloadButton;
  @override
  @JsonKey(name: "screenshot_enabled")
  final bool isScreenshotEnabled;
  @override
  @JsonKey(name: "enable_videoscroll_bar")
  final bool shouldEnableVideoscrollBar;
  @override
  @JsonKey(
      name: "is_best_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  final bool shouldUseBestScore;

  @override
  String toString() {
    return 'AppConfig(shouldShowContentShareOrDownloadButton: $shouldShowContentShareOrDownloadButton, isScreenshotEnabled: $isScreenshotEnabled, shouldEnableVideoscrollBar: $shouldEnableVideoscrollBar, shouldUseBestScore: $shouldUseBestScore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppConfigImpl &&
            (identical(other.shouldShowContentShareOrDownloadButton,
                    shouldShowContentShareOrDownloadButton) ||
                other.shouldShowContentShareOrDownloadButton ==
                    shouldShowContentShareOrDownloadButton) &&
            (identical(other.isScreenshotEnabled, isScreenshotEnabled) ||
                other.isScreenshotEnabled == isScreenshotEnabled) &&
            (identical(other.shouldEnableVideoscrollBar,
                    shouldEnableVideoscrollBar) ||
                other.shouldEnableVideoscrollBar ==
                    shouldEnableVideoscrollBar) &&
            (identical(other.shouldUseBestScore, shouldUseBestScore) ||
                other.shouldUseBestScore == shouldUseBestScore));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      shouldShowContentShareOrDownloadButton,
      isScreenshotEnabled,
      shouldEnableVideoscrollBar,
      shouldUseBestScore);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AppConfigImplCopyWith<_$AppConfigImpl> get copyWith =>
      __$$AppConfigImplCopyWithImpl<_$AppConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppConfigImplToJson(
      this,
    );
  }
}

abstract class _AppConfig extends AppConfig {
  factory _AppConfig(
      {@JsonKey(name: "share_button_for_poster")
      required final bool shouldShowContentShareOrDownloadButton,
      @JsonKey(name: "screenshot_enabled")
      required final bool isScreenshotEnabled,
      @JsonKey(name: "enable_videoscroll_bar")
      required final bool shouldEnableVideoscrollBar,
      @JsonKey(
          name: "is_best_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      required final bool shouldUseBestScore}) = _$AppConfigImpl;
  _AppConfig._() : super._();

  factory _AppConfig.fromJson(Map<String, dynamic> json) =
      _$AppConfigImpl.fromJson;

  @override
  @JsonKey(name: "share_button_for_poster")
  bool get shouldShowContentShareOrDownloadButton;
  @override
  @JsonKey(name: "screenshot_enabled")
  bool get isScreenshotEnabled;
  @override
  @JsonKey(name: "enable_videoscroll_bar")
  bool get shouldEnableVideoscrollBar;
  @override
  @JsonKey(
      name: "is_best_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  bool get shouldUseBestScore;
  @override
  @JsonKey(ignore: true)
  _$$AppConfigImplCopyWith<_$AppConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Gif _$GifFromJson(Map<String, dynamic> json) {
  return _Gif.fromJson(json);
}

/// @nodoc
mixin _$Gif {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isDownloadable => throw _privateConstructorUsedError;
  @JsonKey(name: "display")
  int get display => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "image_url")
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "image_md5_hash")
  String get imageMd5Hash => throw _privateConstructorUsedError;
  @JsonKey(name: "image_version")
  int get imageVersion => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_url")
  String? get voiceOriginalUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_version")
  int get voiceVersion => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GifCopyWith<Gif> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GifCopyWith<$Res> {
  factory $GifCopyWith(Gif value, $Res Function(Gif) then) =
      _$GifCopyWithImpl<$Res, Gif>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      bool isDownloadable,
      @JsonKey(name: "display") int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "image_md5_hash") String imageMd5Hash,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(name: "voice_url") String? voiceOriginalUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class _$GifCopyWithImpl<$Res, $Val extends Gif> implements $GifCopyWith<$Res> {
  _$GifCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? isDownloadable = null,
    Object? display = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = null,
    Object? imageMd5Hash = null,
    Object? imageVersion = null,
    Object? voiceOriginalUrl = freezed,
    Object? voiceVersion = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isDownloadable: null == isDownloadable
          ? _value.isDownloadable
          : isDownloadable // ignore: cast_nullable_to_non_nullable
              as bool,
      display: null == display
          ? _value.display
          : display // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageMd5Hash: null == imageMd5Hash
          ? _value.imageMd5Hash
          : imageMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      voiceOriginalUrl: freezed == voiceOriginalUrl
          ? _value.voiceOriginalUrl
          : voiceOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GifImplCopyWith<$Res> implements $GifCopyWith<$Res> {
  factory _$$GifImplCopyWith(_$GifImpl value, $Res Function(_$GifImpl) then) =
      __$$GifImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      bool isDownloadable,
      @JsonKey(name: "display") int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "image_md5_hash") String imageMd5Hash,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(name: "voice_url") String? voiceOriginalUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class __$$GifImplCopyWithImpl<$Res> extends _$GifCopyWithImpl<$Res, _$GifImpl>
    implements _$$GifImplCopyWith<$Res> {
  __$$GifImplCopyWithImpl(_$GifImpl _value, $Res Function(_$GifImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? isDownloadable = null,
    Object? display = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = null,
    Object? imageMd5Hash = null,
    Object? imageVersion = null,
    Object? voiceOriginalUrl = freezed,
    Object? voiceVersion = null,
  }) {
    return _then(_$GifImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isDownloadable: null == isDownloadable
          ? _value.isDownloadable
          : isDownloadable // ignore: cast_nullable_to_non_nullable
              as bool,
      display: null == display
          ? _value.display
          : display // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageMd5Hash: null == imageMd5Hash
          ? _value.imageMd5Hash
          : imageMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      voiceOriginalUrl: freezed == voiceOriginalUrl
          ? _value.voiceOriginalUrl
          : voiceOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GifImpl extends _Gif {
  _$GifImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      required this.isDownloadable,
      @JsonKey(name: "display") required this.display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "image_url") required this.imageUrl,
      @JsonKey(name: "image_md5_hash") required this.imageMd5Hash,
      @JsonKey(name: "image_version") required this.imageVersion,
      @JsonKey(name: "voice_url") this.voiceOriginalUrl,
      @JsonKey(name: "voice_version") required this.voiceVersion})
      : super._();

  factory _$GifImpl.fromJson(Map<String, dynamic> json) =>
      _$$GifImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  final bool isDownloadable;
  @override
  @JsonKey(name: "display")
  final int display;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "image_url")
  final String imageUrl;
  @override
  @JsonKey(name: "image_md5_hash")
  final String imageMd5Hash;
  @override
  @JsonKey(name: "image_version")
  final int imageVersion;
  @override
  @JsonKey(name: "voice_url")
  final String? voiceOriginalUrl;
  @override
  @JsonKey(name: "voice_version")
  final int voiceVersion;

  @override
  String toString() {
    return 'Gif(id: $id, name: $name, description: $description, isDownloadable: $isDownloadable, display: $display, createdAt: $createdAt, updatedAt: $updatedAt, imageUrl: $imageUrl, imageMd5Hash: $imageMd5Hash, imageVersion: $imageVersion, voiceOriginalUrl: $voiceOriginalUrl, voiceVersion: $voiceVersion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GifImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isDownloadable, isDownloadable) ||
                other.isDownloadable == isDownloadable) &&
            (identical(other.display, display) || other.display == display) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.imageMd5Hash, imageMd5Hash) ||
                other.imageMd5Hash == imageMd5Hash) &&
            (identical(other.imageVersion, imageVersion) ||
                other.imageVersion == imageVersion) &&
            (identical(other.voiceOriginalUrl, voiceOriginalUrl) ||
                other.voiceOriginalUrl == voiceOriginalUrl) &&
            (identical(other.voiceVersion, voiceVersion) ||
                other.voiceVersion == voiceVersion));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      description,
      isDownloadable,
      display,
      createdAt,
      updatedAt,
      imageUrl,
      imageMd5Hash,
      imageVersion,
      voiceOriginalUrl,
      voiceVersion);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GifImplCopyWith<_$GifImpl> get copyWith =>
      __$$GifImplCopyWithImpl<_$GifImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GifImplToJson(
      this,
    );
  }
}

abstract class _Gif extends Gif {
  factory _Gif(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool isDownloadable,
      @JsonKey(name: "display") required final int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "image_url") required final String imageUrl,
      @JsonKey(name: "image_md5_hash") required final String imageMd5Hash,
      @JsonKey(name: "image_version") required final int imageVersion,
      @JsonKey(name: "voice_url") final String? voiceOriginalUrl,
      @JsonKey(name: "voice_version")
      required final int voiceVersion}) = _$GifImpl;
  _Gif._() : super._();

  factory _Gif.fromJson(Map<String, dynamic> json) = _$GifImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isDownloadable;
  @override
  @JsonKey(name: "display")
  int get display;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "image_url")
  String get imageUrl;
  @override
  @JsonKey(name: "image_md5_hash")
  String get imageMd5Hash;
  @override
  @JsonKey(name: "image_version")
  int get imageVersion;
  @override
  @JsonKey(name: "voice_url")
  String? get voiceOriginalUrl;
  @override
  @JsonKey(name: "voice_version")
  int get voiceVersion;
  @override
  @JsonKey(ignore: true)
  _$$GifImplCopyWith<_$GifImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WebLink _$WebLinkFromJson(Map<String, dynamic> json) {
  return _WebLink.fromJson(json);
}

/// @nodoc
mixin _$WebLink {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "link")
  String get link => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WebLinkCopyWith<WebLink> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebLinkCopyWith<$Res> {
  factory $WebLinkCopyWith(WebLink value, $Res Function(WebLink) then) =
      _$WebLinkCopyWithImpl<$Res, WebLink>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "link") String link});
}

/// @nodoc
class _$WebLinkCopyWithImpl<$Res, $Val extends WebLink>
    implements $WebLinkCopyWith<$Res> {
  _$WebLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? link = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WebLinkImplCopyWith<$Res> implements $WebLinkCopyWith<$Res> {
  factory _$$WebLinkImplCopyWith(
          _$WebLinkImpl value, $Res Function(_$WebLinkImpl) then) =
      __$$WebLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "link") String link});
}

/// @nodoc
class __$$WebLinkImplCopyWithImpl<$Res>
    extends _$WebLinkCopyWithImpl<$Res, _$WebLinkImpl>
    implements _$$WebLinkImplCopyWith<$Res> {
  __$$WebLinkImplCopyWithImpl(
      _$WebLinkImpl _value, $Res Function(_$WebLinkImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? link = null,
  }) {
    return _then(_$WebLinkImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WebLinkImpl extends _WebLink {
  _$WebLinkImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "link") required this.link})
      : super._();

  factory _$WebLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$WebLinkImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "link")
  final String link;

  @override
  String toString() {
    return 'WebLink(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, link: $link)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebLinkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.link, link) || other.link == link));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, description, createdAt, updatedAt, link);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WebLinkImplCopyWith<_$WebLinkImpl> get copyWith =>
      __$$WebLinkImplCopyWithImpl<_$WebLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WebLinkImplToJson(
      this,
    );
  }
}

abstract class _WebLink extends WebLink {
  factory _WebLink(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "link") required final String link}) = _$WebLinkImpl;
  _WebLink._() : super._();

  factory _WebLink.fromJson(Map<String, dynamic> json) = _$WebLinkImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "link")
  String get link;
  @override
  @JsonKey(ignore: true)
  _$$WebLinkImplCopyWith<_$WebLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveContentStyle _$ActiveContentStyleFromJson(Map<String, dynamic> json) {
  return _ActiveContentStyle.fromJson(json);
}

/// @nodoc
mixin _$ActiveContentStyle {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "text_color")
  String get textColor => throw _privateConstructorUsedError;
  @JsonKey(name: "highlight_text_color")
  String get highlightTextColor => throw _privateConstructorUsedError;
  @JsonKey(name: "other_text_color")
  String get otherTextColor => throw _privateConstructorUsedError;
  @JsonKey(name: "font_family")
  String get fontFamily => throw _privateConstructorUsedError;
  @JsonKey(name: "other_font_family")
  String get otherFontFamily => throw _privateConstructorUsedError;
  @JsonKey(name: "bg_color")
  String get backgroundColor => throw _privateConstructorUsedError;
  @JsonKey(name: "bg_full_image")
  String get backgroundFullImage => throw _privateConstructorUsedError;
  @JsonKey(name: "bg_half_image")
  String get backgroundHalfImage => throw _privateConstructorUsedError;
  @JsonKey(name: "bg_quarter_image")
  String get backgroundQuarterImage => throw _privateConstructorUsedError;
  @JsonKey(name: "image_base_url")
  String get imageBaseUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "image_folder")
  String get imageFolder => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ActiveContentStyleCopyWith<ActiveContentStyle> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveContentStyleCopyWith<$Res> {
  factory $ActiveContentStyleCopyWith(
          ActiveContentStyle value, $Res Function(ActiveContentStyle) then) =
      _$ActiveContentStyleCopyWithImpl<$Res, ActiveContentStyle>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "text_color") String textColor,
      @JsonKey(name: "highlight_text_color") String highlightTextColor,
      @JsonKey(name: "other_text_color") String otherTextColor,
      @JsonKey(name: "font_family") String fontFamily,
      @JsonKey(name: "other_font_family") String otherFontFamily,
      @JsonKey(name: "bg_color") String backgroundColor,
      @JsonKey(name: "bg_full_image") String backgroundFullImage,
      @JsonKey(name: "bg_half_image") String backgroundHalfImage,
      @JsonKey(name: "bg_quarter_image") String backgroundQuarterImage,
      @JsonKey(name: "image_base_url") String imageBaseUrl,
      @JsonKey(name: "image_folder") String imageFolder});
}

/// @nodoc
class _$ActiveContentStyleCopyWithImpl<$Res, $Val extends ActiveContentStyle>
    implements $ActiveContentStyleCopyWith<$Res> {
  _$ActiveContentStyleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? textColor = null,
    Object? highlightTextColor = null,
    Object? otherTextColor = null,
    Object? fontFamily = null,
    Object? otherFontFamily = null,
    Object? backgroundColor = null,
    Object? backgroundFullImage = null,
    Object? backgroundHalfImage = null,
    Object? backgroundQuarterImage = null,
    Object? imageBaseUrl = null,
    Object? imageFolder = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      textColor: null == textColor
          ? _value.textColor
          : textColor // ignore: cast_nullable_to_non_nullable
              as String,
      highlightTextColor: null == highlightTextColor
          ? _value.highlightTextColor
          : highlightTextColor // ignore: cast_nullable_to_non_nullable
              as String,
      otherTextColor: null == otherTextColor
          ? _value.otherTextColor
          : otherTextColor // ignore: cast_nullable_to_non_nullable
              as String,
      fontFamily: null == fontFamily
          ? _value.fontFamily
          : fontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      otherFontFamily: null == otherFontFamily
          ? _value.otherFontFamily
          : otherFontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundColor: null == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundFullImage: null == backgroundFullImage
          ? _value.backgroundFullImage
          : backgroundFullImage // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundHalfImage: null == backgroundHalfImage
          ? _value.backgroundHalfImage
          : backgroundHalfImage // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundQuarterImage: null == backgroundQuarterImage
          ? _value.backgroundQuarterImage
          : backgroundQuarterImage // ignore: cast_nullable_to_non_nullable
              as String,
      imageBaseUrl: null == imageBaseUrl
          ? _value.imageBaseUrl
          : imageBaseUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageFolder: null == imageFolder
          ? _value.imageFolder
          : imageFolder // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActiveContentStyleImplCopyWith<$Res>
    implements $ActiveContentStyleCopyWith<$Res> {
  factory _$$ActiveContentStyleImplCopyWith(_$ActiveContentStyleImpl value,
          $Res Function(_$ActiveContentStyleImpl) then) =
      __$$ActiveContentStyleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "text_color") String textColor,
      @JsonKey(name: "highlight_text_color") String highlightTextColor,
      @JsonKey(name: "other_text_color") String otherTextColor,
      @JsonKey(name: "font_family") String fontFamily,
      @JsonKey(name: "other_font_family") String otherFontFamily,
      @JsonKey(name: "bg_color") String backgroundColor,
      @JsonKey(name: "bg_full_image") String backgroundFullImage,
      @JsonKey(name: "bg_half_image") String backgroundHalfImage,
      @JsonKey(name: "bg_quarter_image") String backgroundQuarterImage,
      @JsonKey(name: "image_base_url") String imageBaseUrl,
      @JsonKey(name: "image_folder") String imageFolder});
}

/// @nodoc
class __$$ActiveContentStyleImplCopyWithImpl<$Res>
    extends _$ActiveContentStyleCopyWithImpl<$Res, _$ActiveContentStyleImpl>
    implements _$$ActiveContentStyleImplCopyWith<$Res> {
  __$$ActiveContentStyleImplCopyWithImpl(_$ActiveContentStyleImpl _value,
      $Res Function(_$ActiveContentStyleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? textColor = null,
    Object? highlightTextColor = null,
    Object? otherTextColor = null,
    Object? fontFamily = null,
    Object? otherFontFamily = null,
    Object? backgroundColor = null,
    Object? backgroundFullImage = null,
    Object? backgroundHalfImage = null,
    Object? backgroundQuarterImage = null,
    Object? imageBaseUrl = null,
    Object? imageFolder = null,
  }) {
    return _then(_$ActiveContentStyleImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      textColor: null == textColor
          ? _value.textColor
          : textColor // ignore: cast_nullable_to_non_nullable
              as String,
      highlightTextColor: null == highlightTextColor
          ? _value.highlightTextColor
          : highlightTextColor // ignore: cast_nullable_to_non_nullable
              as String,
      otherTextColor: null == otherTextColor
          ? _value.otherTextColor
          : otherTextColor // ignore: cast_nullable_to_non_nullable
              as String,
      fontFamily: null == fontFamily
          ? _value.fontFamily
          : fontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      otherFontFamily: null == otherFontFamily
          ? _value.otherFontFamily
          : otherFontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundColor: null == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundFullImage: null == backgroundFullImage
          ? _value.backgroundFullImage
          : backgroundFullImage // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundHalfImage: null == backgroundHalfImage
          ? _value.backgroundHalfImage
          : backgroundHalfImage // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundQuarterImage: null == backgroundQuarterImage
          ? _value.backgroundQuarterImage
          : backgroundQuarterImage // ignore: cast_nullable_to_non_nullable
              as String,
      imageBaseUrl: null == imageBaseUrl
          ? _value.imageBaseUrl
          : imageBaseUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageFolder: null == imageFolder
          ? _value.imageFolder
          : imageFolder // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveContentStyleImpl extends _ActiveContentStyle {
  _$ActiveContentStyleImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "text_color") required this.textColor,
      @JsonKey(name: "highlight_text_color") required this.highlightTextColor,
      @JsonKey(name: "other_text_color") required this.otherTextColor,
      @JsonKey(name: "font_family") required this.fontFamily,
      @JsonKey(name: "other_font_family") required this.otherFontFamily,
      @JsonKey(name: "bg_color") required this.backgroundColor,
      @JsonKey(name: "bg_full_image") required this.backgroundFullImage,
      @JsonKey(name: "bg_half_image") required this.backgroundHalfImage,
      @JsonKey(name: "bg_quarter_image") required this.backgroundQuarterImage,
      @JsonKey(name: "image_base_url") required this.imageBaseUrl,
      @JsonKey(name: "image_folder") required this.imageFolder})
      : super._();

  factory _$ActiveContentStyleImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveContentStyleImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "text_color")
  final String textColor;
  @override
  @JsonKey(name: "highlight_text_color")
  final String highlightTextColor;
  @override
  @JsonKey(name: "other_text_color")
  final String otherTextColor;
  @override
  @JsonKey(name: "font_family")
  final String fontFamily;
  @override
  @JsonKey(name: "other_font_family")
  final String otherFontFamily;
  @override
  @JsonKey(name: "bg_color")
  final String backgroundColor;
  @override
  @JsonKey(name: "bg_full_image")
  final String backgroundFullImage;
  @override
  @JsonKey(name: "bg_half_image")
  final String backgroundHalfImage;
  @override
  @JsonKey(name: "bg_quarter_image")
  final String backgroundQuarterImage;
  @override
  @JsonKey(name: "image_base_url")
  final String imageBaseUrl;
  @override
  @JsonKey(name: "image_folder")
  final String imageFolder;

  @override
  String toString() {
    return 'ActiveContentStyle(id: $id, name: $name, textColor: $textColor, highlightTextColor: $highlightTextColor, otherTextColor: $otherTextColor, fontFamily: $fontFamily, otherFontFamily: $otherFontFamily, backgroundColor: $backgroundColor, backgroundFullImage: $backgroundFullImage, backgroundHalfImage: $backgroundHalfImage, backgroundQuarterImage: $backgroundQuarterImage, imageBaseUrl: $imageBaseUrl, imageFolder: $imageFolder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveContentStyleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.textColor, textColor) ||
                other.textColor == textColor) &&
            (identical(other.highlightTextColor, highlightTextColor) ||
                other.highlightTextColor == highlightTextColor) &&
            (identical(other.otherTextColor, otherTextColor) ||
                other.otherTextColor == otherTextColor) &&
            (identical(other.fontFamily, fontFamily) ||
                other.fontFamily == fontFamily) &&
            (identical(other.otherFontFamily, otherFontFamily) ||
                other.otherFontFamily == otherFontFamily) &&
            (identical(other.backgroundColor, backgroundColor) ||
                other.backgroundColor == backgroundColor) &&
            (identical(other.backgroundFullImage, backgroundFullImage) ||
                other.backgroundFullImage == backgroundFullImage) &&
            (identical(other.backgroundHalfImage, backgroundHalfImage) ||
                other.backgroundHalfImage == backgroundHalfImage) &&
            (identical(other.backgroundQuarterImage, backgroundQuarterImage) ||
                other.backgroundQuarterImage == backgroundQuarterImage) &&
            (identical(other.imageBaseUrl, imageBaseUrl) ||
                other.imageBaseUrl == imageBaseUrl) &&
            (identical(other.imageFolder, imageFolder) ||
                other.imageFolder == imageFolder));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      textColor,
      highlightTextColor,
      otherTextColor,
      fontFamily,
      otherFontFamily,
      backgroundColor,
      backgroundFullImage,
      backgroundHalfImage,
      backgroundQuarterImage,
      imageBaseUrl,
      imageFolder);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveContentStyleImplCopyWith<_$ActiveContentStyleImpl> get copyWith =>
      __$$ActiveContentStyleImplCopyWithImpl<_$ActiveContentStyleImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveContentStyleImplToJson(
      this,
    );
  }
}

abstract class _ActiveContentStyle extends ActiveContentStyle {
  factory _ActiveContentStyle(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "text_color") required final String textColor,
      @JsonKey(name: "highlight_text_color")
      required final String highlightTextColor,
      @JsonKey(name: "other_text_color") required final String otherTextColor,
      @JsonKey(name: "font_family") required final String fontFamily,
      @JsonKey(name: "other_font_family") required final String otherFontFamily,
      @JsonKey(name: "bg_color") required final String backgroundColor,
      @JsonKey(name: "bg_full_image") required final String backgroundFullImage,
      @JsonKey(name: "bg_half_image") required final String backgroundHalfImage,
      @JsonKey(name: "bg_quarter_image")
      required final String backgroundQuarterImage,
      @JsonKey(name: "image_base_url") required final String imageBaseUrl,
      @JsonKey(name: "image_folder")
      required final String imageFolder}) = _$ActiveContentStyleImpl;
  _ActiveContentStyle._() : super._();

  factory _ActiveContentStyle.fromJson(Map<String, dynamic> json) =
      _$ActiveContentStyleImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "text_color")
  String get textColor;
  @override
  @JsonKey(name: "highlight_text_color")
  String get highlightTextColor;
  @override
  @JsonKey(name: "other_text_color")
  String get otherTextColor;
  @override
  @JsonKey(name: "font_family")
  String get fontFamily;
  @override
  @JsonKey(name: "other_font_family")
  String get otherFontFamily;
  @override
  @JsonKey(name: "bg_color")
  String get backgroundColor;
  @override
  @JsonKey(name: "bg_full_image")
  String get backgroundFullImage;
  @override
  @JsonKey(name: "bg_half_image")
  String get backgroundHalfImage;
  @override
  @JsonKey(name: "bg_quarter_image")
  String get backgroundQuarterImage;
  @override
  @JsonKey(name: "image_base_url")
  String get imageBaseUrl;
  @override
  @JsonKey(name: "image_folder")
  String get imageFolder;
  @override
  @JsonKey(ignore: true)
  _$$ActiveContentStyleImplCopyWith<_$ActiveContentStyleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveContent _$ActiveContentFromJson(Map<String, dynamic> json) {
  return _ActiveContent.fromJson(json);
}

/// @nodoc
mixin _$ActiveContent {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "template_type_id")
  int get templateTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "heading")
  String get heading => throw _privateConstructorUsedError;
  @JsonKey(name: "headline")
  String get headline => throw _privateConstructorUsedError;
  @JsonKey(name: "sub_heading")
  String get subHeading => throw _privateConstructorUsedError;
  @JsonKey(name: "text1")
  String get text1 => throw _privateConstructorUsedError;
  @JsonKey(name: "text2")
  String get text2 => throw _privateConstructorUsedError;
  @JsonKey(name: "text3")
  String get text3 => throw _privateConstructorUsedError;
  @JsonKey(name: "text4")
  String get text4 => throw _privateConstructorUsedError;
  @JsonKey(name: "text5")
  String get text5 => throw _privateConstructorUsedError;
  @JsonKey(name: "text6")
  String get text6 => throw _privateConstructorUsedError;
  @JsonKey(name: "text7")
  String get text7 => throw _privateConstructorUsedError;
  @JsonKey(name: "text8")
  String get text8 => throw _privateConstructorUsedError;
  @JsonKey(name: "text9")
  String get text9 => throw _privateConstructorUsedError;
  @JsonKey(name: "footer_text")
  String get footerText => throw _privateConstructorUsedError;
  @JsonKey(name: "image1")
  String get image1 => throw _privateConstructorUsedError;
  @JsonKey(name: "image2")
  String get image2 => throw _privateConstructorUsedError;
  @JsonKey(name: "image3")
  String get image3 => throw _privateConstructorUsedError;
  @JsonKey(name: "image4")
  String get image4 => throw _privateConstructorUsedError;
  @JsonKey(name: "image5")
  String get image5 => throw _privateConstructorUsedError;
  @JsonKey(name: "disclaimer")
  String get disclaimer => throw _privateConstructorUsedError;
  @JsonKey(name: "key_texts")
  String get keyTexts => throw _privateConstructorUsedError;
  @JsonKey(name: "bullet_image")
  String get bulletImage => throw _privateConstructorUsedError;
  @JsonKey(name: "company_logo")
  String get companyLogo => throw _privateConstructorUsedError;
  @JsonKey(name: "background_type")
  int get backgroundType => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_url")
  String get voiceUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_version")
  int get voiceVersion => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ActiveContentCopyWith<ActiveContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveContentCopyWith<$Res> {
  factory $ActiveContentCopyWith(
          ActiveContent value, $Res Function(ActiveContent) then) =
      _$ActiveContentCopyWithImpl<$Res, ActiveContent>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "template_type_id") int templateTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "heading") String heading,
      @JsonKey(name: "headline") String headline,
      @JsonKey(name: "sub_heading") String subHeading,
      @JsonKey(name: "text1") String text1,
      @JsonKey(name: "text2") String text2,
      @JsonKey(name: "text3") String text3,
      @JsonKey(name: "text4") String text4,
      @JsonKey(name: "text5") String text5,
      @JsonKey(name: "text6") String text6,
      @JsonKey(name: "text7") String text7,
      @JsonKey(name: "text8") String text8,
      @JsonKey(name: "text9") String text9,
      @JsonKey(name: "footer_text") String footerText,
      @JsonKey(name: "image1") String image1,
      @JsonKey(name: "image2") String image2,
      @JsonKey(name: "image3") String image3,
      @JsonKey(name: "image4") String image4,
      @JsonKey(name: "image5") String image5,
      @JsonKey(name: "disclaimer") String disclaimer,
      @JsonKey(name: "key_texts") String keyTexts,
      @JsonKey(name: "bullet_image") String bulletImage,
      @JsonKey(name: "company_logo") String companyLogo,
      @JsonKey(name: "background_type") int backgroundType,
      @JsonKey(name: "voice_url") String voiceUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class _$ActiveContentCopyWithImpl<$Res, $Val extends ActiveContent>
    implements $ActiveContentCopyWith<$Res> {
  _$ActiveContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? templateTypeId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? heading = null,
    Object? headline = null,
    Object? subHeading = null,
    Object? text1 = null,
    Object? text2 = null,
    Object? text3 = null,
    Object? text4 = null,
    Object? text5 = null,
    Object? text6 = null,
    Object? text7 = null,
    Object? text8 = null,
    Object? text9 = null,
    Object? footerText = null,
    Object? image1 = null,
    Object? image2 = null,
    Object? image3 = null,
    Object? image4 = null,
    Object? image5 = null,
    Object? disclaimer = null,
    Object? keyTexts = null,
    Object? bulletImage = null,
    Object? companyLogo = null,
    Object? backgroundType = null,
    Object? voiceUrl = null,
    Object? voiceVersion = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      templateTypeId: null == templateTypeId
          ? _value.templateTypeId
          : templateTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as String,
      headline: null == headline
          ? _value.headline
          : headline // ignore: cast_nullable_to_non_nullable
              as String,
      subHeading: null == subHeading
          ? _value.subHeading
          : subHeading // ignore: cast_nullable_to_non_nullable
              as String,
      text1: null == text1
          ? _value.text1
          : text1 // ignore: cast_nullable_to_non_nullable
              as String,
      text2: null == text2
          ? _value.text2
          : text2 // ignore: cast_nullable_to_non_nullable
              as String,
      text3: null == text3
          ? _value.text3
          : text3 // ignore: cast_nullable_to_non_nullable
              as String,
      text4: null == text4
          ? _value.text4
          : text4 // ignore: cast_nullable_to_non_nullable
              as String,
      text5: null == text5
          ? _value.text5
          : text5 // ignore: cast_nullable_to_non_nullable
              as String,
      text6: null == text6
          ? _value.text6
          : text6 // ignore: cast_nullable_to_non_nullable
              as String,
      text7: null == text7
          ? _value.text7
          : text7 // ignore: cast_nullable_to_non_nullable
              as String,
      text8: null == text8
          ? _value.text8
          : text8 // ignore: cast_nullable_to_non_nullable
              as String,
      text9: null == text9
          ? _value.text9
          : text9 // ignore: cast_nullable_to_non_nullable
              as String,
      footerText: null == footerText
          ? _value.footerText
          : footerText // ignore: cast_nullable_to_non_nullable
              as String,
      image1: null == image1
          ? _value.image1
          : image1 // ignore: cast_nullable_to_non_nullable
              as String,
      image2: null == image2
          ? _value.image2
          : image2 // ignore: cast_nullable_to_non_nullable
              as String,
      image3: null == image3
          ? _value.image3
          : image3 // ignore: cast_nullable_to_non_nullable
              as String,
      image4: null == image4
          ? _value.image4
          : image4 // ignore: cast_nullable_to_non_nullable
              as String,
      image5: null == image5
          ? _value.image5
          : image5 // ignore: cast_nullable_to_non_nullable
              as String,
      disclaimer: null == disclaimer
          ? _value.disclaimer
          : disclaimer // ignore: cast_nullable_to_non_nullable
              as String,
      keyTexts: null == keyTexts
          ? _value.keyTexts
          : keyTexts // ignore: cast_nullable_to_non_nullable
              as String,
      bulletImage: null == bulletImage
          ? _value.bulletImage
          : bulletImage // ignore: cast_nullable_to_non_nullable
              as String,
      companyLogo: null == companyLogo
          ? _value.companyLogo
          : companyLogo // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundType: null == backgroundType
          ? _value.backgroundType
          : backgroundType // ignore: cast_nullable_to_non_nullable
              as int,
      voiceUrl: null == voiceUrl
          ? _value.voiceUrl
          : voiceUrl // ignore: cast_nullable_to_non_nullable
              as String,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActiveContentImplCopyWith<$Res>
    implements $ActiveContentCopyWith<$Res> {
  factory _$$ActiveContentImplCopyWith(
          _$ActiveContentImpl value, $Res Function(_$ActiveContentImpl) then) =
      __$$ActiveContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "template_type_id") int templateTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "heading") String heading,
      @JsonKey(name: "headline") String headline,
      @JsonKey(name: "sub_heading") String subHeading,
      @JsonKey(name: "text1") String text1,
      @JsonKey(name: "text2") String text2,
      @JsonKey(name: "text3") String text3,
      @JsonKey(name: "text4") String text4,
      @JsonKey(name: "text5") String text5,
      @JsonKey(name: "text6") String text6,
      @JsonKey(name: "text7") String text7,
      @JsonKey(name: "text8") String text8,
      @JsonKey(name: "text9") String text9,
      @JsonKey(name: "footer_text") String footerText,
      @JsonKey(name: "image1") String image1,
      @JsonKey(name: "image2") String image2,
      @JsonKey(name: "image3") String image3,
      @JsonKey(name: "image4") String image4,
      @JsonKey(name: "image5") String image5,
      @JsonKey(name: "disclaimer") String disclaimer,
      @JsonKey(name: "key_texts") String keyTexts,
      @JsonKey(name: "bullet_image") String bulletImage,
      @JsonKey(name: "company_logo") String companyLogo,
      @JsonKey(name: "background_type") int backgroundType,
      @JsonKey(name: "voice_url") String voiceUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class __$$ActiveContentImplCopyWithImpl<$Res>
    extends _$ActiveContentCopyWithImpl<$Res, _$ActiveContentImpl>
    implements _$$ActiveContentImplCopyWith<$Res> {
  __$$ActiveContentImplCopyWithImpl(
      _$ActiveContentImpl _value, $Res Function(_$ActiveContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? templateTypeId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? heading = null,
    Object? headline = null,
    Object? subHeading = null,
    Object? text1 = null,
    Object? text2 = null,
    Object? text3 = null,
    Object? text4 = null,
    Object? text5 = null,
    Object? text6 = null,
    Object? text7 = null,
    Object? text8 = null,
    Object? text9 = null,
    Object? footerText = null,
    Object? image1 = null,
    Object? image2 = null,
    Object? image3 = null,
    Object? image4 = null,
    Object? image5 = null,
    Object? disclaimer = null,
    Object? keyTexts = null,
    Object? bulletImage = null,
    Object? companyLogo = null,
    Object? backgroundType = null,
    Object? voiceUrl = null,
    Object? voiceVersion = null,
  }) {
    return _then(_$ActiveContentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      templateTypeId: null == templateTypeId
          ? _value.templateTypeId
          : templateTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as String,
      headline: null == headline
          ? _value.headline
          : headline // ignore: cast_nullable_to_non_nullable
              as String,
      subHeading: null == subHeading
          ? _value.subHeading
          : subHeading // ignore: cast_nullable_to_non_nullable
              as String,
      text1: null == text1
          ? _value.text1
          : text1 // ignore: cast_nullable_to_non_nullable
              as String,
      text2: null == text2
          ? _value.text2
          : text2 // ignore: cast_nullable_to_non_nullable
              as String,
      text3: null == text3
          ? _value.text3
          : text3 // ignore: cast_nullable_to_non_nullable
              as String,
      text4: null == text4
          ? _value.text4
          : text4 // ignore: cast_nullable_to_non_nullable
              as String,
      text5: null == text5
          ? _value.text5
          : text5 // ignore: cast_nullable_to_non_nullable
              as String,
      text6: null == text6
          ? _value.text6
          : text6 // ignore: cast_nullable_to_non_nullable
              as String,
      text7: null == text7
          ? _value.text7
          : text7 // ignore: cast_nullable_to_non_nullable
              as String,
      text8: null == text8
          ? _value.text8
          : text8 // ignore: cast_nullable_to_non_nullable
              as String,
      text9: null == text9
          ? _value.text9
          : text9 // ignore: cast_nullable_to_non_nullable
              as String,
      footerText: null == footerText
          ? _value.footerText
          : footerText // ignore: cast_nullable_to_non_nullable
              as String,
      image1: null == image1
          ? _value.image1
          : image1 // ignore: cast_nullable_to_non_nullable
              as String,
      image2: null == image2
          ? _value.image2
          : image2 // ignore: cast_nullable_to_non_nullable
              as String,
      image3: null == image3
          ? _value.image3
          : image3 // ignore: cast_nullable_to_non_nullable
              as String,
      image4: null == image4
          ? _value.image4
          : image4 // ignore: cast_nullable_to_non_nullable
              as String,
      image5: null == image5
          ? _value.image5
          : image5 // ignore: cast_nullable_to_non_nullable
              as String,
      disclaimer: null == disclaimer
          ? _value.disclaimer
          : disclaimer // ignore: cast_nullable_to_non_nullable
              as String,
      keyTexts: null == keyTexts
          ? _value.keyTexts
          : keyTexts // ignore: cast_nullable_to_non_nullable
              as String,
      bulletImage: null == bulletImage
          ? _value.bulletImage
          : bulletImage // ignore: cast_nullable_to_non_nullable
              as String,
      companyLogo: null == companyLogo
          ? _value.companyLogo
          : companyLogo // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundType: null == backgroundType
          ? _value.backgroundType
          : backgroundType // ignore: cast_nullable_to_non_nullable
              as int,
      voiceUrl: null == voiceUrl
          ? _value.voiceUrl
          : voiceUrl // ignore: cast_nullable_to_non_nullable
              as String,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveContentImpl extends _ActiveContent {
  _$ActiveContentImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "template_type_id") required this.templateTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "heading") required this.heading,
      @JsonKey(name: "headline") required this.headline,
      @JsonKey(name: "sub_heading") required this.subHeading,
      @JsonKey(name: "text1") required this.text1,
      @JsonKey(name: "text2") required this.text2,
      @JsonKey(name: "text3") required this.text3,
      @JsonKey(name: "text4") required this.text4,
      @JsonKey(name: "text5") required this.text5,
      @JsonKey(name: "text6") required this.text6,
      @JsonKey(name: "text7") required this.text7,
      @JsonKey(name: "text8") required this.text8,
      @JsonKey(name: "text9") required this.text9,
      @JsonKey(name: "footer_text") required this.footerText,
      @JsonKey(name: "image1") required this.image1,
      @JsonKey(name: "image2") required this.image2,
      @JsonKey(name: "image3") required this.image3,
      @JsonKey(name: "image4") required this.image4,
      @JsonKey(name: "image5") required this.image5,
      @JsonKey(name: "disclaimer") required this.disclaimer,
      @JsonKey(name: "key_texts") required this.keyTexts,
      @JsonKey(name: "bullet_image") required this.bulletImage,
      @JsonKey(name: "company_logo") required this.companyLogo,
      @JsonKey(name: "background_type") required this.backgroundType,
      @JsonKey(name: "voice_url") required this.voiceUrl,
      @JsonKey(name: "voice_version") required this.voiceVersion})
      : super._();

  factory _$ActiveContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveContentImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "template_type_id")
  final int templateTypeId;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "heading")
  final String heading;
  @override
  @JsonKey(name: "headline")
  final String headline;
  @override
  @JsonKey(name: "sub_heading")
  final String subHeading;
  @override
  @JsonKey(name: "text1")
  final String text1;
  @override
  @JsonKey(name: "text2")
  final String text2;
  @override
  @JsonKey(name: "text3")
  final String text3;
  @override
  @JsonKey(name: "text4")
  final String text4;
  @override
  @JsonKey(name: "text5")
  final String text5;
  @override
  @JsonKey(name: "text6")
  final String text6;
  @override
  @JsonKey(name: "text7")
  final String text7;
  @override
  @JsonKey(name: "text8")
  final String text8;
  @override
  @JsonKey(name: "text9")
  final String text9;
  @override
  @JsonKey(name: "footer_text")
  final String footerText;
  @override
  @JsonKey(name: "image1")
  final String image1;
  @override
  @JsonKey(name: "image2")
  final String image2;
  @override
  @JsonKey(name: "image3")
  final String image3;
  @override
  @JsonKey(name: "image4")
  final String image4;
  @override
  @JsonKey(name: "image5")
  final String image5;
  @override
  @JsonKey(name: "disclaimer")
  final String disclaimer;
  @override
  @JsonKey(name: "key_texts")
  final String keyTexts;
  @override
  @JsonKey(name: "bullet_image")
  final String bulletImage;
  @override
  @JsonKey(name: "company_logo")
  final String companyLogo;
  @override
  @JsonKey(name: "background_type")
  final int backgroundType;
  @override
  @JsonKey(name: "voice_url")
  final String voiceUrl;
  @override
  @JsonKey(name: "voice_version")
  final int voiceVersion;

  @override
  String toString() {
    return 'ActiveContent(id: $id, name: $name, description: $description, templateTypeId: $templateTypeId, createdAt: $createdAt, updatedAt: $updatedAt, heading: $heading, headline: $headline, subHeading: $subHeading, text1: $text1, text2: $text2, text3: $text3, text4: $text4, text5: $text5, text6: $text6, text7: $text7, text8: $text8, text9: $text9, footerText: $footerText, image1: $image1, image2: $image2, image3: $image3, image4: $image4, image5: $image5, disclaimer: $disclaimer, keyTexts: $keyTexts, bulletImage: $bulletImage, companyLogo: $companyLogo, backgroundType: $backgroundType, voiceUrl: $voiceUrl, voiceVersion: $voiceVersion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveContentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.templateTypeId, templateTypeId) ||
                other.templateTypeId == templateTypeId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.headline, headline) ||
                other.headline == headline) &&
            (identical(other.subHeading, subHeading) ||
                other.subHeading == subHeading) &&
            (identical(other.text1, text1) || other.text1 == text1) &&
            (identical(other.text2, text2) || other.text2 == text2) &&
            (identical(other.text3, text3) || other.text3 == text3) &&
            (identical(other.text4, text4) || other.text4 == text4) &&
            (identical(other.text5, text5) || other.text5 == text5) &&
            (identical(other.text6, text6) || other.text6 == text6) &&
            (identical(other.text7, text7) || other.text7 == text7) &&
            (identical(other.text8, text8) || other.text8 == text8) &&
            (identical(other.text9, text9) || other.text9 == text9) &&
            (identical(other.footerText, footerText) ||
                other.footerText == footerText) &&
            (identical(other.image1, image1) || other.image1 == image1) &&
            (identical(other.image2, image2) || other.image2 == image2) &&
            (identical(other.image3, image3) || other.image3 == image3) &&
            (identical(other.image4, image4) || other.image4 == image4) &&
            (identical(other.image5, image5) || other.image5 == image5) &&
            (identical(other.disclaimer, disclaimer) ||
                other.disclaimer == disclaimer) &&
            (identical(other.keyTexts, keyTexts) ||
                other.keyTexts == keyTexts) &&
            (identical(other.bulletImage, bulletImage) ||
                other.bulletImage == bulletImage) &&
            (identical(other.companyLogo, companyLogo) ||
                other.companyLogo == companyLogo) &&
            (identical(other.backgroundType, backgroundType) ||
                other.backgroundType == backgroundType) &&
            (identical(other.voiceUrl, voiceUrl) ||
                other.voiceUrl == voiceUrl) &&
            (identical(other.voiceVersion, voiceVersion) ||
                other.voiceVersion == voiceVersion));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        description,
        templateTypeId,
        createdAt,
        updatedAt,
        heading,
        headline,
        subHeading,
        text1,
        text2,
        text3,
        text4,
        text5,
        text6,
        text7,
        text8,
        text9,
        footerText,
        image1,
        image2,
        image3,
        image4,
        image5,
        disclaimer,
        keyTexts,
        bulletImage,
        companyLogo,
        backgroundType,
        voiceUrl,
        voiceVersion
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveContentImplCopyWith<_$ActiveContentImpl> get copyWith =>
      __$$ActiveContentImplCopyWithImpl<_$ActiveContentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveContentImplToJson(
      this,
    );
  }
}

abstract class _ActiveContent extends ActiveContent {
  factory _ActiveContent(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "template_type_id") required final int templateTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "heading") required final String heading,
      @JsonKey(name: "headline") required final String headline,
      @JsonKey(name: "sub_heading") required final String subHeading,
      @JsonKey(name: "text1") required final String text1,
      @JsonKey(name: "text2") required final String text2,
      @JsonKey(name: "text3") required final String text3,
      @JsonKey(name: "text4") required final String text4,
      @JsonKey(name: "text5") required final String text5,
      @JsonKey(name: "text6") required final String text6,
      @JsonKey(name: "text7") required final String text7,
      @JsonKey(name: "text8") required final String text8,
      @JsonKey(name: "text9") required final String text9,
      @JsonKey(name: "footer_text") required final String footerText,
      @JsonKey(name: "image1") required final String image1,
      @JsonKey(name: "image2") required final String image2,
      @JsonKey(name: "image3") required final String image3,
      @JsonKey(name: "image4") required final String image4,
      @JsonKey(name: "image5") required final String image5,
      @JsonKey(name: "disclaimer") required final String disclaimer,
      @JsonKey(name: "key_texts") required final String keyTexts,
      @JsonKey(name: "bullet_image") required final String bulletImage,
      @JsonKey(name: "company_logo") required final String companyLogo,
      @JsonKey(name: "background_type") required final int backgroundType,
      @JsonKey(name: "voice_url") required final String voiceUrl,
      @JsonKey(name: "voice_version")
      required final int voiceVersion}) = _$ActiveContentImpl;
  _ActiveContent._() : super._();

  factory _ActiveContent.fromJson(Map<String, dynamic> json) =
      _$ActiveContentImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "template_type_id")
  int get templateTypeId;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "heading")
  String get heading;
  @override
  @JsonKey(name: "headline")
  String get headline;
  @override
  @JsonKey(name: "sub_heading")
  String get subHeading;
  @override
  @JsonKey(name: "text1")
  String get text1;
  @override
  @JsonKey(name: "text2")
  String get text2;
  @override
  @JsonKey(name: "text3")
  String get text3;
  @override
  @JsonKey(name: "text4")
  String get text4;
  @override
  @JsonKey(name: "text5")
  String get text5;
  @override
  @JsonKey(name: "text6")
  String get text6;
  @override
  @JsonKey(name: "text7")
  String get text7;
  @override
  @JsonKey(name: "text8")
  String get text8;
  @override
  @JsonKey(name: "text9")
  String get text9;
  @override
  @JsonKey(name: "footer_text")
  String get footerText;
  @override
  @JsonKey(name: "image1")
  String get image1;
  @override
  @JsonKey(name: "image2")
  String get image2;
  @override
  @JsonKey(name: "image3")
  String get image3;
  @override
  @JsonKey(name: "image4")
  String get image4;
  @override
  @JsonKey(name: "image5")
  String get image5;
  @override
  @JsonKey(name: "disclaimer")
  String get disclaimer;
  @override
  @JsonKey(name: "key_texts")
  String get keyTexts;
  @override
  @JsonKey(name: "bullet_image")
  String get bulletImage;
  @override
  @JsonKey(name: "company_logo")
  String get companyLogo;
  @override
  @JsonKey(name: "background_type")
  int get backgroundType;
  @override
  @JsonKey(name: "voice_url")
  String get voiceUrl;
  @override
  @JsonKey(name: "voice_version")
  int get voiceVersion;
  @override
  @JsonKey(ignore: true)
  _$$ActiveContentImplCopyWith<_$ActiveContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CourseType _$CourseTypeFromJson(Map<String, dynamic> json) {
  return _CourseType.fromJson(json);
}

/// @nodoc
mixin _$CourseType {
  @JsonKey(name: "id_course_type")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "title")
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseTypeCopyWith<CourseType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseTypeCopyWith<$Res> {
  factory $CourseTypeCopyWith(
          CourseType value, $Res Function(CourseType) then) =
      _$CourseTypeCopyWithImpl<$Res, CourseType>;
  @useResult
  $Res call(
      {@JsonKey(name: "id_course_type") int id,
      @JsonKey(name: "title") String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$CourseTypeCopyWithImpl<$Res, $Val extends CourseType>
    implements $CourseTypeCopyWith<$Res> {
  _$CourseTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseTypeImplCopyWith<$Res>
    implements $CourseTypeCopyWith<$Res> {
  factory _$$CourseTypeImplCopyWith(
          _$CourseTypeImpl value, $Res Function(_$CourseTypeImpl) then) =
      __$$CourseTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id_course_type") int id,
      @JsonKey(name: "title") String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$CourseTypeImplCopyWithImpl<$Res>
    extends _$CourseTypeCopyWithImpl<$Res, _$CourseTypeImpl>
    implements _$$CourseTypeImplCopyWith<$Res> {
  __$$CourseTypeImplCopyWithImpl(
      _$CourseTypeImpl _value, $Res Function(_$CourseTypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CourseTypeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseTypeImpl extends _CourseType {
  _$CourseTypeImpl(
      {@JsonKey(name: "id_course_type") required this.id,
      @JsonKey(name: "title") required this.title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$CourseTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseTypeImplFromJson(json);

  @override
  @JsonKey(name: "id_course_type")
  final int id;
  @override
  @JsonKey(name: "title")
  final String title;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CourseType(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseTypeImplCopyWith<_$CourseTypeImpl> get copyWith =>
      __$$CourseTypeImplCopyWithImpl<_$CourseTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseTypeImplToJson(
      this,
    );
  }
}

abstract class _CourseType extends CourseType {
  factory _CourseType(
      {@JsonKey(name: "id_course_type") required final int id,
      @JsonKey(name: "title") required final String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$CourseTypeImpl;
  _CourseType._() : super._();

  factory _CourseType.fromJson(Map<String, dynamic> json) =
      _$CourseTypeImpl.fromJson;

  @override
  @JsonKey(name: "id_course_type")
  int get id;
  @override
  @JsonKey(name: "title")
  String get title;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CourseTypeImplCopyWith<_$CourseTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Pdf _$PdfFromJson(Map<String, dynamic> json) {
  return _Pdf.fromJson(json);
}

/// @nodoc
mixin _$Pdf {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "share_text")
  String get shareText => throw _privateConstructorUsedError;
  @JsonKey(name: "thumbnail_url")
  String get thumbnailUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "thumbnail_md5_hash")
  String get thumbnailMd5Hash => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf_url")
  String get pdfOriginalUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf_md5_hash")
  String get pdfMd5Hash => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf_version")
  int get pdfVersion => throw _privateConstructorUsedError;
  @JsonKey(name: "image_version")
  int get imageVersion => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PdfCopyWith<Pdf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PdfCopyWith<$Res> {
  factory $PdfCopyWith(Pdf value, $Res Function(Pdf) then) =
      _$PdfCopyWithImpl<$Res, Pdf>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "share_text") String shareText,
      @JsonKey(name: "thumbnail_url") String thumbnailUrl,
      @JsonKey(name: "thumbnail_md5_hash") String thumbnailMd5Hash,
      @JsonKey(name: "pdf_url") String pdfOriginalUrl,
      @JsonKey(name: "pdf_md5_hash") String pdfMd5Hash,
      @JsonKey(name: "pdf_version") int pdfVersion,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$PdfCopyWithImpl<$Res, $Val extends Pdf> implements $PdfCopyWith<$Res> {
  _$PdfCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? shareText = null,
    Object? thumbnailUrl = null,
    Object? thumbnailMd5Hash = null,
    Object? pdfOriginalUrl = null,
    Object? pdfMd5Hash = null,
    Object? pdfVersion = null,
    Object? imageVersion = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      shareText: null == shareText
          ? _value.shareText
          : shareText // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: null == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailMd5Hash: null == thumbnailMd5Hash
          ? _value.thumbnailMd5Hash
          : thumbnailMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      pdfOriginalUrl: null == pdfOriginalUrl
          ? _value.pdfOriginalUrl
          : pdfOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String,
      pdfMd5Hash: null == pdfMd5Hash
          ? _value.pdfMd5Hash
          : pdfMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      pdfVersion: null == pdfVersion
          ? _value.pdfVersion
          : pdfVersion // ignore: cast_nullable_to_non_nullable
              as int,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PdfImplCopyWith<$Res> implements $PdfCopyWith<$Res> {
  factory _$$PdfImplCopyWith(_$PdfImpl value, $Res Function(_$PdfImpl) then) =
      __$$PdfImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "share_text") String shareText,
      @JsonKey(name: "thumbnail_url") String thumbnailUrl,
      @JsonKey(name: "thumbnail_md5_hash") String thumbnailMd5Hash,
      @JsonKey(name: "pdf_url") String pdfOriginalUrl,
      @JsonKey(name: "pdf_md5_hash") String pdfMd5Hash,
      @JsonKey(name: "pdf_version") int pdfVersion,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$PdfImplCopyWithImpl<$Res> extends _$PdfCopyWithImpl<$Res, _$PdfImpl>
    implements _$$PdfImplCopyWith<$Res> {
  __$$PdfImplCopyWithImpl(_$PdfImpl _value, $Res Function(_$PdfImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? shareText = null,
    Object? thumbnailUrl = null,
    Object? thumbnailMd5Hash = null,
    Object? pdfOriginalUrl = null,
    Object? pdfMd5Hash = null,
    Object? pdfVersion = null,
    Object? imageVersion = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PdfImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      shareText: null == shareText
          ? _value.shareText
          : shareText // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: null == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailMd5Hash: null == thumbnailMd5Hash
          ? _value.thumbnailMd5Hash
          : thumbnailMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      pdfOriginalUrl: null == pdfOriginalUrl
          ? _value.pdfOriginalUrl
          : pdfOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String,
      pdfMd5Hash: null == pdfMd5Hash
          ? _value.pdfMd5Hash
          : pdfMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      pdfVersion: null == pdfVersion
          ? _value.pdfVersion
          : pdfVersion // ignore: cast_nullable_to_non_nullable
              as int,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PdfImpl extends _Pdf {
  _$PdfImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "share_text") required this.shareText,
      @JsonKey(name: "thumbnail_url") required this.thumbnailUrl,
      @JsonKey(name: "thumbnail_md5_hash") required this.thumbnailMd5Hash,
      @JsonKey(name: "pdf_url") required this.pdfOriginalUrl,
      @JsonKey(name: "pdf_md5_hash") required this.pdfMd5Hash,
      @JsonKey(name: "pdf_version") required this.pdfVersion,
      @JsonKey(name: "image_version") required this.imageVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$PdfImpl.fromJson(Map<String, dynamic> json) =>
      _$$PdfImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "share_text")
  final String shareText;
  @override
  @JsonKey(name: "thumbnail_url")
  final String thumbnailUrl;
  @override
  @JsonKey(name: "thumbnail_md5_hash")
  final String thumbnailMd5Hash;
  @override
  @JsonKey(name: "pdf_url")
  final String pdfOriginalUrl;
  @override
  @JsonKey(name: "pdf_md5_hash")
  final String pdfMd5Hash;
  @override
  @JsonKey(name: "pdf_version")
  final int pdfVersion;
  @override
  @JsonKey(name: "image_version")
  final int imageVersion;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Pdf(id: $id, name: $name, description: $description, shareText: $shareText, thumbnailUrl: $thumbnailUrl, thumbnailMd5Hash: $thumbnailMd5Hash, pdfOriginalUrl: $pdfOriginalUrl, pdfMd5Hash: $pdfMd5Hash, pdfVersion: $pdfVersion, imageVersion: $imageVersion, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PdfImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.shareText, shareText) ||
                other.shareText == shareText) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.thumbnailMd5Hash, thumbnailMd5Hash) ||
                other.thumbnailMd5Hash == thumbnailMd5Hash) &&
            (identical(other.pdfOriginalUrl, pdfOriginalUrl) ||
                other.pdfOriginalUrl == pdfOriginalUrl) &&
            (identical(other.pdfMd5Hash, pdfMd5Hash) ||
                other.pdfMd5Hash == pdfMd5Hash) &&
            (identical(other.pdfVersion, pdfVersion) ||
                other.pdfVersion == pdfVersion) &&
            (identical(other.imageVersion, imageVersion) ||
                other.imageVersion == imageVersion) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      description,
      shareText,
      thumbnailUrl,
      thumbnailMd5Hash,
      pdfOriginalUrl,
      pdfMd5Hash,
      pdfVersion,
      imageVersion,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PdfImplCopyWith<_$PdfImpl> get copyWith =>
      __$$PdfImplCopyWithImpl<_$PdfImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PdfImplToJson(
      this,
    );
  }
}

abstract class _Pdf extends Pdf {
  factory _Pdf(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "share_text") required final String shareText,
      @JsonKey(name: "thumbnail_url") required final String thumbnailUrl,
      @JsonKey(name: "thumbnail_md5_hash")
      required final String thumbnailMd5Hash,
      @JsonKey(name: "pdf_url") required final String pdfOriginalUrl,
      @JsonKey(name: "pdf_md5_hash") required final String pdfMd5Hash,
      @JsonKey(name: "pdf_version") required final int pdfVersion,
      @JsonKey(name: "image_version") required final int imageVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$PdfImpl;
  _Pdf._() : super._();

  factory _Pdf.fromJson(Map<String, dynamic> json) = _$PdfImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "share_text")
  String get shareText;
  @override
  @JsonKey(name: "thumbnail_url")
  String get thumbnailUrl;
  @override
  @JsonKey(name: "thumbnail_md5_hash")
  String get thumbnailMd5Hash;
  @override
  @JsonKey(name: "pdf_url")
  String get pdfOriginalUrl;
  @override
  @JsonKey(name: "pdf_md5_hash")
  String get pdfMd5Hash;
  @override
  @JsonKey(name: "pdf_version")
  int get pdfVersion;
  @override
  @JsonKey(name: "image_version")
  int get imageVersion;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$PdfImplCopyWith<_$PdfImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UnitToSubTopicMapping _$UnitToSubTopicMappingFromJson(
    Map<String, dynamic> json) {
  return _UnitToSubTopicMapping.fromJson(json);
}

/// @nodoc
mixin _$UnitToSubTopicMapping {
  @JsonKey(name: "unit_id")
  int get unitId => throw _privateConstructorUsedError;
  @JsonKey(name: "sub_topic_id")
  int get subTopicId => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
  UnitType get unitType => throw _privateConstructorUsedError;
  @JsonKey(name: "sequence")
  int get sequence => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UnitToSubTopicMappingCopyWith<UnitToSubTopicMapping> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnitToSubTopicMappingCopyWith<$Res> {
  factory $UnitToSubTopicMappingCopyWith(UnitToSubTopicMapping value,
          $Res Function(UnitToSubTopicMapping) then) =
      _$UnitToSubTopicMappingCopyWithImpl<$Res, UnitToSubTopicMapping>;
  @useResult
  $Res call(
      {@JsonKey(name: "unit_id") int unitId,
      @JsonKey(name: "sub_topic_id") int subTopicId,
      @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
      UnitType unitType,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$UnitToSubTopicMappingCopyWithImpl<$Res,
        $Val extends UnitToSubTopicMapping>
    implements $UnitToSubTopicMappingCopyWith<$Res> {
  _$UnitToSubTopicMappingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unitId = null,
    Object? subTopicId = null,
    Object? unitType = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      unitId: null == unitId
          ? _value.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      unitType: null == unitType
          ? _value.unitType
          : unitType // ignore: cast_nullable_to_non_nullable
              as UnitType,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UnitToSubTopicMappingImplCopyWith<$Res>
    implements $UnitToSubTopicMappingCopyWith<$Res> {
  factory _$$UnitToSubTopicMappingImplCopyWith(
          _$UnitToSubTopicMappingImpl value,
          $Res Function(_$UnitToSubTopicMappingImpl) then) =
      __$$UnitToSubTopicMappingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "unit_id") int unitId,
      @JsonKey(name: "sub_topic_id") int subTopicId,
      @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
      UnitType unitType,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$UnitToSubTopicMappingImplCopyWithImpl<$Res>
    extends _$UnitToSubTopicMappingCopyWithImpl<$Res,
        _$UnitToSubTopicMappingImpl>
    implements _$$UnitToSubTopicMappingImplCopyWith<$Res> {
  __$$UnitToSubTopicMappingImplCopyWithImpl(_$UnitToSubTopicMappingImpl _value,
      $Res Function(_$UnitToSubTopicMappingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unitId = null,
    Object? subTopicId = null,
    Object? unitType = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UnitToSubTopicMappingImpl(
      unitId: null == unitId
          ? _value.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      unitType: null == unitType
          ? _value.unitType
          : unitType // ignore: cast_nullable_to_non_nullable
              as UnitType,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UnitToSubTopicMappingImpl extends _UnitToSubTopicMapping {
  _$UnitToSubTopicMappingImpl(
      {@JsonKey(name: "unit_id") required this.unitId,
      @JsonKey(name: "sub_topic_id") required this.subTopicId,
      @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
      required this.unitType,
      @JsonKey(name: "sequence") required this.sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$UnitToSubTopicMappingImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnitToSubTopicMappingImplFromJson(json);

  @override
  @JsonKey(name: "unit_id")
  final int unitId;
  @override
  @JsonKey(name: "sub_topic_id")
  final int subTopicId;
  @override
  @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
  final UnitType unitType;
  @override
  @JsonKey(name: "sequence")
  final int sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UnitToSubTopicMapping(unitId: $unitId, subTopicId: $subTopicId, unitType: $unitType, sequence: $sequence, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnitToSubTopicMappingImpl &&
            (identical(other.unitId, unitId) || other.unitId == unitId) &&
            (identical(other.subTopicId, subTopicId) ||
                other.subTopicId == subTopicId) &&
            (identical(other.unitType, unitType) ||
                other.unitType == unitType) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, unitId, subTopicId, unitType,
      sequence, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnitToSubTopicMappingImplCopyWith<_$UnitToSubTopicMappingImpl>
      get copyWith => __$$UnitToSubTopicMappingImplCopyWithImpl<
          _$UnitToSubTopicMappingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UnitToSubTopicMappingImplToJson(
      this,
    );
  }
}

abstract class _UnitToSubTopicMapping extends UnitToSubTopicMapping {
  factory _UnitToSubTopicMapping(
      {@JsonKey(name: "unit_id") required final int unitId,
      @JsonKey(name: "sub_topic_id") required final int subTopicId,
      @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
      required final UnitType unitType,
      @JsonKey(name: "sequence") required final int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$UnitToSubTopicMappingImpl;
  _UnitToSubTopicMapping._() : super._();

  factory _UnitToSubTopicMapping.fromJson(Map<String, dynamic> json) =
      _$UnitToSubTopicMappingImpl.fromJson;

  @override
  @JsonKey(name: "unit_id")
  int get unitId;
  @override
  @JsonKey(name: "sub_topic_id")
  int get subTopicId;
  @override
  @JsonKey(name: "unit_type", unknownEnumValue: UnitType.unknown)
  UnitType get unitType;
  @override
  @JsonKey(name: "sequence")
  int get sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$UnitToSubTopicMappingImplCopyWith<_$UnitToSubTopicMappingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ContentToUnitMapping _$ContentToUnitMappingFromJson(Map<String, dynamic> json) {
  return _ContentToUnitMapping.fromJson(json);
}

/// @nodoc
mixin _$ContentToUnitMapping {
  @JsonKey(name: "content_id")
  int get contentId => throw _privateConstructorUsedError;
  @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
  ContentType get contentType => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_id")
  int get unitId => throw _privateConstructorUsedError;
  @JsonKey(name: "sequence")
  int get sequence => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContentToUnitMappingCopyWith<ContentToUnitMapping> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentToUnitMappingCopyWith<$Res> {
  factory $ContentToUnitMappingCopyWith(ContentToUnitMapping value,
          $Res Function(ContentToUnitMapping) then) =
      _$ContentToUnitMappingCopyWithImpl<$Res, ContentToUnitMapping>;
  @useResult
  $Res call(
      {@JsonKey(name: "content_id") int contentId,
      @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
      ContentType contentType,
      @JsonKey(name: "unit_id") int unitId,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$ContentToUnitMappingCopyWithImpl<$Res,
        $Val extends ContentToUnitMapping>
    implements $ContentToUnitMappingCopyWith<$Res> {
  _$ContentToUnitMappingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? unitId = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as int,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as ContentType,
      unitId: null == unitId
          ? _value.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ContentToUnitMappingImplCopyWith<$Res>
    implements $ContentToUnitMappingCopyWith<$Res> {
  factory _$$ContentToUnitMappingImplCopyWith(_$ContentToUnitMappingImpl value,
          $Res Function(_$ContentToUnitMappingImpl) then) =
      __$$ContentToUnitMappingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "content_id") int contentId,
      @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
      ContentType contentType,
      @JsonKey(name: "unit_id") int unitId,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$ContentToUnitMappingImplCopyWithImpl<$Res>
    extends _$ContentToUnitMappingCopyWithImpl<$Res, _$ContentToUnitMappingImpl>
    implements _$$ContentToUnitMappingImplCopyWith<$Res> {
  __$$ContentToUnitMappingImplCopyWithImpl(_$ContentToUnitMappingImpl _value,
      $Res Function(_$ContentToUnitMappingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? unitId = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ContentToUnitMappingImpl(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as int,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as ContentType,
      unitId: null == unitId
          ? _value.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentToUnitMappingImpl extends _ContentToUnitMapping {
  _$ContentToUnitMappingImpl(
      {@JsonKey(name: "content_id") required this.contentId,
      @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
      required this.contentType,
      @JsonKey(name: "unit_id") required this.unitId,
      @JsonKey(name: "sequence") required this.sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$ContentToUnitMappingImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentToUnitMappingImplFromJson(json);

  @override
  @JsonKey(name: "content_id")
  final int contentId;
  @override
  @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
  final ContentType contentType;
  @override
  @JsonKey(name: "unit_id")
  final int unitId;
  @override
  @JsonKey(name: "sequence")
  final int sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ContentToUnitMapping(contentId: $contentId, contentType: $contentType, unitId: $unitId, sequence: $sequence, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentToUnitMappingImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.unitId, unitId) || other.unitId == unitId) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, contentId, contentType, unitId,
      sequence, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentToUnitMappingImplCopyWith<_$ContentToUnitMappingImpl>
      get copyWith =>
          __$$ContentToUnitMappingImplCopyWithImpl<_$ContentToUnitMappingImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentToUnitMappingImplToJson(
      this,
    );
  }
}

abstract class _ContentToUnitMapping extends ContentToUnitMapping {
  factory _ContentToUnitMapping(
      {@JsonKey(name: "content_id") required final int contentId,
      @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
      required final ContentType contentType,
      @JsonKey(name: "unit_id") required final int unitId,
      @JsonKey(name: "sequence") required final int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$ContentToUnitMappingImpl;
  _ContentToUnitMapping._() : super._();

  factory _ContentToUnitMapping.fromJson(Map<String, dynamic> json) =
      _$ContentToUnitMappingImpl.fromJson;

  @override
  @JsonKey(name: "content_id")
  int get contentId;
  @override
  @JsonKey(name: "content_type", unknownEnumValue: ContentType.unknown)
  ContentType get contentType;
  @override
  @JsonKey(name: "unit_id")
  int get unitId;
  @override
  @JsonKey(name: "sequence")
  int get sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ContentToUnitMappingImplCopyWith<_$ContentToUnitMappingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubTopicToTopicMapping _$SubTopicToTopicMappingFromJson(
    Map<String, dynamic> json) {
  return _SubTopicToTopicMapping.fromJson(json);
}

/// @nodoc
mixin _$SubTopicToTopicMapping {
  @JsonKey(name: "sub_topic_id")
  int get subTopicId => throw _privateConstructorUsedError;
  @JsonKey(name: "topic_id")
  int get topicId => throw _privateConstructorUsedError;
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isLocked => throw _privateConstructorUsedError;
  @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isReplayable => throw _privateConstructorUsedError;
  @JsonKey(name: "sequence")
  int get sequence => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubTopicToTopicMappingCopyWith<SubTopicToTopicMapping> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTopicToTopicMappingCopyWith<$Res> {
  factory $SubTopicToTopicMappingCopyWith(SubTopicToTopicMapping value,
          $Res Function(SubTopicToTopicMapping) then) =
      _$SubTopicToTopicMappingCopyWithImpl<$Res, SubTopicToTopicMapping>;
  @useResult
  $Res call(
      {@JsonKey(name: "sub_topic_id") int subTopicId,
      @JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      bool isLocked,
      @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
      bool isReplayable,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$SubTopicToTopicMappingCopyWithImpl<$Res,
        $Val extends SubTopicToTopicMapping>
    implements $SubTopicToTopicMappingCopyWith<$Res> {
  _$SubTopicToTopicMappingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subTopicId = null,
    Object? topicId = null,
    Object? isLocked = null,
    Object? isReplayable = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      isLocked: null == isLocked
          ? _value.isLocked
          : isLocked // ignore: cast_nullable_to_non_nullable
              as bool,
      isReplayable: null == isReplayable
          ? _value.isReplayable
          : isReplayable // ignore: cast_nullable_to_non_nullable
              as bool,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTopicToTopicMappingImplCopyWith<$Res>
    implements $SubTopicToTopicMappingCopyWith<$Res> {
  factory _$$SubTopicToTopicMappingImplCopyWith(
          _$SubTopicToTopicMappingImpl value,
          $Res Function(_$SubTopicToTopicMappingImpl) then) =
      __$$SubTopicToTopicMappingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "sub_topic_id") int subTopicId,
      @JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      bool isLocked,
      @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
      bool isReplayable,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$SubTopicToTopicMappingImplCopyWithImpl<$Res>
    extends _$SubTopicToTopicMappingCopyWithImpl<$Res,
        _$SubTopicToTopicMappingImpl>
    implements _$$SubTopicToTopicMappingImplCopyWith<$Res> {
  __$$SubTopicToTopicMappingImplCopyWithImpl(
      _$SubTopicToTopicMappingImpl _value,
      $Res Function(_$SubTopicToTopicMappingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subTopicId = null,
    Object? topicId = null,
    Object? isLocked = null,
    Object? isReplayable = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SubTopicToTopicMappingImpl(
      subTopicId: null == subTopicId
          ? _value.subTopicId
          : subTopicId // ignore: cast_nullable_to_non_nullable
              as int,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      isLocked: null == isLocked
          ? _value.isLocked
          : isLocked // ignore: cast_nullable_to_non_nullable
              as bool,
      isReplayable: null == isReplayable
          ? _value.isReplayable
          : isReplayable // ignore: cast_nullable_to_non_nullable
              as bool,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTopicToTopicMappingImpl extends _SubTopicToTopicMapping {
  _$SubTopicToTopicMappingImpl(
      {@JsonKey(name: "sub_topic_id") required this.subTopicId,
      @JsonKey(name: "topic_id") required this.topicId,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      required this.isLocked,
      @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
      required this.isReplayable,
      @JsonKey(name: "sequence") required this.sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$SubTopicToTopicMappingImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTopicToTopicMappingImplFromJson(json);

  @override
  @JsonKey(name: "sub_topic_id")
  final int subTopicId;
  @override
  @JsonKey(name: "topic_id")
  final int topicId;
  @override
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  final bool isLocked;
  @override
  @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
  final bool isReplayable;
  @override
  @JsonKey(name: "sequence")
  final int sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SubTopicToTopicMapping(subTopicId: $subTopicId, topicId: $topicId, isLocked: $isLocked, isReplayable: $isReplayable, sequence: $sequence, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTopicToTopicMappingImpl &&
            (identical(other.subTopicId, subTopicId) ||
                other.subTopicId == subTopicId) &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.isLocked, isLocked) ||
                other.isLocked == isLocked) &&
            (identical(other.isReplayable, isReplayable) ||
                other.isReplayable == isReplayable) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, subTopicId, topicId, isLocked,
      isReplayable, sequence, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTopicToTopicMappingImplCopyWith<_$SubTopicToTopicMappingImpl>
      get copyWith => __$$SubTopicToTopicMappingImplCopyWithImpl<
          _$SubTopicToTopicMappingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTopicToTopicMappingImplToJson(
      this,
    );
  }
}

abstract class _SubTopicToTopicMapping extends SubTopicToTopicMapping {
  factory _SubTopicToTopicMapping(
      {@JsonKey(name: "sub_topic_id") required final int subTopicId,
      @JsonKey(name: "topic_id") required final int topicId,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool isLocked,
      @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool isReplayable,
      @JsonKey(name: "sequence") required final int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$SubTopicToTopicMappingImpl;
  _SubTopicToTopicMapping._() : super._();

  factory _SubTopicToTopicMapping.fromJson(Map<String, dynamic> json) =
      _$SubTopicToTopicMappingImpl.fromJson;

  @override
  @JsonKey(name: "sub_topic_id")
  int get subTopicId;
  @override
  @JsonKey(name: "topic_id")
  int get topicId;
  @override
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isLocked;
  @override
  @JsonKey(name: "replay", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isReplayable;
  @override
  @JsonKey(name: "sequence")
  int get sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$SubTopicToTopicMappingImplCopyWith<_$SubTopicToTopicMappingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TopicToCourseMapping _$TopicToCourseMappingFromJson(Map<String, dynamic> json) {
  return _TopicToCourseMapping.fromJson(json);
}

/// @nodoc
mixin _$TopicToCourseMapping {
  @JsonKey(name: "topic_id")
  int get topicId => throw _privateConstructorUsedError;
  @JsonKey(name: "course_id")
  int get courseId => throw _privateConstructorUsedError;
  @JsonKey(name: "sequence")
  int get sequence => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TopicToCourseMappingCopyWith<TopicToCourseMapping> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopicToCourseMappingCopyWith<$Res> {
  factory $TopicToCourseMappingCopyWith(TopicToCourseMapping value,
          $Res Function(TopicToCourseMapping) then) =
      _$TopicToCourseMappingCopyWithImpl<$Res, TopicToCourseMapping>;
  @useResult
  $Res call(
      {@JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "course_id") int courseId,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$TopicToCourseMappingCopyWithImpl<$Res,
        $Val extends TopicToCourseMapping>
    implements $TopicToCourseMappingCopyWith<$Res> {
  _$TopicToCourseMappingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? courseId = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as int,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TopicToCourseMappingImplCopyWith<$Res>
    implements $TopicToCourseMappingCopyWith<$Res> {
  factory _$$TopicToCourseMappingImplCopyWith(_$TopicToCourseMappingImpl value,
          $Res Function(_$TopicToCourseMappingImpl) then) =
      __$$TopicToCourseMappingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "topic_id") int topicId,
      @JsonKey(name: "course_id") int courseId,
      @JsonKey(name: "sequence") int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$TopicToCourseMappingImplCopyWithImpl<$Res>
    extends _$TopicToCourseMappingCopyWithImpl<$Res, _$TopicToCourseMappingImpl>
    implements _$$TopicToCourseMappingImplCopyWith<$Res> {
  __$$TopicToCourseMappingImplCopyWithImpl(_$TopicToCourseMappingImpl _value,
      $Res Function(_$TopicToCourseMappingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? courseId = null,
    Object? sequence = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TopicToCourseMappingImpl(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as int,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as int,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TopicToCourseMappingImpl extends _TopicToCourseMapping {
  _$TopicToCourseMappingImpl(
      {@JsonKey(name: "topic_id") required this.topicId,
      @JsonKey(name: "course_id") required this.courseId,
      @JsonKey(name: "sequence") required this.sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$TopicToCourseMappingImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopicToCourseMappingImplFromJson(json);

  @override
  @JsonKey(name: "topic_id")
  final int topicId;
  @override
  @JsonKey(name: "course_id")
  final int courseId;
  @override
  @JsonKey(name: "sequence")
  final int sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TopicToCourseMapping(topicId: $topicId, courseId: $courseId, sequence: $sequence, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopicToCourseMappingImpl &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, topicId, courseId, sequence, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TopicToCourseMappingImplCopyWith<_$TopicToCourseMappingImpl>
      get copyWith =>
          __$$TopicToCourseMappingImplCopyWithImpl<_$TopicToCourseMappingImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopicToCourseMappingImplToJson(
      this,
    );
  }
}

abstract class _TopicToCourseMapping extends TopicToCourseMapping {
  factory _TopicToCourseMapping(
      {@JsonKey(name: "topic_id") required final int topicId,
      @JsonKey(name: "course_id") required final int courseId,
      @JsonKey(name: "sequence") required final int sequence,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$TopicToCourseMappingImpl;
  _TopicToCourseMapping._() : super._();

  factory _TopicToCourseMapping.fromJson(Map<String, dynamic> json) =
      _$TopicToCourseMappingImpl.fromJson;

  @override
  @JsonKey(name: "topic_id")
  int get topicId;
  @override
  @JsonKey(name: "course_id")
  int get courseId;
  @override
  @JsonKey(name: "sequence")
  int get sequence;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$TopicToCourseMappingImplCopyWith<_$TopicToCourseMappingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Video _$VideoFromJson(Map<String, dynamic> json) {
  return _Video.fromJson(json);
}

/// @nodoc
mixin _$Video {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
  VideoData get videoData => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VideoCopyWith<Video> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoCopyWith<$Res> {
  factory $VideoCopyWith(Video value, $Res Function(Video) then) =
      _$VideoCopyWithImpl<$Res, Video>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(
          name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
      VideoData videoData});

  $VideoDataCopyWith<$Res> get videoData;
}

/// @nodoc
class _$VideoCopyWithImpl<$Res, $Val extends Video>
    implements $VideoCopyWith<$Res> {
  _$VideoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? videoData = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      videoData: null == videoData
          ? _value.videoData
          : videoData // ignore: cast_nullable_to_non_nullable
              as VideoData,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $VideoDataCopyWith<$Res> get videoData {
    return $VideoDataCopyWith<$Res>(_value.videoData, (value) {
      return _then(_value.copyWith(videoData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VideoImplCopyWith<$Res> implements $VideoCopyWith<$Res> {
  factory _$$VideoImplCopyWith(
          _$VideoImpl value, $Res Function(_$VideoImpl) then) =
      __$$VideoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(
          name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
      VideoData videoData});

  @override
  $VideoDataCopyWith<$Res> get videoData;
}

/// @nodoc
class __$$VideoImplCopyWithImpl<$Res>
    extends _$VideoCopyWithImpl<$Res, _$VideoImpl>
    implements _$$VideoImplCopyWith<$Res> {
  __$$VideoImplCopyWithImpl(
      _$VideoImpl _value, $Res Function(_$VideoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? videoData = null,
  }) {
    return _then(_$VideoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      videoData: null == videoData
          ? _value.videoData
          : videoData // ignore: cast_nullable_to_non_nullable
              as VideoData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoImpl extends _Video {
  _$VideoImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(
          name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
      required this.videoData})
      : super._();

  factory _$VideoImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
  final VideoData videoData;

  @override
  String toString() {
    return 'Video(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, videoData: $videoData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.videoData, videoData) ||
                other.videoData == videoData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, createdAt, updatedAt, videoData);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoImplCopyWith<_$VideoImpl> get copyWith =>
      __$$VideoImplCopyWithImpl<_$VideoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoImplToJson(
      this,
    );
  }
}

abstract class _Video extends Video {
  factory _Video(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(
          name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
      required final VideoData videoData}) = _$VideoImpl;
  _Video._() : super._();

  factory _Video.fromJson(Map<String, dynamic> json) = _$VideoImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "url", fromJson: _videoDataFromJson, toJson: _videoDataToJson)
  VideoData get videoData;
  @override
  @JsonKey(ignore: true)
  _$$VideoImplCopyWith<_$VideoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VideoData _$VideoDataFromJson(Map<String, dynamic> json) {
  return _VideoData.fromJson(json);
}

/// @nodoc
mixin _$VideoData {
  @JsonKey(name: "topVideo")
  String get url => throw _privateConstructorUsedError;
  @JsonKey(name: "heading")
  String? get heading => throw _privateConstructorUsedError;
  @JsonKey(name: "paragraph")
  String? get paragraph => throw _privateConstructorUsedError;
  @JsonKey(name: "topImage")
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "topImage_url_selected")
  bool? get thumbnailUrlSelected => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VideoDataCopyWith<VideoData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoDataCopyWith<$Res> {
  factory $VideoDataCopyWith(VideoData value, $Res Function(VideoData) then) =
      _$VideoDataCopyWithImpl<$Res, VideoData>;
  @useResult
  $Res call(
      {@JsonKey(name: "topVideo") String url,
      @JsonKey(name: "heading") String? heading,
      @JsonKey(name: "paragraph") String? paragraph,
      @JsonKey(name: "topImage") String? thumbnailUrl,
      @JsonKey(name: "topImage_url_selected") bool? thumbnailUrlSelected});
}

/// @nodoc
class _$VideoDataCopyWithImpl<$Res, $Val extends VideoData>
    implements $VideoDataCopyWith<$Res> {
  _$VideoDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? heading = freezed,
    Object? paragraph = freezed,
    Object? thumbnailUrl = freezed,
    Object? thumbnailUrlSelected = freezed,
  }) {
    return _then(_value.copyWith(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as String?,
      paragraph: freezed == paragraph
          ? _value.paragraph
          : paragraph // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrlSelected: freezed == thumbnailUrlSelected
          ? _value.thumbnailUrlSelected
          : thumbnailUrlSelected // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VideoDataImplCopyWith<$Res>
    implements $VideoDataCopyWith<$Res> {
  factory _$$VideoDataImplCopyWith(
          _$VideoDataImpl value, $Res Function(_$VideoDataImpl) then) =
      __$$VideoDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "topVideo") String url,
      @JsonKey(name: "heading") String? heading,
      @JsonKey(name: "paragraph") String? paragraph,
      @JsonKey(name: "topImage") String? thumbnailUrl,
      @JsonKey(name: "topImage_url_selected") bool? thumbnailUrlSelected});
}

/// @nodoc
class __$$VideoDataImplCopyWithImpl<$Res>
    extends _$VideoDataCopyWithImpl<$Res, _$VideoDataImpl>
    implements _$$VideoDataImplCopyWith<$Res> {
  __$$VideoDataImplCopyWithImpl(
      _$VideoDataImpl _value, $Res Function(_$VideoDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? heading = freezed,
    Object? paragraph = freezed,
    Object? thumbnailUrl = freezed,
    Object? thumbnailUrlSelected = freezed,
  }) {
    return _then(_$VideoDataImpl(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as String?,
      paragraph: freezed == paragraph
          ? _value.paragraph
          : paragraph // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrlSelected: freezed == thumbnailUrlSelected
          ? _value.thumbnailUrlSelected
          : thumbnailUrlSelected // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoDataImpl implements _VideoData {
  _$VideoDataImpl(
      {@JsonKey(name: "topVideo") required this.url,
      @JsonKey(name: "heading") this.heading,
      @JsonKey(name: "paragraph") this.paragraph,
      @JsonKey(name: "topImage") this.thumbnailUrl,
      @JsonKey(name: "topImage_url_selected") this.thumbnailUrlSelected});

  factory _$VideoDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoDataImplFromJson(json);

  @override
  @JsonKey(name: "topVideo")
  final String url;
  @override
  @JsonKey(name: "heading")
  final String? heading;
  @override
  @JsonKey(name: "paragraph")
  final String? paragraph;
  @override
  @JsonKey(name: "topImage")
  final String? thumbnailUrl;
  @override
  @JsonKey(name: "topImage_url_selected")
  final bool? thumbnailUrlSelected;

  @override
  String toString() {
    return 'VideoData(url: $url, heading: $heading, paragraph: $paragraph, thumbnailUrl: $thumbnailUrl, thumbnailUrlSelected: $thumbnailUrlSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoDataImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.paragraph, paragraph) ||
                other.paragraph == paragraph) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.thumbnailUrlSelected, thumbnailUrlSelected) ||
                other.thumbnailUrlSelected == thumbnailUrlSelected));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, url, heading, paragraph, thumbnailUrl, thumbnailUrlSelected);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoDataImplCopyWith<_$VideoDataImpl> get copyWith =>
      __$$VideoDataImplCopyWithImpl<_$VideoDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoDataImplToJson(
      this,
    );
  }
}

abstract class _VideoData implements VideoData {
  factory _VideoData(
      {@JsonKey(name: "topVideo") required final String url,
      @JsonKey(name: "heading") final String? heading,
      @JsonKey(name: "paragraph") final String? paragraph,
      @JsonKey(name: "topImage") final String? thumbnailUrl,
      @JsonKey(name: "topImage_url_selected")
      final bool? thumbnailUrlSelected}) = _$VideoDataImpl;

  factory _VideoData.fromJson(Map<String, dynamic> json) =
      _$VideoDataImpl.fromJson;

  @override
  @JsonKey(name: "topVideo")
  String get url;
  @override
  @JsonKey(name: "heading")
  String? get heading;
  @override
  @JsonKey(name: "paragraph")
  String? get paragraph;
  @override
  @JsonKey(name: "topImage")
  String? get thumbnailUrl;
  @override
  @JsonKey(name: "topImage_url_selected")
  bool? get thumbnailUrlSelected;
  @override
  @JsonKey(ignore: true)
  _$$VideoDataImplCopyWith<_$VideoDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizQuestion _$QuizQuestionFromJson(Map<String, dynamic> json) {
  return _QuizQuestion.fromJson(json);
}

/// @nodoc
mixin _$QuizQuestion {
  @JsonKey(name: "id_meta_quiz_questions")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "question_id")
  int get questionId => throw _privateConstructorUsedError;
  @JsonKey(name: "quiz_id")
  int get quizId => throw _privateConstructorUsedError;
  @JsonKey(name: "id_language")
  int get languageId => throw _privateConstructorUsedError;
  @JsonKey(name: "question")
  String get question => throw _privateConstructorUsedError;
  @JsonKey(name: "short_question")
  String get shortQuestion => throw _privateConstructorUsedError;
  @JsonKey(name: "answer")
  int get answerId => throw _privateConstructorUsedError;
  @JsonKey(name: "answer_line")
  String get answerLine => throw _privateConstructorUsedError;
  @JsonKey(name: "explanation")
  String get explanation => throw _privateConstructorUsedError;
  @JsonKey(
      name: "choices",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options => throw _privateConstructorUsedError;
  @JsonKey(name: "choice_type")
  int get choiceType => throw _privateConstructorUsedError;
  @JsonKey(name: "image_url")
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "select_count")
  int get selectCount => throw _privateConstructorUsedError;
  @JsonKey(name: "bucket_1_text")
  String get bucket1Text => throw _privateConstructorUsedError;
  @JsonKey(name: "bucket_2_text")
  String get bucket2Text => throw _privateConstructorUsedError;
  @JsonKey(name: "contribution")
  int get contribution => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuizQuestionCopyWith<QuizQuestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizQuestionCopyWith<$Res> {
  factory $QuizQuestionCopyWith(
          QuizQuestion value, $Res Function(QuizQuestion) then) =
      _$QuizQuestionCopyWithImpl<$Res, QuizQuestion>;
  @useResult
  $Res call(
      {@JsonKey(name: "id_meta_quiz_questions") int id,
      @JsonKey(name: "question_id") int questionId,
      @JsonKey(name: "quiz_id") int quizId,
      @JsonKey(name: "id_language") int languageId,
      @JsonKey(name: "question") String question,
      @JsonKey(name: "short_question") String shortQuestion,
      @JsonKey(name: "answer") int answerId,
      @JsonKey(name: "answer_line") String answerLine,
      @JsonKey(name: "explanation") String explanation,
      @JsonKey(
          name: "choices",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      List<QuestionOption> options,
      @JsonKey(name: "choice_type") int choiceType,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "select_count") int selectCount,
      @JsonKey(name: "bucket_1_text") String bucket1Text,
      @JsonKey(name: "bucket_2_text") String bucket2Text,
      @JsonKey(name: "contribution") int contribution,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$QuizQuestionCopyWithImpl<$Res, $Val extends QuizQuestion>
    implements $QuizQuestionCopyWith<$Res> {
  _$QuizQuestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? quizId = null,
    Object? languageId = null,
    Object? question = null,
    Object? shortQuestion = null,
    Object? answerId = null,
    Object? answerLine = null,
    Object? explanation = null,
    Object? options = null,
    Object? choiceType = null,
    Object? imageUrl = null,
    Object? selectCount = null,
    Object? bucket1Text = null,
    Object? bucket2Text = null,
    Object? contribution = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      quizId: null == quizId
          ? _value.quizId
          : quizId // ignore: cast_nullable_to_non_nullable
              as int,
      languageId: null == languageId
          ? _value.languageId
          : languageId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      shortQuestion: null == shortQuestion
          ? _value.shortQuestion
          : shortQuestion // ignore: cast_nullable_to_non_nullable
              as String,
      answerId: null == answerId
          ? _value.answerId
          : answerId // ignore: cast_nullable_to_non_nullable
              as int,
      answerLine: null == answerLine
          ? _value.answerLine
          : answerLine // ignore: cast_nullable_to_non_nullable
              as String,
      explanation: null == explanation
          ? _value.explanation
          : explanation // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<QuestionOption>,
      choiceType: null == choiceType
          ? _value.choiceType
          : choiceType // ignore: cast_nullable_to_non_nullable
              as int,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      selectCount: null == selectCount
          ? _value.selectCount
          : selectCount // ignore: cast_nullable_to_non_nullable
              as int,
      bucket1Text: null == bucket1Text
          ? _value.bucket1Text
          : bucket1Text // ignore: cast_nullable_to_non_nullable
              as String,
      bucket2Text: null == bucket2Text
          ? _value.bucket2Text
          : bucket2Text // ignore: cast_nullable_to_non_nullable
              as String,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuizQuestionImplCopyWith<$Res>
    implements $QuizQuestionCopyWith<$Res> {
  factory _$$QuizQuestionImplCopyWith(
          _$QuizQuestionImpl value, $Res Function(_$QuizQuestionImpl) then) =
      __$$QuizQuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id_meta_quiz_questions") int id,
      @JsonKey(name: "question_id") int questionId,
      @JsonKey(name: "quiz_id") int quizId,
      @JsonKey(name: "id_language") int languageId,
      @JsonKey(name: "question") String question,
      @JsonKey(name: "short_question") String shortQuestion,
      @JsonKey(name: "answer") int answerId,
      @JsonKey(name: "answer_line") String answerLine,
      @JsonKey(name: "explanation") String explanation,
      @JsonKey(
          name: "choices",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      List<QuestionOption> options,
      @JsonKey(name: "choice_type") int choiceType,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "select_count") int selectCount,
      @JsonKey(name: "bucket_1_text") String bucket1Text,
      @JsonKey(name: "bucket_2_text") String bucket2Text,
      @JsonKey(name: "contribution") int contribution,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$QuizQuestionImplCopyWithImpl<$Res>
    extends _$QuizQuestionCopyWithImpl<$Res, _$QuizQuestionImpl>
    implements _$$QuizQuestionImplCopyWith<$Res> {
  __$$QuizQuestionImplCopyWithImpl(
      _$QuizQuestionImpl _value, $Res Function(_$QuizQuestionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionId = null,
    Object? quizId = null,
    Object? languageId = null,
    Object? question = null,
    Object? shortQuestion = null,
    Object? answerId = null,
    Object? answerLine = null,
    Object? explanation = null,
    Object? options = null,
    Object? choiceType = null,
    Object? imageUrl = null,
    Object? selectCount = null,
    Object? bucket1Text = null,
    Object? bucket2Text = null,
    Object? contribution = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$QuizQuestionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      quizId: null == quizId
          ? _value.quizId
          : quizId // ignore: cast_nullable_to_non_nullable
              as int,
      languageId: null == languageId
          ? _value.languageId
          : languageId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      shortQuestion: null == shortQuestion
          ? _value.shortQuestion
          : shortQuestion // ignore: cast_nullable_to_non_nullable
              as String,
      answerId: null == answerId
          ? _value.answerId
          : answerId // ignore: cast_nullable_to_non_nullable
              as int,
      answerLine: null == answerLine
          ? _value.answerLine
          : answerLine // ignore: cast_nullable_to_non_nullable
              as String,
      explanation: null == explanation
          ? _value.explanation
          : explanation // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<QuestionOption>,
      choiceType: null == choiceType
          ? _value.choiceType
          : choiceType // ignore: cast_nullable_to_non_nullable
              as int,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      selectCount: null == selectCount
          ? _value.selectCount
          : selectCount // ignore: cast_nullable_to_non_nullable
              as int,
      bucket1Text: null == bucket1Text
          ? _value.bucket1Text
          : bucket1Text // ignore: cast_nullable_to_non_nullable
              as String,
      bucket2Text: null == bucket2Text
          ? _value.bucket2Text
          : bucket2Text // ignore: cast_nullable_to_non_nullable
              as String,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizQuestionImpl extends _QuizQuestion {
  _$QuizQuestionImpl(
      {@JsonKey(name: "id_meta_quiz_questions") required this.id,
      @JsonKey(name: "question_id") required this.questionId,
      @JsonKey(name: "quiz_id") required this.quizId,
      @JsonKey(name: "id_language") required this.languageId,
      @JsonKey(name: "question") required this.question,
      @JsonKey(name: "short_question") required this.shortQuestion,
      @JsonKey(name: "answer") required this.answerId,
      @JsonKey(name: "answer_line") required this.answerLine,
      @JsonKey(name: "explanation") required this.explanation,
      @JsonKey(
          name: "choices",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      required final List<QuestionOption> options,
      @JsonKey(name: "choice_type") required this.choiceType,
      @JsonKey(name: "image_url") required this.imageUrl,
      @JsonKey(name: "select_count") required this.selectCount,
      @JsonKey(name: "bucket_1_text") required this.bucket1Text,
      @JsonKey(name: "bucket_2_text") required this.bucket2Text,
      @JsonKey(name: "contribution") required this.contribution,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : _options = options,
        super._();

  factory _$QuizQuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizQuestionImplFromJson(json);

  @override
  @JsonKey(name: "id_meta_quiz_questions")
  final int id;
  @override
  @JsonKey(name: "question_id")
  final int questionId;
  @override
  @JsonKey(name: "quiz_id")
  final int quizId;
  @override
  @JsonKey(name: "id_language")
  final int languageId;
  @override
  @JsonKey(name: "question")
  final String question;
  @override
  @JsonKey(name: "short_question")
  final String shortQuestion;
  @override
  @JsonKey(name: "answer")
  final int answerId;
  @override
  @JsonKey(name: "answer_line")
  final String answerLine;
  @override
  @JsonKey(name: "explanation")
  final String explanation;
  final List<QuestionOption> _options;
  @override
  @JsonKey(
      name: "choices",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  @JsonKey(name: "choice_type")
  final int choiceType;
  @override
  @JsonKey(name: "image_url")
  final String imageUrl;
  @override
  @JsonKey(name: "select_count")
  final int selectCount;
  @override
  @JsonKey(name: "bucket_1_text")
  final String bucket1Text;
  @override
  @JsonKey(name: "bucket_2_text")
  final String bucket2Text;
  @override
  @JsonKey(name: "contribution")
  final int contribution;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'QuizQuestion(id: $id, questionId: $questionId, quizId: $quizId, languageId: $languageId, question: $question, shortQuestion: $shortQuestion, answerId: $answerId, answerLine: $answerLine, explanation: $explanation, options: $options, choiceType: $choiceType, imageUrl: $imageUrl, selectCount: $selectCount, bucket1Text: $bucket1Text, bucket2Text: $bucket2Text, contribution: $contribution, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizQuestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.quizId, quizId) || other.quizId == quizId) &&
            (identical(other.languageId, languageId) ||
                other.languageId == languageId) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.shortQuestion, shortQuestion) ||
                other.shortQuestion == shortQuestion) &&
            (identical(other.answerId, answerId) ||
                other.answerId == answerId) &&
            (identical(other.answerLine, answerLine) ||
                other.answerLine == answerLine) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.choiceType, choiceType) ||
                other.choiceType == choiceType) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.selectCount, selectCount) ||
                other.selectCount == selectCount) &&
            (identical(other.bucket1Text, bucket1Text) ||
                other.bucket1Text == bucket1Text) &&
            (identical(other.bucket2Text, bucket2Text) ||
                other.bucket2Text == bucket2Text) &&
            (identical(other.contribution, contribution) ||
                other.contribution == contribution) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      questionId,
      quizId,
      languageId,
      question,
      shortQuestion,
      answerId,
      answerLine,
      explanation,
      const DeepCollectionEquality().hash(_options),
      choiceType,
      imageUrl,
      selectCount,
      bucket1Text,
      bucket2Text,
      contribution,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizQuestionImplCopyWith<_$QuizQuestionImpl> get copyWith =>
      __$$QuizQuestionImplCopyWithImpl<_$QuizQuestionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizQuestionImplToJson(
      this,
    );
  }
}

abstract class _QuizQuestion extends QuizQuestion {
  factory _QuizQuestion(
      {@JsonKey(name: "id_meta_quiz_questions") required final int id,
      @JsonKey(name: "question_id") required final int questionId,
      @JsonKey(name: "quiz_id") required final int quizId,
      @JsonKey(name: "id_language") required final int languageId,
      @JsonKey(name: "question") required final String question,
      @JsonKey(name: "short_question") required final String shortQuestion,
      @JsonKey(name: "answer") required final int answerId,
      @JsonKey(name: "answer_line") required final String answerLine,
      @JsonKey(name: "explanation") required final String explanation,
      @JsonKey(
          name: "choices",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      required final List<QuestionOption> options,
      @JsonKey(name: "choice_type") required final int choiceType,
      @JsonKey(name: "image_url") required final String imageUrl,
      @JsonKey(name: "select_count") required final int selectCount,
      @JsonKey(name: "bucket_1_text") required final String bucket1Text,
      @JsonKey(name: "bucket_2_text") required final String bucket2Text,
      @JsonKey(name: "contribution") required final int contribution,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$QuizQuestionImpl;
  _QuizQuestion._() : super._();

  factory _QuizQuestion.fromJson(Map<String, dynamic> json) =
      _$QuizQuestionImpl.fromJson;

  @override
  @JsonKey(name: "id_meta_quiz_questions")
  int get id;
  @override
  @JsonKey(name: "question_id")
  int get questionId;
  @override
  @JsonKey(name: "quiz_id")
  int get quizId;
  @override
  @JsonKey(name: "id_language")
  int get languageId;
  @override
  @JsonKey(name: "question")
  String get question;
  @override
  @JsonKey(name: "short_question")
  String get shortQuestion;
  @override
  @JsonKey(name: "answer")
  int get answerId;
  @override
  @JsonKey(name: "answer_line")
  String get answerLine;
  @override
  @JsonKey(name: "explanation")
  String get explanation;
  @override
  @JsonKey(
      name: "choices",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options;
  @override
  @JsonKey(name: "choice_type")
  int get choiceType;
  @override
  @JsonKey(name: "image_url")
  String get imageUrl;
  @override
  @JsonKey(name: "select_count")
  int get selectCount;
  @override
  @JsonKey(name: "bucket_1_text")
  String get bucket1Text;
  @override
  @JsonKey(name: "bucket_2_text")
  String get bucket2Text;
  @override
  @JsonKey(name: "contribution")
  int get contribution;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$QuizQuestionImplCopyWith<_$QuizQuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizUnit _$QuizUnitFromJson(Map<String, dynamic> json) {
  return _QuizUnit.fromJson(json);
}

/// @nodoc
mixin _$QuizUnit {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
  QuizType get quizType => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "question_json")
  String get questionJson => throw _privateConstructorUsedError;
  @JsonKey(name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
  bool get jsonUpdatedFlag => throw _privateConstructorUsedError;
  @JsonKey(name: "contribution")
  int get contribution => throw _privateConstructorUsedError;
  @JsonKey(name: "url")
  String get url => throw _privateConstructorUsedError;
  @JsonKey(name: "json_url_version")
  int get jsonUrlVersion => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "question_topic")
  String get questionTopic => throw _privateConstructorUsedError;
  @JsonKey(name: "video_url")
  String get videoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "intro")
  String get intro => throw _privateConstructorUsedError;
  @JsonKey(name: "intro_heading")
  String get introHeading => throw _privateConstructorUsedError;
  @JsonKey(name: "passage")
  String get passage => throw _privateConstructorUsedError;
  @JsonKey(name: "is_randomization_enabled", defaultValue: false)
  bool get quizRandomizationEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: "randomize_all_attempts", defaultValue: false)
  bool get randomizationAllAttempts => throw _privateConstructorUsedError;
  @JsonKey(name: "random_questions_limit")
  int get randomQuestionLimit => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuizUnitCopyWith<QuizUnit> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizUnitCopyWith<$Res> {
  factory $QuizUnitCopyWith(QuizUnit value, $Res Function(QuizUnit) then) =
      _$QuizUnitCopyWithImpl<$Res, QuizUnit>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
      QuizType quizType,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "question_json") String questionJson,
      @JsonKey(
          name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
      bool jsonUpdatedFlag,
      @JsonKey(name: "contribution") int contribution,
      @JsonKey(name: "url") String url,
      @JsonKey(name: "json_url_version") int jsonUrlVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "question_topic") String questionTopic,
      @JsonKey(name: "video_url") String videoUrl,
      @JsonKey(name: "intro") String intro,
      @JsonKey(name: "intro_heading") String introHeading,
      @JsonKey(name: "passage") String passage,
      @JsonKey(name: "is_randomization_enabled", defaultValue: false)
      bool quizRandomizationEnabled,
      @JsonKey(name: "randomize_all_attempts", defaultValue: false)
      bool randomizationAllAttempts,
      @JsonKey(name: "random_questions_limit") int randomQuestionLimit});
}

/// @nodoc
class _$QuizUnitCopyWithImpl<$Res, $Val extends QuizUnit>
    implements $QuizUnitCopyWith<$Res> {
  _$QuizUnitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quizType = null,
    Object? description = null,
    Object? questionJson = null,
    Object? jsonUpdatedFlag = null,
    Object? contribution = null,
    Object? url = null,
    Object? jsonUrlVersion = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? questionTopic = null,
    Object? videoUrl = null,
    Object? intro = null,
    Object? introHeading = null,
    Object? passage = null,
    Object? quizRandomizationEnabled = null,
    Object? randomizationAllAttempts = null,
    Object? randomQuestionLimit = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quizType: null == quizType
          ? _value.quizType
          : quizType // ignore: cast_nullable_to_non_nullable
              as QuizType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      questionJson: null == questionJson
          ? _value.questionJson
          : questionJson // ignore: cast_nullable_to_non_nullable
              as String,
      jsonUpdatedFlag: null == jsonUpdatedFlag
          ? _value.jsonUpdatedFlag
          : jsonUpdatedFlag // ignore: cast_nullable_to_non_nullable
              as bool,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      jsonUrlVersion: null == jsonUrlVersion
          ? _value.jsonUrlVersion
          : jsonUrlVersion // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      questionTopic: null == questionTopic
          ? _value.questionTopic
          : questionTopic // ignore: cast_nullable_to_non_nullable
              as String,
      videoUrl: null == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String,
      intro: null == intro
          ? _value.intro
          : intro // ignore: cast_nullable_to_non_nullable
              as String,
      introHeading: null == introHeading
          ? _value.introHeading
          : introHeading // ignore: cast_nullable_to_non_nullable
              as String,
      passage: null == passage
          ? _value.passage
          : passage // ignore: cast_nullable_to_non_nullable
              as String,
      quizRandomizationEnabled: null == quizRandomizationEnabled
          ? _value.quizRandomizationEnabled
          : quizRandomizationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      randomizationAllAttempts: null == randomizationAllAttempts
          ? _value.randomizationAllAttempts
          : randomizationAllAttempts // ignore: cast_nullable_to_non_nullable
              as bool,
      randomQuestionLimit: null == randomQuestionLimit
          ? _value.randomQuestionLimit
          : randomQuestionLimit // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuizUnitImplCopyWith<$Res>
    implements $QuizUnitCopyWith<$Res> {
  factory _$$QuizUnitImplCopyWith(
          _$QuizUnitImpl value, $Res Function(_$QuizUnitImpl) then) =
      __$$QuizUnitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
      QuizType quizType,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "question_json") String questionJson,
      @JsonKey(
          name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
      bool jsonUpdatedFlag,
      @JsonKey(name: "contribution") int contribution,
      @JsonKey(name: "url") String url,
      @JsonKey(name: "json_url_version") int jsonUrlVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "question_topic") String questionTopic,
      @JsonKey(name: "video_url") String videoUrl,
      @JsonKey(name: "intro") String intro,
      @JsonKey(name: "intro_heading") String introHeading,
      @JsonKey(name: "passage") String passage,
      @JsonKey(name: "is_randomization_enabled", defaultValue: false)
      bool quizRandomizationEnabled,
      @JsonKey(name: "randomize_all_attempts", defaultValue: false)
      bool randomizationAllAttempts,
      @JsonKey(name: "random_questions_limit") int randomQuestionLimit});
}

/// @nodoc
class __$$QuizUnitImplCopyWithImpl<$Res>
    extends _$QuizUnitCopyWithImpl<$Res, _$QuizUnitImpl>
    implements _$$QuizUnitImplCopyWith<$Res> {
  __$$QuizUnitImplCopyWithImpl(
      _$QuizUnitImpl _value, $Res Function(_$QuizUnitImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quizType = null,
    Object? description = null,
    Object? questionJson = null,
    Object? jsonUpdatedFlag = null,
    Object? contribution = null,
    Object? url = null,
    Object? jsonUrlVersion = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? questionTopic = null,
    Object? videoUrl = null,
    Object? intro = null,
    Object? introHeading = null,
    Object? passage = null,
    Object? quizRandomizationEnabled = null,
    Object? randomizationAllAttempts = null,
    Object? randomQuestionLimit = null,
  }) {
    return _then(_$QuizUnitImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quizType: null == quizType
          ? _value.quizType
          : quizType // ignore: cast_nullable_to_non_nullable
              as QuizType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      questionJson: null == questionJson
          ? _value.questionJson
          : questionJson // ignore: cast_nullable_to_non_nullable
              as String,
      jsonUpdatedFlag: null == jsonUpdatedFlag
          ? _value.jsonUpdatedFlag
          : jsonUpdatedFlag // ignore: cast_nullable_to_non_nullable
              as bool,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      jsonUrlVersion: null == jsonUrlVersion
          ? _value.jsonUrlVersion
          : jsonUrlVersion // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      questionTopic: null == questionTopic
          ? _value.questionTopic
          : questionTopic // ignore: cast_nullable_to_non_nullable
              as String,
      videoUrl: null == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String,
      intro: null == intro
          ? _value.intro
          : intro // ignore: cast_nullable_to_non_nullable
              as String,
      introHeading: null == introHeading
          ? _value.introHeading
          : introHeading // ignore: cast_nullable_to_non_nullable
              as String,
      passage: null == passage
          ? _value.passage
          : passage // ignore: cast_nullable_to_non_nullable
              as String,
      quizRandomizationEnabled: null == quizRandomizationEnabled
          ? _value.quizRandomizationEnabled
          : quizRandomizationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      randomizationAllAttempts: null == randomizationAllAttempts
          ? _value.randomizationAllAttempts
          : randomizationAllAttempts // ignore: cast_nullable_to_non_nullable
              as bool,
      randomQuestionLimit: null == randomQuestionLimit
          ? _value.randomQuestionLimit
          : randomQuestionLimit // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizUnitImpl extends _QuizUnit {
  _$QuizUnitImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
      required this.quizType,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "question_json") required this.questionJson,
      @JsonKey(
          name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
      required this.jsonUpdatedFlag,
      @JsonKey(name: "contribution") required this.contribution,
      @JsonKey(name: "url") required this.url,
      @JsonKey(name: "json_url_version") required this.jsonUrlVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "question_topic") required this.questionTopic,
      @JsonKey(name: "video_url") required this.videoUrl,
      @JsonKey(name: "intro") required this.intro,
      @JsonKey(name: "intro_heading") required this.introHeading,
      @JsonKey(name: "passage") required this.passage,
      @JsonKey(name: "is_randomization_enabled", defaultValue: false)
      required this.quizRandomizationEnabled,
      @JsonKey(name: "randomize_all_attempts", defaultValue: false)
      required this.randomizationAllAttempts,
      @JsonKey(name: "random_questions_limit")
      required this.randomQuestionLimit})
      : super._();

  factory _$QuizUnitImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizUnitImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
  final QuizType quizType;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "question_json")
  final String questionJson;
  @override
  @JsonKey(name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
  final bool jsonUpdatedFlag;
  @override
  @JsonKey(name: "contribution")
  final int contribution;
  @override
  @JsonKey(name: "url")
  final String url;
  @override
  @JsonKey(name: "json_url_version")
  final int jsonUrlVersion;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "question_topic")
  final String questionTopic;
  @override
  @JsonKey(name: "video_url")
  final String videoUrl;
  @override
  @JsonKey(name: "intro")
  final String intro;
  @override
  @JsonKey(name: "intro_heading")
  final String introHeading;
  @override
  @JsonKey(name: "passage")
  final String passage;
  @override
  @JsonKey(name: "is_randomization_enabled", defaultValue: false)
  final bool quizRandomizationEnabled;
  @override
  @JsonKey(name: "randomize_all_attempts", defaultValue: false)
  final bool randomizationAllAttempts;
  @override
  @JsonKey(name: "random_questions_limit")
  final int randomQuestionLimit;

  @override
  String toString() {
    return 'QuizUnit(id: $id, name: $name, quizType: $quizType, description: $description, questionJson: $questionJson, jsonUpdatedFlag: $jsonUpdatedFlag, contribution: $contribution, url: $url, jsonUrlVersion: $jsonUrlVersion, createdAt: $createdAt, updatedAt: $updatedAt, questionTopic: $questionTopic, videoUrl: $videoUrl, intro: $intro, introHeading: $introHeading, passage: $passage, quizRandomizationEnabled: $quizRandomizationEnabled, randomizationAllAttempts: $randomizationAllAttempts, randomQuestionLimit: $randomQuestionLimit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizUnitImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quizType, quizType) ||
                other.quizType == quizType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.questionJson, questionJson) ||
                other.questionJson == questionJson) &&
            (identical(other.jsonUpdatedFlag, jsonUpdatedFlag) ||
                other.jsonUpdatedFlag == jsonUpdatedFlag) &&
            (identical(other.contribution, contribution) ||
                other.contribution == contribution) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.jsonUrlVersion, jsonUrlVersion) ||
                other.jsonUrlVersion == jsonUrlVersion) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.questionTopic, questionTopic) ||
                other.questionTopic == questionTopic) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.intro, intro) || other.intro == intro) &&
            (identical(other.introHeading, introHeading) ||
                other.introHeading == introHeading) &&
            (identical(other.passage, passage) || other.passage == passage) &&
            (identical(
                    other.quizRandomizationEnabled, quizRandomizationEnabled) ||
                other.quizRandomizationEnabled == quizRandomizationEnabled) &&
            (identical(
                    other.randomizationAllAttempts, randomizationAllAttempts) ||
                other.randomizationAllAttempts == randomizationAllAttempts) &&
            (identical(other.randomQuestionLimit, randomQuestionLimit) ||
                other.randomQuestionLimit == randomQuestionLimit));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        quizType,
        description,
        questionJson,
        jsonUpdatedFlag,
        contribution,
        url,
        jsonUrlVersion,
        createdAt,
        updatedAt,
        questionTopic,
        videoUrl,
        intro,
        introHeading,
        passage,
        quizRandomizationEnabled,
        randomizationAllAttempts,
        randomQuestionLimit
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizUnitImplCopyWith<_$QuizUnitImpl> get copyWith =>
      __$$QuizUnitImplCopyWithImpl<_$QuizUnitImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizUnitImplToJson(
      this,
    );
  }
}

abstract class _QuizUnit extends QuizUnit {
  factory _QuizUnit(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
      required final QuizType quizType,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "question_json") required final String questionJson,
      @JsonKey(
          name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool jsonUpdatedFlag,
      @JsonKey(name: "contribution") required final int contribution,
      @JsonKey(name: "url") required final String url,
      @JsonKey(name: "json_url_version") required final int jsonUrlVersion,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "question_topic") required final String questionTopic,
      @JsonKey(name: "video_url") required final String videoUrl,
      @JsonKey(name: "intro") required final String intro,
      @JsonKey(name: "intro_heading") required final String introHeading,
      @JsonKey(name: "passage") required final String passage,
      @JsonKey(name: "is_randomization_enabled", defaultValue: false)
      required final bool quizRandomizationEnabled,
      @JsonKey(name: "randomize_all_attempts", defaultValue: false)
      required final bool randomizationAllAttempts,
      @JsonKey(name: "random_questions_limit")
      required final int randomQuestionLimit}) = _$QuizUnitImpl;
  _QuizUnit._() : super._();

  factory _QuizUnit.fromJson(Map<String, dynamic> json) =
      _$QuizUnitImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "quiz_type", unknownEnumValue: QuizType.unknown)
  QuizType get quizType;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "question_json")
  String get questionJson;
  @override
  @JsonKey(name: "json_updated_flag", fromJson: _fromIntToBool, toJson: _toBool)
  bool get jsonUpdatedFlag;
  @override
  @JsonKey(name: "contribution")
  int get contribution;
  @override
  @JsonKey(name: "url")
  String get url;
  @override
  @JsonKey(name: "json_url_version")
  int get jsonUrlVersion;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "question_topic")
  String get questionTopic;
  @override
  @JsonKey(name: "video_url")
  String get videoUrl;
  @override
  @JsonKey(name: "intro")
  String get intro;
  @override
  @JsonKey(name: "intro_heading")
  String get introHeading;
  @override
  @JsonKey(name: "passage")
  String get passage;
  @override
  @JsonKey(name: "is_randomization_enabled", defaultValue: false)
  bool get quizRandomizationEnabled;
  @override
  @JsonKey(name: "randomize_all_attempts", defaultValue: false)
  bool get randomizationAllAttempts;
  @override
  @JsonKey(name: "random_questions_limit")
  int get randomQuestionLimit;
  @override
  @JsonKey(ignore: true)
  _$$QuizUnitImplCopyWith<_$QuizUnitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Course _$CourseFromJson(Map<String, dynamic> json) {
  return _Course.fromJson(json);
}

/// @nodoc
mixin _$Course {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(
      name: "is_certificate_active", fromJson: _fromIntToBool, toJson: _toBool)
  bool get doesCourseHaveCertificate => throw _privateConstructorUsedError;
  @JsonKey(name: "certificate_id", defaultValue: 0)
  int get certificateId => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "image_name")
  String get imageName => throw _privateConstructorUsedError;
  @JsonKey(name: "course_type")
  int get courseTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  bool get islocked => throw _privateConstructorUsedError;
  @JsonKey(name: "sequence")
  int get sequence => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseCopyWith<Course> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseCopyWith<$Res> {
  factory $CourseCopyWith(Course value, $Res Function(Course) then) =
      _$CourseCopyWithImpl<$Res, Course>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(
          name: "is_certificate_active",
          fromJson: _fromIntToBool,
          toJson: _toBool)
      bool doesCourseHaveCertificate,
      @JsonKey(name: "certificate_id", defaultValue: 0) int certificateId,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "image_name") String imageName,
      @JsonKey(name: "course_type") int courseTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      bool islocked,
      @JsonKey(name: "sequence") int sequence});
}

/// @nodoc
class _$CourseCopyWithImpl<$Res, $Val extends Course>
    implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? doesCourseHaveCertificate = null,
    Object? certificateId = null,
    Object? name = null,
    Object? description = null,
    Object? imageName = null,
    Object? courseTypeId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? islocked = null,
    Object? sequence = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      doesCourseHaveCertificate: null == doesCourseHaveCertificate
          ? _value.doesCourseHaveCertificate
          : doesCourseHaveCertificate // ignore: cast_nullable_to_non_nullable
              as bool,
      certificateId: null == certificateId
          ? _value.certificateId
          : certificateId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageName: null == imageName
          ? _value.imageName
          : imageName // ignore: cast_nullable_to_non_nullable
              as String,
      courseTypeId: null == courseTypeId
          ? _value.courseTypeId
          : courseTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      islocked: null == islocked
          ? _value.islocked
          : islocked // ignore: cast_nullable_to_non_nullable
              as bool,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseImplCopyWith<$Res> implements $CourseCopyWith<$Res> {
  factory _$$CourseImplCopyWith(
          _$CourseImpl value, $Res Function(_$CourseImpl) then) =
      __$$CourseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(
          name: "is_certificate_active",
          fromJson: _fromIntToBool,
          toJson: _toBool)
      bool doesCourseHaveCertificate,
      @JsonKey(name: "certificate_id", defaultValue: 0) int certificateId,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "image_name") String imageName,
      @JsonKey(name: "course_type") int courseTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      bool islocked,
      @JsonKey(name: "sequence") int sequence});
}

/// @nodoc
class __$$CourseImplCopyWithImpl<$Res>
    extends _$CourseCopyWithImpl<$Res, _$CourseImpl>
    implements _$$CourseImplCopyWith<$Res> {
  __$$CourseImplCopyWithImpl(
      _$CourseImpl _value, $Res Function(_$CourseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? doesCourseHaveCertificate = null,
    Object? certificateId = null,
    Object? name = null,
    Object? description = null,
    Object? imageName = null,
    Object? courseTypeId = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? islocked = null,
    Object? sequence = null,
  }) {
    return _then(_$CourseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      doesCourseHaveCertificate: null == doesCourseHaveCertificate
          ? _value.doesCourseHaveCertificate
          : doesCourseHaveCertificate // ignore: cast_nullable_to_non_nullable
              as bool,
      certificateId: null == certificateId
          ? _value.certificateId
          : certificateId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageName: null == imageName
          ? _value.imageName
          : imageName // ignore: cast_nullable_to_non_nullable
              as String,
      courseTypeId: null == courseTypeId
          ? _value.courseTypeId
          : courseTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      islocked: null == islocked
          ? _value.islocked
          : islocked // ignore: cast_nullable_to_non_nullable
              as bool,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseImpl extends _Course {
  _$CourseImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(
          name: "is_certificate_active",
          fromJson: _fromIntToBool,
          toJson: _toBool)
      required this.doesCourseHaveCertificate,
      @JsonKey(name: "certificate_id", defaultValue: 0)
      required this.certificateId,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "image_name") required this.imageName,
      @JsonKey(name: "course_type") required this.courseTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      required this.islocked,
      @JsonKey(name: "sequence") required this.sequence})
      : super._();

  factory _$CourseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(
      name: "is_certificate_active", fromJson: _fromIntToBool, toJson: _toBool)
  final bool doesCourseHaveCertificate;
  @override
  @JsonKey(name: "certificate_id", defaultValue: 0)
  final int certificateId;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "image_name")
  final String imageName;
  @override
  @JsonKey(name: "course_type")
  final int courseTypeId;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  final bool islocked;
  @override
  @JsonKey(name: "sequence")
  final int sequence;

  @override
  String toString() {
    return 'Course(id: $id, doesCourseHaveCertificate: $doesCourseHaveCertificate, certificateId: $certificateId, name: $name, description: $description, imageName: $imageName, courseTypeId: $courseTypeId, createdAt: $createdAt, updatedAt: $updatedAt, islocked: $islocked, sequence: $sequence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.doesCourseHaveCertificate,
                    doesCourseHaveCertificate) ||
                other.doesCourseHaveCertificate == doesCourseHaveCertificate) &&
            (identical(other.certificateId, certificateId) ||
                other.certificateId == certificateId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageName, imageName) ||
                other.imageName == imageName) &&
            (identical(other.courseTypeId, courseTypeId) ||
                other.courseTypeId == courseTypeId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.islocked, islocked) ||
                other.islocked == islocked) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      doesCourseHaveCertificate,
      certificateId,
      name,
      description,
      imageName,
      courseTypeId,
      createdAt,
      updatedAt,
      islocked,
      sequence);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      __$$CourseImplCopyWithImpl<_$CourseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseImplToJson(
      this,
    );
  }
}

abstract class _Course extends Course {
  factory _Course(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(
          name: "is_certificate_active",
          fromJson: _fromIntToBool,
          toJson: _toBool)
      required final bool doesCourseHaveCertificate,
      @JsonKey(name: "certificate_id", defaultValue: 0)
      required final int certificateId,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "image_name") required final String imageName,
      @JsonKey(name: "course_type") required final int courseTypeId,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool islocked,
      @JsonKey(name: "sequence") required final int sequence}) = _$CourseImpl;
  _Course._() : super._();

  factory _Course.fromJson(Map<String, dynamic> json) = _$CourseImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(
      name: "is_certificate_active", fromJson: _fromIntToBool, toJson: _toBool)
  bool get doesCourseHaveCertificate;
  @override
  @JsonKey(name: "certificate_id", defaultValue: 0)
  int get certificateId;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "image_name")
  String get imageName;
  @override
  @JsonKey(name: "course_type")
  int get courseTypeId;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "locked", fromJson: _fromIntToBool, toJson: _toBool)
  bool get islocked;
  @override
  @JsonKey(name: "sequence")
  int get sequence;
  @override
  @JsonKey(ignore: true)
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubTopic _$SubTopicFromJson(Map<String, dynamic> json) {
  return _SubTopic.fromJson(json);
}

/// @nodoc
mixin _$SubTopic {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "image_name")
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "image_version")
  int get imageVersion => throw _privateConstructorUsedError;
  @JsonKey(
      name: "show_explanation",
      unknownEnumValue: ShowExplanationType.donotShowExplanation,
      defaultValue: ShowExplanationType.donotShowExplanation)
  ShowExplanationType get showExplanationType =>
      throw _privateConstructorUsedError;
  @JsonKey(
      name: "answer_result",
      unknownEnumValue: ShowAnswerType.donotShowAnswer,
      defaultValue: ShowAnswerType.donotShowAnswer)
  ShowAnswerType get showAnswerType => throw _privateConstructorUsedError;
  @JsonKey(name: "pass_percentage", defaultValue: 0)
  int get passPercentage => throw _privateConstructorUsedError;
  @JsonKey(
      name: "pass_failed_enabled",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: false)
  bool get isPassFailedEnabled => throw _privateConstructorUsedError;
  @JsonKey(
      name: "show_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  bool get shouldShowScore => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "style_id")
  int get styleId => throw _privateConstructorUsedError;
  @JsonKey(
      name: "replay_type",
      unknownEnumValue: ReplayType.infinite,
      defaultValue: ReplayType.infinite)
  ReplayType get replayType => throw _privateConstructorUsedError;
  @JsonKey(name: "no_of_replays", defaultValue: 0)
  int get noOfReplays => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubTopicCopyWith<SubTopic> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTopicCopyWith<$Res> {
  factory $SubTopicCopyWith(SubTopic value, $Res Function(SubTopic) then) =
      _$SubTopicCopyWithImpl<$Res, SubTopic>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "image_name") String imageUrl,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(
          name: "show_explanation",
          unknownEnumValue: ShowExplanationType.donotShowExplanation,
          defaultValue: ShowExplanationType.donotShowExplanation)
      ShowExplanationType showExplanationType,
      @JsonKey(
          name: "answer_result",
          unknownEnumValue: ShowAnswerType.donotShowAnswer,
          defaultValue: ShowAnswerType.donotShowAnswer)
      ShowAnswerType showAnswerType,
      @JsonKey(name: "pass_percentage", defaultValue: 0) int passPercentage,
      @JsonKey(
          name: "pass_failed_enabled",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: false)
      bool isPassFailedEnabled,
      @JsonKey(
          name: "show_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      bool shouldShowScore,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "style_id") int styleId,
      @JsonKey(
          name: "replay_type",
          unknownEnumValue: ReplayType.infinite,
          defaultValue: ReplayType.infinite)
      ReplayType replayType,
      @JsonKey(name: "no_of_replays", defaultValue: 0) int noOfReplays});
}

/// @nodoc
class _$SubTopicCopyWithImpl<$Res, $Val extends SubTopic>
    implements $SubTopicCopyWith<$Res> {
  _$SubTopicCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? imageVersion = null,
    Object? showExplanationType = null,
    Object? showAnswerType = null,
    Object? passPercentage = null,
    Object? isPassFailedEnabled = null,
    Object? shouldShowScore = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? styleId = null,
    Object? replayType = null,
    Object? noOfReplays = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      showExplanationType: null == showExplanationType
          ? _value.showExplanationType
          : showExplanationType // ignore: cast_nullable_to_non_nullable
              as ShowExplanationType,
      showAnswerType: null == showAnswerType
          ? _value.showAnswerType
          : showAnswerType // ignore: cast_nullable_to_non_nullable
              as ShowAnswerType,
      passPercentage: null == passPercentage
          ? _value.passPercentage
          : passPercentage // ignore: cast_nullable_to_non_nullable
              as int,
      isPassFailedEnabled: null == isPassFailedEnabled
          ? _value.isPassFailedEnabled
          : isPassFailedEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldShowScore: null == shouldShowScore
          ? _value.shouldShowScore
          : shouldShowScore // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      styleId: null == styleId
          ? _value.styleId
          : styleId // ignore: cast_nullable_to_non_nullable
              as int,
      replayType: null == replayType
          ? _value.replayType
          : replayType // ignore: cast_nullable_to_non_nullable
              as ReplayType,
      noOfReplays: null == noOfReplays
          ? _value.noOfReplays
          : noOfReplays // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTopicImplCopyWith<$Res>
    implements $SubTopicCopyWith<$Res> {
  factory _$$SubTopicImplCopyWith(
          _$SubTopicImpl value, $Res Function(_$SubTopicImpl) then) =
      __$$SubTopicImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "image_name") String imageUrl,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(
          name: "show_explanation",
          unknownEnumValue: ShowExplanationType.donotShowExplanation,
          defaultValue: ShowExplanationType.donotShowExplanation)
      ShowExplanationType showExplanationType,
      @JsonKey(
          name: "answer_result",
          unknownEnumValue: ShowAnswerType.donotShowAnswer,
          defaultValue: ShowAnswerType.donotShowAnswer)
      ShowAnswerType showAnswerType,
      @JsonKey(name: "pass_percentage", defaultValue: 0) int passPercentage,
      @JsonKey(
          name: "pass_failed_enabled",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: false)
      bool isPassFailedEnabled,
      @JsonKey(
          name: "show_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      bool shouldShowScore,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "style_id") int styleId,
      @JsonKey(
          name: "replay_type",
          unknownEnumValue: ReplayType.infinite,
          defaultValue: ReplayType.infinite)
      ReplayType replayType,
      @JsonKey(name: "no_of_replays", defaultValue: 0) int noOfReplays});
}

/// @nodoc
class __$$SubTopicImplCopyWithImpl<$Res>
    extends _$SubTopicCopyWithImpl<$Res, _$SubTopicImpl>
    implements _$$SubTopicImplCopyWith<$Res> {
  __$$SubTopicImplCopyWithImpl(
      _$SubTopicImpl _value, $Res Function(_$SubTopicImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? imageVersion = null,
    Object? showExplanationType = null,
    Object? showAnswerType = null,
    Object? passPercentage = null,
    Object? isPassFailedEnabled = null,
    Object? shouldShowScore = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? styleId = null,
    Object? replayType = null,
    Object? noOfReplays = null,
  }) {
    return _then(_$SubTopicImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      showExplanationType: null == showExplanationType
          ? _value.showExplanationType
          : showExplanationType // ignore: cast_nullable_to_non_nullable
              as ShowExplanationType,
      showAnswerType: null == showAnswerType
          ? _value.showAnswerType
          : showAnswerType // ignore: cast_nullable_to_non_nullable
              as ShowAnswerType,
      passPercentage: null == passPercentage
          ? _value.passPercentage
          : passPercentage // ignore: cast_nullable_to_non_nullable
              as int,
      isPassFailedEnabled: null == isPassFailedEnabled
          ? _value.isPassFailedEnabled
          : isPassFailedEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldShowScore: null == shouldShowScore
          ? _value.shouldShowScore
          : shouldShowScore // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      styleId: null == styleId
          ? _value.styleId
          : styleId // ignore: cast_nullable_to_non_nullable
              as int,
      replayType: null == replayType
          ? _value.replayType
          : replayType // ignore: cast_nullable_to_non_nullable
              as ReplayType,
      noOfReplays: null == noOfReplays
          ? _value.noOfReplays
          : noOfReplays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTopicImpl extends _SubTopic {
  _$SubTopicImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "image_name") required this.imageUrl,
      @JsonKey(name: "image_version") required this.imageVersion,
      @JsonKey(
          name: "show_explanation",
          unknownEnumValue: ShowExplanationType.donotShowExplanation,
          defaultValue: ShowExplanationType.donotShowExplanation)
      required this.showExplanationType,
      @JsonKey(
          name: "answer_result",
          unknownEnumValue: ShowAnswerType.donotShowAnswer,
          defaultValue: ShowAnswerType.donotShowAnswer)
      required this.showAnswerType,
      @JsonKey(name: "pass_percentage", defaultValue: 0)
      required this.passPercentage,
      @JsonKey(
          name: "pass_failed_enabled",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: false)
      required this.isPassFailedEnabled,
      @JsonKey(
          name: "show_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      required this.shouldShowScore,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "style_id") required this.styleId,
      @JsonKey(
          name: "replay_type",
          unknownEnumValue: ReplayType.infinite,
          defaultValue: ReplayType.infinite)
      required this.replayType,
      @JsonKey(name: "no_of_replays", defaultValue: 0)
      required this.noOfReplays})
      : super._();

  factory _$SubTopicImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTopicImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "image_name")
  final String imageUrl;
  @override
  @JsonKey(name: "image_version")
  final int imageVersion;
  @override
  @JsonKey(
      name: "show_explanation",
      unknownEnumValue: ShowExplanationType.donotShowExplanation,
      defaultValue: ShowExplanationType.donotShowExplanation)
  final ShowExplanationType showExplanationType;
  @override
  @JsonKey(
      name: "answer_result",
      unknownEnumValue: ShowAnswerType.donotShowAnswer,
      defaultValue: ShowAnswerType.donotShowAnswer)
  final ShowAnswerType showAnswerType;
  @override
  @JsonKey(name: "pass_percentage", defaultValue: 0)
  final int passPercentage;
  @override
  @JsonKey(
      name: "pass_failed_enabled",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: false)
  final bool isPassFailedEnabled;
  @override
  @JsonKey(
      name: "show_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  final bool shouldShowScore;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "style_id")
  final int styleId;
  @override
  @JsonKey(
      name: "replay_type",
      unknownEnumValue: ReplayType.infinite,
      defaultValue: ReplayType.infinite)
  final ReplayType replayType;
  @override
  @JsonKey(name: "no_of_replays", defaultValue: 0)
  final int noOfReplays;

  @override
  String toString() {
    return 'SubTopic(id: $id, name: $name, description: $description, imageUrl: $imageUrl, imageVersion: $imageVersion, showExplanationType: $showExplanationType, showAnswerType: $showAnswerType, passPercentage: $passPercentage, isPassFailedEnabled: $isPassFailedEnabled, shouldShowScore: $shouldShowScore, createdAt: $createdAt, updatedAt: $updatedAt, styleId: $styleId, replayType: $replayType, noOfReplays: $noOfReplays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTopicImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.imageVersion, imageVersion) ||
                other.imageVersion == imageVersion) &&
            (identical(other.showExplanationType, showExplanationType) ||
                other.showExplanationType == showExplanationType) &&
            (identical(other.showAnswerType, showAnswerType) ||
                other.showAnswerType == showAnswerType) &&
            (identical(other.passPercentage, passPercentage) ||
                other.passPercentage == passPercentage) &&
            (identical(other.isPassFailedEnabled, isPassFailedEnabled) ||
                other.isPassFailedEnabled == isPassFailedEnabled) &&
            (identical(other.shouldShowScore, shouldShowScore) ||
                other.shouldShowScore == shouldShowScore) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.styleId, styleId) || other.styleId == styleId) &&
            (identical(other.replayType, replayType) ||
                other.replayType == replayType) &&
            (identical(other.noOfReplays, noOfReplays) ||
                other.noOfReplays == noOfReplays));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      description,
      imageUrl,
      imageVersion,
      showExplanationType,
      showAnswerType,
      passPercentage,
      isPassFailedEnabled,
      shouldShowScore,
      createdAt,
      updatedAt,
      styleId,
      replayType,
      noOfReplays);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTopicImplCopyWith<_$SubTopicImpl> get copyWith =>
      __$$SubTopicImplCopyWithImpl<_$SubTopicImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTopicImplToJson(
      this,
    );
  }
}

abstract class _SubTopic extends SubTopic {
  factory _SubTopic(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "image_name") required final String imageUrl,
      @JsonKey(name: "image_version") required final int imageVersion,
      @JsonKey(
          name: "show_explanation",
          unknownEnumValue: ShowExplanationType.donotShowExplanation,
          defaultValue: ShowExplanationType.donotShowExplanation)
      required final ShowExplanationType showExplanationType,
      @JsonKey(
          name: "answer_result",
          unknownEnumValue: ShowAnswerType.donotShowAnswer,
          defaultValue: ShowAnswerType.donotShowAnswer)
      required final ShowAnswerType showAnswerType,
      @JsonKey(name: "pass_percentage", defaultValue: 0)
      required final int passPercentage,
      @JsonKey(
          name: "pass_failed_enabled",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: false)
      required final bool isPassFailedEnabled,
      @JsonKey(
          name: "show_score",
          fromJson: _fromIntToBool,
          toJson: _toBool,
          defaultValue: true)
      required final bool shouldShowScore,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "style_id") required final int styleId,
      @JsonKey(
          name: "replay_type",
          unknownEnumValue: ReplayType.infinite,
          defaultValue: ReplayType.infinite)
      required final ReplayType replayType,
      @JsonKey(name: "no_of_replays", defaultValue: 0)
      required final int noOfReplays}) = _$SubTopicImpl;
  _SubTopic._() : super._();

  factory _SubTopic.fromJson(Map<String, dynamic> json) =
      _$SubTopicImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "image_name")
  String get imageUrl;
  @override
  @JsonKey(name: "image_version")
  int get imageVersion;
  @override
  @JsonKey(
      name: "show_explanation",
      unknownEnumValue: ShowExplanationType.donotShowExplanation,
      defaultValue: ShowExplanationType.donotShowExplanation)
  ShowExplanationType get showExplanationType;
  @override
  @JsonKey(
      name: "answer_result",
      unknownEnumValue: ShowAnswerType.donotShowAnswer,
      defaultValue: ShowAnswerType.donotShowAnswer)
  ShowAnswerType get showAnswerType;
  @override
  @JsonKey(name: "pass_percentage", defaultValue: 0)
  int get passPercentage;
  @override
  @JsonKey(
      name: "pass_failed_enabled",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: false)
  bool get isPassFailedEnabled;
  @override
  @JsonKey(
      name: "show_score",
      fromJson: _fromIntToBool,
      toJson: _toBool,
      defaultValue: true)
  bool get shouldShowScore;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "style_id")
  int get styleId;
  @override
  @JsonKey(
      name: "replay_type",
      unknownEnumValue: ReplayType.infinite,
      defaultValue: ReplayType.infinite)
  ReplayType get replayType;
  @override
  @JsonKey(name: "no_of_replays", defaultValue: 0)
  int get noOfReplays;
  @override
  @JsonKey(ignore: true)
  _$$SubTopicImplCopyWith<_$SubTopicImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Topic _$TopicFromJson(Map<String, dynamic> json) {
  return _Topic.fromJson(json);
}

/// @nodoc
mixin _$Topic {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
  bool get shouldShowName => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TopicCopyWith<Topic> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopicCopyWith<$Res> {
  factory $TopicCopyWith(Topic value, $Res Function(Topic) then) =
      _$TopicCopyWithImpl<$Res, Topic>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
      bool shouldShowName,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$TopicCopyWithImpl<$Res, $Val extends Topic>
    implements $TopicCopyWith<$Res> {
  _$TopicCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shouldShowName = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shouldShowName: null == shouldShowName
          ? _value.shouldShowName
          : shouldShowName // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TopicImplCopyWith<$Res> implements $TopicCopyWith<$Res> {
  factory _$$TopicImplCopyWith(
          _$TopicImpl value, $Res Function(_$TopicImpl) then) =
      __$$TopicImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
      bool shouldShowName,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$TopicImplCopyWithImpl<$Res>
    extends _$TopicCopyWithImpl<$Res, _$TopicImpl>
    implements _$$TopicImplCopyWith<$Res> {
  __$$TopicImplCopyWithImpl(
      _$TopicImpl _value, $Res Function(_$TopicImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shouldShowName = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TopicImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shouldShowName: null == shouldShowName
          ? _value.shouldShowName
          : shouldShowName // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TopicImpl extends _Topic {
  _$TopicImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
      required this.shouldShowName,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$TopicImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopicImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
  final bool shouldShowName;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Topic(id: $id, name: $name, shouldShowName: $shouldShowName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopicImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.shouldShowName, shouldShowName) ||
                other.shouldShowName == shouldShowName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, shouldShowName, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TopicImplCopyWith<_$TopicImpl> get copyWith =>
      __$$TopicImplCopyWithImpl<_$TopicImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopicImplToJson(
      this,
    );
  }
}

abstract class _Topic extends Topic {
  factory _Topic(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool shouldShowName,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$TopicImpl;
  _Topic._() : super._();

  factory _Topic.fromJson(Map<String, dynamic> json) = _$TopicImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "show_name", fromJson: _fromIntToBool, toJson: _toBool)
  bool get shouldShowName;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$TopicImplCopyWith<_$TopicImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Poster _$PosterFromJson(Map<String, dynamic> json) {
  return _Poster.fromJson(json);
}

/// @nodoc
mixin _$Poster {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isDownloadable => throw _privateConstructorUsedError;
  @JsonKey(name: "display")
  int get display => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "image_url")
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "image_md5_hash")
  String get imageMd5Hash => throw _privateConstructorUsedError;
  @JsonKey(name: "image_version")
  int get imageVersion => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_url")
  String? get voiceOriginalUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "voice_version")
  int get voiceVersion => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PosterCopyWith<Poster> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PosterCopyWith<$Res> {
  factory $PosterCopyWith(Poster value, $Res Function(Poster) then) =
      _$PosterCopyWithImpl<$Res, Poster>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      bool isDownloadable,
      @JsonKey(name: "display") int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "image_md5_hash") String imageMd5Hash,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(name: "voice_url") String? voiceOriginalUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class _$PosterCopyWithImpl<$Res, $Val extends Poster>
    implements $PosterCopyWith<$Res> {
  _$PosterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? isDownloadable = null,
    Object? display = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = null,
    Object? imageMd5Hash = null,
    Object? imageVersion = null,
    Object? voiceOriginalUrl = freezed,
    Object? voiceVersion = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isDownloadable: null == isDownloadable
          ? _value.isDownloadable
          : isDownloadable // ignore: cast_nullable_to_non_nullable
              as bool,
      display: null == display
          ? _value.display
          : display // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageMd5Hash: null == imageMd5Hash
          ? _value.imageMd5Hash
          : imageMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      voiceOriginalUrl: freezed == voiceOriginalUrl
          ? _value.voiceOriginalUrl
          : voiceOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PosterImplCopyWith<$Res> implements $PosterCopyWith<$Res> {
  factory _$$PosterImplCopyWith(
          _$PosterImpl value, $Res Function(_$PosterImpl) then) =
      __$$PosterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "description") String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      bool isDownloadable,
      @JsonKey(name: "display") int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "image_md5_hash") String imageMd5Hash,
      @JsonKey(name: "image_version") int imageVersion,
      @JsonKey(name: "voice_url") String? voiceOriginalUrl,
      @JsonKey(name: "voice_version") int voiceVersion});
}

/// @nodoc
class __$$PosterImplCopyWithImpl<$Res>
    extends _$PosterCopyWithImpl<$Res, _$PosterImpl>
    implements _$$PosterImplCopyWith<$Res> {
  __$$PosterImplCopyWithImpl(
      _$PosterImpl _value, $Res Function(_$PosterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? isDownloadable = null,
    Object? display = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = null,
    Object? imageMd5Hash = null,
    Object? imageVersion = null,
    Object? voiceOriginalUrl = freezed,
    Object? voiceVersion = null,
  }) {
    return _then(_$PosterImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isDownloadable: null == isDownloadable
          ? _value.isDownloadable
          : isDownloadable // ignore: cast_nullable_to_non_nullable
              as bool,
      display: null == display
          ? _value.display
          : display // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      imageMd5Hash: null == imageMd5Hash
          ? _value.imageMd5Hash
          : imageMd5Hash // ignore: cast_nullable_to_non_nullable
              as String,
      imageVersion: null == imageVersion
          ? _value.imageVersion
          : imageVersion // ignore: cast_nullable_to_non_nullable
              as int,
      voiceOriginalUrl: freezed == voiceOriginalUrl
          ? _value.voiceOriginalUrl
          : voiceOriginalUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceVersion: null == voiceVersion
          ? _value.voiceVersion
          : voiceVersion // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PosterImpl extends _Poster {
  _$PosterImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "description") required this.description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      required this.isDownloadable,
      @JsonKey(name: "display") required this.display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt,
      @JsonKey(name: "image_url") required this.imageUrl,
      @JsonKey(name: "image_md5_hash") required this.imageMd5Hash,
      @JsonKey(name: "image_version") required this.imageVersion,
      @JsonKey(name: "voice_url") this.voiceOriginalUrl,
      @JsonKey(name: "voice_version") required this.voiceVersion})
      : super._();

  factory _$PosterImpl.fromJson(Map<String, dynamic> json) =>
      _$$PosterImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  final bool isDownloadable;
  @override
  @JsonKey(name: "display")
  final int display;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "image_url")
  final String imageUrl;
  @override
  @JsonKey(name: "image_md5_hash")
  final String imageMd5Hash;
  @override
  @JsonKey(name: "image_version")
  final int imageVersion;
  @override
  @JsonKey(name: "voice_url")
  final String? voiceOriginalUrl;
  @override
  @JsonKey(name: "voice_version")
  final int voiceVersion;

  @override
  String toString() {
    return 'Poster(id: $id, name: $name, description: $description, isDownloadable: $isDownloadable, display: $display, createdAt: $createdAt, updatedAt: $updatedAt, imageUrl: $imageUrl, imageMd5Hash: $imageMd5Hash, imageVersion: $imageVersion, voiceOriginalUrl: $voiceOriginalUrl, voiceVersion: $voiceVersion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PosterImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isDownloadable, isDownloadable) ||
                other.isDownloadable == isDownloadable) &&
            (identical(other.display, display) || other.display == display) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.imageMd5Hash, imageMd5Hash) ||
                other.imageMd5Hash == imageMd5Hash) &&
            (identical(other.imageVersion, imageVersion) ||
                other.imageVersion == imageVersion) &&
            (identical(other.voiceOriginalUrl, voiceOriginalUrl) ||
                other.voiceOriginalUrl == voiceOriginalUrl) &&
            (identical(other.voiceVersion, voiceVersion) ||
                other.voiceVersion == voiceVersion));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      description,
      isDownloadable,
      display,
      createdAt,
      updatedAt,
      imageUrl,
      imageMd5Hash,
      imageVersion,
      voiceOriginalUrl,
      voiceVersion);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PosterImplCopyWith<_$PosterImpl> get copyWith =>
      __$$PosterImplCopyWithImpl<_$PosterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PosterImplToJson(
      this,
    );
  }
}

abstract class _Poster extends Poster {
  factory _Poster(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "description") required final String description,
      @JsonKey(
          name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool isDownloadable,
      @JsonKey(name: "display") required final int display,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt,
      @JsonKey(name: "image_url") required final String imageUrl,
      @JsonKey(name: "image_md5_hash") required final String imageMd5Hash,
      @JsonKey(name: "image_version") required final int imageVersion,
      @JsonKey(name: "voice_url") final String? voiceOriginalUrl,
      @JsonKey(name: "voice_version")
      required final int voiceVersion}) = _$PosterImpl;
  _Poster._() : super._();

  factory _Poster.fromJson(Map<String, dynamic> json) = _$PosterImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "is_downloadable", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isDownloadable;
  @override
  @JsonKey(name: "display")
  int get display;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "image_url")
  String get imageUrl;
  @override
  @JsonKey(name: "image_md5_hash")
  String get imageMd5Hash;
  @override
  @JsonKey(name: "image_version")
  int get imageVersion;
  @override
  @JsonKey(name: "voice_url")
  String? get voiceOriginalUrl;
  @override
  @JsonKey(name: "voice_version")
  int get voiceVersion;
  @override
  @JsonKey(ignore: true)
  _$$PosterImplCopyWith<_$PosterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FeedbackForm _$FeedbackFormFromJson(Map<String, dynamic> json) {
  return _FeedbackForm.fromJson(json);
}

/// @nodoc
mixin _$FeedbackForm {
  @JsonKey(name: "id_feedback_form")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "form_header")
  String get formHeader => throw _privateConstructorUsedError;
  @JsonKey(name: "form_description")
  String get formDescription => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FeedbackFormCopyWith<FeedbackForm> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeedbackFormCopyWith<$Res> {
  factory $FeedbackFormCopyWith(
          FeedbackForm value, $Res Function(FeedbackForm) then) =
      _$FeedbackFormCopyWithImpl<$Res, FeedbackForm>;
  @useResult
  $Res call(
      {@JsonKey(name: "id_feedback_form") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "form_header") String formHeader,
      @JsonKey(name: "form_description") String formDescription,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$FeedbackFormCopyWithImpl<$Res, $Val extends FeedbackForm>
    implements $FeedbackFormCopyWith<$Res> {
  _$FeedbackFormCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? formHeader = null,
    Object? formDescription = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      formHeader: null == formHeader
          ? _value.formHeader
          : formHeader // ignore: cast_nullable_to_non_nullable
              as String,
      formDescription: null == formDescription
          ? _value.formDescription
          : formDescription // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FeedbackFormImplCopyWith<$Res>
    implements $FeedbackFormCopyWith<$Res> {
  factory _$$FeedbackFormImplCopyWith(
          _$FeedbackFormImpl value, $Res Function(_$FeedbackFormImpl) then) =
      __$$FeedbackFormImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id_feedback_form") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "form_header") String formHeader,
      @JsonKey(name: "form_description") String formDescription,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$FeedbackFormImplCopyWithImpl<$Res>
    extends _$FeedbackFormCopyWithImpl<$Res, _$FeedbackFormImpl>
    implements _$$FeedbackFormImplCopyWith<$Res> {
  __$$FeedbackFormImplCopyWithImpl(
      _$FeedbackFormImpl _value, $Res Function(_$FeedbackFormImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? formHeader = null,
    Object? formDescription = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$FeedbackFormImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      formHeader: null == formHeader
          ? _value.formHeader
          : formHeader // ignore: cast_nullable_to_non_nullable
              as String,
      formDescription: null == formDescription
          ? _value.formDescription
          : formDescription // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FeedbackFormImpl extends _FeedbackForm {
  _$FeedbackFormImpl(
      {@JsonKey(name: "id_feedback_form") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "form_header") required this.formHeader,
      @JsonKey(name: "form_description") required this.formDescription,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$FeedbackFormImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeedbackFormImplFromJson(json);

  @override
  @JsonKey(name: "id_feedback_form")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "form_header")
  final String formHeader;
  @override
  @JsonKey(name: "form_description")
  final String formDescription;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FeedbackForm(id: $id, name: $name, formHeader: $formHeader, formDescription: $formDescription, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeedbackFormImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.formHeader, formHeader) ||
                other.formHeader == formHeader) &&
            (identical(other.formDescription, formDescription) ||
                other.formDescription == formDescription) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, formHeader, formDescription, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FeedbackFormImplCopyWith<_$FeedbackFormImpl> get copyWith =>
      __$$FeedbackFormImplCopyWithImpl<_$FeedbackFormImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeedbackFormImplToJson(
      this,
    );
  }
}

abstract class _FeedbackForm extends FeedbackForm {
  factory _FeedbackForm(
      {@JsonKey(name: "id_feedback_form") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "form_header") required final String formHeader,
      @JsonKey(name: "form_description") required final String formDescription,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$FeedbackFormImpl;
  _FeedbackForm._() : super._();

  factory _FeedbackForm.fromJson(Map<String, dynamic> json) =
      _$FeedbackFormImpl.fromJson;

  @override
  @JsonKey(name: "id_feedback_form")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "form_header")
  String get formHeader;
  @override
  @JsonKey(name: "form_description")
  String get formDescription;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$FeedbackFormImplCopyWith<_$FeedbackFormImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FeedbackQuestion _$FeedbackQuestionFromJson(Map<String, dynamic> json) {
  return _FeedbackQuestion.fromJson(json);
}

/// @nodoc
mixin _$FeedbackQuestion {
  @JsonKey(name: "question_id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "id_feedback_form")
  int get idFeedbackForm => throw _privateConstructorUsedError;
  @JsonKey(name: "id_language")
  int get idLanguage => throw _privateConstructorUsedError;
  @JsonKey(name: "question")
  String get question => throw _privateConstructorUsedError;
  @JsonKey(
      name: "options",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options => throw _privateConstructorUsedError;
  @JsonKey(name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
  FeedbackQuestionType get questionType => throw _privateConstructorUsedError;
  @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isMandatory => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FeedbackQuestionCopyWith<FeedbackQuestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeedbackQuestionCopyWith<$Res> {
  factory $FeedbackQuestionCopyWith(
          FeedbackQuestion value, $Res Function(FeedbackQuestion) then) =
      _$FeedbackQuestionCopyWithImpl<$Res, FeedbackQuestion>;
  @useResult
  $Res call(
      {@JsonKey(name: "question_id") int id,
      @JsonKey(name: "id_feedback_form") int idFeedbackForm,
      @JsonKey(name: "id_language") int idLanguage,
      @JsonKey(name: "question") String question,
      @JsonKey(
          name: "options",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      List<QuestionOption> options,
      @JsonKey(
          name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
      FeedbackQuestionType questionType,
      @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
      bool isMandatory,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$FeedbackQuestionCopyWithImpl<$Res, $Val extends FeedbackQuestion>
    implements $FeedbackQuestionCopyWith<$Res> {
  _$FeedbackQuestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? idFeedbackForm = null,
    Object? idLanguage = null,
    Object? question = null,
    Object? options = null,
    Object? questionType = null,
    Object? isMandatory = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      idFeedbackForm: null == idFeedbackForm
          ? _value.idFeedbackForm
          : idFeedbackForm // ignore: cast_nullable_to_non_nullable
              as int,
      idLanguage: null == idLanguage
          ? _value.idLanguage
          : idLanguage // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<QuestionOption>,
      questionType: null == questionType
          ? _value.questionType
          : questionType // ignore: cast_nullable_to_non_nullable
              as FeedbackQuestionType,
      isMandatory: null == isMandatory
          ? _value.isMandatory
          : isMandatory // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FeedbackQuestionImplCopyWith<$Res>
    implements $FeedbackQuestionCopyWith<$Res> {
  factory _$$FeedbackQuestionImplCopyWith(_$FeedbackQuestionImpl value,
          $Res Function(_$FeedbackQuestionImpl) then) =
      __$$FeedbackQuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "question_id") int id,
      @JsonKey(name: "id_feedback_form") int idFeedbackForm,
      @JsonKey(name: "id_language") int idLanguage,
      @JsonKey(name: "question") String question,
      @JsonKey(
          name: "options",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      List<QuestionOption> options,
      @JsonKey(
          name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
      FeedbackQuestionType questionType,
      @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
      bool isMandatory,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$FeedbackQuestionImplCopyWithImpl<$Res>
    extends _$FeedbackQuestionCopyWithImpl<$Res, _$FeedbackQuestionImpl>
    implements _$$FeedbackQuestionImplCopyWith<$Res> {
  __$$FeedbackQuestionImplCopyWithImpl(_$FeedbackQuestionImpl _value,
      $Res Function(_$FeedbackQuestionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? idFeedbackForm = null,
    Object? idLanguage = null,
    Object? question = null,
    Object? options = null,
    Object? questionType = null,
    Object? isMandatory = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$FeedbackQuestionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      idFeedbackForm: null == idFeedbackForm
          ? _value.idFeedbackForm
          : idFeedbackForm // ignore: cast_nullable_to_non_nullable
              as int,
      idLanguage: null == idLanguage
          ? _value.idLanguage
          : idLanguage // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<QuestionOption>,
      questionType: null == questionType
          ? _value.questionType
          : questionType // ignore: cast_nullable_to_non_nullable
              as FeedbackQuestionType,
      isMandatory: null == isMandatory
          ? _value.isMandatory
          : isMandatory // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FeedbackQuestionImpl extends _FeedbackQuestion {
  _$FeedbackQuestionImpl(
      {@JsonKey(name: "question_id") required this.id,
      @JsonKey(name: "id_feedback_form") required this.idFeedbackForm,
      @JsonKey(name: "id_language") required this.idLanguage,
      @JsonKey(name: "question") required this.question,
      @JsonKey(
          name: "options",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      required final List<QuestionOption> options,
      @JsonKey(
          name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
      required this.questionType,
      @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
      required this.isMandatory,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : _options = options,
        super._();

  factory _$FeedbackQuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeedbackQuestionImplFromJson(json);

  @override
  @JsonKey(name: "question_id")
  final int id;
  @override
  @JsonKey(name: "id_feedback_form")
  final int idFeedbackForm;
  @override
  @JsonKey(name: "id_language")
  final int idLanguage;
  @override
  @JsonKey(name: "question")
  final String question;
  final List<QuestionOption> _options;
  @override
  @JsonKey(
      name: "options",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  @JsonKey(name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
  final FeedbackQuestionType questionType;
  @override
  @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
  final bool isMandatory;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FeedbackQuestion(id: $id, idFeedbackForm: $idFeedbackForm, idLanguage: $idLanguage, question: $question, options: $options, questionType: $questionType, isMandatory: $isMandatory, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeedbackQuestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.idFeedbackForm, idFeedbackForm) ||
                other.idFeedbackForm == idFeedbackForm) &&
            (identical(other.idLanguage, idLanguage) ||
                other.idLanguage == idLanguage) &&
            (identical(other.question, question) ||
                other.question == question) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.questionType, questionType) ||
                other.questionType == questionType) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      idFeedbackForm,
      idLanguage,
      question,
      const DeepCollectionEquality().hash(_options),
      questionType,
      isMandatory,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FeedbackQuestionImplCopyWith<_$FeedbackQuestionImpl> get copyWith =>
      __$$FeedbackQuestionImplCopyWithImpl<_$FeedbackQuestionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeedbackQuestionImplToJson(
      this,
    );
  }
}

abstract class _FeedbackQuestion extends FeedbackQuestion {
  factory _FeedbackQuestion(
      {@JsonKey(name: "question_id") required final int id,
      @JsonKey(name: "id_feedback_form") required final int idFeedbackForm,
      @JsonKey(name: "id_language") required final int idLanguage,
      @JsonKey(name: "question") required final String question,
      @JsonKey(
          name: "options",
          fromJson: _questionOptionFromJson,
          toJson: _questionOptionToJson)
      required final List<QuestionOption> options,
      @JsonKey(
          name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
      required final FeedbackQuestionType questionType,
      @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool isMandatory,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$FeedbackQuestionImpl;
  _FeedbackQuestion._() : super._();

  factory _FeedbackQuestion.fromJson(Map<String, dynamic> json) =
      _$FeedbackQuestionImpl.fromJson;

  @override
  @JsonKey(name: "question_id")
  int get id;
  @override
  @JsonKey(name: "id_feedback_form")
  int get idFeedbackForm;
  @override
  @JsonKey(name: "id_language")
  int get idLanguage;
  @override
  @JsonKey(name: "question")
  String get question;
  @override
  @JsonKey(
      name: "options",
      fromJson: _questionOptionFromJson,
      toJson: _questionOptionToJson)
  List<QuestionOption> get options;
  @override
  @JsonKey(name: "question_type", unknownEnumValue: FeedbackQuestionType.text)
  FeedbackQuestionType get questionType;
  @override
  @JsonKey(name: "is_mandatory", fromJson: _fromIntToBool, toJson: _toBool)
  bool get isMandatory;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$FeedbackQuestionImplCopyWith<_$FeedbackQuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ScormUnit _$ScormUnitFromJson(Map<String, dynamic> json) {
  return _ScormUnit.fromJson(json);
}

/// @nodoc
mixin _$ScormUnit {
  @JsonKey(name: "scorm_unit_id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "scorm_title")
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ScormUnitCopyWith<ScormUnit> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScormUnitCopyWith<$Res> {
  factory $ScormUnitCopyWith(ScormUnit value, $Res Function(ScormUnit) then) =
      _$ScormUnitCopyWithImpl<$Res, ScormUnit>;
  @useResult
  $Res call(
      {@JsonKey(name: "scorm_unit_id") int id,
      @JsonKey(name: "scorm_title") String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class _$ScormUnitCopyWithImpl<$Res, $Val extends ScormUnit>
    implements $ScormUnitCopyWith<$Res> {
  _$ScormUnitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScormUnitImplCopyWith<$Res>
    implements $ScormUnitCopyWith<$Res> {
  factory _$$ScormUnitImplCopyWith(
          _$ScormUnitImpl value, $Res Function(_$ScormUnitImpl) then) =
      __$$ScormUnitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "scorm_unit_id") int id,
      @JsonKey(name: "scorm_title") String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      DateTime? updatedAt});
}

/// @nodoc
class __$$ScormUnitImplCopyWithImpl<$Res>
    extends _$ScormUnitCopyWithImpl<$Res, _$ScormUnitImpl>
    implements _$$ScormUnitImplCopyWith<$Res> {
  __$$ScormUnitImplCopyWithImpl(
      _$ScormUnitImpl _value, $Res Function(_$ScormUnitImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ScormUnitImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScormUnitImpl extends _ScormUnit {
  _$ScormUnitImpl(
      {@JsonKey(name: "scorm_unit_id") required this.id,
      @JsonKey(name: "scorm_title") required this.title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      this.updatedAt})
      : super._();

  factory _$ScormUnitImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScormUnitImplFromJson(json);

  @override
  @JsonKey(name: "scorm_unit_id")
  final int id;
  @override
  @JsonKey(name: "scorm_title")
  final String title;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ScormUnit(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScormUnitImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScormUnitImplCopyWith<_$ScormUnitImpl> get copyWith =>
      __$$ScormUnitImplCopyWithImpl<_$ScormUnitImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScormUnitImplToJson(
      this,
    );
  }
}

abstract class _ScormUnit extends ScormUnit {
  factory _ScormUnit(
      {@JsonKey(name: "scorm_unit_id") required final int id,
      @JsonKey(name: "scorm_title") required final String title,
      @JsonKey(
          name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? createdAt,
      @JsonKey(
          name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
      final DateTime? updatedAt}) = _$ScormUnitImpl;
  _ScormUnit._() : super._();

  factory _ScormUnit.fromJson(Map<String, dynamic> json) =
      _$ScormUnitImpl.fromJson;

  @override
  @JsonKey(name: "scorm_unit_id")
  int get id;
  @override
  @JsonKey(name: "scorm_title")
  String get title;
  @override
  @JsonKey(name: "created_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at", fromJson: _fromTimestamp, toJson: _toTimestamp)
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ScormUnitImplCopyWith<_$ScormUnitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuestionOption _$QuestionOptionFromJson(Map<String, dynamic> json) {
  return _QuestionOption.fromJson(json);
}

/// @nodoc
mixin _$QuestionOption {
// default 0 for feedbacks
  @JsonKey(name: "index", defaultValue: 0)
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "option")
  String get optionText => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuestionOptionCopyWith<QuestionOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionOptionCopyWith<$Res> {
  factory $QuestionOptionCopyWith(
          QuestionOption value, $Res Function(QuestionOption) then) =
      _$QuestionOptionCopyWithImpl<$Res, QuestionOption>;
  @useResult
  $Res call(
      {@JsonKey(name: "index", defaultValue: 0) int id,
      @JsonKey(name: "option") String optionText});
}

/// @nodoc
class _$QuestionOptionCopyWithImpl<$Res, $Val extends QuestionOption>
    implements $QuestionOptionCopyWith<$Res> {
  _$QuestionOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? optionText = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      optionText: null == optionText
          ? _value.optionText
          : optionText // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionOptionImplCopyWith<$Res>
    implements $QuestionOptionCopyWith<$Res> {
  factory _$$QuestionOptionImplCopyWith(_$QuestionOptionImpl value,
          $Res Function(_$QuestionOptionImpl) then) =
      __$$QuestionOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "index", defaultValue: 0) int id,
      @JsonKey(name: "option") String optionText});
}

/// @nodoc
class __$$QuestionOptionImplCopyWithImpl<$Res>
    extends _$QuestionOptionCopyWithImpl<$Res, _$QuestionOptionImpl>
    implements _$$QuestionOptionImplCopyWith<$Res> {
  __$$QuestionOptionImplCopyWithImpl(
      _$QuestionOptionImpl _value, $Res Function(_$QuestionOptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? optionText = null,
  }) {
    return _then(_$QuestionOptionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      optionText: null == optionText
          ? _value.optionText
          : optionText // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionOptionImpl implements _QuestionOption {
  _$QuestionOptionImpl(
      {@JsonKey(name: "index", defaultValue: 0) required this.id,
      @JsonKey(name: "option") required this.optionText});

  factory _$QuestionOptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionOptionImplFromJson(json);

// default 0 for feedbacks
  @override
  @JsonKey(name: "index", defaultValue: 0)
  final int id;
  @override
  @JsonKey(name: "option")
  final String optionText;

  @override
  String toString() {
    return 'QuestionOption(id: $id, optionText: $optionText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionOptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.optionText, optionText) ||
                other.optionText == optionText));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, optionText);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionOptionImplCopyWith<_$QuestionOptionImpl> get copyWith =>
      __$$QuestionOptionImplCopyWithImpl<_$QuestionOptionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionOptionImplToJson(
      this,
    );
  }
}

abstract class _QuestionOption implements QuestionOption {
  factory _QuestionOption(
          {@JsonKey(name: "index", defaultValue: 0) required final int id,
          @JsonKey(name: "option") required final String optionText}) =
      _$QuestionOptionImpl;

  factory _QuestionOption.fromJson(Map<String, dynamic> json) =
      _$QuestionOptionImpl.fromJson;

  @override // default 0 for feedbacks
  @JsonKey(name: "index", defaultValue: 0)
  int get id;
  @override
  @JsonKey(name: "option")
  String get optionText;
  @override
  @JsonKey(ignore: true)
  _$$QuestionOptionImplCopyWith<_$QuestionOptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CertificateTemplate _$CertificateTemplateFromJson(Map<String, dynamic> json) {
  return _CertificateTemplate.fromJson(json);
}

/// @nodoc
mixin _$CertificateTemplate {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "share_text")
  String? get shareText => throw _privateConstructorUsedError;
  @JsonKey(name: "image_url")
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "width")
  int get width => throw _privateConstructorUsedError;
  @JsonKey(name: "height")
  int get height => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CertificateTemplateCopyWith<CertificateTemplate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CertificateTemplateCopyWith<$Res> {
  factory $CertificateTemplateCopyWith(
          CertificateTemplate value, $Res Function(CertificateTemplate) then) =
      _$CertificateTemplateCopyWithImpl<$Res, CertificateTemplate>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "share_text") String? shareText,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "width") int width,
      @JsonKey(name: "height") int height});
}

/// @nodoc
class _$CertificateTemplateCopyWithImpl<$Res, $Val extends CertificateTemplate>
    implements $CertificateTemplateCopyWith<$Res> {
  _$CertificateTemplateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shareText = freezed,
    Object? imageUrl = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shareText: freezed == shareText
          ? _value.shareText
          : shareText // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CertificateTemplateImplCopyWith<$Res>
    implements $CertificateTemplateCopyWith<$Res> {
  factory _$$CertificateTemplateImplCopyWith(_$CertificateTemplateImpl value,
          $Res Function(_$CertificateTemplateImpl) then) =
      __$$CertificateTemplateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "share_text") String? shareText,
      @JsonKey(name: "image_url") String imageUrl,
      @JsonKey(name: "width") int width,
      @JsonKey(name: "height") int height});
}

/// @nodoc
class __$$CertificateTemplateImplCopyWithImpl<$Res>
    extends _$CertificateTemplateCopyWithImpl<$Res, _$CertificateTemplateImpl>
    implements _$$CertificateTemplateImplCopyWith<$Res> {
  __$$CertificateTemplateImplCopyWithImpl(_$CertificateTemplateImpl _value,
      $Res Function(_$CertificateTemplateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shareText = freezed,
    Object? imageUrl = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$CertificateTemplateImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shareText: freezed == shareText
          ? _value.shareText
          : shareText // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CertificateTemplateImpl extends _CertificateTemplate {
  _$CertificateTemplateImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "share_text") this.shareText,
      @JsonKey(name: "image_url") required this.imageUrl,
      @JsonKey(name: "width") required this.width,
      @JsonKey(name: "height") required this.height})
      : super._();

  factory _$CertificateTemplateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CertificateTemplateImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "share_text")
  final String? shareText;
  @override
  @JsonKey(name: "image_url")
  final String imageUrl;
  @override
  @JsonKey(name: "width")
  final int width;
  @override
  @JsonKey(name: "height")
  final int height;

  @override
  String toString() {
    return 'CertificateTemplate(id: $id, name: $name, shareText: $shareText, imageUrl: $imageUrl, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CertificateTemplateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.shareText, shareText) ||
                other.shareText == shareText) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, shareText, imageUrl, width, height);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CertificateTemplateImplCopyWith<_$CertificateTemplateImpl> get copyWith =>
      __$$CertificateTemplateImplCopyWithImpl<_$CertificateTemplateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CertificateTemplateImplToJson(
      this,
    );
  }
}

abstract class _CertificateTemplate extends CertificateTemplate {
  factory _CertificateTemplate(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "name") required final String name,
          @JsonKey(name: "share_text") final String? shareText,
          @JsonKey(name: "image_url") required final String imageUrl,
          @JsonKey(name: "width") required final int width,
          @JsonKey(name: "height") required final int height}) =
      _$CertificateTemplateImpl;
  _CertificateTemplate._() : super._();

  factory _CertificateTemplate.fromJson(Map<String, dynamic> json) =
      _$CertificateTemplateImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "share_text")
  String? get shareText;
  @override
  @JsonKey(name: "image_url")
  String get imageUrl;
  @override
  @JsonKey(name: "width")
  int get width;
  @override
  @JsonKey(name: "height")
  int get height;
  @override
  @JsonKey(ignore: true)
  _$$CertificateTemplateImplCopyWith<_$CertificateTemplateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CertificateTextElements _$CertificateTextElementsFromJson(
    Map<String, dynamic> json) {
  return _CertificateTextElements.fromJson(json);
}

/// @nodoc
mixin _$CertificateTextElements {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "certificate_id")
  int get certificateID => throw _privateConstructorUsedError;
  @JsonKey(name: "default_value")
  String get defaultText => throw _privateConstructorUsedError;
  @JsonKey(name: "top_margin")
  int get topMargin => throw _privateConstructorUsedError;
  @JsonKey(name: "left_margin")
  int get leftMargin => throw _privateConstructorUsedError;
  @JsonKey(name: "right_margin")
  int get rightMargin => throw _privateConstructorUsedError;
  @JsonKey(name: "text_alignment")
  String get textAlignment => throw _privateConstructorUsedError;
  @JsonKey(name: "font_family")
  String get fontFamily => throw _privateConstructorUsedError;
  @JsonKey(name: "font_size")
  int get fontSize => throw _privateConstructorUsedError;
  @JsonKey(name: "font_color")
  String get fontColor => throw _privateConstructorUsedError;
  @JsonKey(name: "font_style")
  String get fontStyle => throw _privateConstructorUsedError;
  @JsonKey(name: "font_weight")
  String get fontWeight => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CertificateTextElementsCopyWith<CertificateTextElements> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CertificateTextElementsCopyWith<$Res> {
  factory $CertificateTextElementsCopyWith(CertificateTextElements value,
          $Res Function(CertificateTextElements) then) =
      _$CertificateTextElementsCopyWithImpl<$Res, CertificateTextElements>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "certificate_id") int certificateID,
      @JsonKey(name: "default_value") String defaultText,
      @JsonKey(name: "top_margin") int topMargin,
      @JsonKey(name: "left_margin") int leftMargin,
      @JsonKey(name: "right_margin") int rightMargin,
      @JsonKey(name: "text_alignment") String textAlignment,
      @JsonKey(name: "font_family") String fontFamily,
      @JsonKey(name: "font_size") int fontSize,
      @JsonKey(name: "font_color") String fontColor,
      @JsonKey(name: "font_style") String fontStyle,
      @JsonKey(name: "font_weight") String fontWeight});
}

/// @nodoc
class _$CertificateTextElementsCopyWithImpl<$Res,
        $Val extends CertificateTextElements>
    implements $CertificateTextElementsCopyWith<$Res> {
  _$CertificateTextElementsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? certificateID = null,
    Object? defaultText = null,
    Object? topMargin = null,
    Object? leftMargin = null,
    Object? rightMargin = null,
    Object? textAlignment = null,
    Object? fontFamily = null,
    Object? fontSize = null,
    Object? fontColor = null,
    Object? fontStyle = null,
    Object? fontWeight = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      certificateID: null == certificateID
          ? _value.certificateID
          : certificateID // ignore: cast_nullable_to_non_nullable
              as int,
      defaultText: null == defaultText
          ? _value.defaultText
          : defaultText // ignore: cast_nullable_to_non_nullable
              as String,
      topMargin: null == topMargin
          ? _value.topMargin
          : topMargin // ignore: cast_nullable_to_non_nullable
              as int,
      leftMargin: null == leftMargin
          ? _value.leftMargin
          : leftMargin // ignore: cast_nullable_to_non_nullable
              as int,
      rightMargin: null == rightMargin
          ? _value.rightMargin
          : rightMargin // ignore: cast_nullable_to_non_nullable
              as int,
      textAlignment: null == textAlignment
          ? _value.textAlignment
          : textAlignment // ignore: cast_nullable_to_non_nullable
              as String,
      fontFamily: null == fontFamily
          ? _value.fontFamily
          : fontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      fontSize: null == fontSize
          ? _value.fontSize
          : fontSize // ignore: cast_nullable_to_non_nullable
              as int,
      fontColor: null == fontColor
          ? _value.fontColor
          : fontColor // ignore: cast_nullable_to_non_nullable
              as String,
      fontStyle: null == fontStyle
          ? _value.fontStyle
          : fontStyle // ignore: cast_nullable_to_non_nullable
              as String,
      fontWeight: null == fontWeight
          ? _value.fontWeight
          : fontWeight // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CertificateTextElementsImplCopyWith<$Res>
    implements $CertificateTextElementsCopyWith<$Res> {
  factory _$$CertificateTextElementsImplCopyWith(
          _$CertificateTextElementsImpl value,
          $Res Function(_$CertificateTextElementsImpl) then) =
      __$$CertificateTextElementsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "certificate_id") int certificateID,
      @JsonKey(name: "default_value") String defaultText,
      @JsonKey(name: "top_margin") int topMargin,
      @JsonKey(name: "left_margin") int leftMargin,
      @JsonKey(name: "right_margin") int rightMargin,
      @JsonKey(name: "text_alignment") String textAlignment,
      @JsonKey(name: "font_family") String fontFamily,
      @JsonKey(name: "font_size") int fontSize,
      @JsonKey(name: "font_color") String fontColor,
      @JsonKey(name: "font_style") String fontStyle,
      @JsonKey(name: "font_weight") String fontWeight});
}

/// @nodoc
class __$$CertificateTextElementsImplCopyWithImpl<$Res>
    extends _$CertificateTextElementsCopyWithImpl<$Res,
        _$CertificateTextElementsImpl>
    implements _$$CertificateTextElementsImplCopyWith<$Res> {
  __$$CertificateTextElementsImplCopyWithImpl(
      _$CertificateTextElementsImpl _value,
      $Res Function(_$CertificateTextElementsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? certificateID = null,
    Object? defaultText = null,
    Object? topMargin = null,
    Object? leftMargin = null,
    Object? rightMargin = null,
    Object? textAlignment = null,
    Object? fontFamily = null,
    Object? fontSize = null,
    Object? fontColor = null,
    Object? fontStyle = null,
    Object? fontWeight = null,
  }) {
    return _then(_$CertificateTextElementsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      certificateID: null == certificateID
          ? _value.certificateID
          : certificateID // ignore: cast_nullable_to_non_nullable
              as int,
      defaultText: null == defaultText
          ? _value.defaultText
          : defaultText // ignore: cast_nullable_to_non_nullable
              as String,
      topMargin: null == topMargin
          ? _value.topMargin
          : topMargin // ignore: cast_nullable_to_non_nullable
              as int,
      leftMargin: null == leftMargin
          ? _value.leftMargin
          : leftMargin // ignore: cast_nullable_to_non_nullable
              as int,
      rightMargin: null == rightMargin
          ? _value.rightMargin
          : rightMargin // ignore: cast_nullable_to_non_nullable
              as int,
      textAlignment: null == textAlignment
          ? _value.textAlignment
          : textAlignment // ignore: cast_nullable_to_non_nullable
              as String,
      fontFamily: null == fontFamily
          ? _value.fontFamily
          : fontFamily // ignore: cast_nullable_to_non_nullable
              as String,
      fontSize: null == fontSize
          ? _value.fontSize
          : fontSize // ignore: cast_nullable_to_non_nullable
              as int,
      fontColor: null == fontColor
          ? _value.fontColor
          : fontColor // ignore: cast_nullable_to_non_nullable
              as String,
      fontStyle: null == fontStyle
          ? _value.fontStyle
          : fontStyle // ignore: cast_nullable_to_non_nullable
              as String,
      fontWeight: null == fontWeight
          ? _value.fontWeight
          : fontWeight // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CertificateTextElementsImpl extends _CertificateTextElements {
  _$CertificateTextElementsImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "certificate_id") required this.certificateID,
      @JsonKey(name: "default_value") required this.defaultText,
      @JsonKey(name: "top_margin") required this.topMargin,
      @JsonKey(name: "left_margin") required this.leftMargin,
      @JsonKey(name: "right_margin") required this.rightMargin,
      @JsonKey(name: "text_alignment") required this.textAlignment,
      @JsonKey(name: "font_family") required this.fontFamily,
      @JsonKey(name: "font_size") required this.fontSize,
      @JsonKey(name: "font_color") required this.fontColor,
      @JsonKey(name: "font_style") required this.fontStyle,
      @JsonKey(name: "font_weight") required this.fontWeight})
      : super._();

  factory _$CertificateTextElementsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CertificateTextElementsImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "certificate_id")
  final int certificateID;
  @override
  @JsonKey(name: "default_value")
  final String defaultText;
  @override
  @JsonKey(name: "top_margin")
  final int topMargin;
  @override
  @JsonKey(name: "left_margin")
  final int leftMargin;
  @override
  @JsonKey(name: "right_margin")
  final int rightMargin;
  @override
  @JsonKey(name: "text_alignment")
  final String textAlignment;
  @override
  @JsonKey(name: "font_family")
  final String fontFamily;
  @override
  @JsonKey(name: "font_size")
  final int fontSize;
  @override
  @JsonKey(name: "font_color")
  final String fontColor;
  @override
  @JsonKey(name: "font_style")
  final String fontStyle;
  @override
  @JsonKey(name: "font_weight")
  final String fontWeight;

  @override
  String toString() {
    return 'CertificateTextElements(id: $id, certificateID: $certificateID, defaultText: $defaultText, topMargin: $topMargin, leftMargin: $leftMargin, rightMargin: $rightMargin, textAlignment: $textAlignment, fontFamily: $fontFamily, fontSize: $fontSize, fontColor: $fontColor, fontStyle: $fontStyle, fontWeight: $fontWeight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CertificateTextElementsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.certificateID, certificateID) ||
                other.certificateID == certificateID) &&
            (identical(other.defaultText, defaultText) ||
                other.defaultText == defaultText) &&
            (identical(other.topMargin, topMargin) ||
                other.topMargin == topMargin) &&
            (identical(other.leftMargin, leftMargin) ||
                other.leftMargin == leftMargin) &&
            (identical(other.rightMargin, rightMargin) ||
                other.rightMargin == rightMargin) &&
            (identical(other.textAlignment, textAlignment) ||
                other.textAlignment == textAlignment) &&
            (identical(other.fontFamily, fontFamily) ||
                other.fontFamily == fontFamily) &&
            (identical(other.fontSize, fontSize) ||
                other.fontSize == fontSize) &&
            (identical(other.fontColor, fontColor) ||
                other.fontColor == fontColor) &&
            (identical(other.fontStyle, fontStyle) ||
                other.fontStyle == fontStyle) &&
            (identical(other.fontWeight, fontWeight) ||
                other.fontWeight == fontWeight));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      certificateID,
      defaultText,
      topMargin,
      leftMargin,
      rightMargin,
      textAlignment,
      fontFamily,
      fontSize,
      fontColor,
      fontStyle,
      fontWeight);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CertificateTextElementsImplCopyWith<_$CertificateTextElementsImpl>
      get copyWith => __$$CertificateTextElementsImplCopyWithImpl<
          _$CertificateTextElementsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CertificateTextElementsImplToJson(
      this,
    );
  }
}

abstract class _CertificateTextElements extends CertificateTextElements {
  factory _CertificateTextElements(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "certificate_id") required final int certificateID,
          @JsonKey(name: "default_value") required final String defaultText,
          @JsonKey(name: "top_margin") required final int topMargin,
          @JsonKey(name: "left_margin") required final int leftMargin,
          @JsonKey(name: "right_margin") required final int rightMargin,
          @JsonKey(name: "text_alignment") required final String textAlignment,
          @JsonKey(name: "font_family") required final String fontFamily,
          @JsonKey(name: "font_size") required final int fontSize,
          @JsonKey(name: "font_color") required final String fontColor,
          @JsonKey(name: "font_style") required final String fontStyle,
          @JsonKey(name: "font_weight") required final String fontWeight}) =
      _$CertificateTextElementsImpl;
  _CertificateTextElements._() : super._();

  factory _CertificateTextElements.fromJson(Map<String, dynamic> json) =
      _$CertificateTextElementsImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "certificate_id")
  int get certificateID;
  @override
  @JsonKey(name: "default_value")
  String get defaultText;
  @override
  @JsonKey(name: "top_margin")
  int get topMargin;
  @override
  @JsonKey(name: "left_margin")
  int get leftMargin;
  @override
  @JsonKey(name: "right_margin")
  int get rightMargin;
  @override
  @JsonKey(name: "text_alignment")
  String get textAlignment;
  @override
  @JsonKey(name: "font_family")
  String get fontFamily;
  @override
  @JsonKey(name: "font_size")
  int get fontSize;
  @override
  @JsonKey(name: "font_color")
  String get fontColor;
  @override
  @JsonKey(name: "font_style")
  String get fontStyle;
  @override
  @JsonKey(name: "font_weight")
  String get fontWeight;
  @override
  @JsonKey(ignore: true)
  _$$CertificateTextElementsImplCopyWith<_$CertificateTextElementsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CertificateImageElements _$CertificateImageElementsFromJson(
    Map<String, dynamic> json) {
  return _CertificateImageElements.fromJson(json);
}

/// @nodoc
mixin _$CertificateImageElements {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "certificate_id")
  int get certificateID => throw _privateConstructorUsedError;
  @JsonKey(name: "top_margin")
  int get topMargin => throw _privateConstructorUsedError;
  @JsonKey(name: "left_margin")
  int get leftMargin => throw _privateConstructorUsedError;
  @JsonKey(name: "width")
  int get width => throw _privateConstructorUsedError;
  @JsonKey(name: "height")
  int get height => throw _privateConstructorUsedError;
  @JsonKey(name: "shape")
  String get shape => throw _privateConstructorUsedError;
  @JsonKey(name: "keep_aspect_ratio")
  int get aspectRatio => throw _privateConstructorUsedError;
  @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
  bool get showProfileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CertificateImageElementsCopyWith<CertificateImageElements> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CertificateImageElementsCopyWith<$Res> {
  factory $CertificateImageElementsCopyWith(CertificateImageElements value,
          $Res Function(CertificateImageElements) then) =
      _$CertificateImageElementsCopyWithImpl<$Res, CertificateImageElements>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "certificate_id") int certificateID,
      @JsonKey(name: "top_margin") int topMargin,
      @JsonKey(name: "left_margin") int leftMargin,
      @JsonKey(name: "width") int width,
      @JsonKey(name: "height") int height,
      @JsonKey(name: "shape") String shape,
      @JsonKey(name: "keep_aspect_ratio") int aspectRatio,
      @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
      bool showProfileImage});
}

/// @nodoc
class _$CertificateImageElementsCopyWithImpl<$Res,
        $Val extends CertificateImageElements>
    implements $CertificateImageElementsCopyWith<$Res> {
  _$CertificateImageElementsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? certificateID = null,
    Object? topMargin = null,
    Object? leftMargin = null,
    Object? width = null,
    Object? height = null,
    Object? shape = null,
    Object? aspectRatio = null,
    Object? showProfileImage = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      certificateID: null == certificateID
          ? _value.certificateID
          : certificateID // ignore: cast_nullable_to_non_nullable
              as int,
      topMargin: null == topMargin
          ? _value.topMargin
          : topMargin // ignore: cast_nullable_to_non_nullable
              as int,
      leftMargin: null == leftMargin
          ? _value.leftMargin
          : leftMargin // ignore: cast_nullable_to_non_nullable
              as int,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      shape: null == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String,
      aspectRatio: null == aspectRatio
          ? _value.aspectRatio
          : aspectRatio // ignore: cast_nullable_to_non_nullable
              as int,
      showProfileImage: null == showProfileImage
          ? _value.showProfileImage
          : showProfileImage // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CertificateImageElementsImplCopyWith<$Res>
    implements $CertificateImageElementsCopyWith<$Res> {
  factory _$$CertificateImageElementsImplCopyWith(
          _$CertificateImageElementsImpl value,
          $Res Function(_$CertificateImageElementsImpl) then) =
      __$$CertificateImageElementsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "certificate_id") int certificateID,
      @JsonKey(name: "top_margin") int topMargin,
      @JsonKey(name: "left_margin") int leftMargin,
      @JsonKey(name: "width") int width,
      @JsonKey(name: "height") int height,
      @JsonKey(name: "shape") String shape,
      @JsonKey(name: "keep_aspect_ratio") int aspectRatio,
      @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
      bool showProfileImage});
}

/// @nodoc
class __$$CertificateImageElementsImplCopyWithImpl<$Res>
    extends _$CertificateImageElementsCopyWithImpl<$Res,
        _$CertificateImageElementsImpl>
    implements _$$CertificateImageElementsImplCopyWith<$Res> {
  __$$CertificateImageElementsImplCopyWithImpl(
      _$CertificateImageElementsImpl _value,
      $Res Function(_$CertificateImageElementsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? certificateID = null,
    Object? topMargin = null,
    Object? leftMargin = null,
    Object? width = null,
    Object? height = null,
    Object? shape = null,
    Object? aspectRatio = null,
    Object? showProfileImage = null,
  }) {
    return _then(_$CertificateImageElementsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      certificateID: null == certificateID
          ? _value.certificateID
          : certificateID // ignore: cast_nullable_to_non_nullable
              as int,
      topMargin: null == topMargin
          ? _value.topMargin
          : topMargin // ignore: cast_nullable_to_non_nullable
              as int,
      leftMargin: null == leftMargin
          ? _value.leftMargin
          : leftMargin // ignore: cast_nullable_to_non_nullable
              as int,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      shape: null == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String,
      aspectRatio: null == aspectRatio
          ? _value.aspectRatio
          : aspectRatio // ignore: cast_nullable_to_non_nullable
              as int,
      showProfileImage: null == showProfileImage
          ? _value.showProfileImage
          : showProfileImage // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CertificateImageElementsImpl extends _CertificateImageElements {
  _$CertificateImageElementsImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "certificate_id") required this.certificateID,
      @JsonKey(name: "top_margin") required this.topMargin,
      @JsonKey(name: "left_margin") required this.leftMargin,
      @JsonKey(name: "width") required this.width,
      @JsonKey(name: "height") required this.height,
      @JsonKey(name: "shape") required this.shape,
      @JsonKey(name: "keep_aspect_ratio") required this.aspectRatio,
      @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
      required this.showProfileImage})
      : super._();

  factory _$CertificateImageElementsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CertificateImageElementsImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "certificate_id")
  final int certificateID;
  @override
  @JsonKey(name: "top_margin")
  final int topMargin;
  @override
  @JsonKey(name: "left_margin")
  final int leftMargin;
  @override
  @JsonKey(name: "width")
  final int width;
  @override
  @JsonKey(name: "height")
  final int height;
  @override
  @JsonKey(name: "shape")
  final String shape;
  @override
  @JsonKey(name: "keep_aspect_ratio")
  final int aspectRatio;
  @override
  @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
  final bool showProfileImage;

  @override
  String toString() {
    return 'CertificateImageElements(id: $id, certificateID: $certificateID, topMargin: $topMargin, leftMargin: $leftMargin, width: $width, height: $height, shape: $shape, aspectRatio: $aspectRatio, showProfileImage: $showProfileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CertificateImageElementsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.certificateID, certificateID) ||
                other.certificateID == certificateID) &&
            (identical(other.topMargin, topMargin) ||
                other.topMargin == topMargin) &&
            (identical(other.leftMargin, leftMargin) ||
                other.leftMargin == leftMargin) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            (identical(other.aspectRatio, aspectRatio) ||
                other.aspectRatio == aspectRatio) &&
            (identical(other.showProfileImage, showProfileImage) ||
                other.showProfileImage == showProfileImage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, certificateID, topMargin,
      leftMargin, width, height, shape, aspectRatio, showProfileImage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CertificateImageElementsImplCopyWith<_$CertificateImageElementsImpl>
      get copyWith => __$$CertificateImageElementsImplCopyWithImpl<
          _$CertificateImageElementsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CertificateImageElementsImplToJson(
      this,
    );
  }
}

abstract class _CertificateImageElements extends CertificateImageElements {
  factory _CertificateImageElements(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "certificate_id") required final int certificateID,
      @JsonKey(name: "top_margin") required final int topMargin,
      @JsonKey(name: "left_margin") required final int leftMargin,
      @JsonKey(name: "width") required final int width,
      @JsonKey(name: "height") required final int height,
      @JsonKey(name: "shape") required final String shape,
      @JsonKey(name: "keep_aspect_ratio") required final int aspectRatio,
      @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
      required final bool showProfileImage}) = _$CertificateImageElementsImpl;
  _CertificateImageElements._() : super._();

  factory _CertificateImageElements.fromJson(Map<String, dynamic> json) =
      _$CertificateImageElementsImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "certificate_id")
  int get certificateID;
  @override
  @JsonKey(name: "top_margin")
  int get topMargin;
  @override
  @JsonKey(name: "left_margin")
  int get leftMargin;
  @override
  @JsonKey(name: "width")
  int get width;
  @override
  @JsonKey(name: "height")
  int get height;
  @override
  @JsonKey(name: "shape")
  String get shape;
  @override
  @JsonKey(name: "keep_aspect_ratio")
  int get aspectRatio;
  @override
  @JsonKey(name: "profile_image", fromJson: _fromIntToBool, toJson: _toBool)
  bool get showProfileImage;
  @override
  @JsonKey(ignore: true)
  _$$CertificateImageElementsImplCopyWith<_$CertificateImageElementsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
