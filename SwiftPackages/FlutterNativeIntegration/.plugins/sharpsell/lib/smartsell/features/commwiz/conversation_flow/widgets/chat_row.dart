import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/recipient_avatar.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// The shared list row used by both the conversation list and the search
/// results.
///
/// The design uses one `Chats` component for all three cases and simply
/// toggles slots. The row is inset 16 horizontally and 8 from the top; the
/// text column adds 12 below the copy (Figma `6278:65343`). Keeping one widget
/// here mirrors that, so the two screens cannot drift apart.
///
/// | | list | search "Chats" | search "Messages" |
/// |---|---|---|---|
/// | subtitle | last message | phone number | message snippet |
/// | trailing | time + badge | — | day label |
/// | avatar ring | yes | no | no |
class ChatRow extends StatelessWidget {
  const ChatRow({
    required this.name,
    required this.subtitle,
    super.key,
    this.phoneNumber,
    this.windowRemaining,
    this.isOptedOut = false,
    this.trailingLabel,
    this.trailingLabelHighlighted = false,
    this.badge,
    this.nameQuery = '',
    this.isSelected = false,
    this.onTap,
  });

  final String name;

  /// Second line. A widget rather than a string so callers can supply a
  /// highlighted snippet or the message-type preview with its glyph.
  final Widget subtitle;

  final String? phoneNumber;

  /// Free-form window countdown for the avatar ring. Null draws no ring.
  final Duration? windowRemaining;

  final bool isOptedOut;

  /// Time / day label at the top right. Null renders nothing — the search
  /// "Chats" section has no time.
  final String? trailingLabel;

  /// Unread rows tint the label brand instead of grey.
  final bool trailingLabelHighlighted;

  final Widget? badge;

  /// When set, occurrences are tinted in the name (search "Chats").
  final String nameQuery;

  /// Two-pane only: the row whose thread is open in the detail pane. Always
  /// false on mobile, where opening a thread navigates away.
  final bool isSelected;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      // The tint spans the full row width, so it sits outside the padding.
      child: Container(
        color: isSelected ? BrandColors.brandSecondaryLight.withValues(alpha: 0.08) : null,
        padding: const EdgeInsets.only(
          top: AppSpacing.spacing8,
          left: AppSpacing.spacing16,
          right: AppSpacing.spacing16,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RecipientAvatar(
              size: 44,
              name: name,
              phoneNumber: phoneNumber,
              windowRemaining: windowRemaining,
              isOptedOut: isOptedOut,
            ),
            SizedBox(width: AppSpacing.spacing16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(bottom: AppSpacing.spacing12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HighlightedText(
                            text: name,
                            query: nameQuery,
                            style: context.theme.textTheme.paragraph2Dark,
                          ),
                          SizedBox(height: AppSpacing.spacing2),
                          subtitle,
                        ],
                      ),
                    ),
                    if (trailingLabel != null || badge != null) ...[
                      SizedBox(width: AppSpacing.spacing8),
                      _Trailing(
                        label: trailingLabel,
                        highlighted: trailingLabelHighlighted,
                        badge: badge,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Trailing extends StatelessWidget {
  const _Trailing({
    required this.label,
    required this.highlighted,
    required this.badge,
  });

  final String? label;
  final bool highlighted;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Text(
            label!,
            style: context.theme.textTheme.paragraph1Dark.copyWith(
              color: highlighted ? BrandColors.brandSecondaryLight : BrandColors.grey600,
            ),
          ),
        if (badge != null) ...[
          const SizedBox(height: AppSpacing.spacing4),
          badge!,
        ],
      ],
    );
  }
}
