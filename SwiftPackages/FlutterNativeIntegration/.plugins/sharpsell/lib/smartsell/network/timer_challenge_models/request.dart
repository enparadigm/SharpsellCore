import 'package:json_annotation/json_annotation.dart';

part 'request.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserTimerChallengeQuestionHistory {
  final int quizId;
  final int noOfOptionCorrect;
  final int optionSelected;
  final int startTime;
  final int submissionTime;
  final int questionId;
  final String status;

  UserTimerChallengeQuestionHistory({
    required this.quizId,
    required this.questionId,
    required this.noOfOptionCorrect,
    required this.optionSelected,
    required this.startTime,
    required this.submissionTime,
    required this.status,
  });

  factory UserTimerChallengeQuestionHistory.fromJson(
          Map<String, dynamic> json) =>
      _$UserTimerChallengeQuestionHistoryFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UserTimerChallengeQuestionHistoryToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class UserTimerChallenge {
  final int quizId;
  final int startTime;
  final int? submissionTime;
  @JsonKey(name: "time_seconds")
  final int timeElapsed;

  UserTimerChallenge({
    required this.quizId,
    required this.startTime,
    required this.submissionTime,
    required this.timeElapsed,
  });

  factory UserTimerChallenge.fromJson(Map<String, dynamic> json) =>
      _$UserTimerChallengeFromJson(json);

  Map<String, dynamic> toJson() => _$UserTimerChallengeToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class UserTimerChallengeQuestion {
  final int quizId;
  final int questionId;
  final int noOfOptionCorrect;
  final int optionSelected;
  final int startTime;
  final int submissionTime;

  UserTimerChallengeQuestion({
    required this.quizId,
    required this.questionId,
    required this.noOfOptionCorrect,
    required this.optionSelected,
    required this.startTime,
    required this.submissionTime,
  });

  factory UserTimerChallengeQuestion.fromJson(Map<String, dynamic> json) =>
      _$UserTimerChallengeQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$UserTimerChallengeQuestionToJson(this);
}

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
)
class UpdateUserTimerChallengeData {
  final List<UserTimerChallengeQuestionHistory>
      userTimerChallengeQuestionHistory;
  final List<UserTimerChallenge> userTimerChallenges;
  final List<UserTimerChallengeQuestion> userTimerChallengeQuestions;

  UpdateUserTimerChallengeData({
    required this.userTimerChallengeQuestionHistory,
    required this.userTimerChallenges,
    required this.userTimerChallengeQuestions,
  });

  factory UpdateUserTimerChallengeData.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserTimerChallengeDataFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserTimerChallengeDataToJson(this);
}
