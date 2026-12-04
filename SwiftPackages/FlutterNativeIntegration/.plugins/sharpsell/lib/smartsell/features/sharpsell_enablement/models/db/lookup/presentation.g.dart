// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presentation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Presentation _$PresentationFromJson(Map<String, dynamic> json) => Presentation(
      id: json['id'] as int,
      name: json['name'] as String,
      sequence: json['sequence'] as int,
      displayName: json['display_name'] as String? ?? '',
      element1Hint: json['element1_hint'] as String?,
      element2Hint: json['element2_hint'] as String?,
      element3Hint: json['element3_hint'] as String?,
      element1Label: json['element1_label'] as String?,
      element2Label: json['element2_label'] as String?,
      element3Label: json['element3_label'] as String?,
      element1Mandatory: json['element1_mandatory'] as int?,
      element2Mandatory: json['element2_mandatory'] as int?,
      element3Mandatory: json['element3_mandatory'] as int?,
      element1Display: json['element1_display'] as int?,
      element2Display: json['element2_display'] as int?,
      element3Display: json['element3_display'] as int?,
      element1ReadOnly: json['element1_readonly'] as String?,
      element2ReadOnly: json['element2_readonly'] as String?,
      element3ReadOnly: json['element3_readonly'] as String?,
      shareTextSubject: json['share_text_subject'] as String?,
      shareTextBody: json['share_text_body'] as String?,
      categoryId: json['category_id'] as int,
      elementCustomerNumber: json['element_customer_number'] as String?,
    );

Map<String, dynamic> _$PresentationToJson(Presentation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'display_name': instance.displayName,
      'element1_hint': instance.element1Hint,
      'element2_hint': instance.element2Hint,
      'element3_hint': instance.element3Hint,
      'element1_label': instance.element1Label,
      'element2_label': instance.element2Label,
      'element3_label': instance.element3Label,
      'element1_mandatory': instance.element1Mandatory,
      'element2_mandatory': instance.element2Mandatory,
      'element3_mandatory': instance.element3Mandatory,
      'element1_display': instance.element1Display,
      'element2_display': instance.element2Display,
      'element3_display': instance.element3Display,
      'element1_readonly': instance.element1ReadOnly,
      'element2_readonly': instance.element2ReadOnly,
      'element3_readonly': instance.element3ReadOnly,
      'share_text_subject': instance.shareTextSubject,
      'share_text_body': instance.shareTextBody,
      'category_id': instance.categoryId,
      'sequence': instance.sequence,
      'element_customer_number': instance.elementCustomerNumber,
    };
