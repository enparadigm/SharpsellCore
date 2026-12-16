// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
      id: json['id'] as int,
      shortName: json['short_name'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      status: json['status'] as int,
      min: json['min'] as int,
      max: json['max'] as int,
    );

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
      'id': instance.id,
      'short_name': instance.shortName,
      'name': instance.name,
      'code': instance.code,
      'status': instance.status,
      'min': instance.min,
      'max': instance.max,
    };
