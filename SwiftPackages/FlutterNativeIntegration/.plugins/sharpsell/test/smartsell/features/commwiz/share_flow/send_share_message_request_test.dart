import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_media_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_message_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_text_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_upload_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_upload_response.dart';

void main() {
  group('SendShareMessageRequest', () {
    test('add recipient sends phone, prospect_data, and media_url', () {
      final SendShareMessageRequest request = SendShareMessageRequest.fromRecipient(
        recipient: const ShareRecipient(
          name: 'Arun',
          phoneNumber: '+919876543210',
          source: ShareRecipientSource.manual,
        ),
        templateId: 'poster_promo_en',
        consentConfirmed: true,
        sourceKey: 'manual',
        mediaUrl: 'https://cdn.sharpsell.io/file.jpg',
      );

      expect(request.toJson(), {
        'recipient_phone': '+919876543210',
        'type': 'template',
        'consent_confirmed': true,
        'source_key': 'manual',
        'body': {
          'template_id': 'poster_promo_en',
          'prospect_data': {'prospect_name': 'Arun', 'prospect_phone': '+919876543210'},
          'media_url': 'https://cdn.sharpsell.io/file.jpg',
        },
      });
      expect(request.toJson().containsKey('conversation_id'), isFalse);
      expect(request.toJson().containsKey('reply_to_message_id'), isFalse);
      expect(request.toJson().containsKey('recipient_name'), isFalse);
    });

    test('recent contact sends conversation_id and omits top-level phone', () {
      final SendShareMessageRequest request = SendShareMessageRequest.fromRecipient(
        recipient: const ShareRecipient(
          id: 'conv-1',
          name: 'Arun Kumar',
          phoneNumber: '9029******',
          source: ShareRecipientSource.recent,
        ),
        templateId: 'hello_en',
        consentConfirmed: false,
        sourceKey: 'lms',
      );

      final Map<String, dynamic> json = request.toJson();
      expect(json.containsKey('recipient_phone'), isFalse);
      expect(json['conversation_id'], 'conv-1');
      expect(json['consent_confirmed'], isFalse);
      expect(json['source_key'], 'lms');
      expect(json.containsKey('recipient_name'), isFalse);
      expect((json['body'] as Map<String, dynamic>).containsKey('recipient_name'), isFalse);
      expect(json['body']['prospect_data'], {
        'prospect_name': 'Arun Kumar',
        'prospect_phone': '9029******',
      });
      expect((json['body'] as Map<String, dynamic>).containsKey('media_url'), isFalse);
    });

    test('omits template_id when sending a fallback without a template', () {
      final SendShareMessageRequest request = SendShareMessageRequest.fromRecipient(
        recipient: const ShareRecipient(
          name: 'Arun',
          phoneNumber: '+919876543210',
          source: ShareRecipientSource.manual,
        ),
        consentConfirmed: true,
        sourceKey: 'manual',
        mediaUrl: 'https://cdn.sharpsell.io/file.jpg',
      );

      final Map<String, dynamic> body = request.toJson()['body'] as Map<String, dynamic>;
      expect(body.containsKey('template_id'), isFalse);
      expect(body['media_url'], 'https://cdn.sharpsell.io/file.jpg');
      expect(body['prospect_data'], {'prospect_name': 'Arun', 'prospect_phone': '+919876543210'});
    });
  });

  group('SendShareTextRequest', () {
    test('serializes type text, conversation_id, and body.message', () {
      const SendShareTextRequest request = SendShareTextRequest(
        conversationId: 'conv-1',
        message: 'Here is the file https://example.com/invoice.pdf',
      );

      expect(request.toJson(), {
        'type': 'text',
        'conversation_id': 'conv-1',
        'body': {'message': 'Here is the file https://example.com/invoice.pdf'},
      });
    });

    test('uses recipient_phone when there is no conversation id', () {
      final SendShareTextRequest request = SendShareTextRequest.fromShare(
        recipient: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.manual,
        ),
        message: 'Watch this',
      );

      expect(request.toJson()['recipient_phone'], '9844908336');
      expect(request.toJson().containsKey('conversation_id'), isFalse);
    });
  });

  group('SendShareMediaRequest', () {
    test('serializes type media, caption, and body fields', () {
      final SendShareMediaRequest request = SendShareMediaRequest.fromShare(
        recipient: const ShareRecipient(
          id: 'conv-1',
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
        ),
        mediaType: 'video',
        mediaUrl: 'https://cdn.example.com/clip.mp4',
        filename: 'clip.mp4',
        caption: 'Watch this',
      );

      expect(request.toJson(), {
        'type': 'media',
        'conversation_id': 'conv-1',
        'body': {
          'media_type': 'video',
          'media_url': 'https://cdn.example.com/clip.mp4',
          'filename': 'clip.mp4',
          'caption': 'Watch this',
        },
      });
      expect(request.toJson().containsKey('recipient_phone'), isFalse);
    });

    test('omits caption when share text is empty', () {
      final SendShareMediaRequest request = SendShareMediaRequest.fromShare(
        recipient: const ShareRecipient(
          id: 'conv-1',
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
        ),
        mediaType: 'image',
        mediaUrl: 'https://cdn.example.com/p.jpg',
        filename: 'p.jpg',
      );

      expect((request.toJson()['body'] as Map<String, dynamic>).containsKey('caption'), isFalse);
    });
  });

  group('ShareUploadRequest', () {
    test('serializes file_name, file_type, and plugin', () {
      const ShareUploadRequest request = ShareUploadRequest(
        fileName: 'independence-day.jpg',
        fileType: 'jpeg',
        plugin: 'poster_of_the_day',
      );

      expect(request.toJson(), {
        'file_name': 'independence-day.jpg',
        'file_type': 'jpeg',
        'plugin': 'poster_of_the_day',
      });
    });
  });

  group('ShareUploadResponse', () {
    test('parses presigned payload', () {
      final ShareUploadResponse response = ShareUploadResponse.fromJson({
        'success': true,
        'message': 'Presigned URL generated successfully',
        'data': {
          'file_id': 'abc_independence-day.jpg',
          'presigned_url': 'https://example.com/presign',
          'cdn_url': 'https://cdn.sharpsell.io/file.jpg',
          'content_type': 'image/jpeg',
          'expires_in': 3600,
        },
      });

      expect(response.isSuccess, isTrue);
      expect(response.data?.presignedUrl, 'https://example.com/presign');
      expect(response.data?.cdnUrl, 'https://cdn.sharpsell.io/file.jpg');
      expect(response.data?.contentType, 'image/jpeg');
      expect(response.data?.expiresIn, 3600);
    });
  });
}
