// Flutter imports:
// Package imports:
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_dropdown_button2/dropdown_button2.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SharpsellDropdown extends StatefulWidget {
  final List<DropDownValueModel> dropDownList;
  String? hintText;
  String? initialValue;
  String dropDownTitle;
  bool isSearchEnabled;
  bool isEnabled;
  Widget? prefixIcon;
  FocusNode? focusNode;
  Function(dynamic value) onChanged;
  Function()? onDropdownStateChanged;

  final FormFieldValidator<String>? validator;

  SharpsellDropdown({
    super.key,
    required this.dropDownList,
    required this.onChanged,
    this.dropDownTitle = 'Select Item',
    this.isSearchEnabled = true,
    this.hintText,
    this.initialValue,
    this.validator,
    this.isEnabled = true,
    this.prefixIcon,
    this.focusNode,
    this.onDropdownStateChanged,
  });

  @override
  State<StatefulWidget> createState() {
    return SharpsellDropDownState();
  }
}

class SharpsellDropDownState extends State<SharpsellDropdown> {
  DropDownValueModel? selectedValue;
  final TextEditingController textEditingController = TextEditingController();
  final BorderRadius fullBorderRadius = const BorderRadius.all(Radius.circular(4));
  SharpsellDropDownState();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.initialValue != null) {
      final List<DropDownValueModel> list =
          widget.dropDownList.where((element) => element.name == widget.initialValue || element.value == widget.initialValue).toList();
      if (list.isNotEmpty) {
        selectedValue = list[0];
      }
    }
    return DropdownButtonFormField2<DropDownValueModel>(
      iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down, size: 20)),
      isExpanded: true,
      focusNode: widget.focusNode,
      validator: (value) {
        if (widget.validator != null) {
          if (value?.value is String) {
            return widget.validator!(value?.value as String);
          } else {
            return widget.validator!(value?.name);
          }
        }
        return null;
      },
      hint: Text(
        widget.dropDownTitle,
        style: TextStyle(color: Theme.of(context).hintColor),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      items: widget.dropDownList
          .map((item) => DropdownMenuItem(
                value: item,
                child: Text(item.name, style: context.theme.textTheme.heading4Dark),
              ))
          .toList(),
      selectedItemBuilder: (BuildContext context) {
        return widget.dropDownList
            .map((item) => Text(
                  item.name,
                  style: context.theme.textTheme.heading4Dark,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ))
            .toList();
      },
      value: selectedValue,
      onChanged: widget.isEnabled
          ? (value) {
              setState(() {
                selectedValue = value as DropDownValueModel;
              });
              widget.onChanged(value);
            }
          : null,
      buttonStyleData: const ButtonStyleData(height: 30, width: 200),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(borderRadius: fullBorderRadius, borderSide: BorderSide(color: context.theme.grey2)),
        focusedBorder: OutlineInputBorder(
          borderRadius: fullBorderRadius,
          borderSide: BorderSide(color: context.theme.grey2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fullBorderRadius,
          borderSide: BorderSide(color: context.theme.vermilion),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: fullBorderRadius,
          borderSide: BorderSide(color: context.theme.lightGrey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fullBorderRadius,
          borderSide: BorderSide(color: context.theme.vermilion),
        ),
        errorStyle: context.theme.textTheme.paragraph2Dark.copyWith(color: context.theme.vermilion),
        filled: true,
        hintStyle: TextStyle(color: context.theme.lightGrey),
        contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        isDense: true,
        prefixIcon: widget.prefixIcon,
        fillColor: widget.isEnabled ? Colors.white : context.theme.lightGrey,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: context.theme.lightGrey),
        ),
        maxHeight: 200,
      ),
      menuItemStyleData: const MenuItemStyleData(height: 40),
      dropdownSearchData: (widget.isSearchEnabled)
          ? DropdownSearchData(
              searchController: textEditingController,
              searchInnerWidgetHeight: 50,
              searchInnerWidget: Container(
                height: 50,
                padding: const EdgeInsets.only(
                  top: 8,
                  bottom: 4,
                  right: 8,
                  left: 8,
                ),
                child: TextFormField(
                  expands: true,
                  maxLines: null,
                  controller: textEditingController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, size: 20, color: context.theme.brandPrimaryLight,),
                    isDense: true,
                    contentPadding: EdgeInsets.all(SmartsellSpacingConstants.spacing8),
                    hintText: widget.hintText,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              searchMatchFn: (item, searchValue) {
                return (item.value!.name.toString().toLowerCase().contains(searchValue.toLowerCase()));
              },
            )
          : null,
      //This to clear the search value when you close the menu
      onMenuStateChange: (isOpen) {
        if (!isOpen) textEditingController.clear();
        if (widget.onDropdownStateChanged != null) widget.onDropdownStateChanged!();
      },
    );
  }
}

class DropDownValueModel extends Equatable {
  final String name;
  final dynamic value;

  ///as of now only added for multiselection dropdown
  final String? toolTipMsg;

  const DropDownValueModel({required this.name, required this.value, this.toolTipMsg});

  factory DropDownValueModel.fromJson(Map<String, dynamic> json) => DropDownValueModel(
        name: json["name"] as String,
        value: json["value"],
        toolTipMsg: json["toolTipMsg"] as String?,
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "value": value,
        "toolTipMsg": toolTipMsg,
      };

  @override
  List<Object> get props => [name, value as String];
}
