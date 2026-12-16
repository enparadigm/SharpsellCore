import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/menu_actions.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class AdaptiveActionItem {
  /// Button label, icon, and callback.
  final String? text;
  final IconData? prefix;
  final IconData? suffix;
  final String? prefixIconUrl;
  final String? suffixIconUrl;
  final Function? onTap;
  final GlobalKey? positionKey;

  /// Style for this button (filled,  outlined, text,grey, deprecatedFilled).
  /// Defaults to text.
  final ButtonHierarchy style;

  /// When true, this item — when rendered inside the "All actions" popup
  /// menu — shows a trailing icon button on the right side of the row. The
  /// trailing button has its own [trailingOnTap] callback and does not fire
  /// the row's [onTap]. Has no effect when the item is rendered as the
  /// primary right-hand button.
  ///
  /// Driven from [ActivityAction.isSplit]: each split activity becomes a
  /// menu row with the primary sub-action on the row body and the second
  /// sub-action wired to the trailing icon button.
  final bool showTrailingIconButton;

  /// Remote icon URL for the trailing button.
  final String? trailingIconUrl;

  /// Tap callback for the trailing icon button. Closes the menu first
  /// (handled by [MenuOption.trailingIconButtonOnTap]) and then fires.
  /// When null, the trailing button renders as disabled.
  final VoidCallback? trailingOnTap;

  const AdaptiveActionItem({
    required this.text,
    required this.onTap,
    this.prefix,
    this.suffix,
    this.prefixIconUrl,
    this.suffixIconUrl,
    this.positionKey,
    this.style = ButtonHierarchy.text,
    this.showTrailingIconButton = false,
    this.trailingIconUrl,
    this.trailingOnTap,
  });
}

/// A row (or column on mobile when [showVerticalButtonsForMobile] is true)
/// of action buttons that adapts its layout based on the number of items.
///
///   primary using the last item's style.
///
/// Uses the same breakpoint logic as [SharpsellDynamicSheet] footer when
/// [showVerticalButtonsForMobile] is true.
///
/// [actions] must be non-empty.
class AdaptiveActionButtons extends StatelessWidget {
  /// The list of actions to display (must be non-empty). Each item wraps
  /// settings and style; default style is [ButtonHierarchy.text].
  final List<AdaptiveActionItem> actions;

  /// When true, buttons use the small size (e.g. for cards).
  final bool useSmallHeightButtons;

  /// When true, a single action button will expand to fill the available width.
  /// (Only applies when [actions.length] == 1; has no effect for multiple buttons.)
  /// A more descriptive name: [expandSingleButtonToFullWidth].
  final bool expandSingleButtonToFullWidth;

  /// When true and breakpoint is mobile, layout is vertical (column with
  /// full-width buttons). Matches [ModalFooterSettings.showVerticalButtonsForMobile].
  final bool showVerticalButtonsForMobile;

  /// The text to display on the "More actions" button.
  final String? moreActionsButtonText;

  /// When true, the first action is shown on the right; the rest are on the left
  /// or grouped under "More actions". Single button is unchanged.
  /// - 2 actions: first on right, second on left.
  /// - >2 actions: first on right, rest under [moreActionsButton].
  final bool reverseOrder;

  /// Opt-in to the split-aware LMS layout:
  ///
  /// - The right-hand primary button is **always** `actions[0]`.
  /// - The left-hand button becomes [moreActionsButtonText] (typically
  ///   "All actions") whose popup menu contains **every** item — including
  ///   `actions[0]`.
  /// - Items with [AdaptiveActionItem.showTrailingIconButton] render as
  ///   split rows inside that menu (primary tap on the row body, second
  ///   tap on the trailing icon button).
  ///
  /// The classic non-split paths are preserved when this is `true`:
  /// * `n == 1` and item is **not** split → full-width single button.
  /// * `n == 2` and **no** item is split → two side-by-side buttons.
  ///
  /// Defaults to `false` so non-LMS callers (e.g. [SharpsellDynamicSheet]
  /// modal footers) keep their current behaviour.
  final bool splitAware;

  const AdaptiveActionButtons({
    required this.actions,
    super.key,
    this.useSmallHeightButtons = false,
    this.expandSingleButtonToFullWidth = true,
    this.showVerticalButtonsForMobile = false,
    this.moreActionsButtonText = 'More actions',
    this.reverseOrder = false,
    this.splitAware = false,
  });

