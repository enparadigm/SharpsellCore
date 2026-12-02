import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_match.dart';

void main() {
  group('ChatMatch.fromSearchResults', () {
    test('number search lists every matching thread, not just recipients', () {
      // Mirrors the live bug: BE returns two conversations for the phone and
      // only one overlapping recipient. Chats used to map recipients alone.
      const String query = '8970027076';
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(
            id: 'thread-a',
            name: 'valid and edit mod',
            phone: query,
          ),
          _conversation(
            id: 'thread-b',
            name: 'Other chat',
            phone: query,
          ),
        ],
        recipients: [
          RecipientMatchDto(
            conversationId: 'thread-a',
            recipientName: 'valid and edit mod',
            recipientPhoneNumber: query,
          ),
        ],
        messageHits: const [],
        query: query,
      );

      expect(matches.map((ChatMatch m) => m.conversationId), [
        'thread-a',
        'thread-b',
      ]);
      expect(matches.first.name, 'valid and edit mod');
    });

    test('number search still lists threads when recipients is empty', () {
      const String query = '8970027076';
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(id: 'thread-a', name: 'Ada', phone: query),
        ],
        recipients: const [],
        messageHits: const [],
        query: query,
      );

      expect(matches, hasLength(1));
      expect(matches.single.conversationId, 'thread-a');
    });

    test('appends contacts that have never been messaged', () {
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(
            id: 'thread-a',
            name: 'Ada',
            phone: '8970027076',
          ),
        ],
        recipients: [
          RecipientMatchDto(
            recipientName: 'New contact',
            recipientPhoneNumber: '8970027076',
          ),
        ],
        messageHits: const [],
        query: '8970027076',
      );

      expect(matches, hasLength(2));
      expect(matches[0].conversationId, 'thread-a');
      expect(matches[1].name, 'New contact');
      expect(matches[1].hasConversation, isFalse);
    });

    test('does not list a thread that only matched a message body', () {
      // Searching "magical" used to put Aditya in Chats because the parent
      // thread is in `conversations` so the message hit has somewhere to live.
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(
            id: 'thread-a',
            name: 'Aditya Mishra',
            phone: '9999999999',
          ),
        ],
        recipients: const [],
        messageHits: [
          MessageHitDto(
            conversationId: 'thread-a',
            messageId: 'msg-1',
            message: 'this is magical',
            recipientName: 'Aditya Mishra',
          ),
        ],
        query: 'magical',
      );

      expect(matches, isEmpty);
    });

    test('keeps a thread that matched both the contact and a message', () {
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(
            id: 'thread-a',
            name: 'valid and edit mod',
            phone: '8970027076',
          ),
        ],
        recipients: const [],
        messageHits: [
          MessageHitDto(
            conversationId: 'thread-a',
            messageId: 'msg-1',
            message: 'Delivery Partner: 8970027076',
          ),
        ],
        query: '8970027076',
      );

      expect(matches, hasLength(1));
      expect(matches.single.conversationId, 'thread-a');
    });

    test('matches a formatted phone against digits typed in the box', () {
      expect(
        ChatMatch.matchesContactQuery(
          _conversation(
            id: 'thread-a',
            name: 'Ada',
            phone: '8970027076',
            countryCode: '91',
          ),
          '8970027076',
        ),
        isTrue,
      );
    });

    test('dedupes a recipient already represented by its thread', () {
      final List<ChatMatch> matches = ChatMatch.fromSearchResults(
        conversations: [
          _conversation(
            id: 'thread-a',
            name: 'Ada',
            phone: '1111111111',
          ),
        ],
        recipients: [
          RecipientMatchDto(
            conversationId: 'thread-a',
            recipientName: 'Ada from recipients',
            recipientPhoneNumber: '1111111111',
          ),
        ],
        messageHits: const [],
        query: 'Ada',
      );

      expect(matches, hasLength(1));
      expect(matches.single.name, 'Ada');
    });
  });
}

ConversationDto _conversation({
  required String id,
  required String name,
  required String phone,
  String? countryCode,
}) {
  return ConversationDto(
    conversationId: id,
    recipientName: name,
    phoneNumber: phone,
    countryCode: countryCode,
  );
}
