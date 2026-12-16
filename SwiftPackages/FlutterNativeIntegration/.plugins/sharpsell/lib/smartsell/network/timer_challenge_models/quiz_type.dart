import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'quiz_type.g.dart';

@JsonSerializable(includeIfNull: false)
class QuizType {
  @JsonKey(name: 'id_quiz_type', readValue: _readQuizTypeId)
  final int id;

  final String name;
  final String? code;

  @JsonKey(fromJson: _parseActive)
  final bool active;

  @JsonKey(fromJson: _parseLayout)
  final Map<String, dynamic>? layout;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  QuizType({
    required this.id,
    required this.name,
    required this.active,
    this.code,
    this.layout,
    this.createdAt,
    this.updatedAt,
  });

  factory QuizType.fromJson(Map<String, dynamic> json) =>
      _$QuizTypeFromJson(json);

  Map<String, dynamic> toJson() => _$QuizTypeToJson(this);
}

@JsonSerializable(includeIfNull: false)
class QuizTypeListResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data', fromJson: _parseListData)
  final QuizTypeListData? data;

  QuizTypeListResponse({this.data});

  factory QuizTypeListResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizTypeListResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$QuizTypeListResponseToJson(this);
}

@JsonSerializable(includeIfNull: false)
class QuizTypeListData {
  @JsonKey(readValue: _readQuizTypesList)
  final List<QuizType> quizTypes;

  @JsonKey(readValue: _readQuizTypesCount)
  final int? count;

  QuizTypeListData({
    required this.quizTypes,
    this.count,
  });

  factory QuizTypeListData.fromJson(Map<String, dynamic> json) =>
      _$QuizTypeListDataFromJson(json);

  Map<String, dynamic> toJson() => _$QuizTypeListDataToJson(this);
}

Object? _readQuizTypeId(Map json, String key) {
  return json['id_quiz_type'] ?? json['quiz_type'] ?? json['id'];
}

Object? _readQuizTypesList(Map json, String key) {
  return json['quiz_types'] ?? json['items'] ?? json['results'];
}

Object? _readQuizTypesCount(Map json, String key) {
  final count = json['count'];
  if (count is num) return count.toInt();
  final list = json['quiz_types'] ?? json['items'] ?? json['results'];
  if (list is List) return list.length;
  return null;
}

QuizTypeListData? _parseListData(dynamic data) {
  if (data == null) return null;
  if (data is List) {
    final quizTypes = data
        .map((e) => QuizType.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    return QuizTypeListData(quizTypes: quizTypes, count: quizTypes.length);
  }
  if (data is Map<String, dynamic>) {
    return QuizTypeListData.fromJson(data);
  }
  if (data is Map) {
    return QuizTypeListData.fromJson(Map<String, dynamic>.from(data));
  }
  return null;
}

bool _parseActive(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  return false;
}

Map<String, dynamic>? _parseLayout(dynamic layout) {
  if (layout is Map<String, dynamic>) return layout;
  if (layout is Map) return Map<String, dynamic>.from(layout);
  if (layout is String && layout.isNotEmpty) {
    final decoded = jsonDecode(layout);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
  }
  return null;
}
