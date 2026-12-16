import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/recent_conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_recipient_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/recent_recipients_repository.dart';

void main() {
  test('RecentConversationsResponse parses API payload', () {
    final RecentConversationsResponse response = RecentConversationsResponse.fromJson({
      'success': true,
      'message': 'ok',
      'data': {
        'count': 1,
        'conversations': [
          {
            'conversation_id': 'c1',
            'recipient_phone': '+919039081135',
            'recipient_phone_unmasked': '9039081135',
            'country_code': '91',
            'conversation_label': 'Arun Subramanian',
            'source_key': 'manual',
            'recipient_consent_level': 1,
            'is_freeform_window_open': true,
          },
        ],
      },
    });

    expect(response.isSuccess, isTrue);
    expect(response.data?.count, 1);
    expect(response.data?.conversations, hasLength(1));
    expect(response.data?.conversations.first.conversationId, 'c1');
    expect(response.data?.conversations.first.recipientPhone, '+919039081135');
    expect(response.data?.conversations.first.recipientPhoneUnmasked, '9039081135');
    expect(response.data?.conversations.first.countryCode, '91');
    expect(
      response.data?.conversations.first.conversationLabel,
      'Arun Subramanian',
    );
    expect(response.data?.conversations.first.sourceKey, 'manual');
    expect(response.data?.conversations.first.recipientConsentLevel, 1);
    expect(response.data?.conversations.first.isFreeformWindowOpen, isTrue);
  });

  test('RecentConversationDto maps opted-out consent level', () {
    final RecentConversationDto dto = RecentConversationDto.fromJson({
      'conversation_id': 'c2',
      'recipient_phone': '+919039081135',
      'conversation_label': 'Wade K',
      'recipient_consent_level': -1,
    });

    expect(dto.recipientConsentLevel, -1);
    expect(dto.mappedConsentLevel?.isWithdrawn, isTrue);
  });

  test('ShareRecipient.isOptedOut follows recipient_consent_level', () {
    expect(
      const ShareRecipient(
        name: 'Wade K',
        phoneNumber: '+91 9039081135',
        source: ShareRecipientSource.recent,
        consentLevel: -1,
      ).isOptedOut,
      isTrue,
    );
    expect(
      const ShareRecipient(
        name: 'Eleanor Pena',
        phoneNumber: '+91 9039081135',
        source: ShareRecipientSource.recent,
        consentLevel: 1,
      ).isOptedOut,
      isFalse,
    );
  });

  test('RecentConversationDto reads is_freeform_window_open', () {
    expect(
      RecentConversationDto.fromJson({
        'conversation_id': 'c1',
        'recipient_phone': '+919039081135',
        'is_freeform_window_open': true,
      }).isFreeformWindowOpen,
      isTrue,
    );
  });

  test('RecentConversationDto reads recipient_phone_unmasked', () {
    final RecentConversationDto dto = RecentConversationDto.fromJson({
      'conversation_id': '22685d02-7fd0-46b5-a449-42414f4aab55',
      'recipient_id': '141c1411-f9e5-487f-9009-96ab32b5398a',
      'country_code': '91',
      'recipient_phone': '7624******',
      'recipient_phone_unmasked': '7624820444',
      'conversation_label': 'mummy',
      'source_key': 'veera_team',
    });

    expect(dto.recipientPhone, '7624******');
    expect(dto.recipientPhoneUnmasked, '7624820444');
    expect(dto.conversationLabel, 'mummy');
    expect(dto.countryCode, '91');
  });

  test('ShareRecipientDto reads is_freeform_window_open from recipient API', () {
    expect(
      ShareRecipientDto.fromJson({
        'phone_number': '+919039081135',
        'is_freeform_window_open': true,
      }).isFreeformWindowOpen,
      isTrue,
    );
  });

  test('ShareRecipientDto reads phone_number_unmasked from recipient API', () {
    final ShareRecipientDto dto = ShareRecipientDto.fromJson({
      'recipient_id': '141c1411-f9e5-487f-9009-96ab32b5398a',
      'country_code': '91',
      'phone_number': '7624******',
      'phone_number_unmasked': '7624820444',
      'source_key': 'veera_team',
      'name': 'Mumma',
    });

    expect(dto.phoneNumber, '7624******');
    expect(dto.phoneNumberUnmasked, '7624820444');
    expect(dto.countryCode, '91');
    expect(dto.name, 'Mumma');
  });

  test('ShareRecipientResponse parses nested recipient with unmasked phone', () {
    final ShareRecipientResponse response = ShareRecipientResponse.fromJson({
      'success': true,
      'message': 'Recipient fetched successfully',
      'data': {
        'recipient': {
          'recipient_id': '141c1411-f9e5-487f-9009-96ab32b5398a',
          'phone_number': '7624******',
          'phone_number_unmasked': '7624820444',
          'is_conversation_exist_for_seller': true,
        },
      },
    });

    expect(response.isSuccess, isTrue);
    expect(response.data?.recipient?.phoneNumber, '7624******');
    expect(response.data?.recipient?.phoneNumberUnmasked, '7624820444');
    expect(response.data?.recipient?.isConversationExistForSeller, isTrue);
  });

  test('ShareRecipientDto reads source_key from recipient API', () {
    expect(
      ShareRecipientDto.fromJson({
        'phone_number': '8807861025',
        'source_key': 'manual',
      }).sourceKey,
      'manual',
    );
  });

  test('ShareRecipientLookupData reads is_conversation_exist_for_seller', () {
    final ShareRecipientLookupData data = ShareRecipientLookupData.fromJson({
      'is_conversation_exist_for_seller': false,
      'recipient': {
        'phone_number': '7483445399',
        'name': 'Existing Name',
      },
    });

    expect(data.isConversationExistForSeller, isFalse);
    expect(data.recipient?.name, 'Existing Name');
  });

  test('ShareRecipientDto reads is_conversation_exist_for_seller from recipient API', () {
    expect(
      ShareRecipientDto.fromJson({
        'phone_number': '7483445399',
        'is_conversation_exist_for_seller': false,
      }).isConversationExistForSeller,
      isFalse,
    );
  });

  test('StubRecentRecipientsRepository filters by query', () async {
    final StubRecentRecipientsRepository repo = StubRecentRecipientsRepository(
      seed: const [
        ShareRecipient(
          name: 'Arun',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
        ),
        ShareRecipient(
          name: 'Bala',
          phoneNumber: '+919111111111',
          source: ShareRecipientSource.recent,
        ),
      ],
    );

    final List<ShareRecipient> result = await repo.fetch(query: 'Arun');
    expect(result, hasLength(1));
    expect(result.first.name, 'Arun');
  });
}