  @override
  Widget build(BuildContext context) {
    final isVerticalMobile =
        showVerticalButtonsForMobile && context.getBreakPoint == BreakPoint.mobile;

    if (splitAware) {
      return _buildSplitAwareLayout(context, isVerticalMobile: isVerticalMobile);
    }

    if (actions.length <= 2) {
      return _buildIndividualButtons(context, isVerticalMobile: isVerticalMobile);
    }
    return _buildMoreActionsRow(context, isVerticalMobile: isVerticalMobile);
  }

  /// Builds the split-aware layout described on [splitAware].
  ///
  /// Routing per `n = actions.length` and whether any item is split:
  /// - `n == 0`            → empty (defensive; callers normally pre-check).
  /// - `n == 1`, no split  → full-width single button (case A in plan).
  /// - `n == 2`, no split  → two side-by-side buttons (case C in plan).
  /// - everything else     → primary right + "All actions" menu containing
  ///                         all items (cases B, D, E, F in plan).
  Widget _buildSplitAwareLayout(
    BuildContext context, {
    required bool isVerticalMobile,
  }) {
    if (actions.isEmpty) return const SizedBox.shrink();
    final bool anyIsSplit = actions.any((a) => a.showTrailingIconButton);
    if (!anyIsSplit && actions.length <= 2) {
      return _buildIndividualButtons(context, isVerticalMobile: isVerticalMobile);
    }
    return _buildAllActionsRow(context, isVerticalMobile: isVerticalMobile);
  }

  Widget? _buildIcon(String? iconUrl, IconData? icon, double? size) {
    if (iconUrl != null) {
      return _IconThemeAwareImage(imageName: iconUrl, width: size, height: size);
    }
    if (icon != null) {
      return Icon(icon, size: size);
    }
    return null;
  }

