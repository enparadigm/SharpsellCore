import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/screens/conversations_screen.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/recipient_details/recipient_details_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/select_template_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/recipient_details/recipient_details_widget.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/select_recipient/select_recipient_widget.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/template/share_send_status_widget.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/template/template_list_widget.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/template/template_preview_widget.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Multi-step share UI: mobile bottom sheet or web/tablet centered popup.
///
/// Popup (`isForDialog: true`) sizes by step — do not change sheet behavior
/// to match:
/// - Select recipient / template list / preview: 480 × 60% of screen.
/// - Add/confirm recipient: 480 × hug content, max 60% of screen.
/// - Upload / send status: 480 × hug content, no inner scroll.
///
/// Send status hugs on the sheet too (no Figma pixel heights). The sheet
/// host caps at 88% of the screen and shrinks when the keyboard is open.
///
/// Preview and send are overlays so [TemplateListWidget] stays mounted;
/// remounting it re-fetches templates and can auto-send again.
class CommwizShareShell extends StatelessWidget {
  const CommwizShareShell({
    required this.isForDialog,
    super.key,
  });

  /// `true` for the web/tablet [Dialog]; `false` for the mobile sheet.
  final bool isForDialog;

  /// Popup design width. Clamped in [_dialogFrame] if the window is narrower.
  static const double _dialogWidth = 480;

  /// Popup height for list/preview steps (and max for add/confirm).
  static const double _dialogHeightFraction = 0.6;

  /// Tall-sheet cap when the keyboard is closed.
  static const double sheetHeightFraction = 0.88;

  /// Select Recipient / Choose template height.
  ///
  /// Caps at 88% of the screen. When the keyboard is open, shrinks so the
  /// header stays below the status bar instead of sliding under it.
  ///
  /// Reads insets from [View], not [MediaQuery.of]: `showModalBottomSheet`
  /// calls [MediaQuery.removePadding] (`removeTop: true`), which zeros
  /// `viewPadding.top` inside the sheet.
  static double pinnedSheetHeight(BuildContext context) {
    final MediaQueryData raw = MediaQueryData.fromView(View.of(context));
    final double preferred = raw.size.height * sheetHeightFraction;
    final double available = raw.size.height - raw.viewInsets.bottom - raw.viewPadding.top;
    return math.min(preferred, available);
  }

  String _titleFor(
    CommwizShareStep step,
    RecipientDetailsViewModel detailsVm,
  ) {
    return switch (step) {
      CommwizShareStep.selectRecipient => 'Select Recipient',
      CommwizShareStep.recipientDetails => detailsVm.title,
      CommwizShareStep.templates => 'Choose template',
    };
  }

