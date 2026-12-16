import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';

class PosterEditableText extends StatefulWidget {
  final bool onlyForPersonalisation;
  final VoidCallback hidePosterElements;
  final bool showDialog;
  final bool isEditingEnabled;
  final VoidCallback onPersonalise;
  final PosterTextElement textElement;
  final double heightMultiplier;
  final double widthMultiplier;

  const PosterEditableText({
    Key? key,
    required this.widthMultiplier,
    required this.heightMultiplier,
    required this.isEditingEnabled,
    required this.textElement,
    required this.onlyForPersonalisation,
    required this.hidePosterElements,
    required this.onPersonalise,
    required this.showDialog,
  }) : super(key: key);

  double get fontSize => widthMultiplier * textElement.fontSize;

  double get topMargin => heightMultiplier * textElement.topMargin;

  double get leftMargin => widthMultiplier * textElement.leftMargin;

  double get rightMargin => widthMultiplier * textElement.rightMargin;

  @override
  _PosterEditableTextState createState() => _PosterEditableTextState();
}

class _PosterEditableTextState extends State<PosterEditableText> {
  TextEditingController controller = TextEditingController();
  String enteredTextBeforeCancel = "";
  ValueNotifier<String> enteredText = ValueNotifier("");

  @override
  void initState() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (widget.showDialog) {
        _editValue();
      }
    });
    super.initState();
  }

  void _editValue() {
    if (widget.isEditingEnabled) {
      controller.text = enteredText.value;
      enteredTextBeforeCancel = enteredText.value;
      showDialog<String>(
        useRootNavigator: false,
        context: context,
        barrierDismissible: false,
        // dialog is dismissible with a tap on the barrier
        builder: (BuildContext context) {
          return WillPopScope(
            onWillPop: () async {
              return false;
            },
            child: AlertDialog(
              title: const Text('Enter Name'),
              content: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      autofocus: true,
                      controller: controller,
                      onChanged: (text) {
                        enteredText.value = text;
                      },
                      decoration: InputDecoration(
                        hintText: 'You can add text here',
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: context.theme.black),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: context.theme.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                SharpsellButton(
                  label: 'Cancel',
                  hierarchy: ButtonHierarchy.grey,
                  onPressed: () {
                    // if (widget.onlyForPersonalisation) {
                    //   RouterCommands.pop(context);
                    // } else {
                    //   widget.hidePosterElements();
                    // }
                    setState(() {
                      enteredText.value = enteredTextBeforeCancel;
                    });
                    RouterCommands.pop(context);
                  },
                ),
                ValueListenableBuilder<String>(
                  valueListenable: enteredText,
                  builder: (_, text, __) {
                    final bool hasText = controller.text.isNotEmpty;
                    return SharpsellButton(
                      label: 'OK',
                      hierarchy: ButtonHierarchy.text,
                      state: hasText ? ButtonState.default_ : ButtonState.disabled,
                      onPressed: hasText
                          ? () {
                              setState(() {
                                enteredText.value = controller.text;
                              });
                              widget.onPersonalise();
                              RouterCommands.pop(context);
                            }
                          : null,
                    );
                  },
                ),
              ],
            ),
          );
        },
      );

      if (enteredText.value.isEmpty) {
        controller.text = widget.textElement.defaultValue;
      } else {
        controller.text = enteredText.value;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.topMargin,
      left: widget.leftMargin,
      right: widget.rightMargin,
      child: InkWell(
        onTap: _editValue,
        child: Container(
          padding: EdgeInsets.all(widget.widthMultiplier * 4),
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: widget.isEditingEnabled ? context.theme.fullBlack : context.theme.transparent, width: 2)),
            color: widget.isEditingEnabled ? context.theme.white.withOpacity(0.2) : context.theme.transparent,
          ),
          child: Text(
            (widget.textElement.onByDefault == 1 && enteredText.value.isEmpty)
                ? widget.textElement.defaultValue
                : enteredText.value.isEmpty
                ? "You can add text here"
                : enteredText.value,
            textAlign: widget.textElement.textAlign,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontFamily: widget.textElement.fontFamily,
              color: (widget.textElement.onByDefault == 1 && enteredText.value.isEmpty)
                  ? widget.textElement.color
                  : enteredText.value.isEmpty
                  ? context.theme.darkGrey
                  : widget.textElement.color,
            ),
          ),
        ),
      ),
    );
  }
}
