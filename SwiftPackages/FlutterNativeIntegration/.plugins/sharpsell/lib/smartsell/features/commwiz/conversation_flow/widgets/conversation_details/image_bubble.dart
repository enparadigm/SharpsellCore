import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/image_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Image / media chat bubble with optional caption.
///
/// Figma: Message bubble type Media + Caption (3034:32932).
/// Bubble pad 4; media radius 8; caption optional below.
class ImageBubble extends StatelessWidget {
  const ImageBubble({
    required this.direction,
    required this.timeLabel,
    this.imageUrl,
    this.mediaUrl,
    this.caption,
    this.mediaHeight = 150,
    this.fit = BoxFit.cover,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.image,
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    this.highlightQuery = '',
    super.key,
  });

  /// Network image URL. Ignored when [image] is provided.
  final String? imageUrl;
  final String? mediaUrl;

  /// Optional custom image widget (e.g. asset / placeholder for harness).
  final Widget? image;

  /// Optional text below the media.
  final String? caption;

  final double mediaHeight;

  /// Stickers use [BoxFit.contain] so the webp is not cropped; photos stay cover.
  final BoxFit fit;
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

  static const EdgeInsets _mediaBubblePadding = BubbleChrome.shellPadding;

  @override
  Widget build(BuildContext context) {
    final String? trimmedCaption = caption?.trim();
    final bool hasCaption = trimmedCaption != null && trimmedCaption.isNotEmpty;

    return BubbleChrome(
      direction: direction,
      padding: _mediaBubblePadding,
      clipContent: false,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageMediaPreview(
            imageUrl: imageUrl,
            mediaUrl: mediaUrl,
            placeholder: image,
            mediaHeight: mediaHeight,
            fit: fit,
          ),
          if (hasCaption) ...[
            Padding(
              padding: BubbleChrome.messagePadding,
              child: Align(
                alignment: Alignment.centerLeft,
                child: HighlightedText.inChat(
                  text: trimmedCaption,
                  query: highlightQuery,
                  style: BrandTypography.p1Mob,
                ),
              ),
            ),
          ],
          SizedBox(height: AppSpacing.spacing4),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing4),
              child: BubbleMetaRow(
                timeLabel: timeLabel,
                direction: direction,
                status: status,
                showFailedLabel: showFailedLabel,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
