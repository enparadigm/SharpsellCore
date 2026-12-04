import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_recipient_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Looks up whether a phone number is an existing CommWiz share recipient.
abstract class ShareRecipientLookupRepository {
  /// Returns the existing recipient, or `null` when not in the database.
  ///
  /// [phoneNumber] must be the **actual** number — never a masked UI value.
  Future<ShareRecipient?> fetchByPhone(String phoneNumber);
}

/// `GET /pyapi/commwiz/share/recipient`.
class ApiShareRecipientLookupRepository implements ShareRecipientLookupRepository {
  ApiShareRecipientLookupRepository({required this.api});

  final RestClient api;

  @override
  Future<ShareRecipient?> fetchByPhone(String phoneNumber) async {
    final String trimmed = phoneNumber.trim();
    if (trimmed.isEmpty) return null;

    // Never send server/UI masks (e.g. `7405******`) to the lookup API.
    if (RecipientFieldValidators.isMaskedPhone(trimmed)) {
      Log.w('Sharpsell - Commwiz: skipped share recipient lookup for masked phone');
      return null;
    }

    try {
      final ShareRecipientResponse response =
          await api.getCommwizShareRecipient(phoneNumber: trimmed);
      final ShareRecipientDto? dto = response.data?.recipient;
      if (dto == null) return null;

      final String maybeMasked = (dto.phoneNumber ?? '').trim();
      final String phone = RecipientFieldValidators.preferUnmaskedPhone(
        fallback: trimmed,
        unmasked: dto.phoneNumberUnmasked,
        maybeMasked: maybeMasked,
      );
      if (phone.isEmpty) return null;

      final String name = (dto.name ?? '').trim();
      final String? countryCode = dto.countryCode?.trim();
      final String recipientId = (dto.recipientId ?? '').trim();
      final bool? isConversationExistForSeller =
          response.data?.isConversationExistForSeller ?? dto.isConversationExistForSeller;
      return ShareRecipient(
        recipientId: recipientId.isEmpty ? null : recipientId,
        name: name,
        phoneNumber: phone,
        maskedPhoneNumber: RecipientFieldValidators.apiMaskedPhone(maybeMasked),
        source: ShareRecipientSource.recent,
        sourceType: dto.sourceKey,
        consentLevel: dto.recipientConsentLevel,
        isFreeformWindowOpen: dto.isFreeformWindowOpen,
        isConversationExistForSeller: isConversationExistForSeller,
        countryCode: (countryCode?.isNotEmpty ?? false) ? countryCode : null,
      );
    } catch (e, stackTrace) {
      Log.e('CommWiz - failed to lookup share recipient: $e\n$stackTrace');
      rethrow;
    }
  }
}

/// In-memory stub used for UI development and unit tests.
class StubShareRecipientLookupRepository implements ShareRecipientLookupRepository {
  StubShareRecipientLookupRepository({
    Map<String, ShareRecipient>? byPhone,
    this.delay = Duration.zero,
  }) : _byPhone = byPhone ?? const <String, ShareRecipient>{};

  final Map<String, ShareRecipient> _byPhone;
  final Duration delay;

  @override
  Future<ShareRecipient?> fetchByPhone(String phoneNumber) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    final String key = phoneNumber.trim();
    if (RecipientFieldValidators.isMaskedPhone(key)) return null;
    return _byPhone[key];
  }
}
