import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Shared contact card bubble (inbound / outbound).
///
/// Figma: Who?=Me, Type=Contact (3034:32997).
class ContactBubble extends StatelessWidget {
  const ContactBubble({
    required this.direction,
    required this.timeLabel,
    required this.contactName,
    this.avatarUrl,
    this.onSaveContact,
    this.onOpenContact,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    super.key,
  });

  final String contactName;
  final String? avatarUrl;
  final VoidCallback? onSaveContact;
  final VoidCallback? onOpenContact;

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

  static const double _avatarSize = 44;
  static const double _buttonRowHeight = 44;

  @override
  Widget build(BuildContext context) {
    final Color dividerColor =
        direction.isOutbound ? BrandColors.brandSecondaryLight30 : BrandColors.grey200;
    final String trimmedName = contactName.trim();
    final String initial = trimmedName.isEmpty ? '?' : trimmedName.substring(0, 1).toUpperCase();

    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      padding: const EdgeInsets.only(top: AppSpacing.spacing6),
      clipContent: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onOpenContact,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spacing8,
                AppSpacing.spacing4,
                AppSpacing.spacing8,
                0,
              ),
              child: Row(
                children: [
                  _ContactAvatar(
                    size: _avatarSize,
                    initial: initial,
                    avatarUrl: avatarUrl,
                  ),
                  SizedBox(width: AppSpacing.spacing8),
                  Expanded(
                    child: Text(
                      contactName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: BrandTypography.h3Mob,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: AppSpacing.spacing24,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(
                  right: AppSpacing.spacing8,
                  bottom: AppSpacing.spacing2,
                ),
                child: BubbleMetaRow(
                  timeLabel: timeLabel,
                  direction: direction,
                  status: status,
                  showFailedLabel: showFailedLabel,
                ),
              ),
            ),
          ),
          Container(
            height: _buttonRowHeight,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: dividerColor, width: 0.33),
              ),
            ),
            child: _ContactActionButton(
              label: 'Save contact',
              onPressed: onSaveContact,
              showRightDivider: false,
              dividerColor: dividerColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactAvatar extends StatelessWidget {
  const _ContactAvatar({
    required this.size,
    required this.initial,
    this.avatarUrl,
  });

  final double size;
  final String initial;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    final String? url = avatarUrl?.trim();

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: url != null && url.isNotEmpty
            ? BubbleNetworkImage(
                url: url,
                fallback: _InitialAvatar(size: size, initial: initial),
              )
            : _InitialAvatar(size: size, initial: initial),
      ),
    );
  }
}

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({
    required this.size,
    required this.initial,
  });

  final double size;
  final String initial;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: BrandColors.brandSecondaryLight20,
      child: Center(
        child: Text(
          initial,
          style: BrandTypography.p2Mob.copyWith(
            color: BrandColors.brandSecondaryLight50,),
        ),
      ),
    );
  }
}

class _ContactActionButton extends StatelessWidget {
  const _ContactActionButton({
    required this.label,
    required this.dividerColor,
    required this.showRightDivider,
    this.onPressed,
  });

  final String label;
  final Color dividerColor;
  final bool showRightDivider;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: double.infinity,
          alignment: Alignment.center,
          decoration: showRightDivider
              ? BoxDecoration(
                  border: Border(
                    right: BorderSide(color: dividerColor, width: 0.5),
                  ),
                )
              : null,
          child: Text(
            label,
            style: BrandTypography.p1Mob.copyWith(
              color: BrandColors.brandSecondaryLight,
            ),
          ),
        ),
      ),
    );
  }
}
