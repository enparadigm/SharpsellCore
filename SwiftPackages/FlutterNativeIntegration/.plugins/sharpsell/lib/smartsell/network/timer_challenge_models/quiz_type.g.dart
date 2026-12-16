// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizType _$QuizTypeFromJson(Map<String, dynamic> json) => QuizType(
      id: (_readQuizTypeId(json, 'id_quiz_type') as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String?,
      active: _parseActive(json['active']),
      layout: _parseLayout(json['layout']),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$QuizTypeToJson(QuizType instance) {
  final val = <String, dynamic>{
    'id_quiz_type': instance.id,
    'name': instance.name,
    'active': instance.active,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('code', instance.code);
  writeNotNull('layout', instance.layout);
  writeNotNull('created_at', instance.createdAt);
  writeNotNull('updated_at', instance.updatedAt);
  return val;
}

QuizTypeListResponse _$QuizTypeListResponseFromJson(
        Map<String, dynamic> json) =>
    QuizTypeListResponse(
      data: _parseListData(json['data']),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$QuizTypeListResponseToJson(
    QuizTypeListResponse instance) {
  final val = <String, dynamic>{
    'success': instance.isSuccess,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('message', instance.message);
  writeNotNull('detail', instance.detail);
  writeNotNull('error_code', instance.errorCode);
  writeNotNull('error_data', instance.errorData?.toJson());
  writeNotNull('data', instance.data?.toJson());
  return val;
}

QuizTypeListData _$QuizTypeListDataFromJson(Map<String, dynamic> json) =>
    QuizTypeListData(
      quizTypes: (_readQuizTypesList(json, 'quiz_types') as List<dynamic>?)
              ?.map((e) => QuizType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      count: _readQuizTypesCount(json, 'count') as int?,
    );

Map<String, dynamic> _$QuizTypeListDataToJson(QuizTypeListData instance) {
  final val = <String, dynamic>{
    'quiz_types': instance.quizTypes.map((e) => e.toJson()).toList(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('count', instance.count);
  return val;
}
