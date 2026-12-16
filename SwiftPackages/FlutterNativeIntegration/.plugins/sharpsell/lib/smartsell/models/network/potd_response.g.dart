// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'potd_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PotdResponse _$PotdResponseFromJson(Map<String, dynamic> json) => PotdResponse(
      code: (json['code'] as num).toInt(),
      languageData: (json['language_data'] as List<dynamic>)
          .map((e) => LanguageData.fromJson(e as Map<String, dynamic>))
          .toList(),
      posters: (json['posters'] as List<dynamic>)
          .map((e) => PotdResponsePoster.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PotdResponseToJson(PotdResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'language_data': instance.languageData,
      'posters': instance.posters,
    };

PotdResponsePoster _$PotdResponsePosterFromJson(Map<String, dynamic> json) =>
    PotdResponsePoster(
      id: (json['id'] as num).toInt(),
      posterDate: json['poster_date'] as String,
      shareText: json['share_text'] as String,
      version: (json['version'] as num).toInt(),
      imageName: json['image_name'] as String,
      imageUrl: json['image_url'] as String,
      posterDateString: (json['poster_date_string'] as num).toInt(),
      languageId: (json['language_id'] as num).toInt(),
      posterTextElements: (json['poster_text_elements'] as List<dynamic>)
          .map(
              (e) => POTDPosterTextElements.fromJson(e as Map<String, dynamic>))
          .toList(),
      posterImageElements: (json['poster_image_elements'] as List<dynamic>)
          .map((e) =>
              PotdPosterImageElements.fromJson(e as Map<String, dynamic>))
          .toList(),
      posterMeta: json['json_v2'] as Map<String, dynamic>,
      posterVersion: json['daily_poster_version'] as String,
    );

Map<String, dynamic> _$PotdResponsePosterToJson(PotdResponsePoster instance) =>
    <String, dynamic>{
      'id': instance.id,
      'poster_date': instance.posterDate,
      'share_text': instance.shareText,
      'version': instance.version,
      'image_name': instance.imageName,
      'image_url': instance.imageUrl,
      'poster_date_string': instance.posterDateString,
      'language_id': instance.languageId,
      'poster_text_elements': instance.posterTextElements,
      'poster_image_elements': instance.posterImageElements,
      'daily_poster_version': instance.posterVersion,
      'json_v2': instance.posterMeta,
    };

POTDPosterTextElements _$POTDPosterTextElementsFromJson(
        Map<String, dynamic> json) =>
    POTDPosterTextElements(
      id: (json['id'] as num).toInt(),
      defaultValue: json['defaultValue'] as String,
      onByDefault: (json['onByDefault'] as num).toInt(),
      topMargin: (json['topMargin'] as num).toInt(),
      leftMargin: (json['leftMargin'] as num).toInt(),
      rightMargin: (json['rightMargin'] as num).toInt(),
      textAlignment: json['textAlignment'] as String,
      fontFamily: json['fontFamily'] as String,
      fontSize: (json['fontSize'] as num).toInt(),
      fontColor: json['fontColor'] as String,
    );

Map<String, dynamic> _$POTDPosterTextElementsToJson(
        POTDPosterTextElements instance) =>
    <String, dynamic>{
      'id': instance.id,
      'defaultValue': instance.defaultValue,
      'onByDefault': instance.onByDefault,
      'topMargin': instance.topMargin,
      'leftMargin': instance.leftMargin,
      'rightMargin': instance.rightMargin,
      'textAlignment': instance.textAlignment,
      'fontFamily': instance.fontFamily,
      'fontSize': instance.fontSize,
      'fontColor': instance.fontColor,
    };

PotdPosterImageElements _$PotdPosterImageElementsFromJson(
        Map<String, dynamic> json) =>
    PotdPosterImageElements(
      id: (json['id'] as num).toInt(),
      onByDefault: (json['onByDefault'] as num).toInt(),
      topMargin: (json['topMargin'] as num).toInt(),
      leftMargin: (json['leftMargin'] as num).toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      shape: json['shape'] as String,
      keepAspectRatio: (json['keepAspectRatio'] as num).toInt(),
    );

Map<String, dynamic> _$PotdPosterImageElementsToJson(
        PotdPosterImageElements instance) =>
    <String, dynamic>{
      'id': instance.id,
      'onByDefault': instance.onByDefault,
      'topMargin': instance.topMargin,
      'leftMargin': instance.leftMargin,
      'width': instance.width,
      'height': instance.height,
      'shape': instance.shape,
      'keepAspectRatio': instance.keepAspectRatio,
    };

LanguageData _$LanguageDataFromJson(Map<String, dynamic> json) => LanguageData(
      id: (json['id'] as num).toInt(),
      language: json['language'] as String,
      regLanguage: json['reg_language'] as String,
      shortLanguage: json['short_language'] as String,
    );

Map<String, dynamic> _$LanguageDataToJson(LanguageData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'language': instance.language,
      'reg_language': instance.regLanguage,
      'short_language': instance.shortLanguage,
    };