/// In-memory recent-recipient list for tests. Filters locally by name or phone.
class StubRecentRecipientsRepository implements RecentRecipientsRepository {
  StubRecentRecipientsRepository({
    List<ShareRecipient>? seed,
    this.delay = Duration.zero,
  }) : _seed = List<ShareRecipient>.unmodifiable(
          seed ??
              const [
                ShareRecipient(
                  name: 'Eleanor Pena',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Jerome',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Devon Lane',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Jerome Bell',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Marvin McKinney',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Kristin Watson',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Cody Fisher',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Jenny Wilson',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                ),
                ShareRecipient(
                  name: 'Wade K',
                  phoneNumber: '+91 9039081135',
                  source: ShareRecipientSource.recent,
                  consentLevel: ConsentLevel.optedOut,
                ),
              ],
        );

  final List<ShareRecipient> _seed;
  final Duration delay;

  @override
  Future<List<ShareRecipient>> fetch({String? query}) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final String trimmed = (query ?? '').trim().toLowerCase();
    if (trimmed.isEmpty) {
      return List<ShareRecipient>.from(_seed);
    }

    return _seed
        .where(
          (ShareRecipient r) =>
              r.name.toLowerCase().contains(trimmed) ||
              r.phoneNumber.toLowerCase().contains(trimmed),
        )
        .toList(growable: false);
  }
}
