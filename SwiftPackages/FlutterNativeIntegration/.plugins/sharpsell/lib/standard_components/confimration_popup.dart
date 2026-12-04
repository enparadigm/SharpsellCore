import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ConfirmationPopup extends StatefulWidget {
  final String titleText;
  final String messageText;
  final String actionButtonText;
  final String cancelButtonText;
  final Function() onClickAction;
  final Function() onClickCancel;

  const ConfirmationPopup({
    Key? key,
    required this.titleText,
    required this.messageText,
    required this.actionButtonText,
    required this.cancelButtonText,
    required this.onClickAction,
    required this.onClickCancel,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return ConfirmationPopupState();
  }
}

class ConfirmationPopupState extends State<ConfirmationPopup> {
  bool enableButton = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Future.value(null);
      },
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Dialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12.0))),
          child: SingleChildScrollView(
            child: SizedBox(
              width: 380,
              child: Padding(
                padding: EdgeInsets.all(SmartsellSpacingConstants.spacing24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.titleText,
                      style: context.theme.textTheme.heading2Dark.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: SmartsellSpacingConstants.spacing24),
                    Text(
                      widget.messageText,
                      style: context.theme.textTheme.paragraph1Dark.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: SmartsellSpacingConstants.spacing24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: SharpsellButton(
                            label: widget.cancelButtonText,
                            hierarchy: ButtonHierarchy.text,
                            onPressed: () => {widget.onClickCancel()},
                          ),
                        ),
                        SizedBox(width: SmartsellSpacingConstants.spacing12),
                        Expanded(
                          child: SharpsellButton(
                            label: widget.actionButtonText,
                            hierarchy: ButtonHierarchy.filled,
                            onPressed: () => {widget.onClickAction()},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
