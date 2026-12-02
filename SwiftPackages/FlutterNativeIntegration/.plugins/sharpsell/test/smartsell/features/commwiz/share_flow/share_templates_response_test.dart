import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_templates_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';

void main() {
  group('ShareTemplatesResponse', () {
    test('parses sample templates-available payload', () {
      final ShareTemplatesResponse response = ShareTemplatesResponse.fromJson({
        'success': true,
        'message': 'Templates fetched successfully',
        'data': {
          'blocked': false,
          'reason_code': null,
          'templates': [
            {
              'template_id': 'hello_world_en',
              'template_name': 'hello_world',
              'category': 'MARKETING',
              'language': 'en',
              'content_type': 'text',
              'is_default': false,
              'is_consent_template': false,
              'components': [
                {
                  'type': 'BODY',
                  'text': 'Hi Rohan, Ada from Sharpsell here.',
                },
                {
                  'type': 'FOOTER',
                  'text': "Reply with 'STOP' to unsubscribe",
                },
              ],
            },
          ],
          'count': 1,
          'has_fallback': false,
        },
      });

      expect(response.isSuccess, isTrue);
      expect(response.data?.blocked, isFalse);
      expect(response.data?.hasFallback, isFalse);
      expect(response.data?.count, 1);
      expect(response.data?.templates, hasLength(1));

      final ShareTemplateDto dto = response.data!.templates.first;
      expect(dto.templateId, 'hello_world_en');
      expect(dto.templateName, 'hello_world');
      expect(dto.bodyText, 'Hi Rohan, Ada from Sharpsell here.');
      expect(dto.footerText, "Reply with 'STOP' to unsubscribe");
      expect(dto.isDefaultTemplate, isFalse);
      expect(dto.isConsentTemplate, isFalse);

      final ShareTemplate template = ShareTemplate.fromDto(dto);
      expect(template.name, 'hello_world');
      expect(template.contentType, ShareTemplateContentType.text);
      expect(template.isDefault, isFalse);
      expect(template.bodyText, dto.bodyText);
      expect(template.footerText, dto.footerText);
    });

    test('parses has_fallback and defaults to false when omitted', () {
      final ShareTemplatesResponse withFlag = ShareTemplatesResponse.fromJson({
        'success': true,
        'data': {
          'blocked': false,
          'templates': <Map<String, dynamic>>[],
          'count': 0,
          'has_fallback': true,
        },
      });
      expect(withFlag.data?.hasFallback, isTrue);
      expect(withFlag.toJson()['data']['has_fallback'], isTrue);

      final ShareTemplatesResponse omitted = ShareTemplatesResponse.fromJson({
        'success': true,
        'data': {
          'blocked': false,
          'templates': <Map<String, dynamic>>[],
          'count': 0,
        },
      });
      expect(omitted.data?.hasFallback, isFalse);
    });

    test('parses TEXT HEADER for the preview title', () {
      final ShareTemplateDto dto = ShareTemplateDto.fromJson({
        'template_id': '1428251639152350',
        'template_name': 'patient_appointment_confirmation_txt3',
        'content_type': 'text',
        'components': [
          {
            'type': 'HEADER',
            'format': 'TEXT',
            'text': 'Appointment Confirm',
          },
          {
            'type': 'BODY',
            'text': 'Hi {{1}}, this is a reminder for your appointment.',
          },
          {
            'type': 'FOOTER',
            'text': 'Need to make a change? Let us know.',
          },
        ],
      });

      expect(dto.headerText, 'Appointment Confirm');
      expect(dto.bodyText, 'Hi {{1}}, this is a reminder for your appointment.');

      final ShareTemplate template = ShareTemplate.fromDto(dto);
      expect(template.headerText, 'Appointment Confirm');
      expect(template.showsTextHeader, isTrue);
    });

    test('parses BUTTONS component labels for preview', () {
      final ShareTemplateDto dto = ShareTemplateDto.fromJson({
        'template_id': 't2',
        'template_name': 'With buttons',
        'content_type': 'image',
        'components': [
          {'type': 'HEADER', 'format': 'IMAGE', 'text': 'Card'},
          {'type': 'BODY', 'text': 'Hello there'},
          {
            'type': 'BUTTONS',
            'buttons': [
              {'type': 'QUICK_REPLY', 'text': 'Yes'},
              {'type': 'URL', 'text': 'View site'},
            ],
          },
        ],
      });

      expect(dto.headerText, 'Card');
      expect(dto.buttonLabels, ['Yes', 'View site']);

      final ShareTemplate template = ShareTemplate.fromDto(dto);
      expect(template.headerText, 'Card');
      expect(template.showsTextHeader, isFalse);
      expect(template.buttonLabels, ['Yes', 'View site']);
    });

    test('parses is_default as string true', () {
      final ShareTemplateDto dto = ShareTemplateDto.fromJson({
        'template_id': 't1',
        'template_name': 'Default',
        'content_type': 'image',
        'is_default': 'true',
        'is_consent_template': 'false',
        'components': [
          {'type': 'BODY', 'text': 'Hello'},
        ],
      });

      expect(dto.isDefaultTemplate, isTrue);
      expect(dto.isConsentTemplate, isFalse);

      final ShareTemplate template = ShareTemplate.fromDto(dto);
      expect(template.isDefault, isTrue);
      expect(template.contentType, ShareTemplateContentType.image);
    });
  });

  group('ShareTemplateContentType.icon', () {
    test('maps Figma content-type glyphs', () {
      expect(ShareTemplateContentType.image.icon, Icons.image_outlined);
      expect(ShareTemplateContentType.video.icon, Icons.videocam_outlined);
      expect(ShareTemplateContentType.text.icon, Icons.text_fields);
      expect(ShareTemplateContentType.pdf.icon, Icons.description_outlined);
    });
  });

  group('ShareTemplate.showsTextHeader', () {
    test('text templates with HEADER text show the title', () {
      const ShareTemplate template = ShareTemplate(
        id: 't1',
        name: 'Confirm',
        contentType: ShareTemplateContentType.text,
        isDefault: false,
        isConsentTemplate: false,
        bodyText: 'Hi {{1}}',
        footerText: '',
        headerText: 'Appointment Confirm',
      );
      expect(template.showsTextHeader, isTrue);
    });

    test('empty HEADER hides the title', () {
      const ShareTemplate template = ShareTemplate(
        id: 't1',
        name: 'Confirm',
        contentType: ShareTemplateContentType.text,
        isDefault: false,
        isConsentTemplate: false,
        bodyText: 'Hi {{1}}',
        footerText: '',
      );
      expect(template.showsTextHeader, isFalse);
    });

    test('image, video, and pdf hide the text title', () {
      for (final ShareTemplateContentType type in [
        ShareTemplateContentType.image,
        ShareTemplateContentType.video,
        ShareTemplateContentType.pdf,
      ]) {
        final ShareTemplate template = ShareTemplate(
          id: 't1',
          name: 'Media',
          contentType: type,
          isDefault: false,
          isConsentTemplate: false,
          bodyText: 'Hi {{1}}',
          footerText: '',
          headerText: 'Card',
        );
        expect(template.showsTextHeader, isFalse);
      }
    });
  });

  group('ShareTemplateContentType.showsPreviewMedia', () {
    test('text and unknown hide the header', () {
      expect(ShareTemplateContentType.text.showsPreviewMedia, isFalse);
      expect(ShareTemplateContentType.unknown.showsPreviewMedia, isFalse);
    });

    test('image, video, and pdf show the header', () {
      expect(ShareTemplateContentType.image.showsPreviewMedia, isTrue);
      expect(ShareTemplateContentType.video.showsPreviewMedia, isTrue);
      expect(ShareTemplateContentType.pdf.showsPreviewMedia, isTrue);
    });
  });
}
