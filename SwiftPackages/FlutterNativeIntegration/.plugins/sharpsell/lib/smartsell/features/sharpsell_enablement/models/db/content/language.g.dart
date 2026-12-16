// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Language _$LanguageFromJson(Map<String, dynamic> json) => Language(
      id: json['id'] as int,
      language: json['language'] as String,
      regLanguage: json['reg_language'] as String?,
      shortLanguage: json['short_language'] as String,
      sequence: json['sequence'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$LanguageToJson(Language instance) => <String, dynamic>{
      'id': instance.id,
      'language': instance.language,
      'reg_language': instance.regLanguage,
      'short_language': instance.shortLanguage,
      'sequence': instance.sequence,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