  /// Builds individual buttons (either 1 or 2) with adaptive layout:
  /// - If single button and NOT mobile, renders as non-expanded (no full width).
  /// - Otherwise (2 or mobile vertical), uses Expanded for full-width.
  Widget _buildIndividualButtons(
    BuildContext context, {
    required bool isVerticalMobile,
  }) {
    final s = SmartsellSpacingConstants.spacing8;

    if (actions.length == 1 && !expandSingleButtonToFullWidth) {
      final button = SharpsellButton(
        hierarchy: actions[0].style,
        label: actions[0].text ?? '',
        leftIcon: _buildIcon(actions[0].prefixIconUrl, actions[0].prefix, 24),
        rightIcon: _buildIcon(actions[0].suffixIconUrl, actions[0].suffix, 24),
        onPressed: actions[0].onTap != null ? () => actions[0].onTap!.call() : null,
        size: useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
      );
      if (context.getBreakPoint != BreakPoint.mobile) {
        return button;
      }
      // Single button, not mobile: center and do not expand full width.
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Expanded(child: button)],
      );
    }

    // For 2 actions, or 1 on mobile (vertical), use Expanded to fill width.
    // When [reverseOrder] is true, show first action on right: iterate in order [1, 0].
    final orderedItems = (actions.length == 2 && reverseOrder)
        ? [actions[1], actions[0]]
        : actions;
    final buttonWidgets = <Widget>[
      for (int i = 0; i < orderedItems.length; i++) ...[
        if (i > 0) (isVerticalMobile ? SizedBox(height: s) : SizedBox(width: s)),
        Expanded(
          child: SharpsellButton(
              hierarchy: orderedItems[i].style,
              label: orderedItems[i].text ?? '',
              leftIcon: _buildIcon(orderedItems[i].prefixIconUrl, orderedItems[i].prefix, 24),
              rightIcon: _buildIcon(orderedItems[i].suffixIconUrl, orderedItems[i].suffix, 24),
              onPressed: orderedItems[i].onTap != null ? () => orderedItems[i].onTap!.call() : null,
              size: useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
          ),
        ),
      ],
    ];

    if (isVerticalMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: buttonWidgets.map((w) => Row(children: [w])).toList(),
      );
    }
    return Row(children: buttonWidgets);
  }

  /// Renders a "More actions" dropdown + primary button when > 2 actions.
  /// When [reverseOrder] is true, first action is primary (right), rest go into the menu.
  Widget _buildMoreActionsRow(
    BuildContext context, {
    required bool isVerticalMobile,
  }) {
    final primaryItem = reverseOrder ? actions.first : actions.last;
    final menuItems = reverseOrder
        ? actions.sublist(1)
        : actions.sublist(0, actions.length - 1);

    final moreActionsButton = Expanded(
      child: Builder(
        builder: (BuildContext buttonContext) {
          return SharpsellButton(
            hierarchy: actions[1].style,
            label: moreActionsButtonText ?? '',
            rightIcon: Icon(Icons.more_vert_outlined),
            size:  useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
            onPressed: () {
              MenuActions.show(
                shouldPositionMenuDynamically: true,
                context: buttonContext,
                options: menuItems.map(_adaptiveItemToMenuOption).toList(),
              );
            },
          );
        },
      ),
    );

    final primaryButton = Expanded(
      child: SharpsellButton(
        hierarchy: primaryItem.style,
        label: primaryItem.text ?? '',
        leftIcon: _buildIcon(primaryItem.prefixIconUrl, primaryItem.prefix, 24),
        rightIcon: _buildIcon(primaryItem.suffixIconUrl, primaryItem.suffix, 24),
        onPressed: primaryItem.onTap != null ? () => primaryItem.onTap!.call() : null,
        size: useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
      ),
    );

    if (isVerticalMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [moreActionsButton]),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          Row(children: [primaryButton]),
        ],
      );
    }

    return Row(
      children: [
        moreActionsButton,
        SizedBox(width: SmartsellSpacingConstants.spacing8),
        primaryButton,
      ],
    );
  }

  /// Split-aware variant of [_buildMoreActionsRow].
  ///
  /// Differs from the classic "More actions" row in two ways:
  /// 1. The primary right-hand button is **always** `actions.first`,
  ///    regardless of [reverseOrder].
  /// 2. The popup menu contains **every** item — including `actions.first`
  ///    — so split rows in the menu still show the activity whose primary
  ///    sub-action is on the right.
  Widget _buildAllActionsRow(
    BuildContext context, {
    required bool isVerticalMobile,
  }) {
    final primaryItem = actions.first;

    final moreActionsButton = Expanded(
      child: Builder(
        builder: (BuildContext buttonContext) {
          return SharpsellButton(
            hierarchy: actions.length > 1 ? actions[1].style : primaryItem.style,
            label: moreActionsButtonText ?? '',
            rightIcon: Icon(Icons.more_vert_outlined),
            size: useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
            onPressed: () {
              MenuActions.show(
                shouldPositionMenuDynamically: true,
                context: buttonContext,
                options: actions.map(_adaptiveItemToMenuOption).toList(),
              );
            },
          );
        },
      ),
    );

    final primaryButton = Expanded(
      child: SharpsellButton(
        hierarchy: primaryItem.style,
        label: primaryItem.text ?? '',
        leftIcon: _buildIcon(primaryItem.prefixIconUrl, primaryItem.prefix, 24),
        rightIcon: _buildIcon(primaryItem.suffixIconUrl, primaryItem.suffix, 24),
        onPressed: primaryItem.onTap != null ? () => primaryItem.onTap!.call() : null,
        size: useSmallHeightButtons ? ButtonSize.small : ButtonSize.default_,
      ),
    );

    if (isVerticalMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [moreActionsButton]),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          Row(children: [primaryButton]),
        ],
      );
    }

    return Row(
      children: [
        moreActionsButton,
        SizedBox(width: SmartsellSpacingConstants.spacing8),
        primaryButton,
      ],
    );
  }
}

/// Renders a [ConfigurableImage] tinted by the nearest [IconTheme] color.
///
/// [SharpsellButton] wraps its icon slot with [IconTheme] whose color matches
/// the button hierarchy (white for filled/deprecatedFilled, brandPrimary for text, etc.).
/// A plain [ConfigurableImage] ignores that theme; this widget reads it at
/// build time and forwards it as the [ConfigurableImage.filter] parameter so
/// SVGs and raster icons adopt the correct button-icon color automatically.
class _IconThemeAwareImage extends StatelessWidget {
  final String imageName;
  final double? width;
  final double? height;

  const _IconThemeAwareImage({
    required this.imageName,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final Color? iconColor = IconTheme.of(context).color;
    return ConfigurableImage(
      imageName: imageName,
      width: width,
      height: height,
      filter: iconColor,
    );
  }
}

/// Maps an [AdaptiveActionItem] to a [MenuOption] for [MenuActions.show],
/// forwarding the optional trailing-icon-button fields so split activities
/// render with a trailing tappable icon inside the menu.
MenuOption _adaptiveItemToMenuOption(AdaptiveActionItem item) {
  return MenuOption(
    label: item.text ?? '',
    icon: item.prefix,
    iconUrl: item.prefixIconUrl,
    isEnabled: item.onTap != null,
    onTap: () => item.onTap?.call(),
    showTrailingIconButton: item.showTrailingIconButton,
    trailingIconButtonIconUrl: item.trailingIconUrl,
    trailingIconButtonOnTap: item.trailingOnTap,
  );
}
