import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/common_validation_error_response.dart';

part 'content_url_response.g.dart';

@JsonSerializable()
class ContentUrlResponse extends CommonValidationErrorResponse{

  @JsonKey(name: 'short_url')
  final String? shortUrl;

  ContentUrlResponse({
    this.shortUrl,
  });

  factory ContentUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$ContentUrlResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ContentUrlResponseToJson(this);
}
