import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';

class LoginDisclaimerDialog extends StatelessWidget {
  final VoidCallback onAgree;
  final String text;

  const LoginDisclaimerDialog({Key? key, required this.text, required this.onAgree}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: PrimaryPopup(
        child: Dialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          insetPadding: EdgeInsets.all(SmartsellSpacingConstants.spacing24),
          child: Container(
            padding: EdgeInsets.all(SmartsellSpacingConstants.spacing24),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: SmartsellSpacingConstants.spacing24,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      text,
                      style: context.theme.textTheme.heading4Dark.copyWith(color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing16),
                      child: SharpsellButton(
                        label: "I Agree",
                        hierarchy: ButtonHierarchy.filled,
                        size: ButtonSize.small,
                        onPressed: () {
                          onAgree();
                          RouterCommands.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
