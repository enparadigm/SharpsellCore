import 'dart:collection';
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

part 'user_signature.g.dart';

@JsonSerializable()
class UserSignature {
  // during logout, signature is persisted in shared pref
  // when a user logout and logs back in again
  // userId is checked to verify if the old signature data needs to be used
  final String userId;

  // this field can have local file name
  // or an s3 url
  final String? profilePicFileName;
  @JsonKey(fromJson: _signatureMapFieldFromJson)
  final LinkedHashMap<String, MetaRule> signatureFieldMap;

  UserSignature({
    required this.userId,
    this.profilePicFileName,
    required this.signatureFieldMap,
  });

  UserSignature.empty()
      : this(
          userId: "-1",
          profilePicFileName: "",
          signatureFieldMap: LinkedHashMap.from({}),
        );

  UserSignature copyWithProfilePicFileName({
    required String profilePicFileName,
  }) {
    return UserSignature(
      userId: userId,
      signatureFieldMap: signatureFieldMap,
      profilePicFileName: profilePicFileName,
    );
  }

  UserSignature copyWithNewSignatureMap({
    required LinkedHashMap<String, MetaRule> map,
  }) {
    return UserSignature(
      userId: userId,
      signatureFieldMap: map,
      profilePicFileName: profilePicFileName,
    );
  }

  String getFormattedSignature({String emptyValue = ""}) {
    final String signatureFormat = SharpsellPreference().getSmartsellConfigsData()?.signature ?? "";
    return replaceSignaturePlaceHolders(
      signatureFormat,
      emptyValue: emptyValue,
    );
  }

  String replaceSignaturePlaceHolders(
    String inputString, {
    String emptyValue = "",
  }) {
    String inputString0 = inputString;
    for (final element in signatureFieldMap.entries) {
      final String placeHolder = element.key;
      final MetaRule field = element.value;
      final replacementText = (field.defaultValue ?? "").isEmpty ? emptyValue : field.defaultValue ?? "";
      inputString0 = inputString0.replaceAll(placeHolder, replacementText);
    }
    return inputString0;
  }

  String getEditedName() {
    if (signatureFieldMap.isNotEmpty) {
      final String? firstName = signatureFieldMap["#first_name#"]?.defaultValue;
      final String? lastName = signatureFieldMap["#last_name#"]?.defaultValue;
      return "${firstName ?? ""} ${lastName ?? ""}";
    }
    return "";
  }

  factory UserSignature.fromJson(Map<String, dynamic> json) => _$UserSignatureFromJson(json);

  Map<String, dynamic> toJson() => _$UserSignatureToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory UserSignature.fromString(String signature) => UserSignature.fromJson(json.decode(signature) as Map<String, dynamic>);

  static LinkedHashMap<String, MetaRule> _signatureMapFieldFromJson(
    Map<String, dynamic> json,
  ) {
    return LinkedHashMap.from(json.map((key, value) {
      return MapEntry(
        key,
        MetaRule.fromJson(value as Map<String, dynamic>),
      );
    }),);
  }
}
