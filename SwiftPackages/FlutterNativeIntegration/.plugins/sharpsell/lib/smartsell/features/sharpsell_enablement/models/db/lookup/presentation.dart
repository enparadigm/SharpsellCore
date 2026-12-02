import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'presentation.g.dart';

@j.JsonSerializable()
class Presentation implements Insertable<Presentation> {
  final int id;
  final String name;
  @j.JsonKey(name: 'display_name', defaultValue: "")
  final String? displayName;
  @j.JsonKey(name: 'element1_hint')
  final String? element1Hint;
  @j.JsonKey(name: 'element2_hint')
  final String? element2Hint;
  @j.JsonKey(name: 'element3_hint')
  final String? element3Hint;
  @j.JsonKey(name: 'element1_label')
  final String? element1Label;
  @j.JsonKey(name: 'element2_label')
  final String? element2Label;
  @j.JsonKey(name: 'element3_label')
  final String? element3Label;
  @j.JsonKey(name: 'element1_mandatory')
  final int? element1Mandatory;
  @j.JsonKey(name: 'element2_mandatory')
  final int? element2Mandatory;
  @j.JsonKey(name: 'element3_mandatory')
  final int? element3Mandatory;
  @j.JsonKey(name: 'element1_display')
  final int? element1Display;
  @j.JsonKey(name: 'element2_display')
  final int? element2Display;
  @j.JsonKey(name: 'element3_display')
  final int? element3Display;
  @j.JsonKey(name: 'element1_readonly')
  final String? element1ReadOnly;
  @j.JsonKey(name: 'element2_readonly')
  final String? element2ReadOnly;
  @j.JsonKey(name: 'element3_readonly')
  final String? element3ReadOnly;
  @j.JsonKey(name: 'share_text_subject')
  final String? shareTextSubject;
  @j.JsonKey(name: 'share_text_body')
  final String? shareTextBody;
  @j.JsonKey(name: 'category_id')
  final int categoryId;
  final int sequence;
  @j.JsonKey(name: 'element_customer_number')
  final String? elementCustomerNumber;

  Presentation({
    required this.id,
    required this.name,
    required this.sequence,
    this.displayName,
    this.element1Hint,
    this.element2Hint,
    this.element3Hint,
    this.element1Label,
    this.element2Label,
    this.element3Label,
    this.element1Mandatory,
    this.element2Mandatory,
    this.element3Mandatory,
    this.element1Display,
    this.element2Display,
    this.element3Display,
    this.element1ReadOnly,
    this.element2ReadOnly,
    this.element3ReadOnly,
    this.shareTextSubject,
    this.shareTextBody,
    required this.categoryId,
    this.elementCustomerNumber,
  });

  bool _areStringsEqual(String? str1, String? str2) {
    if (str1 == null) return false;
    if (str2 == null) return false;
    if (str1.isEmpty) return false;
    if (str2.isEmpty) return false;
    return str1 == str2;
  }

  /// When both element1 and element2 match [elementCustomerNumber], prefer element2.
  bool get _isElement2CustomerNumber =>
      _areStringsEqual(element2ReadOnly, elementCustomerNumber);

  bool get _isElement1CustomerNumber =>
      _areStringsEqual(element1ReadOnly, elementCustomerNumber) &&
      !_isElement2CustomerNumber;

  InputElementInfo get textElement1 => InputElementInfo(
        hint: element1Hint ?? "",
        label: element1Label ?? "",
        mandatory: element1Mandatory ?? 0,
        display: element1Display ?? 0,
        placeHolder: element1ReadOnly ?? "",
        isMobileNumber: _isElement1CustomerNumber,
      );

  InputElementInfo get textElement2 => InputElementInfo(
        hint: element2Hint ?? "",
        label: element2Label ?? "",
        mandatory: element2Mandatory ?? 0,
        display: element2Display ?? 0,
        placeHolder: element2ReadOnly ?? "",
        isMobileNumber: _isElement2CustomerNumber,
      );

  InputElementInfo get imageElement => InputElementInfo(
        hint: element3Hint ?? "",
        label: element3Label ?? "",
        mandatory: element3Mandatory ?? 0,
        display: element3Display ?? 0,
        placeHolder: element3ReadOnly ?? "",
        isMobileNumber: false,
      );

  bool get isTextElement1MobileNumber => _isElement1CustomerNumber;

  bool get isTextElement2MobileNumber => _isElement2CustomerNumber;

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupPresentationMasterCompanion(
      id: Value(id),
      name: Value(name),
      displayName: Value(displayName ?? ""),
      sequence: Value(sequence),
      element1Hint: Value(element1Hint),
      element2Hint: Value(element2Hint),
      element3Hint: Value(element3Hint),
      element1Label: Value(element1Label),
      element2Label: Value(element2Label),
      element3Label: Value(element3Label),
      element1Mandatory: Value(element1Mandatory),
      element2Mandatory: Value(element2Mandatory),
      element3Mandatory: Value(element3Mandatory),
      element1Display: Value(element1Display),
      element2Display: Value(element2Display),
      element3Display: Value(element3Display),
      element1ReadOnly: Value(element1ReadOnly),
      element2ReadOnly: Value(element2ReadOnly),
      element3ReadOnly: Value(element3ReadOnly),
      shareTextBody: Value(shareTextBody),
      shareTextSubject: Value(shareTextSubject),
      categoryId: Value(categoryId),
      elementCustomerNumber: Value(elementCustomerNumber),
    ).toColumns(nullToAbsent);
  }

  factory Presentation.fromJson(Map<String, dynamic> json) =>
      _$PresentationFromJson(json);

  Map<String, dynamic> toJson() => _$PresentationToJson(this);
}

class InputElementInfo {
  final String hint;
  final String label;
  final int mandatory;
  final int display;
  final String placeHolder;
  final bool isMobileNumber;

  InputElementInfo({
    required this.hint,
    required this.label,
    required this.mandatory,
    required this.display,
    required this.placeHolder,
    required this.isMobileNumber,
  });

  bool get shouldShow => display == 1 && label.isNotEmpty;

  bool get isMandatory => mandatory == 1;
}
