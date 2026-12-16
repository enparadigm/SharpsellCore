import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/document_media_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/highlighted_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Document / attachment chat bubble with optional caption.
///
/// Figma: Message bubble type Attachment (3034:33132).
/// Preview + file row inside tinted card; caption optional below.
class DocumentBubble extends StatelessWidget {
  const DocumentBubble({
    required this.direction,
    required this.timeLabel,
    required this.title,
    required this.metaLabel,
    this.fileExtension = 'pdf',
    this.documentUrl,
    this.caption,
    this.previewImageUrl,
    this.preview,
    this.previewHeight = 95,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.onOpen,
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    this.highlightQuery = '',
    super.key,
  });

  final String title;

  /// e.g. `2 pages • 66 kB • pdf`
  final String metaLabel;

  /// Extension badge on the doc icon (e.g. `pdf`).
  final String fileExtension;

  /// Remote file URL; used to open PDF viewer when extension is `pdf`.
  final String? documentUrl;

  /// Optional text below the attachment card.
  final String? caption;

  /// Network thumbnail URL. Ignored when [preview] is provided.
  final String? previewImageUrl;

  /// Optional custom preview widget; defaults to [previewImageUrl] or placeholder.
  final Widget? preview;

  final double previewHeight;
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

  /// Optional override; when set, skips default PDF open / toast behavior.
  final VoidCallback? onOpen;

  static const EdgeInsets _mediaBubblePadding = BubbleChrome.shellPadding;

  @override
  Widget build(BuildContext context) {
    final String? trimmedCaption = caption?.trim();
    final bool hasCaption = trimmedCaption != null && trimmedCaption.isNotEmpty;

    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      padding: _mediaBubblePadding,
      clipContent: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          DocumentMediaPreview(
            title: title,
            metaLabel: metaLabel,
            fileExtension: fileExtension,
            documentUrl: documentUrl,
            previewImageUrl: previewImageUrl,
            preview: preview,
            previewHeight: previewHeight,
            onOpen: onOpen,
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
