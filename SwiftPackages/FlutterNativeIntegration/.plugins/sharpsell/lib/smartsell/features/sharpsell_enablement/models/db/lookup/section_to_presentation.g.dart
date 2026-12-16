// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_to_presentation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SectionToPresentation _$SectionToPresentationFromJson(
        Map<String, dynamic> json) =>
    SectionToPresentation(
      presentationId: json['presentation_id'] as int,
      sectionId: json['section_id'] as int,
      defaultPosition: json['default_position'] as int,
      mandatory: json['mandatory'] as int,
      selectedByDefault: json['selected_by_default'] as int,
      positionFixed: json['position_fixed'] as int,
    );

Map<String, dynamic> _$SectionToPresentationToJson(
        SectionToPresentation instance) =>
    <String, dynamic>{
      'presentation_id': instance.presentationId,
      'section_id': instance.sectionId,
      'default_position': instance.defaultPosition,
      'mandatory': instance.mandatory,
      'selected_by_default': instance.selectedByDefault,
      'position_fixed': instance.positionFixed,
    };
