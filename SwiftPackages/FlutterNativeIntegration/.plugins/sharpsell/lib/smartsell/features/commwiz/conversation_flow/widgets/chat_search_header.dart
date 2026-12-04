import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Find-in-conversation header, replacing [ChatHeader] while searching.
///
/// Figma `3506:36218`: a search field with a clear button, and below it a
/// results bar — "1 of 35 matches" with chevrons stepping through hits.
///
/// Matching is entirely client-side; the thread is already loaded in full, so
/// there is nothing to fetch. Used on desktop; mobile uses the app-bar slots.
class ChatSearchHeader extends StatelessWidget {
  const ChatSearchHeader({
    required this.controller,
    required this.onQueryChanged,
    required this.onClose,
    required this.matchCount,
    required this.currentMatchNumber,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  final TextEditingController controller;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClose;

  final int matchCount;

  /// 1-based, as shown in "N of M matches".
  final int currentMatchNumber;

  /// Toward newer matches (up) and older matches (down). The design counts the
  /// most recent match as 1, so "next" walks backwards through the thread.
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  bool get _hasQuery => controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: BrandColors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(AppSpacing.spacing4, AppSpacing.spacing8,
                AppSpacing.spacing16, AppSpacing.spacing8),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: BrandColors.grey800,
                  ),
                  onPressed: onClose,
                ),
                Expanded(
                  child: AppSearchBar(
                      hintText: 'Search in this conversation',
                      controller: controller,
                      onTextChanged: onQueryChanged,
                    ),
                ),
              ],
            ),
          ),
          if (_hasQuery)
            ChatSearchMatchBar(
              matchCount: matchCount,
              currentMatchNumber: currentMatchNumber,
              onPrevious: onPrevious,
              onNext: onNext,
            ),
        ],
      ),
    );
  }
}

/// "N of M matches" plus up/down chevrons. Shared by the desktop header and
/// the mobile app-bar bottom slot.
class ChatSearchMatchBar extends StatelessWidget {
  const ChatSearchMatchBar({
    required this.matchCount,
    required this.currentMatchNumber,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  /// Height including vertical padding — pass this to
  /// [CustomBottomWidgetSettings.widgetHeight].
  ///
  /// Figma `4267:53759` builds the search header as a 56px search row plus this
  /// bar at 52 (it reuses the `Bottom Input` `State5` variant), totalling 108.
  static const double height = 52;

  final int matchCount;
  final int currentMatchNumber;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: BrandColors.white,
        border: Border(bottom: BorderSide(color: BrandColors.grey200)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 1),
            blurRadius: 3,
            color: BrandColors.black.withValues(alpha: 0.15),
          ),
        ],
      ),
      // Deliberately asymmetric — 4 above, 8 below, which with the 40px
      // buttons is what makes the bar exactly [height].
      padding: EdgeInsets.only(
        left: AppSpacing.spacing12,
        right: AppSpacing.spacing12,
        top: AppSpacing.spacing4,
        bottom: AppSpacing.spacing8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              matchCount == 0
                  ? 'No matches'
                  : '$currentMatchNumber of $matchCount '
                      '${matchCount == 1 ? 'match' : 'matches'}',
              // Bold and dark in the design, not a greyed caption.
              style: BrandTypography.p4Mob.copyWith(color: BrandColors.black),
            ),
          ),
          _StepButton(
            icon: Icons.keyboard_arrow_up,
            onTap: matchCount == 0 ? null : onNext,
          ),
          SizedBox(width: AppSpacing.spacing8),
          _StepButton(
            icon: Icons.keyboard_arrow_down,
            onTap: matchCount == 0 ? null : onPrevious,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onTap != null;
    // Figma: 8px padding around a 24px glyph — 40 overall, not 32.
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: BrandColors.grey100,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24,
          color: enabled ? BrandColors.grey800 : BrandColors.grey400,
        ),
      ),
    );
  }
}
