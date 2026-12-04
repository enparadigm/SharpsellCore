import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/chat_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/message_type_preview.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// One row in the conversation list — avatar with window ring, name, last
/// message preview, timestamp and unread badge.
///
/// Layout lives in [ChatRow], which the search results share.
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    required this.conversation,
    required this.now,
    super.key,
    this.isSelected = false,
    this.onTap,
  });

  final ConversationDto conversation;

  /// Ticking clock from the view model. Passed in rather than read from
  /// `DateTime.now()` so the ring and timestamp stay correct as time passes
  /// without a refetch.
  final DateTime now;

  /// Two-pane only — the thread currently shown in the detail pane.
  final bool isSelected;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool hasUnread = conversation.hasUnread && !isSelected;

    // The server owns whether the window is open; the timestamp only drives how
    // full the ring is drawn. If the server says closed, no ring — even when
    // the arithmetic would still leave time on the clock.
    final Duration? remaining = conversation.isFreeFormWindowOpen
        ? ConversationFormatters.windowRemaining(
            conversation.lastRecipientMessageAt,
            now: now,
          )
        : null;

    return ChatRow(
      name: conversation.recipientName ?? conversation.displayPhoneNumber ?? '',
      phoneNumber: conversation.displayPhoneNumber,
      windowRemaining: remaining,
      isOptedOut: conversation.isOptedOut,
      subtitle: MessageTypePreview(lastMessage: conversation.lastMessage),
      // Last activity in either direction — not lastRecipientMessageAt, which
      // would freeze the moment we reply. The ring above deliberately still
      // uses it.
      trailingLabel: ConversationFormatters.timestamp(
        conversation.displayTimestamp,
        now: now,
      ),
      trailingLabelHighlighted: hasUnread,
      badge: hasUnread ? _UnreadBadge(count: conversation.unreadCount) : null,
      isSelected: isSelected,
      onTap: onTap,
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 18),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing4),
      decoration: BoxDecoration(
        color: BrandColors.brandSecondaryLight,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        ConversationFormatters.unreadBadge(count),
        textAlign: TextAlign.center,
        style: context.theme.textTheme.paragraph3Light,
      ),
    );
  }
}
