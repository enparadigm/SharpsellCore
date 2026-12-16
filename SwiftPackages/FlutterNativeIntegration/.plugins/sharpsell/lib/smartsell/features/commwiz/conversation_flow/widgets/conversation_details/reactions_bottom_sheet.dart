import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Reactions list hosted in [SharpsellDynamicSheet].
///
/// Figma: Reactions bottom sheet (3511:35524).
/// Mobile / tablet portrait → bottom sheet; otherwise → dialog.
class ReactionsBottomSheet {
  ReactionsBottomSheet._();

  static Future<void> show({
    required BuildContext context,
    required List<ChatReaction> reactions,
    ValueChanged<ChatReaction>? onRemove,
  }) async {
    final List<ChatReaction> capped =
        reactions.length > 2 ? reactions.sublist(0, 2) : List.of(reactions);
    if (capped.isEmpty) return;

    Widget buildSheet({required bool isForDialog}) {
      return SharpsellDynamicSheet(
        headerSettings: ModalHeaderSettings(
          heading: 'Reactions',
          showCloseButton: true,
        ),
        footerSettings: ModalFooterSettings(),
        isForDialog: isForDialog,
        isDividedEnabled: true,
        isPaddingRequired: false,
        child: _ReactionsList(
          reactions: capped,
          onRemove: onRemove,
        ),
      );
    }

    if ([BreakPoint.mobile, BreakPoint.tabletPortrait].contains(context.getBreakPoint)) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        builder: (_) => buildSheet(isForDialog: false),
      );
    } else {
      await showDialog<void>(
        context: context,
        useRootNavigator: true,
        builder: (_) => PrimaryPopup(
          child: Dialog(
            insetPadding: const EdgeInsets.all(AppSpacing.spacing16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: buildSheet(isForDialog: true),
          ),
        ),
      );
    }
  }
}

class _ReactionsList extends StatelessWidget {
  const _ReactionsList({
    required this.reactions,
    this.onRemove,
  });

  final List<ChatReaction> reactions;
  final ValueChanged<ChatReaction>? onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < reactions.length; i++)
          _ReactionRow(
            reaction: reactions[i],
            showDivider: i < reactions.length - 1,
            onRemove: reactions[i].isMine && onRemove != null
                ? () {
                    final ChatReaction reaction = reactions[i];
                    RouterCommands.pop(context, pathParameters: true);
                    onRemove!(reaction);
                  }
                : null,
          ),
      ],
    );
  }
}

class _ReactionRow extends StatelessWidget {
  const _ReactionRow({
    required this.reaction,
    required this.showDivider,
    this.onRemove,
  });

  final ChatReaction reaction;
  final bool showDivider;
  final VoidCallback? onRemove;

  static const double _emojiTileSize = 44;
  static const double _emojiTileRadius = 13;
  static const double _emojiFontSize = 22;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spacing16,
        AppSpacing.spacing8,
        AppSpacing.spacing16,
        0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: _emojiTileSize,
            height: _emojiTileSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: BrandColors.white,
              borderRadius: BorderRadius.circular(_emojiTileRadius),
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
            child: Text(
              reaction.emoji,
              style: const TextStyle(
                fontSize: _emojiFontSize,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.spacing12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: AppSpacing.spacing12),
              decoration: showDivider
                  ? BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          // deprecated: width not in design tokens
                          width: 0.33,
                          color: BrandColors.grey200,
                        ),
                      ),
                    )
                  : null,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reaction.reactorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: BrandTypography.p2Mob,
                        ),
                        SizedBox(height: AppSpacing.spacing2),
                        Text(
                          reaction.isMine ? 'Your reaction' : 'Their reaction',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: BrandTypography.p3Mob.copyWith(
                            color: BrandColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.spacing8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        reaction.timeLabel,
                        style: BrandTypography.p1Mob.copyWith(
                          color: BrandColors.grey600,
                        ),
                      ),
                      if (onRemove != null) ...[
                        SizedBox(height: AppSpacing.spacing2),
                        GestureDetector(
                          onTap: onRemove,
                          behavior: HitTestBehavior.opaque,
                          child: Text(
                            'Remove',
                            style: BrandTypography.p2Mob.copyWith(
                              color: BrandColors.error,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
