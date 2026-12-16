import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart' hide SharpsellIconButton;
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class PopupWidget extends StatelessWidget {
  final String heading;
  final Widget child;
  final Widget? actions;
  final bool isCentredHeading;
  final bool showCloseButton;

  const PopupWidget({
    super.key,
    required this.heading,
    required this.child,
    this.actions,
    this.isCentredHeading = false,
    this.showCloseButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        insetPadding: EdgeInsets.zero,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height - 60),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(
                  SmartsellSpacingConstants.spacing16,
                ).copyWith(left: SmartsellSpacingConstants.spacing24),
                child: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: isCentredHeading ? Alignment.center : Alignment.centerLeft,
                        child: Text(
                          heading,
                          style: context.theme.textTheme.heading2Dark,
                        ),
                      ),
                    ),
                    if(showCloseButton) SharpsellIconButton(
                      icon: Icons.close_outlined,
                      onButtonPressed: () {
                        RouterCommands.pop(context);
                      },
                      isSmallerButton: true,
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: context.theme.grey2),
              child,
              Divider(height: 1, color: context.theme.grey2),
              Container(
                padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
                child: actions ?? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (context.getBreakPoint == BreakPoint.mobile)
                      Expanded(
                        child: SharpsellButton(
                          label: 'Okay',
                          hierarchy: ButtonHierarchy.filled,
                          onPressed: () {
                            RouterCommands.pop(context);
                          },
                        ),
                      )
                    else
                      SharpsellButton(
                        label: 'Okay',
                        hierarchy: ButtonHierarchy.filled,
                        onPressed: () {
                          RouterCommands.pop(context);
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
