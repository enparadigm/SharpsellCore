// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_templates_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShareTemplatesResponse _$ShareTemplatesResponseFromJson(Map<String, dynamic> json) =>
    ShareTemplatesResponse(
      data: json['data'] == null
          ? null
          : ShareTemplatesData.fromJson(json['data'] as Map<String, dynamic>),
    )
      ..isSuccess = json['success'] as bool? ?? true
      ..message = json['message'] as String?
      ..detail = json['detail'] as String?
      ..errorCode = (json['error_code'] as num?)?.toInt()
      ..errorData = json['error_data'] == null
          ? null
          : ErrorData.fromJson(json['error_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ShareTemplatesResponseToJson(ShareTemplatesResponse instance) =>
    <String, dynamic>{
      'success': instance.isSuccess,
      if (instance.message case final value?) 'message': value,
      if (instance.detail case final value?) 'detail': value,
      if (instance.errorCode case final value?) 'error_code': value,
      if (instance.errorData?.toJson() case final value?) 'error_data': value,
      if (instance.data?.toJson() case final value?) 'data': value,
    };

ShareTemplatesData _$ShareTemplatesDataFromJson(Map<String, dynamic> json) => ShareTemplatesData(
      blocked: json['blocked'] as bool? ?? false,
      reasonCode: json['reason_code'] as String?,
      templates: (json['templates'] as List<dynamic>?)
              ?.map((e) => ShareTemplateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      count: (json['count'] as num?)?.toInt() ?? 0,
      hasFallback: json['has_fallback'] as bool? ?? false,
    );

Map<String, dynamic> _$ShareTemplatesDataToJson(ShareTemplatesData instance) => <String, dynamic>{
      'blocked': instance.blocked,
      if (instance.reasonCode case final value?) 'reason_code': value,
      'templates': instance.templates.map((e) => e.toJson()).toList(),
      'count': instance.count,
      'has_fallback': instance.hasFallback,
    };

ShareTemplateDto _$ShareTemplateDtoFromJson(Map<String, dynamic> json) => ShareTemplateDto(
      templateId: json['template_id'] as String?,
      templateName: json['template_name'] as String?,
      category: json['category'] as String?,
      language: json['language'] as String?,
      contentType: json['content_type'] as String?,
      isDefaultTemplate: _boolFromJson(json['is_default']),
      isConsentTemplate: _boolFromJson(json['is_consent_template']),
      components: _componentsFromJson(json['components']),
    );

Map<String, dynamic> _$ShareTemplateDtoToJson(ShareTemplateDto instance) => <String, dynamic>{
      if (instance.templateId case final value?) 'template_id': value,
      if (instance.templateName case final value?) 'template_name': value,
      if (instance.category case final value?) 'category': value,
      if (instance.language case final value?) 'language': value,
      if (instance.contentType case final value?) 'content_type': value,
      'is_default': instance.isDefaultTemplate,
      'is_consent_template': instance.isConsentTemplate,
      'components': instance.components.map((e) => e.toJson()).toList(),
    };

ShareTemplateComponentDto _$ShareTemplateComponentDtoFromJson(Map<String, dynamic> json) =>
    ShareTemplateComponentDto(
      type: json['type'] as String?,
      text: json['text'] as String?,
      format: json['format'] as String?,
      buttons: _buttonsFromJson(json['buttons']),
    );

Map<String, dynamic> _$ShareTemplateComponentDtoToJson(ShareTemplateComponentDto instance) =>
    <String, dynamic>{
      if (instance.type case final value?) 'type': value,
      if (instance.text case final value?) 'text': value,
      if (instance.format case final value?) 'format': value,
      'buttons': instance.buttons.map((e) => e.toJson()).toList(),
    };

ShareTemplateButtonDto _$ShareTemplateButtonDtoFromJson(Map<String, dynamic> json) =>
    ShareTemplateButtonDto(
      type: json['type'] as String?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$ShareTemplateButtonDtoToJson(ShareTemplateButtonDto instance) =>
    <String, dynamic>{
      if (instance.type case final value?) 'type': value,
      if (instance.text case final value?) 'text': value,
    };
