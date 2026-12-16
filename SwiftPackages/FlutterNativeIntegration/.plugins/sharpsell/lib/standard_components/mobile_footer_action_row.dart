import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

/// A standardized footer component for mobile screens with action buttons
///
/// This component displays a fixed footer at the bottom of the screen
/// with customizable content or a default button configuration.
///
/// Example with custom child:
/// ```dart
/// MobileFooterActionRow(
///   child: Row(
///     children: [
///       Expanded(child: SharpsellButton(...)),
///       SizedBox(width: 8),
///       Expanded(child: SharpsellButton(...)),
///     ],
///   ),
/// )
/// ```
///
/// Example with default button:
/// ```dart
/// MobileFooterActionRow(
///   buttonText: 'Add new lead',
///   buttonIcon: Icons.add_circle_outline,
///   onPressed: () => print('Button pressed'),
/// )
/// ```
class MobileFooterActionRow extends StatelessWidget {
  /// Custom child widget (takes precedence over button properties)
  final Widget? child;


  const MobileFooterActionRow({
    super.key,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.white,
        border: Border(
          top: BorderSide(
            color: context.theme.lightGrey,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: context.theme.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding:EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing16,
                vertical: SmartsellSpacingConstants.spacing12,
              ),
          child: child,
        ),
      ),
    );
  }
}
