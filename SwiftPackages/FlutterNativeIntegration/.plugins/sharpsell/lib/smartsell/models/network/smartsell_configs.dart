import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/models/network/prospect_collection_response.dart';

part 'smartsell_configs.g.dart';

@JsonSerializable()
class SmartsellConfigs {
  SmartsellConfigs({
    required this.code,
    required this.title,
    required this.message,
    required this.signature,
    this.shareViaUnsavedContactsText,
    required this.textConfiguration,
    required this.prospectDataConfiguration,
    required this.maxNumberTimerChallenge,
    this.hasCustomSignature,
  });

  int code;
  String title;
  String message;
  String signature;
  @JsonKey(name: "share_via_unsaved_contacts_text")
  String? shareViaUnsavedContactsText;
  @JsonKey(name: "text_configuration")
  TextConfiguration textConfiguration;
  ProspectCollectionData prospectDataConfiguration;
  @JsonKey(name: "max_number_timer_challenge", defaultValue: 2)
  final int maxNumberTimerChallenge;
  @JsonKey(name: "has_custom_signature")
  final bool? hasCustomSignature;


  SmartsellConfigs copyWith({
    int? code,
    String? title,
    String? message,
    String? signature,
    String? shareViaUnsavedContactsText,
    TextConfiguration? textConfiguration,
    ProspectCollectionData? prospectDataConfiguration,
    int? maxNumberTimerChallenge,
    bool? hasCustomSignature,
  }) =>
      SmartsellConfigs(
        code: code ?? this.code,
        title: title ?? this.title,
        message: message ?? this.message,
        signature: signature ?? this.signature,
        shareViaUnsavedContactsText: shareViaUnsavedContactsText ?? this.shareViaUnsavedContactsText,
        textConfiguration: textConfiguration ?? this.textConfiguration,
        prospectDataConfiguration: prospectDataConfiguration ?? this.prospectDataConfiguration,
        maxNumberTimerChallenge: maxNumberTimerChallenge ?? 2,
        hasCustomSignature: hasCustomSignature ?? this.hasCustomSignature,
      );

  factory SmartsellConfigs.fromJson(Map<String, dynamic> json) => _$SmartsellConfigsFromJson(json);

  Map<String, dynamic> toJson() => _$SmartsellConfigsToJson(this);
}

@JsonSerializable()
class TextConfiguration {
  TextConfiguration(
      {required this.featureHomePrimary,
      required this.featureHomeSecondary,
      required this.presentationModuleDescription,
      required this.presentationStep1Name,
      required this.presentationStep2Name,
      required this.presentationStep3Name,
      required this.presentationNamePrefix});

  @JsonKey(name: "feature_home_primary")
  String featureHomePrimary;
  @JsonKey(name: "feature_home_secondary")
  String featureHomeSecondary;
  @JsonKey(name: "presentation_module_description")
  String presentationModuleDescription;
  @JsonKey(name: "presentation_step_1_name")
  String presentationStep1Name;
  @JsonKey(name: "presentation_step_2_name")
  String presentationStep2Name;
  @JsonKey(name: "presentation_step_3_name")
  String presentationStep3Name;
  @JsonKey(name: "presentation_name_prefix")
  String presentationNamePrefix;

  TextConfiguration copyWith(
          {String? featureHomePrimary,
          String? featureHomeSecondary,
          String? presentationModuleDescription,
          String? presentationStep1Name,
          String? presentationStep2Name,
          String? presentationStep3Name,
          String? presentationNamePrefix}) =>
      TextConfiguration(
          featureHomePrimary: featureHomePrimary ?? this.featureHomePrimary,
          featureHomeSecondary: featureHomeSecondary ?? this.featureHomeSecondary,
          presentationModuleDescription: presentationModuleDescription ?? this.presentationModuleDescription,
          presentationStep1Name: presentationStep1Name ?? this.presentationStep1Name,
          presentationStep2Name: presentationStep2Name ?? this.presentationStep2Name,
          presentationStep3Name: presentationStep3Name ?? this.presentationStep3Name,
          presentationNamePrefix: presentationNamePrefix ?? this.presentationNamePrefix);

  factory TextConfiguration.fromJson(Map<String, dynamic> json) => _$TextConfigurationFromJson(json);

  Map<String, dynamic> toJson() => _$TextConfigurationToJson(this);
}
