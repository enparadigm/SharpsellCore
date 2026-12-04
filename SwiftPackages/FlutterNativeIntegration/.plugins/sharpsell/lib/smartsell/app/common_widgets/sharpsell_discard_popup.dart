import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart' hide SharpsellIconButton;
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

/// A reusable dialog widget that displays a confirmation popup with customizable
/// heading, content, and action buttons.
///
/// This widget creates a styled dialog with a header section containing a title and
/// close button, a content section where custom widgets can be placed, and a footer
/// with primary and secondary action buttons.
///
/// ## Features
/// * Customizable heading with optional center alignment
/// * Custom content through the [child] parameter
/// * Two action buttons with customizable text and callbacks
/// * Built-in close button that dismisses the dialog
/// * Responsive height constraints
///
/// ## Example
/// ```dart
/// showDialog(
///   context: context,
///   builder: (context) => SharpsellDiscardPopup(
///     heading: "Unsaved Changes",
///     child: Text("Do you want to save your changes?"),
///     primaryButtonText: "Save",
///     secondaryButtonText: "Discard",
///     onClickPrimaryAction: () {
///       // Save logic here
///       Navigator.of(context).pop();
///     },
///     onClickSecondaryAction: () {
///       // Discard logic here
///     },
///   ),
/// );
/// ```
class SharpsellDiscardPopup extends StatelessWidget {
  /// The title text displayed in the header of the dialog.
  final String heading;

  /// The widget to display in the content area of the dialog.
  final Widget child;

  /// Whether to center the heading text. Defaults to `false` (left-aligned).
  final bool isCentredHeading;

  /// Text for the primary (accent) button. Defaults to 'Save'.
  final String primaryButtonText;

  /// Text for the secondary (link) button. Defaults to 'Discard'.
  final String secondaryButtonText;

  /// Callback function executed when the primary button is pressed.
  final VoidCallback? onClickPrimaryAction;

  /// Callback function executed when the secondary button is pressed.
  /// The dialog automatically closes after this callback is triggered.
  final VoidCallback onClickSecondaryAction;

  /// Callback executed when the top-right close button is pressed.
  /// When null, the dialog simply closes.
  final VoidCallback? onClose;

  /// Whether the child should be placed inside a [Flexible] widget.
  final bool isChildFlexible;

  const SharpsellDiscardPopup({
    super.key,
    required this.heading,
    required this.child,
    this.isChildFlexible = false,
    this.isCentredHeading = false,
    this.primaryButtonText = 'Save',
    this.secondaryButtonText = 'Discard',
    required this.onClickPrimaryAction,
    required this.onClickSecondaryAction,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        insetPadding: EdgeInsets.zero,
        child: Container(
          constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height - 60),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16)
                    .copyWith(left: SmartsellSpacingConstants.spacing24),
                child: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: isCentredHeading
                            ? Alignment.center
                            : Alignment.centerLeft,
                        child: Text(
                          heading,
                          style: context.theme.textTheme.heading2Dark,
                        ),
                      ),
                    ),
                    SharpsellIconButton(
                      icon: Icons.close_outlined,
                      onButtonPressed: () {
                        if (onClose != null) {
                          onClose!();
                        } else {
                          RouterCommands.pop(context);
                        }
                      },
                      isSmallerButton: true,
                    ),
                  ],
                ),
              ),
              // Divider(height: 1, color: context.theme.grey2),
              if (isChildFlexible)
                Flexible(child: getChildContainer())
              else
                getChildContainer(),
              // Divider(height: 1, color: context.theme.grey2),
              Container(
                padding: EdgeInsets.all(SmartsellSpacingConstants.spacing24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: SharpsellButton(
                        label: secondaryButtonText,
                        hierarchy: ButtonHierarchy.text,
                        onPressed: () {
                          RouterCommands.pop(context);
                          onClickSecondaryAction();
                        },
                      ),
                    ),
                    SizedBox(width: SmartsellSpacingConstants.spacing8),
                    Expanded(
                      child: SharpsellButton(
                        label: primaryButtonText,
                        hierarchy: ButtonHierarchy.filled,
                        onPressed: onClickPrimaryAction,
                      ),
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

  /// Builds the content container for the popup body.
  Padding getChildContainer() {
    return Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: SmartsellSpacingConstants.spacing24,
                    vertical: SmartsellSpacingConstants.spacing8),
                child: child,
              );
  }
}
