// Flutter imports:
import 'package:flutter/material.dart'; // Project imports:
import 'package:sharpsell/smartsell/app/common_widgets/section_card.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class SharpsellExpansionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? headingTrailChild;
  final bool isInitiallyExpanded;
  final bool isEnabled;
  final bool isPrimaryHeadingColor;
  final RichText? richTextHeading;
  final EdgeInsets? tilePadding;
  final IconData? icon;
  final double iconSize;
  final bool isFullWidth;
  final bool isExpandable;
  final ValueChanged<bool>? onExpansionChanged;
  final bool showTrailingIcon;
  final bool hasTitleDivider;
  final double horizontalTitleGap;
  const SharpsellExpansionCard({
    super.key,
    this.isInitiallyExpanded = false,
    this.isEnabled = true,
    this.isPrimaryHeadingColor = true,
    this.richTextHeading,
    this.headingTrailChild,
    this.icon,
    this.iconSize = 24,
    required this.title,
    required this.child,
    this.isFullWidth = false,
    this.isExpandable = true,
    this.hasTitleDivider = true,
    this.tilePadding,
    this.horizontalTitleGap = 0,
    this.onExpansionChanged,
    this.showTrailingIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: !isEnabled,
      child: SectionCard(
        child: isExpandable ? getExpandableCard(context) : getNonExpandableCard(context),
      ),
    );
  }

  Widget getNonExpandableCard(BuildContext context) {
    return Column(
      children: [
        // Title with Icon
        Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          child: Row(
            children: [
              Icon(
                icon,
                size: iconSize,
                color: isEnabled ? context.theme.brandSecondaryLight : context.theme.grey3,
              ),
              SizedBox(width: SmartsellSpacingConstants.spacing8),
              Expanded(
                child: Text(
                  title,
                  style: context.theme.textTheme.heading3Dark.copyWith(
                    color: isEnabled ? context.theme.brandSecondaryLight : context.theme.grey3,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (hasTitleDivider)
          Divider(
            color: context.theme.lightGrey,
            thickness: 1,
          ),
        Padding(
          padding: isFullWidth
              ? EdgeInsets.zero
              : EdgeInsets.only(
                  left: SmartsellSpacingConstants.spacing16,
                  right: SmartsellSpacingConstants.spacing16,
                  bottom: SmartsellSpacingConstants.spacing16,
                ),
          child: Align(alignment: Alignment.topLeft, child: child),
        )
      ],
    );
  }

  Widget getExpandableCard(BuildContext context) {
    final headingColor = isPrimaryHeadingColor ? context.theme.brandSecondaryLight : context.theme.black;
    return ListTileTheme(
      dense: true,
      horizontalTitleGap: horizontalTitleGap,
      minVerticalPadding: 0,
      minLeadingWidth: 33, // adjust the width space between icon and title
      child: ExpansionTile(
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        tilePadding: tilePadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        backgroundColor: context.theme.white,
        onExpansionChanged: onExpansionChanged,
        collapsedBackgroundColor: context.theme.white,
        iconColor: isEnabled ? context.theme.fontColorDark : context.theme.grey3,
        collapsedIconColor: isEnabled ? context.theme.fontColorDark : context.theme.grey3,
        initiallyExpanded: isInitiallyExpanded,
        leading: icon == null ? null : Icon(
          icon,
          size: 24,
          color: isEnabled ? headingColor : context.theme.grey3,
        ),
        title: richTextHeading != null ? richTextHeading! : Row(
          children: [
            Text(
              title,
              style: context.theme.textTheme.heading3Dark.copyWith(
                color: isEnabled ? headingColor : context.theme.grey3,
              ),
            ),
            if (headingTrailChild != null) SizedBox(width: SmartsellSpacingConstants.spacing12,),
            headingTrailChild ?? Container(),
          ],
        ),
        showTrailingIcon: showTrailingIcon,
        children: [
          if (hasTitleDivider) Divider(height: 1, color: context.theme.lightGrey, thickness: 1),
          Padding(
            padding: isFullWidth
                ? EdgeInsets.zero
                : EdgeInsets.only(
                    left: SmartsellSpacingConstants.spacing16,
                    right: SmartsellSpacingConstants.spacing16,
                    bottom: SmartsellSpacingConstants.spacing16,
                  ),
            child: Align(alignment: Alignment.topLeft, child: child),
          )
        ],
      ),
    );
  }
}
