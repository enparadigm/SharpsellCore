import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/recent_conversations_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Loads recent CommWiz recipients for the Select Recipient step.
abstract class RecentRecipientsRepository {
  Future<List<ShareRecipient>> fetch({String? query});
}

/// `GET /pyapi/commwiz/share/recent-conversations`.
class ApiRecentRecipientsRepository implements RecentRecipientsRepository {
  ApiRecentRecipientsRepository({
    required this.api,
    this.limit = 20,
    this.offset = 0,
  });

  final RestClient api;
  final int limit;
  final int offset;

  @override
  Future<List<ShareRecipient>> fetch({String? query}) async {
    try {
      final String search = (query ?? '').trim();
      final RecentConversationsResponse response = await api.getCommwizShareRecentConversations(
        limit: limit,
        offset: offset,
        search: search.isEmpty ? null : search,
      );

      final List<RecentConversationDto> conversations =
          response.data?.conversations ?? const <RecentConversationDto>[];

      return conversations
          .map(_mapConversation)
          .where((ShareRecipient r) => r.phoneNumber.isNotEmpty)
          .toList(growable: false);
    } catch (e, stackTrace) {
      Log.e('CommWiz - failed to load recent conversations: $e\n$stackTrace');
      rethrow;
    }
  }

  ShareRecipient _mapConversation(RecentConversationDto dto) {
    final String maybeMasked = (dto.recipientPhone ?? '').trim();
    final String phone = RecipientFieldValidators.preferUnmaskedPhone(
      fallback: maybeMasked,
      unmasked: dto.recipientPhoneUnmasked,
      maybeMasked: maybeMasked,
    );
    final String label = (dto.conversationLabel ?? '').trim();
    final String? countryCode = dto.countryCode?.trim();
    final String recipientId = (dto.recipientId ?? '').trim();
    return ShareRecipient(
      id: dto.conversationId,
      recipientId: recipientId.isEmpty ? null : recipientId,
      name: label.isNotEmpty ? label : phone,
      phoneNumber: phone,
      maskedPhoneNumber: RecipientFieldValidators.apiMaskedPhone(maybeMasked),
      source: ShareRecipientSource.recent,
      sourceType: dto.sourceKey,
      consentLevel: dto.recipientConsentLevel,
      isFreeformWindowOpen: dto.isFreeformWindowOpen,
      countryCode: (countryCode?.isNotEmpty ?? false) ? countryCode : null,
    );
  }
}
