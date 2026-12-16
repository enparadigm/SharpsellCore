import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_dropdown_button2/dropdown_button2.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_more_button.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Actions offered from a chat bubble's three-dot menu.
enum BubbleMenuAction { reply, react, copy }

/// One action row in a [BubbleActionMenu].
///
/// A null [action] keeps the row visible but disabled. This lets the
/// conversation decide which actions are available for each message while the
/// shared menu owns the disabled visual treatment.
class BubbleMenuOption {
  const BubbleMenuOption({
    required this.type,
    required this.icon,
    required this.label,
    this.action,
  });

  final BubbleMenuAction type;
  final IconData icon;
  final String label;
  final VoidCallback? action;
}

/// Anchored action menu for the shared chat bubble chrome.
///
/// Opens [_gap] below the trigger when there is room, and [_gap] above it when
/// there is not.
///
/// The side has to be decided here rather than left to [DropdownButton2],
/// which does not flip: with too little room below it *clamps* the menu to the
/// bottom of the viewport (`menuTop = menuBottom - menuHeight`), which both
/// discards any offset and detaches the menu from the button it belongs to.
/// That is why a plain `offset` appeared to do nothing near the composer.
///
/// The measurement runs on **pointer down**, before the dropdown's own `onTap`
/// pushes the menu route, so the placement it reads is current for this tap
/// rather than a frame stale.
class BubbleActionMenu extends StatefulWidget {
  const BubbleActionMenu({
    required this.direction,
    required this.menuActions,
    this.onMenuOpened,
    super.key,
  });

  final CommwizDirection direction;
  final List<BubbleMenuOption> menuActions;
  final VoidCallback? onMenuOpened;

  @override
  State<BubbleActionMenu> createState() => _BubbleActionMenuState();
}

class _BubbleActionMenuState extends State<BubbleActionMenu> {
  static const double _menuWidth = 144;
  static const double _menuItemHeight = 44;
  static const int _menuItemCount = 3;

  /// Distance between the trigger circle and the near edge of the menu.
  ///
  /// The tester asked for 2. That does not survive contact with
  /// [AppShadow.small]: the menu's drop shadow blurs outward across the gap, so
  /// the card still reads as touching the button. 8 was still being eaten by it,
  /// hence 10 — the shadow costs a few visual pixels, so the measured gap has to
  /// exceed the wanted one.
  ///
  /// Single source of truth: both the downward and upward offsets derive from
  /// this, so changing it keeps the two sides symmetric.
  static const double _gap = AppSpacing.spacing8;

  /// Set explicitly rather than inheriting `kMaterialListPadding`, so
  /// [_menuHeight] cannot drift away from what the menu actually measures.
  static const EdgeInsets _menuPadding = EdgeInsets.symmetric(
    vertical: AppSpacing.spacing8,
  );

  static const double _menuHeight =
      _menuItemCount * _menuItemHeight + AppSpacing.spacing8 + AppSpacing.spacing8;

  /// True when the menu has to open upward — not enough room beneath.
  bool _openUpward = false;

  final GlobalKey _buttonKey = GlobalKey();

  bool get _isOutbound => widget.direction.isOutbound;

  /// Picks the side from the trigger's position on screen.
  ///
  /// Called on pointer down; a no-op if the side is unchanged, so a tap that
  /// does not flip the menu costs no rebuild.
  void _chooseSide() {
    final RenderObject? renderObject = _buttonKey.currentContext?.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final double buttonBottom =
        renderObject.localToGlobal(Offset.zero).dy + renderObject.size.height;

    final bool fitsBelow = buttonBottom + _gap + _menuHeight <= _bottomLimit();
    if (_openUpward == !fitsBelow) return;
    setState(() => _openUpward = !fitsBelow);
  }

  /// Bottom edge of the space the menu may occupy.
  ///
  /// The **thread viewport**, not the window. The window's lower reaches belong
  /// to the composer (and on web to the shell's chrome), so measuring against it
  /// counted that as free room: a bubble sitting just above the composer looked
  /// like it had space below, opened downward, and spilled over the input
  /// instead of flipping.
  ///
  /// Falls back to the window when there is no enclosing scrollable, which keeps
  /// this safe if the bubble is ever used outside the thread list.
  double _bottomLimit() {
    final RenderObject? viewport = Scrollable.maybeOf(context)?.context.findRenderObject();
    if (viewport is RenderBox && viewport.hasSize) {
      return viewport.localToGlobal(Offset.zero).dy + viewport.size.height;
    }

    final MediaQueryData media = MediaQuery.of(context);
    return media.size.height - media.padding.bottom;
  }

  /// [DropdownButton2] computes `menuTop = anchor - offset.dy`, so the sign is
  /// inverted — a negative `dy` moves the menu down.
  ///
  /// Downward: anchor is the button's bottom, so `-_gap` clears it by [_gap].
  /// Upward: anchor is the button's *top*, so the menu's own height has to be
  /// added to lift its bottom edge [_gap] clear of the button.
  Offset get _offset => _openUpward ? const Offset(0, _menuHeight + _gap) : const Offset(0, -_gap);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<BubbleMenuAction>(
        customButton: Listener(
          onPointerDown: (_) => _chooseSide(),
          child: BubbleMoreButton(key: _buttonKey),
        ),
        items: widget.menuActions.map(_menuItem).toList(),
        onChanged: (BubbleMenuAction? action) {
          if (action == null) return;
          for (final BubbleMenuOption option in widget.menuActions) {
            if (option.type == action) {
              option.action?.call();
              return;
            }
          }
        },
        onMenuStateChange: (bool isOpen) {
          if (isOpen) widget.onMenuOpened?.call();
        },
        dropdownStyleData: DropdownStyleData(
          width: _menuWidth,
          padding: _menuPadding,
          offset: _offset,
          isOverButton: _openUpward,
          direction: _isOutbound ? DropdownDirection.right : DropdownDirection.left,
          decoration: BoxDecoration(
            color: BrandColors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: BrandColors.grey200),
            boxShadow: AppShadow.small,
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: _menuItemHeight,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.spacing12),
        ),
      ),
    );
  }

  DropdownMenuItem<BubbleMenuAction> _menuItem(BubbleMenuOption option) {
    final bool enabled = option.action != null;
    final Color color = enabled ? BrandColors.fontColorDark : BrandColors.grey400;
    return DropdownMenuItem<BubbleMenuAction>(
      value: option.type,
      enabled: enabled,
      child: Row(
        children: [
          Icon(option.icon, size: 20, color: color),
          const SizedBox(width: AppSpacing.spacing12),
          Text(option.label, style: BrandTypography.p2Mob.copyWith(color: color)),
        ],
      ),
    );
  }
}
