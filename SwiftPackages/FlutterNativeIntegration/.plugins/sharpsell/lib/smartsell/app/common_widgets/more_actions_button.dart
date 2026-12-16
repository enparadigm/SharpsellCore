import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/menu_actions.dart';

/// A reusable widget that displays a "More actions" button with a menu.
///
/// This widget only renders when [options.length > 1]. If there is only one
/// or zero options, it returns [SizedBox.shrink()] to maintain the existing
/// behavior where single menu options are handled by other button configurations.
class MoreActionsButton extends StatelessWidget {
  /// List of menu options to display when the button is tapped.
  final List<MenuOption> options;

  /// The text to display on the button.
  final String text;

  /// The icon to display before the text.
  final IconData? prefixIcon;

  /// The icon to display after the text.
  final IconData? suffixIcon;

  /// The build context required for showing the menu.
  final BuildContext context;

  const MoreActionsButton({
    Key? key,
    required this.options,
    required this.context,
    this.text = 'More actions',
    this.prefixIcon = Icons.more_vert_outlined,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Only show the button when there are more than one options
    if (options.length <= 1) {
      return const SizedBox.shrink();
    }

    return SharpsellButton(
      label: text,
      hierarchy: ButtonHierarchy.deprecatedFilled,
      leftIcon: prefixIcon == null ? null : Icon(prefixIcon!),
      rightIcon: suffixIcon == null ? null : Icon(suffixIcon!),
      onPressed: () {
        MenuActions.show(
          context: this.context,
          options: options,
        );
      },
    );
  }
}

/// Helper class for creating "More actions" button configurations.
///
/// This class provides static methods for creating button configurations
/// that display a menu with multiple options. Following the codebase pattern
/// of using classes with static methods for utility functions (similar to
/// [MenuActions] and [NumberHelpers]).
class MoreActionsButtonHelper {
  /// Private constructor to prevent instantiation.
  MoreActionsButtonHelper._();

  /// Returns a button configuration map for the "More actions" button.
  ///
  /// This helper method is used for backward compatibility with code that
  /// expects a Map-based button configuration. It returns `null` if
  /// [options.length <= 1] to maintain the existing behavior where single menu
  /// options are handled by other button configurations.
  ///
  /// Parameters:
  ///   [options] - List of menu options to display when the button is tapped.
  ///   [context] - The build context required for showing the menu.
  ///   [text] - The text to display on the button (default: "More actions").
  ///   [prefixIcon] - The icon to display before the text (default: [Icons.more_vert_outlined]).
  ///   [suffixIcon] - The icon to display after the text (default: null).
  ///
  /// Returns:
  ///   A [Map<String, dynamic>?] containing the button configuration, or `null`
  ///   if [options.length <= 1].
  ///
  /// Note: This method does not cause memory leaks as it:
  /// - Uses static methods (no instance state)
  /// - Takes BuildContext as a parameter and uses it immediately
  /// - Does not store any references that would prevent garbage collection
  static Map<String, dynamic>? getButtonConfig({
    required List<MenuOption> options,
    required BuildContext context,
    String text = 'More actions',
    IconData? prefixIcon = Icons.more_vert_outlined,
    IconData? suffixIcon,
  }) {
    // Only return configuration when there are more than one options
    if (options.length <= 1) {
      return null;
    }

    return {
      'text': text,
      'prefixIcon': prefixIcon,
      'suffixIcon': suffixIcon,
      'onPressed': () {
        MenuActions.show(
          context: context,
          options: options,
        );
      },
    };
  }
}


