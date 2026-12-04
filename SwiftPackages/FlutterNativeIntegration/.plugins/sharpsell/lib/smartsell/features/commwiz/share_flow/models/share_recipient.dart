import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';

/// Where a share recipient was chosen from.
//todo: surya rename this
enum ShareRecipientSource {
  recent,
  phonebook,
  manual,
}

/// A contact that can receive a CommWiz share.
class ShareRecipient {
  const ShareRecipient({
    required this.name,
    required this.phoneNumber,
    required this.source,
    this.id,
    this.recipientId,
    this.sourceType,
    this.consentLevel,
    this.isFreeformWindowOpen,
    this.isConversationExistForSeller,
    this.countryCode,
    this.maskedPhoneNumber,
  });

  /// Conversation id when sourced from recent conversations API.
  final String? id;

  /// Server `recipient_id` from recent conversations and/or recipient lookup.
  final String? recipientId;

  final String name;

  /// Phone used for APIs / continue. Prefer the unmasked server value
  /// (`recipient_phone_unmasked` / `phone_number_unmasked`) when present.
  /// May still be server-masked when that field is absent.
  final String phoneNumber;
  final ShareRecipientSource source;

  /// Server `source_key` from recent conversations / recipient lookup.
  final String? sourceType;

  /// Server `recipient_consent_level` when available.
  final int? consentLevel;

  /// Server `is_freeform_window_open` from recent conversations and/or
  /// recipient lookup. Used to show the Reply Directly card after send.
  final bool? isFreeformWindowOpen;

  /// Server `is_conversation_exist_for_seller` from recipient lookup.
  ///
  /// When `false`, Confirm vs Add follows [sourceType]: `manual` / empty
  /// → Add; any other key → Confirm with source-sent name/number (lookup
  /// name is not used).
  final bool? isConversationExistForSeller;

  /// Dialing prefix from recent / lookup (`country_code`), e.g. `91`.
  final String? countryCode;

  /// API masked phone (`recipient_phone` / `phone_number`) shown as-is
  /// when share-config masking is on. Null when the API sent a full number.
  final String? maskedPhoneNumber;

  /// Typed mapping of [consentLevel] (`recipient_consent_level`) via
  /// [ConsentLevel].
  ConsentLevel? get mappedConsentLevel => ConsentLevel.fromApi(consentLevel);

  /// True when [consentLevel] is withdrawn (`-1`). Opted-out rows are
  /// non-interactive on Select Recipient.
  bool get isOptedOut => ConsentLevel.isOptedOut(consentLevel);

  /// List/UI phone — the API masked string as-is when share config
  /// requires masking. Phonebook always shows the full device number.
  String get displayPhoneNumber {
    if (source == ShareRecipientSource.phonebook) {
      return phoneNumber;
    }
    if (CommwizShareConfigHelper.isPhoneNumberMasked) {
      final String fromApi = (maskedPhoneNumber ?? '').trim();
      if (fromApi.isNotEmpty) return fromApi;
    }
    return phoneNumber;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShareRecipient &&
        other.id == id &&
        other.recipientId == recipientId &&
        other.name == name &&
        other.phoneNumber == phoneNumber &&
        other.source == source &&
        other.sourceType == sourceType &&
        other.consentLevel == consentLevel &&
        other.isFreeformWindowOpen == isFreeformWindowOpen &&
        other.isConversationExistForSeller == isConversationExistForSeller &&
        other.countryCode == countryCode &&
        other.maskedPhoneNumber == maskedPhoneNumber;
  }

  @override
  int get hashCode => Object.hash(
        id,
        recipientId,
        name,
        phoneNumber,
        source,
        sourceType,
        consentLevel,
        isFreeformWindowOpen,
        isConversationExistForSeller,
        countryCode,
        maskedPhoneNumber,
      );
}
