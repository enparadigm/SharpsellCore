import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/emoji_keyboard.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Emoji react picker hosted in [SharpsellDynamicSheet].
///
/// Mobile / tablet portrait → bottom sheet; otherwise → dialog.
/// Tapping an emoji dismisses and returns that emoji; close/barrier → null.
class EmojiPickerSheet {
  EmojiPickerSheet._();

  static Future<dynamic> show(BuildContext context) async {
    Widget buildSheet({required bool isForDialog, required double bodyHeight}) {
      return SharpsellDynamicSheet(
        headerSettings: ModalHeaderSettings(
          heading: 'React',
          showCloseButton: true,
        ),
        footerSettings: ModalFooterSettings(),
        isForDialog: isForDialog,
        isDividedEnabled: true,
        isPaddingRequired: false,
        child: _EmojiPickerBody(bodyHeight: bodyHeight),
      );
    }

    if ([BreakPoint.mobile, BreakPoint.tabletPortrait].contains(context.getBreakPoint)) {
      final double bodyHeight = MediaQuery.sizeOf(context).height * 0.5;
      return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        builder: (_) => buildSheet(isForDialog: false, bodyHeight: bodyHeight),
      );
    }

    final double bodyHeight = MediaQuery.sizeOf(context).height * 0.55;
    return showDialog(
      context: context,
      useRootNavigator: true,
      builder: (_) => PrimaryPopup(
        child: Dialog(
          insetPadding: const EdgeInsets.all(AppSpacing.spacing16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: buildSheet(isForDialog: true, bodyHeight: bodyHeight),
        ),
      ),
    );
  }
}

class _EmojiPickerBody extends StatelessWidget {
  const _EmojiPickerBody({required this.bodyHeight});

  final double bodyHeight;

  static const double _emojiFontSize = 24;
  static const double _shortcutSize = 40;

  void _select(BuildContext context, String emoji) {
    Navigator.of(context).pop(emoji);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: bodyHeight,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.spacing12,
              AppSpacing.spacing12,
              AppSpacing.spacing12,
              AppSpacing.spacing8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final String emoji in reactionShortcuts)
                  InkWell(
                    onTap: () => _select(context, emoji),
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: _shortcutSize,
                      height: _shortcutSize,
                      child: Center(
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: _emojiFontSize),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spacing12,
                0,
                AppSpacing.spacing12,
                AppSpacing.spacing8,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
              ),
              itemCount: emojiKeyboard.length,
              itemBuilder: (BuildContext context, int index) {
                final String emoji = emojiKeyboard[index];
                return InkWell(
                  onTap: () => _select(context, emoji),
                  borderRadius: BorderRadius.circular(8),
                  child: Center(
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: _emojiFontSize),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
