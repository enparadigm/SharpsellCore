import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_shell.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/recipient_avatar.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Recipient row above the message thread — avatar with the free-form window
/// ring, name, phone, and search.
///
/// A plain widget, **not** an `AppBar`. In the two-pane layout the thread is a
/// panel inside the content card, so screen chrome would be wrong here for the
/// same reasons as [ConversationsListHeader]: fixed height, safe-area and
/// back-button behaviour owned by the shell, and a nested `Scaffold`.
///
/// Figma `3514:50461` — 412×48 including a 40px avatar.
class ChatHeader extends StatelessWidget {
  const ChatHeader({
    required this.name,
    required this.windowRemaining,
    super.key,
    this.phoneNumber,
    this.showBack = false,
    this.bare = false,
    this.onBack,
    this.onSearch,
    this.onAvatarTap,
  });

  final String name;

  /// Drives the avatar ring. Null when the 24h window has closed.
  final Duration? windowRemaining;

  final String? phoneNumber;

  /// True only in the one-pane layout; in two-pane the list is already visible
  /// and there is nothing to go back to.
  final bool showBack;

  /// True when hosted by `StandardMobileAppBar.customWidget`, which supplies
  /// its own height, background and back button — so only the content row is
  /// rendered here.
  final bool bare;

  /// Override for the one-pane back control. Defaults to
  /// [ConversationsShell.popOutOfConversations] so ShellRoute (share →
  /// thread) pops Sharpsell's GoRouter, not the nested navigator or the
  /// wrapping baseapp route.
  final VoidCallback? onBack;
  final VoidCallback? onSearch;
  final VoidCallback? onAvatarTap;

  /// Figma back button — 32, not `IconButton`'s 48 minimum, which would push the
  /// avatar 8px past the design's x=48.
  static const double _backButtonSize = 32;

  /// Figma `Right Actions Small`.
  static const double _actionSize = 40;

  /// True when neither name nor phone is known yet — the avatar would otherwise
  /// render `?`. Happens while the thread is still loading.
  bool get _awaitingRecipient => name.trim().isEmpty && (phoneNumber ?? '').trim().isEmpty;

  @override
  Widget build(BuildContext context) {
    final Widget row = Row(
      children: [
        if (showBack) ...[
          _HeaderIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            size: _backButtonSize,
            onTap: onBack ?? () => ConversationsShell.popOutOfConversations(context),
          ),
          SizedBox(width: AppSpacing.spacing8),
        ],
        _awaitingRecipient
            ? SizedBox(
                width: 24,
                height: 24,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: CircularProgressIndicator(),
                ),
              )
            : Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        child: Row(
                          children: [
                            RecipientAvatar(
                              name: name,
                              phoneNumber: phoneNumber,
                              windowRemaining: windowRemaining,
                            ),
                            SizedBox(width: AppSpacing.spacing12),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    // p2Mob (bold 14), not h5Mob (bold 13).
                                    style: BrandTypography.p2Mob.copyWith(
                                      color: BrandColors.black,
                                    ),
                                  ),
                                  // The design stacks the two lines 2px apart; without this they
                                  // sit flush and read as one block.
                                  if ((phoneNumber ?? '').isNotEmpty) ...[
                                    SizedBox(height: AppSpacing.spacing2),
                                    Text(
                                      phoneNumber!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      // p5Mob (regular 10) in black — the design does not grey
                                      // this line down.
                                      style: BrandTypography.p5Mob.copyWith(
                                        color: BrandColors.black,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        onTap: _awaitingRecipient ? null : onAvatarTap,
                      ),
                    ),
                    SizedBox(
                      width: AppSpacing.spacing8,
                    ),
                    _HeaderIconButton(
                      icon: Icons.search,
                      size: _actionSize,
                      onTap: onSearch,
                    ),
                    SizedBox(
                      width: AppSpacing.spacing12,
                    ),
                  ],
                ),
              )
      ],
    );

    if (bare) return row;

    return Container(
      decoration: BoxDecoration(
        color: BrandColors.white,
        border: Border(bottom: BorderSide(color: BrandColors.grey200)),
      ),
      // Asymmetric, per Figma: the back button sits 8 from the left edge, the
      // search action 12 from the right.
      padding: EdgeInsets.only(
          left: AppSpacing.spacing8,
          right: AppSpacing.spacing12,
          top: AppSpacing.spacing4,
          bottom: AppSpacing.spacing4),
      child: row,
    );
  }
}

/// Fixed-size tappable icon, sized to the design rather than to Material's 48px
/// minimum. Used for both header actions.
class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.size,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: size,
        height: size,
        child: Icon(icon, size: 24, color: BrandColors.grey800),
      ),
    );
  }
}
