import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'recent_conversations_response.g.dart';

/// Response for `GET ${RestClient.pyService}commwiz/share/recent-conversations`.
@JsonSerializable()
class RecentConversationsResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final RecentConversationsData? data;

  RecentConversationsResponse({this.data});

  factory RecentConversationsResponse.fromJson(Map<String, dynamic> json) =>
      _$RecentConversationsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RecentConversationsResponseToJson(this);
}

@JsonSerializable()
class RecentConversationsData {
  @JsonKey(name: 'conversations', defaultValue: <RecentConversationDto>[])
  final List<RecentConversationDto> conversations;

  /// Total matching conversations (not page size).
  @JsonKey(name: 'count', defaultValue: 0)
  final int count;

  RecentConversationsData({
    this.conversations = const [],
    this.count = 0,
  });

  factory RecentConversationsData.fromJson(Map<String, dynamic> json) =>
      _$RecentConversationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$RecentConversationsDataToJson(this);
}

@JsonSerializable()
class RecentConversationDto {
  @JsonKey(name: 'conversation_id')
  final String? conversationId;

  @JsonKey(name: 'recipient_id')
  final String? recipientId;

  /// May be server-masked (`7624******`) when phone masking is on.
  /// Prefer [recipientPhoneUnmasked] for APIs / continue.
  @JsonKey(name: 'recipient_phone')
  final String? recipientPhone;

  /// Actual number from `GET commwiz/share/recent-conversations`.
  @JsonKey(name: 'recipient_phone_unmasked')
  final String? recipientPhoneUnmasked;

  /// Dialing prefix, e.g. `91`.
  @JsonKey(name: 'country_code')
  final String? countryCode;

  @JsonKey(name: 'conversation_label')
  final String? conversationLabel;

  @JsonKey(name: 'source_key')
  final String? sourceKey;

  @JsonKey(name: 'recipient_consent_level')
  final int? recipientConsentLevel;

  /// 24h free-form reply window from `GET commwiz/share/recent-conversations`.
  @JsonKey(name: 'is_freeform_window_open')
  final bool? isFreeformWindowOpen;

  RecentConversationDto({
    this.conversationId,
    this.recipientId,
    this.recipientPhone,
    this.recipientPhoneUnmasked,
    this.countryCode,
    this.conversationLabel,
    this.sourceKey,
    this.recipientConsentLevel,
    this.isFreeformWindowOpen,
  });

  /// Typed mapping of [recipientConsentLevel] via [ConsentLevel].
  @JsonKey(includeFromJson: false, includeToJson: false)
  ConsentLevel? get mappedConsentLevel => ConsentLevel.fromApi(recipientConsentLevel);

  factory RecentConversationDto.fromJson(Map<String, dynamic> json) =>
      _$RecentConversationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$RecentConversationDtoToJson(this);
}
