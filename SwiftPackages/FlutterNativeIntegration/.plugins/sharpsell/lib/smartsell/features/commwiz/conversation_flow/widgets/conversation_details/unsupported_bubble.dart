import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Fallback bubble for unknown / unsupported message types.
///
/// Figma: Who?=Friend, Type=Unsupported (3645:40275 / 3645:40302).
/// Single row: warning icon → message → time (+ outbound ticks).
class UnsupportedBubble extends StatelessWidget {
  const UnsupportedBubble({
    required this.direction,
    required this.timeLabel,
    this.message = 'Unsupported message type.',
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    super.key,
  });

  final String message;
  final CommwizDirection direction;
  final String timeLabel;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final List<ChatReaction> reactions;
  final VoidCallback? onReactionTap;

  final String? senderName;
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;

  @override
  Widget build(BuildContext context) {
    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      showMoreButton: false,
      padding: BubbleChrome.shellPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Figma: 16×16 MessageType, gap spacing4.
          const Icon(
            Icons.error_outline,
            size: 16,
            color: BrandColors.grey400,
          ),
          const SizedBox(width: AppSpacing.spacing4),
          Expanded(
            child: Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: BrandTypography.p1Mob,
            ),
          ),
          const SizedBox(width: AppSpacing.spacing8),
          BubbleMetaRow(
            timeLabel: timeLabel,
            direction: direction,
            status: status,
            showFailedLabel: showFailedLabel,
          ),
        ],
      ),
    );
  }
}
