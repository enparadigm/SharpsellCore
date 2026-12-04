import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'share_templates_response.g.dart';

/// Response for `POST ${RestClient.pyService}commwiz/share/templates`.
@JsonSerializable()
class ShareTemplatesResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final ShareTemplatesData? data;

  ShareTemplatesResponse({this.data});

  factory ShareTemplatesResponse.fromJson(Map<String, dynamic> json) =>
      _$ShareTemplatesResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShareTemplatesResponseToJson(this);
}

@JsonSerializable()
class ShareTemplatesData {
  @JsonKey(name: 'blocked', defaultValue: false)
  final bool blocked;

  @JsonKey(name: 'reason_code')
  final String? reasonCode;

  @JsonKey(name: 'templates', defaultValue: <ShareTemplateDto>[])
  final List<ShareTemplateDto> templates;

  @JsonKey(name: 'count', defaultValue: 0)
  final int count;

  @JsonKey(name: 'has_fallback', defaultValue: false)
  final bool hasFallback;

  ShareTemplatesData({
    this.blocked = false,
    this.reasonCode,
    this.templates = const <ShareTemplateDto>[],
    this.count = 0,
    this.hasFallback = false,
  });

  factory ShareTemplatesData.fromJson(Map<String, dynamic> json) =>
      _$ShareTemplatesDataFromJson(json);

  Map<String, dynamic> toJson() => _$ShareTemplatesDataToJson(this);
}

@JsonSerializable()
class ShareTemplateDto {
  @JsonKey(name: 'template_id')
  final String? templateId;

  @JsonKey(name: 'template_name')
  final String? templateName;

  @JsonKey(name: 'category')
  final String? category;

  @JsonKey(name: 'language')
  final String? language;

  @JsonKey(name: 'content_type')
  final String? contentType;

  /// API may send bool or string (`"true"` / `"false"`).
  @JsonKey(name: 'is_default', fromJson: _boolFromJson)
  final bool isDefaultTemplate;

  @JsonKey(name: 'is_consent_template', fromJson: _boolFromJson)
  final bool isConsentTemplate;

  @JsonKey(name: 'components', fromJson: _componentsFromJson)
  final List<ShareTemplateComponentDto> components;

  ShareTemplateDto({
    this.templateId,
    this.templateName,
    this.category,
    this.language,
    this.contentType,
    this.isDefaultTemplate = false,
    this.isConsentTemplate = false,
    this.components = const <ShareTemplateComponentDto>[],
  });

  /// BODY component text for the card preview.
  String get bodyText => _componentText('BODY');

  /// FOOTER component text for the card footer.
  String get footerText => _componentText('FOOTER');

  /// HEADER component text (PDF title / text header).
  String get headerText => _componentText('HEADER');

  /// Quick-reply / CTA labels from `BUTTONS` (and lone `BUTTON`) components.
  List<String> get buttonLabels {
    final List<String> labels = <String>[];
    for (final ShareTemplateComponentDto component in components) {
      final String type = (component.type ?? '').trim().toUpperCase();
      if (type == 'BUTTON') {
        final String text = (component.text ?? '').trim();
        if (text.isNotEmpty) labels.add(text);
        continue;
      }
      if (type != 'BUTTONS') continue;
      for (final ShareTemplateButtonDto button in component.buttons) {
        final String text = (button.text ?? '').trim();
        if (text.isNotEmpty) labels.add(text);
      }
    }
    return labels;
  }

  String _componentText(String type) {
    for (final ShareTemplateComponentDto component in components) {
      if ((component.type ?? '').trim().toUpperCase() == type) {
        return (component.text ?? '').trim();
      }
    }
    return '';
  }

  factory ShareTemplateDto.fromJson(Map<String, dynamic> json) => _$ShareTemplateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ShareTemplateDtoToJson(this);
}

@JsonSerializable()
class ShareTemplateComponentDto {
  @JsonKey(name: 'type')
  final String? type;

  @JsonKey(name: 'text')
  final String? text;

  @JsonKey(name: 'format')
  final String? format;

  /// Nested Meta buttons when [type] is `BUTTONS`.
  @JsonKey(name: 'buttons', fromJson: _buttonsFromJson)
  final List<ShareTemplateButtonDto> buttons;

  ShareTemplateComponentDto({
    this.type,
    this.text,
    this.format,
    this.buttons = const <ShareTemplateButtonDto>[],
  });

  factory ShareTemplateComponentDto.fromJson(Map<String, dynamic> json) =>
      _$ShareTemplateComponentDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ShareTemplateComponentDtoToJson(this);
}

/// One CTA inside a `BUTTONS` component (`QUICK_REPLY` / `URL` / …).
@JsonSerializable()
class ShareTemplateButtonDto {
  @JsonKey(name: 'type')
  final String? type;

  @JsonKey(name: 'text')
  final String? text;

  ShareTemplateButtonDto({this.type, this.text});

  factory ShareTemplateButtonDto.fromJson(Map<String, dynamic> json) =>
      _$ShareTemplateButtonDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ShareTemplateButtonDtoToJson(this);
}

bool _boolFromJson(Object? json) {
  if (json is bool) return json;
  if (json is String) {
    final String value = json.trim().toLowerCase();
    return value == 'true' || value == '1' || value == 'yes';
  }
  if (json is num) return json != 0;
  return false;
}

List<ShareTemplateComponentDto> _componentsFromJson(Object? json) {
  if (json is! List) return const <ShareTemplateComponentDto>[];
  return json
      .whereType<Map>()
      .map(
        (Map<dynamic, dynamic> item) => ShareTemplateComponentDto.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(growable: false);
}

/// Parses `components[].buttons` (Meta `BUTTONS` payload).
List<ShareTemplateButtonDto> _buttonsFromJson(Object? json) {
  if (json is! List) return const <ShareTemplateButtonDto>[];
  return json
      .whereType<Map>()
      .map(
        (Map<dynamic, dynamic> item) => ShareTemplateButtonDto.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(growable: false);
}
