import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'plugin_consent_response.g.dart';

@JsonSerializable()
class PluginConsentResponse extends CommonValidationErrorResponse {
  @JsonKey(name: 'data')
  PluginConsentData? data;

  @JsonKey(name: 'errors', defaultValue: [])
  List<String> errors;

  PluginConsentResponse({
    this.data,
    this.errors = const [],
  });

  factory PluginConsentResponse.fromJson(Map<String, dynamic> json) =>
      _$PluginConsentResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PluginConsentResponseToJson(this);
}

@JsonSerializable()
class PluginConsentData {
  @JsonKey(name: 'consent_message', defaultValue: [])
  List<String> consentMessage;

  @JsonKey(name: 'supported_plugins', defaultValue: [])
  List<String> supportedPlugins;

  @JsonKey(name: 'is_agreed', defaultValue: false)
  bool isAgreed;

  @JsonKey(name: 'version')
  int? version;

  @JsonKey(name: 'created_date')
  String? createdDate;

  PluginConsentData({
    this.consentMessage = const [],
    this.supportedPlugins = const [],
    this.isAgreed = false,
    this.version,
    this.createdDate,
  });

  factory PluginConsentData.fromJson(Map<String, dynamic> json) =>
      _$PluginConsentDataFromJson(json);

  Map<String, dynamic> toJson() => _$PluginConsentDataToJson(this);
}

@JsonSerializable()
class PatchPluginConsentRequest {
  @JsonKey(name: 'plugin_name')
  final String pluginName;

  @JsonKey(name: 'is_accepted')
  final bool isAccepted;

  PatchPluginConsentRequest({
    required this.pluginName,
    required this.isAccepted,
  });

  factory PatchPluginConsentRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchPluginConsentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchPluginConsentRequestToJson(this);
}
