import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/poster_with_info.dart';

part 'potd_response.g.dart';

@JsonSerializable()
class PotdResponse {
  final int code;
  @JsonKey(name: "language_data")
  final List<LanguageData> languageData;
  final List<PotdResponsePoster> posters;

  PotdResponse({
    required this.code,
    required this.languageData,
    required this.posters,
  });

  factory PotdResponse.fromJson(Map<String, dynamic> json) =>
      _$PotdResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PotdResponseToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory PotdResponse.fromString(String loginResponse) =>
      PotdResponse.fromJson(json.decode(loginResponse) as Map<String, dynamic>);
}

@JsonSerializable()
class PotdResponsePoster {
  final int id;
  @JsonKey(name: "poster_date")
  final String posterDate;
  @JsonKey(name: "share_text")
  final String shareText;
  final int version;
  @JsonKey(name: "image_name")
  final String imageName;
  @JsonKey(name: "image_url")
  final String imageUrl;
  @JsonKey(name: "poster_date_string")
  final int posterDateString;
  @JsonKey(name: "language_id")
  final int languageId;
  @JsonKey(name: "poster_text_elements")
  final List<POTDPosterTextElements> posterTextElements;
  @JsonKey(name: "poster_image_elements")
  final List<PotdPosterImageElements> posterImageElements;
  @JsonKey(name: "daily_poster_version")
  final String posterVersion;
  @JsonKey(name: "json_v2")
  final Map<String, dynamic> posterMeta;

  PotdResponsePoster({
    required this.id,
    required this.posterDate,
    required this.shareText,
    required this.version,
    required this.imageName,
    required this.imageUrl,
    required this.posterDateString,
    required this.languageId,
    required this.posterTextElements,
    required this.posterImageElements,
    required this.posterMeta,
    required this.posterVersion,
  });

  String getThumbnailUrl() {
    return "$imageUrl?version=$version";
  }

  factory PotdResponsePoster.fromJson(Map<String, dynamic> json) =>
      _$PotdResponsePosterFromJson(json);

  Map<String, dynamic> toJson() => _$PotdResponsePosterToJson(this);

  PosterWithInfo toPosterWithInfo() {
    final Poster poster = Poster(
      id: id,
      name: imageName,
      description: "",
      thumbnailUrl: imageUrl,
      imageUrl: imageUrl,
      imageMd5Hash: "",
      imageVersion: version,
      languageId: languageId,
      createdAt: "",
      shareText: shareText,
      version: posterVersion,
      posterMeta: posterMeta,
    );

    final List<PosterTextElement> textElements = posterTextElements.map((e) {
      return PosterTextElement(
        id: 1,
        posterId: id,
        defaultValue: e.defaultValue,
        onByDefault: e.onByDefault,
        topMargin: e.topMargin,
        leftMargin: e.leftMargin,
        rightMargin: e.rightMargin,
        textAlignment: e.textAlignment,
        fontFamily: e.fontFamily,
        fontSize: e.fontSize,
        fontColor: e.fontColor,
        createdAt: "",
        updatedAt: "",
      );
    }).toList();

    final List<PosterImageElement> imageElements = posterImageElements.map((e) {
      return PosterImageElement(
        id: 1,
        posterId: id,
        onByDefault: e.onByDefault,
        topMargin: e.topMargin,
        leftMargin: e.leftMargin,
        width: e.width,
        height: e.height,
        shape: e.shape,
        keepAspectRatio: e.keepAspectRatio,
        createdAt: "",
      );
    }).toList();

    return PosterWithInfo(
      poster: poster,
      posterTextElements: textElements,
      posterImageElements: imageElements,
    );
  }
}

@JsonSerializable()
class POTDPosterTextElements {
  final int id;
  final String defaultValue;
  final int onByDefault;
  final int topMargin;
  final int leftMargin;
  final int rightMargin;
  final String textAlignment;
  final String fontFamily;
  final int fontSize;
  final String fontColor;

  POTDPosterTextElements({
    required this.id,
    required this.defaultValue,
    required this.onByDefault,
    required this.topMargin,
    required this.leftMargin,
    required this.rightMargin,
    required this.textAlignment,
    required this.fontFamily,
    required this.fontSize,
    required this.fontColor,
  });

  factory POTDPosterTextElements.fromJson(Map<String, dynamic> json) =>
      _$POTDPosterTextElementsFromJson(json);

  Map<String, dynamic> toJson() => _$POTDPosterTextElementsToJson(this);
}

@JsonSerializable()
class PotdPosterImageElements {
  final int id;
  final int onByDefault;
  final int topMargin;
  final int leftMargin;
  final int width;
  final int height;
  final String shape;
  final int keepAspectRatio;

  PotdPosterImageElements({
    required this.id,
    required this.onByDefault,
    required this.topMargin,
    required this.leftMargin,
    required this.width,
    required this.height,
    required this.shape,
    required this.keepAspectRatio,
  });

  factory PotdPosterImageElements.fromJson(Map<String, dynamic> json) =>
      _$PotdPosterImageElementsFromJson(json);

  Map<String, dynamic> toJson() => _$PotdPosterImageElementsToJson(this);
}

@JsonSerializable()
class LanguageData {
  final int id;
  final String language;
  @JsonKey(name: "reg_language")
  final String regLanguage;
  @JsonKey(name: "short_language")
  final String shortLanguage;

  LanguageData({
    required this.id,
    required this.language,
    required this.regLanguage,
    required this.shortLanguage,
  });

  factory LanguageData.fromJson(Map<String, dynamic> json) =>
      _$LanguageDataFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageDataToJson(this);
}
