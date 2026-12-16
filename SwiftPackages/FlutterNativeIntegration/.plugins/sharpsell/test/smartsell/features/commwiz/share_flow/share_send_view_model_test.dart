import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_media_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_message_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_text_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_media_bytes_resolver.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_messages_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_uploads_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_send_failure.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';

ShareTemplate _template({
  required String id,
  ShareTemplateContentType contentType = ShareTemplateContentType.image,
}) {
  return ShareTemplate(
    id: id,
    name: id,
    contentType: contentType,
    isDefault: true,
    isConsentTemplate: false,
    bodyText: 'Hi',
    footerText: '',
  );
}

const ShareRecipient _recipient = ShareRecipient(
  name: 'Arun Kumar',
  phoneNumber: '+919876543210',
  source: ShareRecipientSource.manual,
);

const CommwizShareContent _imageContent = CommwizShareContent(
  pluginName: 'poster_of_the_day',
  contentType: CommwizShareContentType.image,
  contentTypeUrl: 'https://example.com/p.jpg',
);

const CommwizShareContent _videoContent = CommwizShareContent(
  pluginName: 'marketing_collateral',
  contentType: CommwizShareContentType.video,
  contentTypeUrl: 'https://cdn.example.com/collateral/clip.mp4',
);

const CommwizShareContent _videoWithShareText = CommwizShareContent(
  pluginName: 'marketing_collateral',
  contentType: CommwizShareContentType.video,
  contentTypeUrl: 'https://cdn.example.com/collateral/clip.mp4',
  shareText: 'Watch this video',
);

const CommwizShareContent _imageWithShareText = CommwizShareContent(
  pluginName: 'poster_of_the_day',
  contentType: CommwizShareContentType.image,
  contentTypeUrl: 'https://example.com/p.jpg',
  shareText: 'Happy Independence Day',
);

const CommwizShareContent _imageWithProspectTokens = CommwizShareContent(
  pluginName: 'poster_of_the_day',
  contentType: CommwizShareContentType.image,
  contentTypeUrl: 'https://example.com/p.jpg',
  shareText: 'Hi #prospectname#, call #prospectnumber# or #prospectmobilenumber#',
);

const CommwizShareContent _videoAsLink = CommwizShareContent(
  pluginName: 'marketing_collateral',
  contentType: CommwizShareContentType.video,
  contentTypeUrl: 'https://cdn.example.com/collateral/clip.mp4',
  shareText: 'Watch this video : https://cdn.example.com/collateral/clip.mp4',
  shareVideoAsLink: true,
);

const CommwizShareContent _youtubeWithShareText = CommwizShareContent(
  pluginName: 'marketing_collateral',
  contentType: CommwizShareContentType.video,
  contentTypeUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
  shareText: 'Watch this on YouTube',
);

const ShareRecipient _freeformRecipient = ShareRecipient(
  name: 'Sana',
  phoneNumber: '9844908336',
  source: ShareRecipientSource.manual,
  isFreeformWindowOpen: true,
);

