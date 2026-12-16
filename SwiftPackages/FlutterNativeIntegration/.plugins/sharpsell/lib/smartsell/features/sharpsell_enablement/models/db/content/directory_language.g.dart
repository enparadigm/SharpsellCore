// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directory_language.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DirectoryLanguage _$DirectoryLanguageFromJson(Map<String, dynamic> json) =>
    DirectoryLanguage(
      directoryId: json['directory_id'] as int,
      languageId: json['language_id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DirectoryLanguageToJson(DirectoryLanguage instance) =>
    <String, dynamic>{
      'directory_id': instance.directoryId,
      'language_id': instance.languageId,
      'name': instance.name,
      'description': instance.description,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
