import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'dvc_response.g.dart';

@JsonSerializable()
class DvcResponse {
  final int code;
  @JsonKey(name: 'card_data')
  final DvcCardData cardData;

  DvcResponse({
    required this.code,
    required this.cardData,
  });

  factory DvcResponse.fromJson(Map<String, dynamic> json) =>
      _$DvcResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DvcResponseToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory DvcResponse.fromString(String dvcResponse) =>
      DvcResponse.fromJson(json.decode(dvcResponse) as Map<String, dynamic>);
}

@JsonSerializable()
class DvcCardData {
  final String imageUrl;
  final String? shareText;
  final int imageVersion;
  @JsonKey(name: 'card_width')
  final int cardWidth;
  @JsonKey(name: 'card_height')
  final int cardHeight;
  @JsonKey(name: 'image_elements')
  final List<DvcImageElement> imageElements;
  @JsonKey(name: 'text_elements')
  final List<DvcTextElement> textElements;


  DvcCardData({
    required this.imageUrl,
    required this.shareText,
    required this.imageVersion,
    required this.cardWidth,
    required this.cardHeight,
    required this.imageElements,
    required this.textElements,
  });

  factory DvcCardData.fromJson(Map<String, dynamic> json) =>
      _$DvcCardDataFromJson(json);

  Map<String, dynamic> toJson() => _$DvcCardDataToJson(this);

  String get bgUrl => "$imageUrl?version=$imageVersion";
}

@JsonSerializable()
class DvcImageElement {
  final int topMargin;
  final int leftMargin;
  final int width;
  final int height;
  final String shape;
  final int profileImage;

  DvcImageElement({
    required this.topMargin,
    required this.leftMargin,
    required this.width,
    required this.height,
    required this.shape,
    required this.profileImage,
  });

  bool get isProfileImage => profileImage == 1;

  factory DvcImageElement.fromJson(Map<String, dynamic> json) =>
      _$DvcImageElementFromJson(json);

  Map<String, dynamic> toJson() => _$DvcImageElementToJson(this);
}

@JsonSerializable()
class DvcTextElement {
  final String defaultValue;
  final int topMargin;
  final int leftMargin;
  final int rightMargin;
  final String textAlignment;
  final String fontFamily;
  final int fontSize;
  final String fontColor;
  final String fontStyle;
  final String fontWeight;

  DvcTextElement({
    required this.defaultValue,
    required this.topMargin,
    required this.leftMargin,
    required this.rightMargin,
    required this.textAlignment,
    required this.fontFamily,
    required this.fontSize,
    required this.fontColor,
    required this.fontStyle,
    required this.fontWeight,
  });

  factory DvcTextElement.fromJson(Map<String, dynamic> json) =>
      _$DvcTextElementFromJson(json);

  Map<String, dynamic> toJson() => _$DvcTextElementToJson(this);
}