void main() {
  group('ShareSendViewModel', () {
    test('image path calls uploads then put then messages', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final StubShareMediaBytesResolver bytes = StubShareMediaBytesResolver(
        bytes: Uint8List.fromList(const <int>[1, 2, 3, 4]),
      );
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: bytes,
      );

      await vm.start(
        template: _template(id: 'poster_promo_en'),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(bytes.resolveCalls, 1);
      expect(uploads.presignCalls, 1);
      expect(uploads.putCalls, 1);
      expect(messages.sendCalls, 1);
      expect(vm.phase, ShareSendPhase.success);
      expect(vm.progressPercent, 100);
      expect(vm.conversationId, 'conv-1');
      expect(messages.lastRequest?.mediaUrl, 'https://cdn.example.com/file.jpg');
      expect(messages.lastRequest?.prospectName, 'Arun Kumar');
      expect(messages.lastRequest?.prospectPhone, '+919876543210');
      expect(messages.lastRequest?.consentConfirmed, isTrue);
      vm.dispose();
    });

    test('stores conversation_id from the messages API', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository(
        result: const ShareSendMessageResult(isSuccess: true, conversationId: 'conv-from-api'),
      );
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(vm.conversationId, 'conv-from-api');
      vm.dispose();
    });

    test('messages API sends source_key from share entry', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );
      vm.setEntry(
        const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: 'Aayus',
            prospectNumber: '+919876543210',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: false,
      );

      expect(messages.lastRequest?.sourceKey, 'manual');
      expect(messages.lastRequest?.toJson()['source_key'], 'manual');
      vm.dispose();
    });

    test('manual entry send uses recipient source_key', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );
      vm.setEntry(
        const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: const ShareRecipient(
          name: 'suryaaa',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
        consentConfirmed: false,
      );

      expect(messages.lastRequest?.sourceKey, 'lms');
      vm.dispose();
    });

    test('non-manual entry send keeps passed source_key', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );
      vm.setEntry(
        const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'partner',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: const ShareRecipient(
          name: 'suryaaa',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
        consentConfirmed: false,
      );

      expect(messages.lastRequest?.sourceKey, 'partner');
      vm.dispose();
    });

    test('fallback send omits template_id and still uploads image', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(
          bytes: Uint8List.fromList(const <int>[1, 2, 3, 4]),
        ),
      );

      await vm.start(content: _imageContent, recipient: _recipient, consentConfirmed: true);

      expect(uploads.presignCalls, 1);
      expect(uploads.putCalls, 1);
      expect(messages.sendCalls, 1);
      expect(messages.lastRequest?.templateId, isNull);
      expect(
        (messages.lastRequest?.toJson()['body'] as Map<String, dynamic>).containsKey('template_id'),
        isFalse,
      );
      expect(messages.lastRequest?.mediaUrl, 'https://cdn.example.com/file.jpg');
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('fallback text send skips uploads and omits template_id', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        content: const CommwizShareContent(
          pluginName: 'digital_visiting_card',
          contentType: CommwizShareContentType.text,
        ),
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(uploads.presignCalls, 0);
      expect(messages.sendCalls, 1);
      expect(messages.lastRequest?.templateId, isNull);
      expect(messages.lastRequest?.mediaUrl, isNull);
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('text template still uploads image and sends media_url', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(
          bytes: Uint8List.fromList(const <int>[1, 2, 3, 4]),
        ),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(uploads.presignCalls, 1);
      expect(uploads.putCalls, 1);
      expect(messages.sendCalls, 1);
      expect(messages.lastRequest?.mediaUrl, 'https://cdn.example.com/file.jpg');
      expect(messages.lastRequest?.toJson()['body']['prospect_data'], {
        'prospect_name': 'Arun Kumar',
        'prospect_phone': '+919876543210',
      });
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('text template sends parent video URL as media_url', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _videoContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(uploads.presignCalls, 0);
      expect(messages.sendCalls, 1);
      expect(messages.lastRequest?.mediaUrl, 'https://cdn.example.com/collateral/clip.mp4');
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('video skips S3 upload and sends parent contentTypeUrl', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final StubShareMediaBytesResolver bytes = StubShareMediaBytesResolver();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: bytes,
      );

      await vm.start(
        template: _template(id: 'video_promo_en', contentType: ShareTemplateContentType.video),
        content: _videoContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(bytes.resolveCalls, 0);
      expect(uploads.presignCalls, 0);
      expect(uploads.putCalls, 0);
      expect(messages.sendCalls, 1);
      expect(messages.lastRequest?.mediaUrl, 'https://cdn.example.com/collateral/clip.mp4');
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('start is a no-op after a successful send', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );
      final ShareTemplate template = _template(
        id: 'hello_en',
        contentType: ShareTemplateContentType.text,
      );

      await vm.start(
        template: template,
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );
      await vm.start(
        template: template,
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(messages.sendCalls, 1);
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('PUT fail shows uploadFailed and retry restarts presign', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository(putStatusOk: false);
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 't1'),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.uploadFailed);
      expect(messages.sendCalls, 0);
      expect(uploads.presignCalls, 1);

      uploads.putStatusOk = true;
      await vm.retry();

      expect(uploads.presignCalls, 2);
      expect(uploads.putCalls, 2);
      expect(messages.sendCalls, 1);
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('messages fail retries messages only and reuses cdn', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository(
        error: const ShareSendMessageException(),
      );
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 't1'),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.messageFailed);
      expect(uploads.presignCalls, 1);
      expect(messages.sendCalls, 1);

      messages.error = null;
      await vm.retry();

      expect(uploads.presignCalls, 1);
      expect(uploads.putCalls, 1);
      expect(messages.sendCalls, 2);
      expect(vm.phase, ShareSendPhase.success);
      vm.dispose();
    });

    test('cancel stops in-flight send', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository(
        delay: const Duration(milliseconds: 80),
      );
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      final Future<void> pending = vm.start(
        template: _template(id: 't1'),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );
      vm.cancel();
      await pending;

      expect(vm.phase, isNot(ShareSendPhase.success));
      expect(messages.sendCalls, 0);
      vm.dispose();
    });

    test('shows free-form banner when recipient window is open', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: const ShareRecipient(
          name: 'Arun Kumar',
          phoneNumber: '+919876543210',
          source: ShareRecipientSource.manual,
          isFreeformWindowOpen: true,
        ),
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(vm.showFreeFormBanner, isTrue);
      expect(vm.recipientFirstName, 'Arun');
      vm.dispose();
    });

    test('hides free-form banner when recipient window is closed', () async {
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: StubShareMessagesRepository(),
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: const ShareRecipient(
          name: 'Arun Kumar',
          phoneNumber: '+919876543210',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: false,
        ),
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(vm.showFreeFormBanner, isFalse);
      vm.dispose();
    });

    test('free-form banner uses recipient first name', () {
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: StubShareMessagesRepository(),
      );
      expect(vm.recipientFirstName, 'this customer');
      vm.dispose();
    });

    test('sends media with caption and skips template when free-form is open', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoWithShareText,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.sendTextCalls, 0);
      expect(messages.lastMediaRequest?.toJson(), {
        'type': 'media',
        'recipient_phone': '9844908336',
        'body': {
          'media_type': 'video',
          'media_url': 'https://cdn.example.com/collateral/clip.mp4',
          'filename': 'clip.mp4',
          'caption': 'Watch this video',
        },
      });
      vm.dispose();
    });

    test('uploads image then sends media and share text with no template', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(
          bytes: Uint8List.fromList(const <int>[1, 2, 3, 4]),
        ),
      );

      await vm.start(
        content: _imageWithShareText,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(uploads.presignCalls, 1);
      expect(uploads.putCalls, 1);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.sendTextCalls, 0);
      expect(messages.lastMediaRequest?.toJson(), {
        'type': 'media',
        'recipient_phone': '9844908336',
        'body': {
          'media_type': 'image',
          'media_url': 'https://cdn.example.com/file.jpg',
          'filename': 'p.jpg',
          'caption': 'Happy Independence Day',
        },
      });
      vm.dispose();
    });

    test('shareVideoAsLink sends text with URL and skips the media POST', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoAsLink,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 0);
      expect(messages.sendTextCalls, 1);
      expect(
        messages.lastTextRequest?.message,
        'Watch this video : https://cdn.example.com/collateral/clip.mp4',
      );
      vm.dispose();
    });

    test('YouTube with share text sends only text when free-form is open', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        content: _youtubeWithShareText,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 0);
      expect(messages.sendTextCalls, 1);
      expect(messages.lastTextRequest?.message, 'Watch this on YouTube');
      expect(vm.conversationId, 'conv-1');
      vm.dispose();
    });

    test('skips share text when the free-form window is closed', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoWithShareText,
        recipient: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.manual,
          isFreeformWindowOpen: false,
        ),
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 1);
      expect(messages.sendTextCalls, 0);
      vm.dispose();
    });

    test('replaces prospect tokens in caption with the selected recipient', () async {
      final StubShareUploadsRepository uploads = StubShareUploadsRepository();
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: uploads,
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(
          bytes: Uint8List.fromList(const <int>[1, 2, 3, 4]),
        ),
      );

      await vm.start(
        content: _imageWithProspectTokens,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.lastMediaRequest?.caption, 'Hi Sana, call 9844908336 or 9844908336');
      vm.dispose();
    });

    test('sends media without caption when window is open and share text is empty', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoContent,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.sendTextCalls, 0);
      expect(messages.lastMediaRequest?.caption, isEmpty);
      expect(
        (messages.lastMediaRequest?.toJson()['body'] as Map<String, dynamic>).containsKey(
          'caption',
        ),
        isFalse,
      );
      vm.dispose();
    });

    test('free-form media failure is retryable as a single captioned POST', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository(
        mediaError: _dioError(statusCode: 500),
      );
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoWithShareText,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.messageFailed);
      expect(vm.canRetry, isTrue);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.sendTextCalls, 0);

      messages.mediaError = null;
      await vm.retry();

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 2);
      expect(messages.sendTextCalls, 0);
      expect(messages.lastMediaRequest?.caption, 'Watch this video');
      vm.dispose();
    });

    test('free-form media uses recipient phone when there is no conversation id', () async {
      final StubShareMessagesRepository messages = StubShareMessagesRepository();
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: messages,
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.video),
        content: _videoWithShareText,
        recipient: _freeformRecipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.success);
      expect(messages.sendCalls, 0);
      expect(messages.sendMediaCalls, 1);
      expect(messages.sendTextCalls, 0);
      expect(messages.lastMediaRequest?.recipientPhone, '9844908336');
      expect(messages.lastMediaRequest?.toJson().containsKey('conversation_id'), isFalse);
      vm.dispose();
    });

    test('canRetry is true when messages API returns 500', () async {
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: StubShareMessagesRepository(error: _dioError(statusCode: 500)),
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.messageFailed);
      expect(vm.canRetry, isTrue);
      vm.dispose();
    });

    test('canRetry is true when the connection drops mid-upload', () async {
      final ShareSendViewModel vm = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(
          putError: const ShareUploadException("Couldn't upload media.", null, true),
        ),
        messagesRepository: StubShareMessagesRepository(),
        bytesResolver: StubShareMediaBytesResolver(),
      );

      await vm.start(
        template: _template(id: 't1'),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );

      expect(vm.phase, ShareSendPhase.uploadFailed);
      expect(vm.canRetry, isTrue);
      vm.dispose();
    });

    test('canRetry is false for 422 and other API errors', () async {
      final ShareSendViewModel vm422 = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: StubShareMessagesRepository(
          error: const ShareSendMessageException('Invalid data', 422),
        ),
        bytesResolver: StubShareMediaBytesResolver(),
      );
      await vm422.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );
      expect(vm422.phase, ShareSendPhase.messageFailed);
      expect(vm422.canRetry, isFalse);
      expect(vm422.isConfigurationError, isTrue);
      vm422.dispose();

      final ShareSendViewModel vm403 = ShareSendViewModel(
        uploadsRepository: StubShareUploadsRepository(),
        messagesRepository: StubShareMessagesRepository(error: _dioError(statusCode: 403)),
        bytesResolver: StubShareMediaBytesResolver(),
      );
      await vm403.start(
        template: _template(id: 'hello_en', contentType: ShareTemplateContentType.text),
        content: _imageContent,
        recipient: _recipient,
        consentConfirmed: true,
      );
      expect(vm403.phase, ShareSendPhase.messageFailed);
      expect(vm403.canRetry, isFalse);
      expect(vm403.isConfigurationError, isFalse);
      vm403.dispose();
    });

    test('isShareSendNetworkFailure covers dropped connections', () {
      expect(isShareSendNetworkFailure(_dioError(type: DioExceptionType.connectionError)), isTrue);
      expect(isShareSendNetworkFailure(_dioError(statusCode: 500)), isFalse);
      expect(isShareSendNetworkFailure(_dioError(statusCode: 422)), isFalse);
    });
  });
}

