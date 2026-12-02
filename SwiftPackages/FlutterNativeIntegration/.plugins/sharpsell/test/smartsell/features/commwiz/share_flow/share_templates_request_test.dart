import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_templates_request.dart';

void main() {
  test('typeFromFileName maps extensions to content types', () {
    expect(
      CommwizShareContent.typeFromFileName('plan.pdf'),
      CommwizShareContentType.document,
    );
    expect(
      CommwizShareContent.typeFromFileName('clip.MP4'),
      CommwizShareContentType.video,
    );
    expect(
      CommwizShareContent.typeFromFileName('photo.png'),
      CommwizShareContentType.image,
    );
    expect(
      CommwizShareContent.typeFromFileName(
        'unknown.bin',
        fallback: CommwizShareContentType.text,
      ),
      CommwizShareContentType.text,
    );
  });

  test('ShareTemplatesRequest serializes API fields', () {
    const ShareTemplatesRequest request = ShareTemplatesRequest(
      recipientPhone: '+919039081135',
      recipientName: 'Arun',
      consentConfirmed: true,
      sourceKey: 'lms',
      pluginName: 'poster_of_the_day',
      contentType: CommwizShareContentType.image,
      contentTypeUrl: 'https://example.com/p.png',
    );

    expect(request.toJson(), {
      'recipient_phone': '+919039081135',
      'recipient_name': 'Arun',
      'consent_confirmed': true,
      'source_key': 'lms',
      'plugin_name': 'poster_of_the_day',
      'content_type': 'image',
      'content_type_url': 'https://example.com/p.png',
    });
  });

  test('recent contact sends conversation_id and omits recipient_phone', () {
    final ShareTemplatesRequest request = ShareTemplatesRequest.fromRecipient(
      recipient: const ShareRecipient(
        id: 'fbe8bab3-9125-4820-b34b-9f0725fb05c2',
        name: 'adimyth',
        phoneNumber: '9029******',
        source: ShareRecipientSource.recent,
        countryCode: '91',
      ),
      consentConfirmed: false,
      sourceKey: 'manual',
      pluginName: 'digital_visiting_card',
      contentType: CommwizShareContentType.image,
      contentTypeUrl: '',
    );

    expect(request.toJson(), {
      'conversation_id': 'fbe8bab3-9125-4820-b34b-9f0725fb05c2',
      'recipient_name': 'adimyth',
      'consent_confirmed': false,
      'source_key': 'manual',
      'plugin_name': 'digital_visiting_card',
      'content_type': 'image',
      'content_type_url': '',
    });
    expect(request.toJson().containsKey('recipient_phone'), isFalse);
  });

  test('add new recipient sends recipient_phone and omits conversation_id', () {
    final ShareTemplatesRequest request = ShareTemplatesRequest.fromRecipient(
      recipient: const ShareRecipient(
        name: 'Surya',
        phoneNumber: '9039081135',
        source: ShareRecipientSource.manual,
      ),
      consentConfirmed: true,
      sourceKey: 'manual',
      pluginName: 'digital_visiting_card',
      contentType: CommwizShareContentType.image,
      contentTypeUrl: '',
    );

    expect(request.toJson()['recipient_phone'], '9039081135');
    expect(request.toJson().containsKey('conversation_id'), isFalse);
  });

  test('phonebook contact sends recipient_phone even if id is present', () {
    final ShareTemplatesRequest request = ShareTemplatesRequest.fromRecipient(
      recipient: const ShareRecipient(
        id: 'should-not-be-sent',
        name: 'Surya',
        phoneNumber: '7405364794',
        source: ShareRecipientSource.phonebook,
      ),
      consentConfirmed: true,
      pluginName: 'digital_visiting_card',
      contentType: CommwizShareContentType.image,
      contentTypeUrl: '',
    );

    expect(request.toJson()['recipient_phone'], '7405364794');
    expect(request.toJson().containsKey('conversation_id'), isFalse);
  });

  test('document content type serializes as document', () {
    const ShareTemplatesRequest request = ShareTemplatesRequest(
      recipientName: 'Arun',
      consentConfirmed: true,
      pluginName: 'customer_presentation',
      contentType: CommwizShareContentType.document,
      contentTypeUrl: '',
    );

    expect(request.toJson()['content_type'], 'document');
  });

  test('YouTube video requests text templates', () {
    const ShareTemplatesRequest request = ShareTemplatesRequest(
      recipientName: 'Surya',
      consentConfirmed: true,
      pluginName: 'marketing_collateral',
      contentType: CommwizShareContentType.video,
      contentTypeUrl: 'https://www.youtube.com/watch?v=dQw4w9wgWcQ',
    );

    expect(request.toJson()['content_type'], 'text');
    expect(
      request.toJson()['content_type_url'],
      'https://www.youtube.com/watch?v=dQw4w9wgWcQ',
    );
  });

  test('hosted video still requests video templates', () {
    const ShareTemplatesRequest request = ShareTemplatesRequest(
      recipientName: 'Surya',
      consentConfirmed: true,
      pluginName: 'marketing_collateral',
      contentType: CommwizShareContentType.video,
      contentTypeUrl: 'https://cdn.example.com/clip.mp4',
    );

    expect(request.toJson()['content_type'], 'video');
  });
}
