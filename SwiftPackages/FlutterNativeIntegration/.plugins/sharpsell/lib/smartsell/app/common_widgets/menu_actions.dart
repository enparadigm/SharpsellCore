import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

// This MenuActions button will only work on primary button
class MenuActions {
  static Future<void> show({
    required BuildContext context,
    required List<MenuOption> options,
    double itemHeight = 50,
    bool shouldPositionMenuAbove = false,
    // if this flag is true, then wrap the parent with a builder and pass its context.
    bool shouldPositionMenuDynamically = false,
    double? menuWidth,
    /// When non-null, overrides the computed menu position (both dx and dy).
    /// Use this to position the menu at a specific screen location instead of
    /// the preset logic (e.g. relative to button or fallback positions).
    Offset? offsetOverride,
  }) async {
    final hasTrailingIconButton =
        options.any((option) => option.showTrailingIconButton);
    final trailingIconButtonWidth = hasTrailingIconButton ? 52.0 : 0.0;

    // Try to find the button position using the current context
    final RenderBox? currentBox = context.findRenderObject() as RenderBox?;
    final RenderBox? overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    final screenSize = MediaQuery.of(context).size;

    /// Use dynamic anchor-based positioning only when explicitly enabled.
    /// `shouldPositionMenuAbove` also implies dynamic mode.
    final bool useDynamicLayout =
        shouldPositionMenuDynamically || shouldPositionMenuAbove;

    // Try to position menu relative to the current element

    Offset? menuOffset;
    double? parentWidgetWidth;
    if (currentBox != null && overlay != null) {
      final Offset? currentOffset =
          currentBox.localToGlobal(Offset.zero, ancestor: overlay);
      parentWidgetWidth = currentBox.size.width;

      if (currentOffset != null) {
        if (useDynamicLayout) {
          // Dynamic calculation — position menu relative to button
          final Size buttonSize = currentBox.size;
          final bottomPadding = MediaQuery.of(context).padding.bottom;
          final estimatedMenuHeight = itemHeight * options.length;
          const menuGap = 8.0; // Gap between button and menu

          // Determine if menu should appear above or below the button
          final spaceBelow = screenSize.height -
              currentOffset.dy -
              buttonSize.height -
              bottomPadding;
          final spaceAbove = currentOffset.dy;
          final showAbove =
              spaceBelow < estimatedMenuHeight && spaceAbove > spaceBelow;

          // Calculate menu position dynamically
          double menuTop;
          if (showAbove || shouldPositionMenuAbove) {
            menuTop = currentOffset.dy - estimatedMenuHeight - menuGap;
          } else {
            menuTop = currentOffset.dy + buttonSize.height + menuGap;
          }

          menuOffset = Offset(
            currentOffset.dx,
            menuTop,
          );
        } else {
          if (context.getBreakPoint == BreakPoint.mobile) {
            // Position above the bottom buttons area
            // Calculate position from bottom of screen
            final bottomPadding = MediaQuery.of(context).padding.bottom;
            const buttonAreaHeight = 80.0; // Approximate height of button area
            final menuHeight = 50 * (options.length); // Approximate height of menu

            menuOffset = Offset(
              screenSize.width / 2 - 100, // Center horizontally, adjust width as needed
              screenSize.height -
                  bottomPadding -
                  buttonAreaHeight -
                  menuHeight -
                  50, // Above buttons with gap
            );
          } else {
            // For web/desktop, position below the "More actions" button
            // The button is typically in the top-right area of the content
            const buttonTopPosition = 80.0; // Approximate Y position of the button
            const buttonHeight = 40.0; // Approximate height of the button
            const menuGap = 10.0; // Gap between button and menu

            menuOffset = Offset(
              screenSize.width - 400, // Position to the right, adjust as needed
              buttonTopPosition + buttonHeight + menuGap, // Below the button
            );
          }
        }
      }
    }

    // Fallback positioning if we couldn't get the button position
    if (menuOffset == null) {
      if (context.getBreakPoint == BreakPoint.mobile) {
        // Fallback: position above bottom buttons
        final bottomPadding = MediaQuery.of(context).padding.bottom;
        const buttonAreaHeight = 80.0;
        const menuHeight = 150.0;

        menuOffset = Offset(
          screenSize.width / 2 - 100,
          screenSize.height -
              bottomPadding -
              buttonAreaHeight -
              menuHeight -
              50,
        );
      } else {
        // Fallback: position below top-right area with right alignment
        const estimatedMenuWidth = 200.0;
        menuOffset = Offset(
          screenSize.width - estimatedMenuWidth - 20, // 20px from right edge
          130,
        );
      }
    }

    /// Use caller-provided offset when set; otherwise keep computed preset.
    if (offsetOverride != null) {
      menuOffset = offsetOverride;
    }

    // Dynamic width/edge calculations are only applied in dynamic layout mode.
    double menuLeft = menuOffset.dx;
    double menuRight = menuOffset.dx;
    final bool hasMenuWidthOverride = menuWidth != null && menuWidth > 0;
    double finalMenuWidth = hasMenuWidthOverride
        ? menuWidth
        : (context.getBreakPoint == BreakPoint.mobile ? double.infinity : 0);
    final estimatedMenuHeight = itemHeight * options.length;

    if (useDynamicLayout) {
      if (!hasMenuWidthOverride &&
          parentWidgetWidth != null &&
          parentWidgetWidth > 0) {
        finalMenuWidth = parentWidgetWidth;
      } else if (!hasMenuWidthOverride) {
        const defaultMenuWidth = 200.0;
        finalMenuWidth = defaultMenuWidth;
      }
      if (finalMenuWidth != double.infinity) {
        finalMenuWidth += trailingIconButtonWidth;
      }
      menuRight = menuLeft + finalMenuWidth;

      if (finalMenuWidth != double.infinity) {
        if (menuRight > screenSize.width) {
          menuRight = screenSize.width - 20;
          menuLeft = menuRight - finalMenuWidth;
        }
        if (menuLeft < 0) {
          menuLeft = 20;
          menuRight = menuLeft + finalMenuWidth;
        }
      }
    }
    // In static mode, still honor explicit width override with provided offset.
    if (!useDynamicLayout && hasMenuWidthOverride) {
      finalMenuWidth += trailingIconButtonWidth;
      menuRight = menuLeft + finalMenuWidth;
    }

    final selected = await showMenu<MenuOption>(
      context: context,
      position: RelativeRect.fromLTRB(
        menuLeft,
        menuOffset.dy,
        menuRight,
        menuOffset.dy + estimatedMenuHeight,
      ),
      constraints: BoxConstraints(
        minWidth: finalMenuWidth,
        maxWidth: (useDynamicLayout || hasMenuWidthOverride)
            ? finalMenuWidth
            : double.infinity,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(color: context.theme.lightGrey),
      ),
      shadowColor: context.theme.black.withOpacity(0.2),
      items: options.map((option) {
        final hasLeadingIcon = option.icon != null || option.iconUrl != null;
        return PopupMenuItem<MenuOption>(
          value: option,
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: SmartsellSpacingConstants.spacing8,
            ),
            child: Row(
              children: [
                if (hasLeadingIcon) ...[
                  _MenuOptionIcon(
                    option: option,
                    color: option.isEnabled
                        ? context.theme.black
                        : context.theme.grey3,
                  ),
                  SizedBox(width: SmartsellSpacingConstants.spacing8),
                ],
                Expanded(
                  child: Text(
                    option.label,
                    style: context.theme.textTheme.paragraph2Dark.copyWith(
                      color: option.isEnabled
                          ? context.theme.black
                          : context.theme.grey3,
                    ),
                  ),
                ),
                if (option.showTrailingIconButton) ...[
                  SizedBox(width: SmartsellSpacingConstants.spacing8),
                  SharpsellIconButton(
                    hierarchy: IconButtonHierarchy.square,
                    onPressed: (option.isEnabled &&
                            option.trailingIconButtonOnTap != null)
                        ? () {
                            Navigator.of(context).pop();
                            option.trailingIconButtonOnTap!();
                          }
                        : null,
                    icon: option.trailingIconButtonIconUrl != null
                        ? Builder(
                            builder: (context) => ConfigurableImage(
                              imageName: option.trailingIconButtonIconUrl!,
                              width: 24,
                              height: 24,
                              filter: IconTheme.of(context).color,
                            ),
                          )
                        : const Icon(Icons.add_circle_outline),
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );

    if (selected != null) {
      selected.onTap();
    }
  }
}

class MenuOption {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final String? iconUrl;
  final bool isEnabled;
  final bool showTrailingIconButton;
  final String? trailingIconButtonIconUrl;

  /// Callback invoked when the trailing icon button is tapped. The popup menu
  /// closes first and then this callback runs; the row's [onTap] is not
  /// fired. Required when [showTrailingIconButton] is true for the button to
  /// be interactive — leave null to render the trailing button as disabled.
  final VoidCallback? trailingIconButtonOnTap;

  const MenuOption({
    required this.label,
    required this.onTap, this.icon,
    this.iconUrl,
    this.isEnabled = true,
    this.showTrailingIconButton = false,
    this.trailingIconButtonIconUrl,
    this.trailingIconButtonOnTap,
  });
}

class _MenuOptionIcon extends StatelessWidget {
  final MenuOption option;
  final Color color;

  const _MenuOptionIcon({
    required this.option,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (option.icon != null) {
      return Icon(
        option.icon,
        size: 24,
        color: color,
      );
    }

    if (option.iconUrl != null) {
      return ConfigurableImage(
        imageName: option.iconUrl!,
        width: 24,
        height: 24,
        filter: color,
      );
    }

    return const SizedBox(
      width: 24,
      height: 24,
    );
  }
}
