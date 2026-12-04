// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserTimerChallengeQuestionHistory _$UserTimerChallengeQuestionHistoryFromJson(
        Map<String, dynamic> json) =>
    UserTimerChallengeQuestionHistory(
      quizId: json['quiz_id'] as int,
      questionId: json['question_id'] as int,
      noOfOptionCorrect: json['no_of_option_correct'] as int,
      optionSelected: json['option_selected'] as int,
      startTime: json['start_time'] as int,
      submissionTime: json['submission_time'] as int,
      status: json['status'] as String,
    );

Map<String, dynamic> _$UserTimerChallengeQuestionHistoryToJson(
        UserTimerChallengeQuestionHistory instance) =>
    <String, dynamic>{
      'quiz_id': instance.quizId,
      'no_of_option_correct': instance.noOfOptionCorrect,
      'option_selected': instance.optionSelected,
      'start_time': instance.startTime,
      'submission_time': instance.submissionTime,
      'question_id': instance.questionId,
      'status': instance.status,
    };

UserTimerChallenge _$UserTimerChallengeFromJson(Map<String, dynamic> json) =>
    UserTimerChallenge(
      quizId: json['quiz_id'] as int,
      startTime: json['start_time'] as int,
      submissionTime: json['submission_time'] as int?,
      timeElapsed: json['time_seconds'] as int,
    );

Map<String, dynamic> _$UserTimerChallengeToJson(UserTimerChallenge instance) =>
    <String, dynamic>{
      'quiz_id': instance.quizId,
      'start_time': instance.startTime,
      'submission_time': instance.submissionTime,
      'time_seconds': instance.timeElapsed,
    };

UserTimerChallengeQuestion _$UserTimerChallengeQuestionFromJson(
        Map<String, dynamic> json) =>
    UserTimerChallengeQuestion(
      quizId: json['quiz_id'] as int,
      questionId: json['question_id'] as int,
      noOfOptionCorrect: json['no_of_option_correct'] as int,
      optionSelected: json['option_selected'] as int,
      startTime: json['start_time'] as int,
      submissionTime: json['submission_time'] as int,
    );

Map<String, dynamic> _$UserTimerChallengeQuestionToJson(
        UserTimerChallengeQuestion instance) =>
    <String, dynamic>{
      'quiz_id': instance.quizId,
      'question_id': instance.questionId,
      'no_of_option_correct': instance.noOfOptionCorrect,
      'option_selected': instance.optionSelected,
      'start_time': instance.startTime,
      'submission_time': instance.submissionTime,
    };

UpdateUserTimerChallengeData _$UpdateUserTimerChallengeDataFromJson(
        Map<String, dynamic> json) =>
    UpdateUserTimerChallengeData(
      userTimerChallengeQuestionHistory:
          (json['user_timer_challenge_question_history'] as List<dynamic>)
              .map((e) => UserTimerChallengeQuestionHistory.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      userTimerChallenges: (json['user_timer_challenges'] as List<dynamic>)
          .map((e) => UserTimerChallenge.fromJson(e as Map<String, dynamic>))
          .toList(),
      userTimerChallengeQuestions: (json['user_timer_challenge_questions']
              as List<dynamic>)
          .map((e) =>
              UserTimerChallengeQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UpdateUserTimerChallengeDataToJson(
        UpdateUserTimerChallengeData instance) =>
    <String, dynamic>{
      'user_timer_challenge_question_history': instance
          .userTimerChallengeQuestionHistory
          .map((e) => e.toJson())
          .toList(),
      'user_timer_challenges':
          instance.userTimerChallenges.map((e) => e.toJson()).toList(),
      'user_timer_challenge_questions':
          instance.userTimerChallengeQuestions.map((e) => e.toJson()).toList(),
    };