DioException _dioError({int? statusCode, DioExceptionType type = DioExceptionType.badResponse}) {
  final RequestOptions options = RequestOptions(path: '/pyapi/commwiz/messages');
  return DioException(
    requestOptions: options,
    type: type,
    response: statusCode == null
        ? null
        : Response<void>(requestOptions: options, statusCode: statusCode),
  );
}

class StubShareMessagesRepository implements ShareMessagesRepository {
  StubShareMessagesRepository({
    this.result,
    this.error,
    this.mediaError,
    this.textError,
    this.delay = Duration.zero,
  });

  ShareSendMessageResult? result;
  Object? error;
  Object? mediaError;
  Object? textError;
  final Duration delay;

  int sendCalls = 0;
  int sendMediaCalls = 0;
  int sendTextCalls = 0;
  SendShareMessageRequest? lastRequest;
  SendShareMediaRequest? lastMediaRequest;
  SendShareTextRequest? lastTextRequest;

  @override
  Future<ShareSendMessageResult> send(SendShareMessageRequest request) async {
    sendCalls++;
    lastRequest = request;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (error != null) {
      throw error!;
    }
    return result ??
        const ShareSendMessageResult(
          isSuccess: true,
          conversationId: 'conv-1',
          isFreeFormWindowOpen: false,
        );
  }

  @override
  Future<ShareSendMessageResult> sendMedia(SendShareMediaRequest request) async {
    sendMediaCalls++;
    lastMediaRequest = request;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (mediaError != null) {
      throw mediaError!;
    }
    return result ??
        const ShareSendMessageResult(
          isSuccess: true,
          conversationId: 'conv-1',
          isFreeFormWindowOpen: true,
        );
  }

  @override
  Future<ShareSendMessageResult> sendText(SendShareTextRequest request) async {
    sendTextCalls++;
    lastTextRequest = request;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (textError != null) {
      throw textError!;
    }
    return result ??
        const ShareSendMessageResult(
          isSuccess: true,
          conversationId: 'conv-1',
          isFreeFormWindowOpen: true,
        );
  }
}
