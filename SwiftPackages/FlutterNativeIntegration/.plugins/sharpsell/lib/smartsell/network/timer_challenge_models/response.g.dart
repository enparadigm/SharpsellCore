// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOpenChallengesResponse _$GetOpenChallengesResponseFromJson(
        Map<String, dynamic> json) =>
    GetOpenChallengesResponse(
      openChallenges: (json['open_challenges'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
    );

Map<String, dynamic> _$GetOpenChallengesResponseToJson(
        GetOpenChallengesResponse instance) =>
    <String, dynamic>{
      'open_challenges': instance.openChallenges,
    };

GetLeaderboardResponse _$GetLeaderboardResponseFromJson(
        Map<String, dynamic> json) =>
    GetLeaderboardResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      isAllUsersGotZeroScore: json['is_all_users_got_zero_score'] as bool? ?? false,
    );

Map<String, dynamic> _$GetLeaderboardResponseToJson(
        GetLeaderboardResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'is_all_users_got_zero_score': instance.isAllUsersGotZeroScore,
    };

GetExpiredChallengesResponse _$GetExpiredChallengesResponseFromJson(
        Map<String, dynamic> json) =>
    GetExpiredChallengesResponse(
      expiredChallenges: (json['expired_challenges'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
    );

Map<String, dynamic> _$GetExpiredChallengesResponseToJson(
        GetExpiredChallengesResponse instance) =>
    <String, dynamic>{
      'expired_challenges': instance.expiredChallenges,
    };
