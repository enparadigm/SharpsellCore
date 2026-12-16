import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/standard_components/filter_chips_section_header.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Title (optional), search field and filter chips above the conversation list.
///
/// A plain widget, **not** an `AppBar` or `PreferredSizeWidget`. In the two-pane
/// layout this sits inside the content card as a panel, where screen chrome
/// would be wrong: it would impose a fixed height, add back-button and
/// safe-area behaviour that belongs to the shell, and require a nested
/// `Scaffold`.
///
/// Only used where the app does **not** show a `StandardMobileAppBar` — i.e.
/// everything above `BreakPoint.mobile`, where `StandardLayout`'s page header
/// already titles the screen. Mobile keeps the standard app bar, which carries
/// the title, search and chips itself.
class ConversationsListHeader extends StatelessWidget {
  const ConversationsListHeader({
    required this.searchController,
    required this.onQueryChanged,
    required this.selectedKind,
    required this.onKindSelected,
    required this.showChips,
    super.key,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onQueryChanged;

  final ConversationKind selectedKind;
  final ValueChanged<ConversationKind> onKindSelected;

  /// Chips are hidden while searching — results group by Chats/Messages, and a
  /// kind filter would fight that.
  final bool showChips;

  @override
  Widget build(BuildContext context) {

    return Container(
      color: BrandColors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.spacing16,
              AppSpacing.spacing16,
              AppSpacing.spacing24,
              AppSpacing.spacing8,
            ),
            child: AppSearchBar(
                hintText: 'Search by name, number or message',
                controller: searchController,
                onTextChanged: onQueryChanged,
              ),
          ),
          if (showChips)
            // `StandardFilterChips` is what `StandardMobileAppBar` renders for
            // its chip bar, so mobile and the wider breakpoints look identical.
            //
            // Deliberately NOT `SelectableChip`/`ChipRow`: both put the label in
            // an `Expanded`, which only works inside a bounded row where chips
            // share the width equally. Under a horizontal scroll view the width
            // is unbounded and layout throws.
            StandardFilterChips(
              listItems: ConversationKind.visible
                  .map((ConversationKind k) => k.label)
                  .toList(),
              selected: selectedKind.label,
              sectionClicked: _onChipIndex,
              showBottomDivider: false,
            ),
        ],
      ),
    );
  }

  /// `StandardFilterChips` reports the tapped index into [listItems], which is
  /// built from [ConversationKind.visible] in the same order.
  void _onChipIndex(int index) {
    if (index < 0 || index >= ConversationKind.visible.length) return;
    onKindSelected(ConversationKind.visible[index]);
  }
}
