// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smartsell_configs.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmartsellConfigs _$SmartsellConfigsFromJson(Map<String, dynamic> json) =>
   SmartsellConfigs(
     code: json['code'] as int,
     title: json['title'] as String,
     message: json['message'] as String,
     signature: json['signature'] as String,
     shareViaUnsavedContactsText: json['share_via_unsaved_contacts_text'] as String?,
     textConfiguration: TextConfiguration.fromJson(
         json['text_configuration'] as Map<String, dynamic>),
     prospectDataConfiguration: ProspectCollectionData.fromJson(
         json['prospect_data'] as Map<String, dynamic>),
     maxNumberTimerChallenge:  json['max_number_timer_challenge'] as int,
     hasCustomSignature: json['has_custom_signature'] as bool?,
   );

Map<String, dynamic> _$SmartsellConfigsToJson(SmartsellConfigs instance) =>
    <String, dynamic>{
      'code': instance.code,
      'title': instance.title,
      'message': instance.message,
      'signature': instance.signature,
      'share_via_unsaved_contacts_text': instance.shareViaUnsavedContactsText,
      'text_configuration': instance.textConfiguration.toJson(),
      'prospect_data': instance.prospectDataConfiguration.toJson(),
      'max_number_timer_challenge': instance.maxNumberTimerChallenge,
      'has_custom_signature': instance.hasCustomSignature,
    };

TextConfiguration _$TextConfigurationFromJson(Map<String, dynamic> json) =>
    TextConfiguration(
      featureHomePrimary: json['feature_home_primary'] as String,
      featureHomeSecondary: json['feature_home_secondary'] as String,
      presentationModuleDescription:
          json['presentation_module_description'] as String,
      presentationStep1Name: json['presentation_step_1_name'] as String,
      presentationStep2Name: json['presentation_step_2_name'] as String,
      presentationStep3Name: json['presentation_step_3_name'] as String,
      presentationNamePrefix: json['presentation_name_prefix'] as String,
    );

Map<String, dynamic> _$TextConfigurationToJson(TextConfiguration instance) =>
    <String, dynamic>{
      'feature_home_primary': instance.featureHomePrimary,
      'feature_home_secondary': instance.featureHomeSecondary,
      'presentation_module_description': instance.presentationModuleDescription,
      'presentation_step_1_name': instance.presentationStep1Name,
      'presentation_step_2_name': instance.presentationStep2Name,
      'presentation_step_3_name': instance.presentationStep3Name,
      'presentation_name_prefix': instance.presentationNamePrefix,
    };

