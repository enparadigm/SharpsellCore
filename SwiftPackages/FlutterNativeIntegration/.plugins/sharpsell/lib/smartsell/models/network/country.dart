import 'package:json_annotation/json_annotation.dart';

part 'country.g.dart';

@JsonSerializable()
class Country {
  final int id;
  @JsonKey(name: "short_name")
  final String shortName;
  final String name;
  final String code;
  final int status;
  final int min;
  final int max;

  Country({
    required this.id,
    required this.shortName,
    required this.name,
    required this.code,
    required this.status,
    required this.min,
    required this.max,
  });

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  Map<String, dynamic> toJson() => _$CountryToJson(this);
}
