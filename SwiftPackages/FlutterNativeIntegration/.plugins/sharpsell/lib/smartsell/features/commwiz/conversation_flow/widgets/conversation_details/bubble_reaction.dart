import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Aggregated display model for the reaction pill under a bubble.
@immutable
class BubbleReactionDisplay {
  const BubbleReactionDisplay._({
    required this.emojis,
    this.count,
  });

  /// Distinct emoji glyphs to render (1 or 2).
  final List<String> emojis;

  /// When non-null (same emoji twice), show this count next to the emoji.
  final int? count;

  /// Builds chip content from up to 2 [ChatReaction] entries.
  ///
  /// - 1 reaction → emoji only
  /// - 2 same emoji → emoji + count `2`
  /// - 2 different → both emojis
  static BubbleReactionDisplay? fromReactions(List<ChatReaction> reactions) {
    if (reactions.isEmpty) return null;
    final List<ChatReaction> capped = reactions.length > 2 ? reactions.sublist(0, 2) : reactions;
    if (capped.length == 1) {
      return BubbleReactionDisplay._(emojis: [capped.first.emoji]);
    }
    final String a = capped[0].emoji;
    final String b = capped[1].emoji;
    if (a == b) {
      return BubbleReactionDisplay._(emojis: [a], count: 2);
    }
    return BubbleReactionDisplay._(emojis: [a, b]);
  }
}

/// Emoji reaction chip that sits under a chat bubble.
///
/// Figma Reaction (3004:29128 / 3034:32750 / 3387:49891):
/// white pill, grey2 border, ~24.5px tall, 13px radius;
/// same×2 → emoji + count; different → both emojis.
class BubbleReaction extends StatelessWidget {
  const BubbleReaction({
    required this.reactions,
    this.onTap,
    super.key,
  });

  /// Up to 2 reaction entries (chip aggregates identical emojis).
  final List<ChatReaction> reactions;
  final VoidCallback? onTap;

  static const double radius = 12;
  static const double _emojiSize = 16;

  @override
  Widget build(BuildContext context) {
    final BubbleReactionDisplay? display = BubbleReactionDisplay.fromReactions(reactions);
    if (display == null) return const SizedBox.shrink();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacing8,
            vertical: AppSpacing.spacing4,
          ),
          decoration: BoxDecoration(
            color: BrandColors.white,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: BrandColors.grey200),
            boxShadow: [
              BoxShadow(
                // deprecated: opacity not in BrandColors design tokens
                color: BrandColors.black.withValues(alpha: 0.06),
                offset: const Offset(0, 0.66),
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (int i = 0; i < display.emojis.length; i++) ...[
                if (i > 0) SizedBox(width: AppSpacing.spacing6),
                Text(
                  display.emojis[i],
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                  style: BrandTypography.h4Mob,
                  strutStyle: const StrutStyle(
                    fontSize: _emojiSize,
                    height: 1,
                    forceStrutHeight: true,
                  ),
                ),
              ],
              if (display.count != null) ...[
                SizedBox(width: AppSpacing.spacing6),
                Text(
                  '${display.count}',
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                  style: BrandTypography.p1Mob.copyWith(
                    color: BrandColors.grey400,
                  ),
                  strutStyle: const StrutStyle(
                    fontSize: 14,
                    height: 1,
                    forceStrutHeight: true,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
