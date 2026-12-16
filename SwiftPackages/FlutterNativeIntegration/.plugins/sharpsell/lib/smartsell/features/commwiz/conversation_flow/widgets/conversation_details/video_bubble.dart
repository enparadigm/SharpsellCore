import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/video_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Video / media chat bubble with thumbnail, play affordance, and duration.
///
/// Figma: Who?=Me, Type=Media video (4092:49440).
/// Pad 4; media radius 8; centered 50px play; bottom-left camera + duration;
/// time/ticks overlay bottom-right when there is no caption.
class VideoBubble extends StatelessWidget {
  const VideoBubble({
    required this.direction,
    required this.timeLabel,
    this.thumbnailUrl,
    this.videoUrl,
    this.caption,
    this.durationLabel = '0:00',
    this.mediaHeight = 200,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.onPlay,
    this.thumbnail,
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    this.highlightQuery = '',
    super.key,
  });

  /// Network thumbnail URL. Ignored when [thumbnail] is provided.
  final String? thumbnailUrl;

  /// Optional remote video URL for playback via FullScreenPopup / S3 player.
  final String? videoUrl;

  /// Optional custom thumbnail widget.
  final Widget? thumbnail;

  /// Optional text below the media (when set, meta moves below like ImageBubble).
  final String? caption;

  /// Display duration under the camera icon (e.g. `0:10`).
  final String durationLabel;

  final double mediaHeight;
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

  /// Optional override; when set, skips default S3 / toast play behavior.
  final VoidCallback? onPlay;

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
          Stack(
            children: [
              VideoMediaPreview(
                thumbnailUrl: thumbnailUrl,
                thumbnail: thumbnail,
                videoUrl: videoUrl,
                durationLabel: durationLabel,
                mediaHeight: mediaHeight,
                onPlay: onPlay,
              ),
              if (!hasCaption)
                Positioned(
                  right: AppSpacing.spacing4,
                  bottom: AppSpacing.spacing4,
                  child: BubbleMetaRow(
                    timeLabel: timeLabel,
                    direction: direction,
                    status: status,
                    showFailedLabel: showFailedLabel,
                    overlayOnDark: true,
                  ),
                ),
            ],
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
        ],
      ),
    );
  }
}
