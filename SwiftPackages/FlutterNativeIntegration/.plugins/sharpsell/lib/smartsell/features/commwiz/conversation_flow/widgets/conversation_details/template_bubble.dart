import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/template_button_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// WhatsApp-style template bubble: header media + body + footer + CTA rows.
class TemplateBubble extends StatelessWidget {
  const TemplateBubble({
    required this.direction,
    required this.timeLabel,
    this.headerMedia,
    this.body,
    this.showReadMore = false,
    this.readMoreLabel = 'Read more',
    this.onReadMore,
    this.footerText,
    this.buttons = const [],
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

  /// Pre-built header media widget (ImageMediaPreview / VideoMediaPreview /
  /// DocumentMediaPreview). Null means no header media.
  final Widget? headerMedia;

  /// Main template body copy.
  final String? body;

  final bool showReadMore;
  final String readMoreLabel;
  final VoidCallback? onReadMore;

  /// e.g. `Please reply "STOP" to unsubscribe.`
  final String? footerText;

  final List<TemplateButtonAction> buttons;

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

  static const EdgeInsets _padding = BubbleChrome.shellPadding;

  @override
  Widget build(BuildContext context) {
    final String? trimmedBody = body?.trim();
    final bool hasBody = trimmedBody != null && trimmedBody.isNotEmpty;
    final String? trimmedFooter = footerText?.trim();
    final bool hasFooter = trimmedFooter != null && trimmedFooter.isNotEmpty;

    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      padding: _padding,
      clipContent: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (headerMedia != null) headerMedia!,
          if (hasBody)
            Padding(
              padding: BubbleChrome.messagePadding,
              child: Align(
                alignment: Alignment.centerLeft,
                child: HighlightedText.inChat(
                  text: trimmedBody,
                  query: highlightQuery,
                  style: BrandTypography.p1Mob,
                ),
              ),
            ),
          if (showReadMore)
            Padding(
              padding: BubbleChrome.messagePadding,
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: onReadMore,
                  child: Text(
                    readMoreLabel,
                    style: BrandTypography.p6Mob.copyWith(
                      color: BrandColors.brandSecondaryLight,
                    ),
                  ),
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.only(
              top: AppSpacing.spacing2,
              left: hasFooter ? 0 : AppSpacing.spacing4,
              right: AppSpacing.spacing4,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (hasFooter)
                  Expanded(
                    child: Padding(
                      padding: BubbleChrome.messagePadding,
                      child: Text(
                        trimmedFooter,
                        style: BrandTypography.p5Mob.copyWith(
                          color: BrandColors.grey600,
                        ),
                      ),
                    ),
                  )
                else
                  const Spacer(),
                BubbleMetaRow(
                  timeLabel: timeLabel,
                  direction: direction,
                  status: status,
                  showFailedLabel: showFailedLabel,
                ),
              ],
            ),
          ),
          if (buttons.isNotEmpty) ...[
            SizedBox(height: AppSpacing.spacing2),
            TemplateButtonRow(buttons: buttons),
          ],
        ],
      ),
    );
  }
}
