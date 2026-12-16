// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dvc_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DvcResponse _$DvcResponseFromJson(Map<String, dynamic> json) => DvcResponse(
      code: json['code'] as int,
      cardData: DvcCardData.fromJson(json['card_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DvcResponseToJson(DvcResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'card_data': instance.cardData,
    };

DvcCardData _$DvcCardDataFromJson(Map<String, dynamic> json) => DvcCardData(
      imageUrl: json['imageUrl'] as String,
      shareText: json['shareText'] as String?,
      imageVersion: json['imageVersion'] as int,
      cardWidth: json['card_width'] as int,
      cardHeight: json['card_height'] as int,
      imageElements: (json['image_elements'] as List<dynamic>)
          .map((e) => DvcImageElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      textElements: (json['text_elements'] as List<dynamic>)
          .map((e) => DvcTextElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DvcCardDataToJson(DvcCardData instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'shareText': instance.shareText,
      'imageVersion': instance.imageVersion,
      'card_width': instance.cardWidth,
      'card_height': instance.cardHeight,
      'image_elements': instance.imageElements,
      'text_elements': instance.textElements,
    };

DvcImageElement _$DvcImageElementFromJson(Map<String, dynamic> json) =>
    DvcImageElement(
      topMargin: json['topMargin'] as int,
      leftMargin: json['leftMargin'] as int,
      width: json['width'] as int,
      height: json['height'] as int,
      shape: json['shape'] as String,
      profileImage: json['profileImage'] as int,
    );

Map<String, dynamic> _$DvcImageElementToJson(DvcImageElement instance) =>
    <String, dynamic>{
      'topMargin': instance.topMargin,
      'leftMargin': instance.leftMargin,
      'width': instance.width,
      'height': instance.height,
      'shape': instance.shape,
      'profileImage': instance.profileImage,
    };

DvcTextElement _$DvcTextElementFromJson(Map<String, dynamic> json) =>
    DvcTextElement(
      defaultValue: json['defaultValue'] as String,
      topMargin: json['topMargin'] as int,
      leftMargin: json['leftMargin'] as int,
      rightMargin: json['rightMargin'] as int,
      textAlignment: json['textAlignment'] as String,
      fontFamily: json['fontFamily'] as String,
      fontSize: json['fontSize'] as int,
      fontColor: json['fontColor'] as String,
      fontStyle: json['fontStyle'] as String,
      fontWeight: json['fontWeight'] as String,
    );

Map<String, dynamic> _$DvcTextElementToJson(DvcTextElement instance) =>
    <String, dynamic>{
      'defaultValue': instance.defaultValue,
      'topMargin': instance.topMargin,
      'leftMargin': instance.leftMargin,
      'rightMargin': instance.rightMargin,
      'textAlignment': instance.textAlignment,
      'fontFamily': instance.fontFamily,
      'fontSize': instance.fontSize,
      'fontColor': instance.fontColor,
      'fontStyle': instance.fontStyle,
      'fontWeight': instance.fontWeight,
    };