  @override
  Widget build(BuildContext context) {
    final CommwizShareViewModel shareVm = context.watch<CommwizShareViewModel>();
    final RecipientDetailsViewModel detailsVm = context.watch<RecipientDetailsViewModel>();
    final SelectTemplateViewModel templatesVm = context.watch<SelectTemplateViewModel>();
    final ShareSendViewModel sendVm = context.watch<ShareSendViewModel>();
    final CommwizShareStep step = shareVm.step;
    // Preview sits on top of the list so the list stays mounted (no reload).
    final ShareTemplate? preview =
        step == CommwizShareStep.templates ? templatesVm.previewTemplate : null;
    final bool showSend = sendVm.isActive;

    void closeSheet() {
      sendVm.cancel();
      RouterCommands.pop(context, pathParameters: true);
    }

    void goToConversation() {
      final String? conversationId = sendVm.conversationId;
      sendVm.cancel();
      if (conversationId == null) {
        Log.e('CommWiz - Go to conversation tapped with no conversation_id');
        RouterCommands.pop(context, pathParameters: true);
        return;
      }
      // Sheet/dialog unmounts on pop. Push from the app navigator so the
      // thread stacks on the plugin (webview) instead of replacing it.
      RouterCommands.pop(context, pathParameters: true);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final BuildContext? navContext = globalNavigationKey.currentContext;
        if (navContext == null || !navContext.mounted) {
          Log.e('CommWiz - Go to conversation: no navigator after share close');
          return;
        }
        openCommwizConversation(navContext, conversationId: conversationId);
      });
    }

    final BorderRadius radius = isForDialog
        ? const BorderRadius.all(Radius.circular(12))
        : const BorderRadius.vertical(top: Radius.circular(12));

    // Sheet Select Recipient (`4267:59093`) and Choose template (`4795:52968`)
    // are tall fixed sheets; pinning height keeps search / loading from
    // resizing the sheet. Both use a 12px gap under the host lead banner.
    final bool pinSelectRecipientHeight =
        !isForDialog && !showSend && step == CommwizShareStep.selectRecipient;
    final bool pinTemplatesHeight = !isForDialog && !showSend && step == CommwizShareStep.templates;
    final bool pinSheetHeight = pinSelectRecipientHeight || pinTemplatesHeight;
    final double sheetTopGap = pinSheetHeight ? AppSpacing.spacing12 : 0;
    // Popup: select + templates/preview are a fixed 60% box. Add/confirm and
    // send hug instead (`!showSend` so send is not locked to 60%).
    final bool pinDialogHeight = isForDialog &&
        !showSend &&
        (step == CommwizShareStep.selectRecipient || step == CommwizShareStep.templates);
    // Tight flex needs a bounded height. Send hugs on both popup and sheet.
    final bool fillHeight = pinDialogHeight || pinSelectRecipientHeight || pinTemplatesHeight;

    final Widget sheet = Material(
      borderRadius: radius,
      color: BrandColors.white,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Offstage (not dispose) while send is showing so the Stack sizes
          // to the send widget instead of the template list.
          Offstage(
            offstage: showSend,
            child: Column(
              mainAxisSize: fillHeight ? MainAxisSize.max : MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spacing16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _titleFor(step, detailsVm),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: BrandTypography.h3Mob,
                        ),
                      ),
                      SharpsellIconButton(
                        icon: const Icon(Icons.close),
                        hierarchy: IconButtonHierarchy.standard,
                        size: IconButtonSize.default_,
                        onPressed: closeSheet,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: BrandColors.grey200),
                Flexible(
                  // tight = fill pinned height; loose = hug add/confirm.
                  fit: fillHeight ? FlexFit.tight : FlexFit.loose,
                  child: KeyedSubtree(
                    key: ValueKey(step),
                    child: _bodyFor(step),
                  ),
                ),
              ],
            ),
          ),
          // Same 60% box as the template list (`Positioned.fill`).
          if (preview != null && !showSend)
            Positioned.fill(
              child: ColoredBox(
                color: BrandColors.white,
                child: TemplatePreviewWidget(
                  template: preview,
                  mediaUrl: shareVm.content.previewMediaUrl,
                  previewBytes: shareVm.content.previewBytes,
                  onBack: templatesVm.closePreview,
                  onClose: closeSheet,
                  onSelect: templatesVm.selectFromPreview,
                ),
              ),
            ),
          if (showSend) _sendOverlay(sendVm, closeSheet, goToConversation),
        ],
      ),
    );

    // Same [sheet] widget for send vs list so the step body is not remounted.
    if (isForDialog) {
      return _dialogFrame(
        context: context,
        pinHeight: pinDialogHeight,
        hugSend: showSend,
        child: sheet,
      );
    }

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (!pinSheetHeight) {
          return SizedBox(width: double.infinity, child: sheet);
        }

        final double preferred = pinnedSheetHeight(context);
        final double maxH = constraints.maxHeight;
        final double extent = maxH.isFinite ? math.min(preferred, maxH) : preferred;

        return Padding(
          padding: EdgeInsets.only(top: sheetTopGap),
          child: SizedBox(
            // Select Recipient / Choose template are tall Figma sheets.
            // Never exceed the space above the keyboard / below the notch.
            height: (extent - sheetTopGap).clamp(0.0, extent),
            width: double.infinity,
            child: sheet,
          ),
        );
      },
    );
  }

  /// Popup: 480 wide (Dialog already shrinks this if the window is narrower).
  /// [pinHeight] locks 60%. Add/confirm hugs up to 60%. Send has no 60% cap
  /// so the illustration + copy are not clipped; Dialog still keeps it on screen.
  Widget _dialogFrame({
    required BuildContext context,
    required bool pinHeight,
    required bool hugSend,
    required Widget child,
  }) {
    final double sixtyPercent = MediaQuery.sizeOf(context).height * _dialogHeightFraction;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: _dialogWidth,
        maxWidth: _dialogWidth,
        maxHeight: hugSend ? double.infinity : sixtyPercent,
      ),
      child: SizedBox(
        width: double.infinity,
        height: pinHeight ? sixtyPercent : null,
        child: child,
      ),
    );
  }

  /// Not [Positioned], so the Stack sizes to send content. The list behind
  /// is [Offstage] and stays mounted. Sheet host already caps at 88%.
  Widget _sendOverlay(
    ShareSendViewModel sendVm,
    VoidCallback closeSheet,
    VoidCallback goToConversation,
  ) {
    return ShareSendStatusWidget(
      phase: sendVm.phase,
      progressPercent: sendVm.progressPercent,
      recipientFirstName: sendVm.recipientFirstName,
      showFreeFormBanner: sendVm.showFreeFormBanner,
      canRetry: sendVm.canRetry,
      isConfigurationError: sendVm.isConfigurationError,
      onClose: closeSheet,
      onRetry: sendVm.retry,
      onGoToConversation: goToConversation,
    );
  }

  /// Step body only. Preview and send are overlays in [build], not routes.
  Widget _bodyFor(CommwizShareStep step) {
    return switch (step) {
      CommwizShareStep.selectRecipient => const SelectRecipientWidget(),
      CommwizShareStep.recipientDetails => const RecipientDetailsWidget(),
      CommwizShareStep.templates => const TemplateListWidget(),
    };
  }
}
