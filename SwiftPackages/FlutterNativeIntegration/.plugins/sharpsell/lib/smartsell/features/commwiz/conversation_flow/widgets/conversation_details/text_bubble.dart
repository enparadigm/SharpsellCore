import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Plain text chat bubble (inbound / outbound).
///
/// Figma: Message bubble type Default — Friend (white) / Me (primary tint →
/// brandSecondary).
class TextBubble extends StatelessWidget {
  const TextBubble({
    required this.text,
    required this.direction,
    required this.timeLabel,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    this.highlightQuery = '',
    super.key,
  });

  final String text;
  final CommwizDirection direction;
  final String timeLabel;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final List<ChatReaction> reactions;
  final VoidCallback? onReactionTap;
  final List<BubbleMenuOption> menuActions;

  final String? senderName;
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;
  final String highlightQuery;

  @override
  Widget build(BuildContext context) {
    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      child: Padding(
        padding: BubbleChrome.messagePadding,
        child: IntrinsicWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              HighlightedText.inChat(
                text: text,
                query: highlightQuery,
                style: BrandTypography.p1Mob,
              ),
              SizedBox(height: AppSpacing.spacing4),
              Align(
                alignment: Alignment.centerRight,
                child: BubbleMetaRow(
                  timeLabel: timeLabel,
                  direction: direction,
                  status: status,
                  showFailedLabel: showFailedLabel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
