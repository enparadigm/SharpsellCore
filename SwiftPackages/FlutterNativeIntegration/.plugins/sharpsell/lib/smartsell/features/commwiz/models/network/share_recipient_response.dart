import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'share_recipient_response.g.dart';

/// Response for `GET ${RestClient.pyService}commwiz/share/recipient`.
@JsonSerializable()
class ShareRecipientResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final ShareRecipientLookupData? data;

  ShareRecipientResponse({this.data});

  factory ShareRecipientResponse.fromJson(Map<String, dynamic> json) =>
      _$ShareRecipientResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShareRecipientResponseToJson(this);
}

@JsonSerializable()
class ShareRecipientLookupData {
  /// Null when the phone number is not an existing CommWiz recipient.
  @JsonKey(name: 'recipient')
  final ShareRecipientDto? recipient;

  /// Whether this seller already has a CommWiz conversation with this phone.
  ///
  /// When false, Add vs Confirm follows [ShareRecipientDto.sourceKey]:
  /// `manual` → Add; any other key → Confirm with source-sent name/number.
  @JsonKey(name: 'is_conversation_exist_for_seller')
  final bool? isConversationExistForSeller;

  ShareRecipientLookupData({
    this.recipient,
    this.isConversationExistForSeller,
  });

  factory ShareRecipientLookupData.fromJson(Map<String, dynamic> json) =>
      _$ShareRecipientLookupDataFromJson(json);

  Map<String, dynamic> toJson() => _$ShareRecipientLookupDataToJson(this);
}

@JsonSerializable()
class ShareRecipientDto {
  @JsonKey(name: 'recipient_id')
  final String? recipientId;

  /// May be server-masked (e.g. `7624******`) when phone masking is on.
  /// Prefer [phoneNumberUnmasked] for APIs / continue.
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  /// Actual number from `GET commwiz/share/recipient`.
  @JsonKey(name: 'phone_number_unmasked')
  final String? phoneNumberUnmasked;

  @JsonKey(name: 'country_code')
  final String? countryCode;

  @JsonKey(name: 'source_key')
  final String? sourceKey;

  @JsonKey(name: 'name')
  final String? name;

  /// 24h free-form reply window from `GET commwiz/share/recipient`.
  @JsonKey(name: 'is_freeform_window_open')
  final bool? isFreeformWindowOpen;

  @JsonKey(name: 'recipient_consent_level')
  final int? recipientConsentLevel;

  /// Whether this seller already has a CommWiz conversation with this phone.
  ///
  /// Also accepted on [ShareRecipientLookupData] when the API sends it
  /// next to `recipient` instead of inside it.
  @JsonKey(name: 'is_conversation_exist_for_seller')
  final bool? isConversationExistForSeller;

  ShareRecipientDto({
    this.recipientId,
    this.phoneNumber,
    this.phoneNumberUnmasked,
    this.countryCode,
    this.sourceKey,
    this.name,
    this.isFreeformWindowOpen,
    this.recipientConsentLevel,
    this.isConversationExistForSeller,
  });

  /// Typed mapping of [recipientConsentLevel] via [ConsentLevel].
  @JsonKey(includeFromJson: false, includeToJson: false)
  ConsentLevel? get mappedConsentLevel => ConsentLevel.fromApi(recipientConsentLevel);

  factory ShareRecipientDto.fromJson(Map<String, dynamic> json) =>
      _$ShareRecipientDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ShareRecipientDtoToJson(this);
}
