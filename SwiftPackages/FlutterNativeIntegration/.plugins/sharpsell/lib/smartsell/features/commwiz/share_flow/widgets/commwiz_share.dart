import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/device_contacts_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/recent_recipients_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/recipient_details/share_recipient_lookup_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_templates_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_uploads_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_messages_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/commwiz_share_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/recipient_details/recipient_details_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/select_recipient/select_recipient_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/select_template_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share_shell.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

/// Adaptive entry point for the CommWiz share flow.
///
/// Mobile / tablet portrait → modal bottom sheet.
/// Larger breakpoints → centered dialog.
///
/// Optional [prospectName] / [prospectNumber] let a plugin (e.g. customer
/// presentation) open Confirm Recipient with those fields when LMS /
/// deeplink did not already send a name or number. A valid number does
/// this even in `manual` mode; LMS / client-data identity always wins
/// when present.
class CommwizShare {
  const CommwizShare._();

  static Future<void> show(
    BuildContext context, {
    CommwizShareContent content = CommwizShareContent.empty,
    String pluginSuffix = '',
    Map<String, dynamic> pluginProperties = const <String, dynamic>{},
    String? prospectName,
    String? prospectNumber,
    RecentRecipientsRepository? recentRecipientsRepository,
    DeviceContactsRepository? deviceContactsRepository,
    ShareRecipientLookupRepository? shareRecipientLookupRepository,
    ShareTemplatesRepository? shareTemplatesRepository,
    ShareUploadsRepository? shareUploadsRepository,
    ShareMessagesRepository? shareMessagesRepository,
  }) {
    final CommwizShareContent resolvedContent = content.withResolvedSharePlaceholders();
    final CommwizShareEntry entry = _resolveEntry(
      context,
      prospectName: prospectName,
      prospectNumber: prospectNumber,
    );

    if (CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(source: entry.prospect.source)) {
      ToastNew.show(
        context: context,
        title: CommwizShareConfigHelper.invalidEntryPointToast,
        type: ToastType.error,
      );
      return Future<void>.value();
    }

    final CommwizShareAnalytics commwizAnalytics = CommwizShareAnalytics(
      pluginSuffix: pluginSuffix,
      pluginName: resolvedContent.pluginName,
      pluginProperties: pluginProperties,
    );
    commwizAnalytics.fireShareIntent();

    final RecentRecipientsRepository recentRepo =
        recentRecipientsRepository ?? ApiRecentRecipientsRepository(api: context.api);
    final DeviceContactsRepository deviceRepo =
        deviceContactsRepository ?? ContactServiceDeviceContactsRepository();
    final ShareRecipientLookupRepository lookupRepo =
        shareRecipientLookupRepository ?? ApiShareRecipientLookupRepository(api: context.api);
    final ShareTemplatesRepository templatesRepo =
        shareTemplatesRepository ?? ApiShareTemplatesRepository(api: context.api);
    final ShareUploadsRepository uploadsRepo =
        shareUploadsRepository ?? ApiShareUploadsRepository(api: context.api);
    final ShareMessagesRepository messagesRepo =
        shareMessagesRepository ?? ApiShareMessagesRepository(api: context.api);

    Widget wrapProviders({required Widget child}) {
      return MultiProvider(
        providers: [
          Provider<CommwizShareAnalytics>.value(value: commwizAnalytics),
          ChangeNotifierProvider<CommwizShareViewModel>(
            create: (_) => CommwizShareViewModel(entry: entry, content: resolvedContent),
          ),
          ChangeNotifierProvider<SelectRecipientViewModel>(
            create: (_) => SelectRecipientViewModel(
              recentRecipientsRepository: recentRepo,
              deviceContactsRepository: deviceRepo,
              showPhonebook: entry.showPhonebook && !UniversalPlatform.isWeb,
            ),
          ),
          ChangeNotifierProvider<RecipientDetailsViewModel>(
            create: (_) => RecipientDetailsViewModel(lookupRepository: lookupRepo),
          ),
          ChangeNotifierProvider<SelectTemplateViewModel>(
            create: (_) => SelectTemplateViewModel(repository: templatesRepo),
          ),
          ChangeNotifierProvider<ShareSendViewModel>(
            create: (_) => ShareSendViewModel(
              uploadsRepository: uploadsRepo,
              messagesRepository: messagesRepo,
            ),
          ),
        ],
        child: child,
      );
    }

    final bool useSheet = [
      BreakPoint.mobile,
      BreakPoint.tabletPortrait,
    ].contains(context.getBreakPoint);

    // HtmlElementView (YouTube iframe) paints above Flutter on web. Without
    // this, the overlay is visible but taps go to the player.
    if (useSheet) {
      return showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        barrierColor: BrandColors.black.withValues(alpha: 0.8),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        builder: (BuildContext sheetContext) {
          final double keyboard = MediaQuery.viewInsetsOf(sheetContext).bottom;
          // 88% when idle; shrinks above the keyboard so the header does
          // not slide under the status bar.
          final double maxHeight = CommwizShareShell.pinnedSheetHeight(sheetContext);

          return wrapProviders(
            child: PointerInterceptor(
              child: Padding(
                padding: EdgeInsets.only(bottom: keyboard),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: const CommwizShareShell(isForDialog: false),
                ),
              ),
            ),
          );
        },
      );
    }

    return showDialog<void>(
      context: context,
      useRootNavigator: false,
      builder: (BuildContext dialogContext) {
        return wrapProviders(
          child: PointerInterceptor(
            child: Dialog(
              alignment: Alignment.center,
              insetPadding: const EdgeInsets.all(AppSpacing.spacing16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: const CommwizShareShell(isForDialog: true),
            ),
          ),
        );
      },
    );
  }

  static CommwizShareEntry _resolveEntry(
    BuildContext context, {
    String? prospectName,
    String? prospectNumber,
  }) {
    LeadContextPayload? leadPayload;
    try {
      leadPayload = context.read<LeadContextNotifier>().contextPayload;
    } catch (_) {
      leadPayload = null;
    }

    return CommwizShareEntry.resolve(
      leadPayload: leadPayload,
      clientData: context.preferences.getClientDataJson(),
      pluginProspectName: prospectName,
      pluginProspectNumber: prospectNumber,
    );
  }
}
