import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_tool_tip.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Grey sticky header above a conversation group ("Reply directly",
/// "Template-only chats").
///
/// Only rendered when both groups are non-empty — a single group is shown as a
/// plain flat list with no header at all.
class ConversationSectionHeader extends StatelessWidget {
  const ConversationSectionHeader({
    required this.title,
    super.key,
    this.tooltipText,
  });

  final String title;

  /// Explains what the section means. The ⓘ icon is only rendered when this is
  /// set — the search-result headers (Contacts / Messages) have nothing to
  /// explain and must not show a dead icon.
  final String? tooltipText;

  /// Measured from Figma (`Body` frame, node 3498:48804): 412×42.
  static const double height = 42;

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      color: BrandColors.grey100,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing16,
        vertical: AppSpacing.spacing12,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              title,
              style: context.theme.textTheme.heading5Dark,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (tooltipText != null) ...[
            SizedBox(width: AppSpacing.spacing4),
            SharpsellToolTip(
              toolTipText: tooltipText!,
              // Headers sit at the top of the list, so opening downward keeps
              // the bubble on screen.
              preferredDirection: AxisDirection.down,
              defaultToolTipWidth: 280,
              // Both strings are a full sentence; the 2s default is too quick
              // to finish reading.
              hideDuration: 5,
              child: Icon(
                Icons.info_outline,
                size: 16,
                color: BrandColors.grey800,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Sliver wrapper so the header pins while its own group scrolls past, matching
/// the `sticky top-0` behaviour in the design.
class ConversationSectionHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  const ConversationSectionHeaderDelegate({
    required this.title,
    this.tooltipText,
  });

  final String title;
  final String? tooltipText;

  @override
  double get minExtent => ConversationSectionHeader.height;

  @override
  double get maxExtent => ConversationSectionHeader.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ConversationSectionHeader(title: title, tooltipText: tooltipText);
  }

  @override
  bool shouldRebuild(ConversationSectionHeaderDelegate oldDelegate) =>
      oldDelegate.title != title || oldDelegate.tooltipText != tooltipText;
}
