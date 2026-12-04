import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'share_config_response.g.dart';

/// Response for `GET ${RestClient.pyService}commwiz/share_config`.
@JsonSerializable()
class ShareConfigResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  final CommwizShareConfigData? data;

  ShareConfigResponse({this.data});

  factory ShareConfigResponse.fromJson(Map<String, dynamic> json) =>
      _$ShareConfigResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShareConfigResponseToJson(this);
}

@JsonSerializable()
class CommwizShareConfigData {
  @JsonKey(name: 'is_public_share_enabled', defaultValue: false)
  final bool isPublicShareEnabled;

  @JsonKey(name: 'is_private_share_enabled', defaultValue: false)
  final bool isPrivateShareEnabled;

  @JsonKey(name: 'private_share_channels')
  final CommwizPrivateShareChannels? privateShareChannels;

  @JsonKey(name: 'is_commwiz_share_enabled', defaultValue: false)
  final bool isCommwizShareEnabled;

  @JsonKey(name: 'is_phone_number_masked', defaultValue: false)
  final bool isPhoneNumberMasked;

  @JsonKey(name: 'supported_countries', defaultValue: <String>[])
  final List<String> supportedCountries;

  @JsonKey(name: 'conversation_archive_before')
  final int? conversationArchiveBefore;

  /// Company consent mode from CommWiz share config (raw API int). Prefer
  /// [mappedConsentFlag].
  ///
  /// Share-config `consent_flag` → who must clear consent before messaging:
  /// 1 pre-cleared, 2 seller-cleared, 3 recipient-cleared.
  ///
  /// Distinct from a recipient's [ConsentLevel] / `recipient_consent_level`.
  @JsonKey(name: 'consent_flag')
  final int? consentFlag;

  /// Typed mapping of share-config [consentFlag] (see [ShareConfigConsentLevel]).
  @JsonKey(includeFromJson: false, includeToJson: false)
  ShareConfigConsentLevel get mappedConsentFlag => ShareConfigConsentLevel.fromApi(consentFlag);

  @JsonKey(name: 'consent_header')
  final String? consentHeader;

  @JsonKey(name: 'consent_description')
  final String? consentDescription;

  @JsonKey(name: 'consent_reopt_in_message')
  final String? consentReoptInMessage;

  @JsonKey(name: 'external_sources', defaultValue: <CommwizExternalSource>[])
  final List<CommwizExternalSource> externalSources;

  @JsonKey(name: 'updated_by')
  final String? updatedBy;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  CommwizShareConfigData({
    this.isPublicShareEnabled = false,
    this.isPrivateShareEnabled = false,
    this.privateShareChannels,
    this.isCommwizShareEnabled = false,
    this.isPhoneNumberMasked = false,
    this.supportedCountries = const <String>[],
    this.conversationArchiveBefore,
    this.consentFlag,
    this.consentHeader,
    this.consentDescription,
    this.consentReoptInMessage,
    this.externalSources = const <CommwizExternalSource>[],
    this.updatedBy,
    this.updatedAt,
  });

  factory CommwizShareConfigData.fromJson(Map<String, dynamic> json) =>
      _$CommwizShareConfigDataFromJson(json);

  Map<String, dynamic> toJson() => _$CommwizShareConfigDataToJson(this);
}

@JsonSerializable()
class CommwizPrivateShareChannels {
  @JsonKey(name: 'email', defaultValue: false)
  final bool email;

  @JsonKey(name: 'whatsapp', defaultValue: false)
  final bool whatsapp;

  @JsonKey(name: 'sms', defaultValue: false)
  final bool sms;

  CommwizPrivateShareChannels({
    this.email = false,
    this.whatsapp = false,
    this.sms = false,
  });

  factory CommwizPrivateShareChannels.fromJson(Map<String, dynamic> json) =>
      _$CommwizPrivateShareChannelsFromJson(json);

  Map<String, dynamic> toJson() => _$CommwizPrivateShareChannelsToJson(this);
}

@JsonSerializable()
class CommwizExternalSource {
  @JsonKey(name: 'id')
  final String? id;

  @JsonKey(name: 'source_name')
  final String? sourceName;

  @JsonKey(name: 'source_key')
  final String? sourceKey;

  @JsonKey(name: 'recipient_mode')
  final RecipientMode? recipientMode;

  @JsonKey(name: 'alias_editable', defaultValue: false)
  final bool aliasEditable;

  @JsonKey(name: 'is_system_created', defaultValue: false)
  final bool isSystemCreated;

  @JsonKey(name: 'status', defaultValue: false)
  final bool status;

  const CommwizExternalSource({
    this.id,
    this.sourceName,
    this.sourceKey,
    this.recipientMode,
    this.aliasEditable = false,
    this.isSystemCreated = false,
    this.status = false,
  });

  factory CommwizExternalSource.fromJson(Map<String, dynamic> json) =>
      _$CommwizExternalSourceFromJson(json);

  Map<String, dynamic> toJson() => _$CommwizExternalSourceToJson(this);
}

/// How recipients may be chosen for an external source.
///
/// API wire values: `locked` | `existing_only` | `open`.
enum RecipientMode {
  @JsonValue('locked')
  locked,
  @JsonValue('existing_only')
  existingOnly,
  @JsonValue('open')
  open,
}

extension RecipientModeValue on RecipientMode {
  /// API string for this mode.
  String get apiValue {
    switch (this) {
      case RecipientMode.locked:
        return 'locked';
      case RecipientMode.existingOnly:
        return 'existing_only';
      case RecipientMode.open:
        return 'open';
    }
  }
}

/// Company consent mode from CommWiz share config (`data.consent_flag`).
///
/// Who must clear consent before messaging can proceed:
/// | Flag | Name |
/// | ---: | ---- |
/// |    1 | pre_cleared_consent |
/// |    2 | seller_cleared |
/// |    3 | recipient_cleared |
/// | other | unknown |
///
/// Not the same as a recipient's ConsentLevel / `recipient_consent_level`.
enum ShareConfigConsentLevel {
  preClearedConsent(1, 'pre_cleared_consent'),
  sellerCleared(2, 'seller_cleared'),
  recipientCleared(3, 'recipient_cleared'),
  unknown(null, 'unknown');

  const ShareConfigConsentLevel(this.value, this.apiName);

  /// API int when known; `null` for [unknown].
  final int? value;

  /// Stable wire / debug name.
  final String apiName;

  /// Maps share-config `consent_flag` to [ShareConfigConsentLevel].
  ///
  /// Null and any value other than 1–3 → [unknown].
  static ShareConfigConsentLevel fromApi(int? flag) {
    switch (flag) {
      case 1:
        return ShareConfigConsentLevel.preClearedConsent;
      case 2:
        return ShareConfigConsentLevel.sellerCleared;
      case 3:
        return ShareConfigConsentLevel.recipientCleared;
      default:
        return ShareConfigConsentLevel.unknown;
    }
  }
}
