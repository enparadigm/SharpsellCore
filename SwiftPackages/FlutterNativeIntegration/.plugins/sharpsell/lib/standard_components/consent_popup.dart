import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';

class ConsentPopup extends StatelessWidget {
  final List<String> consentMessages;
  final VoidCallback onAgree;
  final VoidCallback onDisagree;

  const ConsentPopup({
    required this.consentMessages,
    required this.onAgree,
    required this.onDisagree,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        insetPadding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: SharpsellDynamicSheet(
          isForDialog: true,
          // ConsentGate already pops with true/false. Let the sheet auto-pop
          // and it would pop the plugin screen underneath.
          shouldPopOnAction: false,
          isDividedEnabled: false,
          headerSettings: ModalHeaderSettings(
            heading: 'Data Collection Notice',
            alignment: CrossAxisAlignment.center,
            showCloseButton: false,
          ),
          footerSettings: ModalFooterSettings(
            linkButton: SharpsellButtonSettings(
              text: 'I disagree',
              onTap: onDisagree,
            ),
            accentButton: SharpsellButtonSettings(
              text: 'I agree',
              onTap: onAgree,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: consentMessages
                  .map(
                    (message) => Padding(
                      padding: EdgeInsets.only(
                        bottom: SmartsellSpacingConstants.spacing16,
                      ),
                      child: Text(
                        message,
                        style: context.theme.textTheme.paragraph1Dark,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}
