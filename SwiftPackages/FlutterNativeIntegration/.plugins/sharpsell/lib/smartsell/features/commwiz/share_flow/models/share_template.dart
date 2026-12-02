import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_templates_response.dart';

/// UI model for one WhatsApp template card.
class ShareTemplate {
  const ShareTemplate({
    required this.id,
    required this.name,
    required this.contentType,
    required this.isDefault,
    required this.isConsentTemplate,
    required this.bodyText,
    required this.footerText,
    this.headerText = '',
    this.buttonLabels = const <String>[],
    this.category,
    this.language,
  });

  factory ShareTemplate.fromDto(ShareTemplateDto dto) {
    final String id = (dto.templateId ?? '').trim();
    final String name = (dto.templateName ?? '').trim();
    return ShareTemplate(
      id: id,
      name: name.isNotEmpty ? name : id,
      contentType: ShareTemplateContentType.fromApi(dto.contentType),
      isDefault: dto.isDefaultTemplate,
      isConsentTemplate: dto.isConsentTemplate,
      bodyText: dto.bodyText,
      footerText: dto.footerText,
      headerText: dto.headerText,
      buttonLabels: dto.buttonLabels,
      category: dto.category,
      language: dto.language,
    );
  }

  final String id;
  final String name;
  final ShareTemplateContentType contentType;
  final bool isDefault;
  final bool isConsentTemplate;
  final String bodyText;
  final String footerText;

  /// HEADER component text (PDF filename / text header). Empty when none.
  final String headerText;

  /// TEXT HEADER shown above the body in the WhatsApp-style preview.
  ///
  /// Image / video / PDF templates use the header slot for media (PDF also
  /// uses [headerText] as the document title), so they do not show this title.
  bool get showsTextHeader => headerText.isNotEmpty && !contentType.showsPreviewMedia;

  /// Labels from `BUTTONS` / `BUTTON` components, in API order.
  final List<String> buttonLabels;
  final String? category;
  final String? language;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShareTemplate && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// Template / share asset type. Drives the card's trailing glyph.
enum ShareTemplateContentType {
  image,
  video,
  text,
  pdf,
  unknown;

  static ShareTemplateContentType fromApi(String? value) {
    switch ((value ?? '').trim().toLowerCase()) {
      case 'image':
        return ShareTemplateContentType.image;
      case 'video':
        return ShareTemplateContentType.video;
      case 'text':
        return ShareTemplateContentType.text;
      case 'pdf':
      case 'document':
        return ShareTemplateContentType.pdf;
      default:
        return ShareTemplateContentType.unknown;
    }
  }

  IconData get icon {
    switch (this) {
      case ShareTemplateContentType.image:
      case ShareTemplateContentType.unknown:
        return Icons.image_outlined;
      case ShareTemplateContentType.video:
        return Icons.videocam_outlined;
      case ShareTemplateContentType.text:
        return Icons.text_fields;
      case ShareTemplateContentType.pdf:
        return Icons.description_outlined;
    }
  }

  /// Image / video / PDF templates show a header; text does not.
  bool get showsPreviewMedia {
    switch (this) {
      case ShareTemplateContentType.image:
      case ShareTemplateContentType.video:
      case ShareTemplateContentType.pdf:
        return true;
      case ShareTemplateContentType.text:
      case ShareTemplateContentType.unknown:
        return false;
    }
  }
}
