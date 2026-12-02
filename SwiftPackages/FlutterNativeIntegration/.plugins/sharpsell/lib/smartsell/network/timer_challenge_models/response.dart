import 'package:json_annotation/json_annotation.dart';

part 'response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GetOpenChallengesResponse {
  List<Map<String, dynamic>> openChallenges;

  GetOpenChallengesResponse({required this.openChallenges});

  factory GetOpenChallengesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOpenChallengesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetOpenChallengesResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class GetLeaderboardResponse {
  List<Map<String, dynamic>> data = [];
  bool isAllUsersGotZeroScore = false;

  GetLeaderboardResponse(
      {List<Map<String, dynamic>>? data, bool? isAllUsersGotZeroScore}) {
    if (data == null) {
      this.data = [];
    } else {
      this.data = data;
    }
    if (isAllUsersGotZeroScore != null) {
      this.isAllUsersGotZeroScore = isAllUsersGotZeroScore;
    }
  }

  factory GetLeaderboardResponse.fromJson(Map<String, dynamic> json) =>
      _$GetLeaderboardResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetLeaderboardResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class GetExpiredChallengesResponse {
  List<Map<String, dynamic>> expiredChallenges;

  GetExpiredChallengesResponse({required this.expiredChallenges});

  factory GetExpiredChallengesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetExpiredChallengesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetExpiredChallengesResponseToJson(this);
}
