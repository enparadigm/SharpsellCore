// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_to_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageToSection _$PageToSectionFromJson(Map<String, dynamic> json) =>
    PageToSection(
      pageId: json['page_id'] as int,
      sectionId: json['section_id'] as int,
      positionInSection: json['position_in_section'] as int,
    );

Map<String, dynamic> _$PageToSectionToJson(PageToSection instance) =>
    <String, dynamic>{
      'page_id': instance.pageId,
      'section_id': instance.sectionId,
      'position_in_section': instance.positionInSection,
    };
