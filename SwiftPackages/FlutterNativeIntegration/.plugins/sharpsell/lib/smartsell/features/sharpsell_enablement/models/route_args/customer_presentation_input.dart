import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'customer_presentation_input.g.dart';

@JsonSerializable()
class CustomerPresentationInput {
  @JsonKey(name: "presentation_id")
  final int? presentationId;
  @JsonKey(name: "presentation_name")
  final String? presentationName;
  @JsonKey(name: "input_one")
  final String? inputOne;
  @JsonKey(name: "input_two")
  final String? inputTwo;

  CustomerPresentationInput({
    this.presentationId,
    this.presentationName,
    this.inputOne,
    this.inputTwo,
  });

  factory CustomerPresentationInput.fromJson(Map<String, dynamic> json) =>
      _$CustomerPresentationInputFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerPresentationInputToJson(this);

  factory CustomerPresentationInput.fromString(String dvcResponse) =>
      CustomerPresentationInput.fromJson(
        json.decode(dvcResponse) as Map<String, dynamic>,
      );

  CustomerPresentationInput copyWith({
    int? presentationId,
    String? presentationName,
    String? inputOne,
    String? inputTwo,
  }) {
    return CustomerPresentationInput(
      presentationId: presentationId ?? this.presentationId,
      presentationName: presentationName ?? this.presentationName,
      inputOne: inputOne ?? this.inputOne,
      inputTwo: inputTwo ?? this.inputTwo,
    );
  }
}
