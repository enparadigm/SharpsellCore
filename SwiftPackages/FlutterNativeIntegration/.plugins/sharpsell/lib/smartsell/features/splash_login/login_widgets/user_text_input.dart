import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

enum UserInputType { phone, email, text, password }

class UserTextInput extends StatefulWidget {
  final UserInputType inputType;
  final Function(String value) onChanged;
  final Function(String value) onSubmitted;
  final Country? country;
  final String? value;
  final String? hintText;
  final Widget? suffixIconWidget;
  final bool? obscureText;
  final FocusNode? focusNode;
  final bool autoFocus;

  const UserTextInput({
    Key? key,
    required this.inputType,
    required this.onChanged,
    required this.onSubmitted,
    this.country,
    this.hintText,
    this.value,
    this.suffixIconWidget,
    this.obscureText,
    this.focusNode,
    this.autoFocus = false,
  }) : super(key: key);

  @override
  State<UserTextInput> createState() => _UserTextInputState();
}

class _UserTextInputState extends State<UserTextInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value ?? "");
  }

  @override
  void dispose() {
    _controller.dispose();
    widget.focusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: SmartsellSpacingConstants.spacing8,
        horizontal: SmartsellSpacingConstants.spacing8,
      ),
      child: TextField(
        cursorColor: context.theme.black,
        textAlign: TextAlign.center,
        controller: _controller,
        focusNode: widget.focusNode,
        autofocus: widget.autoFocus,
        style: context.theme.textTheme.secondaryStyle.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: context.theme.unNamedColor2Deprecated,
        ),
        decoration: InputDecoration(
          counterText: "",
          isDense: true,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: context.theme.black),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: context.theme.brandPrimaryLight),
          ),
          hintText: widget.hintText,
          hintStyle: context.theme.textTheme.paragraph1Dark
              .copyWith(fontWeight: FontWeight.w400, color: context.theme.grey),
          suffix: Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants.spacing8,
            ),
            child: widget.suffixIconWidget,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: SmartsellSpacingConstants.spacing12,
            vertical: SmartsellSpacingConstants.spacing8,
          ),
        ),
        keyboardType: _getKeyboardType(widget.inputType),
        inputFormatters: widget.inputType == UserInputType.phone
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
        obscureText:
            widget.obscureText ?? widget.inputType == UserInputType.password,
        enableSuggestions: widget.inputType != UserInputType.password,
        autocorrect: widget.inputType != UserInputType.password,
        maxLength: widget.country?.max,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
      ),
    );
  }

  TextInputType _getKeyboardType(UserInputType inputType) {
    switch (inputType) {
      case UserInputType.phone:
        return TextInputType.phone;
      case UserInputType.email:
        return TextInputType.emailAddress;
      case UserInputType.password:
        return TextInputType.visiblePassword;
      case UserInputType.text:
        return TextInputType.text;
      default:
        return TextInputType.text;
    }
  }
}
