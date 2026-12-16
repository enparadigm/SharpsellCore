// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_presentation_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerPresentationInput _$CustomerPresentationInputFromJson(
        Map<String, dynamic> json) =>
    CustomerPresentationInput(
      presentationId: json['presentation_id'] as int?,
      presentationName: json['presentation_name'] as String?,
      inputOne: json['input_one'] as String?,
      inputTwo: json['input_two'] as String?,
    );

Map<String, dynamic> _$CustomerPresentationInputToJson(
        CustomerPresentationInput instance) =>
    <String, dynamic>{
      'presentation_id': instance.presentationId,
      'presentation_name': instance.presentationName,
      'input_one': instance.inputOne,
      'input_two': instance.inputTwo,
    };
