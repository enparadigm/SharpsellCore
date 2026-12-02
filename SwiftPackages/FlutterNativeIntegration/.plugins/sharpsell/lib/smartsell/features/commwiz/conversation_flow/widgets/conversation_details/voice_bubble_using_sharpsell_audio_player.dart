import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/audio_player/sharpsell_audio_player.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Voice / vocal chat bubble using [SharpsellAudioPlayer] for playback.
///
/// Layout:
/// - Inbound: player (left) + avatar (right), mic badge on the avatar’s left
/// - Outbound: avatar (left) + player (right), mic badge on the avatar’s right
/// - [BubbleMetaRow] under the centered player+avatar row
class VoiceBubbleUsingSharpsellAudioPlayer extends StatelessWidget {
  const VoiceBubbleUsingSharpsellAudioPlayer({
    required this.direction,
    required this.timeLabel,
    required this.audioUrl,
    this.avatarInitial = 'A',
    this.avatarUrl,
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

  final CommwizDirection direction;
  final String timeLabel;
  final String audioUrl;
  final String avatarInitial;
  final String? avatarUrl;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final List<ChatReaction> reactions;
  final VoidCallback? onReactionTap;
  final List<BubbleMenuOption> menuActions;

  final String? senderName;
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;

  bool get _outbound => direction.isOutbound;

  @override
  Widget build(BuildContext context) {
    final Widget avatar = _VoiceAvatar(
      initial: avatarInitial,
      avatarUrl: avatarUrl,
      // Mic sits on the side facing the player (inner edge).
      micColor: _outbound ? BrandColors.grey600 : BrandColors.brandSecondaryLight,
      micAlign: _outbound ? Alignment.bottomRight : Alignment.bottomLeft,
      micOffset: _outbound
          ? const Offset(AppSpacing.spacing12, 0)
          : const Offset(-AppSpacing.spacing12, 0),
    );

    Widget stackedMetaWithPlayer = Stack(
      children: [
        SizedBox(
          height: 40,
          child: SharpsellAudioPlayer(
            audioUrl: audioUrl,
            isRemoteUrl: true,
            isSmallAudioPlayer: true,
            isForChatScreen: true,
            iconSize: 24,
            iconColor: _outbound ? BrandColors.grey600 : BrandColors.brandSecondaryLight,
            onPlayAudio: (_) {},
            onPauseAudio: (_) {},
            onAudioProcessingCompleted: () {},
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: BubbleMetaRow(
            timeLabel: timeLabel,
            direction: direction,
            status: status,
            showFailedLabel: showFailedLabel,
          ),
        )
      ],
    );

    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      clipContent: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing8,
        vertical: AppSpacing.spacing6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Player + avatar vertically centered as one row.
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (_outbound) ...[
                avatar,
                SizedBox(width: AppSpacing.spacing12),
                Expanded(child: stackedMetaWithPlayer),
              ] else ...[
                Expanded(child: stackedMetaWithPlayer),
                SizedBox(width: AppSpacing.spacing12),
                avatar,
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _VoiceAvatar extends StatelessWidget {
  const _VoiceAvatar({
    required this.initial,
    required this.micColor,
    required this.micAlign,
    required this.micOffset,
    this.avatarUrl,
  });

  final String initial;
  final String? avatarUrl;
  final Color micColor;
  final Alignment micAlign;
  final Offset micOffset;

  static const double size = 44;

  @override
  Widget build(BuildContext context) {
    final String letter = initial.trim().isEmpty ? 'A' : initial.trim()[0].toUpperCase();
    final String? url = avatarUrl?.trim();

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipOval(
            child: SizedBox(
              width: size,
              height: size,
              child: url != null && url.isNotEmpty
                  ? BubbleNetworkImage(
                      url: url,
                      fallback: _InitialFill(letter: letter),
                    )
                  : _InitialFill(letter: letter),
            ),
          ),
          Positioned(
            left: micAlign == Alignment.bottomLeft ? micOffset.dx : null,
            right: micAlign == Alignment.bottomRight ? -micOffset.dx : null,
            bottom: micOffset.dy,
            child: Icon(
              Icons.mic,
              size: 24,
              color: micColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _InitialFill extends StatelessWidget {
  const _InitialFill({required this.letter});

  final String letter;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: BrandColors.brandSecondaryLight20,
      child: Center(
        child: Text(
          letter,
          style: BrandTypography.h3Mob,
        ),
      ),
    );
  }
}
