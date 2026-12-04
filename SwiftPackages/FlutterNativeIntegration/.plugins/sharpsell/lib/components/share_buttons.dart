import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/string_constants.dart';

class ShareButtons extends StatelessWidget {
  final Function(bool isWhatsappShare) onTapShare;
  final String? copyUrlText;
  final String whatsappShareButtonText;
  String? shareViaAppsButtonText;
  final bool showCopyUrlButton;
  final bool isHorizontalStack;
  final bool showOnlyCopyButton;
  final bool shouldExpandInWidth;

  ShareButtons({
    Key? key,
    required this.onTapShare,
    this.copyUrlText = SharpsellStringConstants.copyUrlButtonText,
    this.shareViaAppsButtonText,
    this.whatsappShareButtonText = SharpsellStringConstants.whatsappButtonText,
    this.showCopyUrlButton = false,
    this.isHorizontalStack = false,
    this.showOnlyCopyButton = false,
    this.shouldExpandInWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    shareViaAppsButtonText ??= SharpsellStringConstants.getShareButtonText();
    List<Widget> buttons = [];
    if (SharpsellPreference().isPrivateShareEnabled()) {
      buttons = [
        Expanded(
          child: SharpsellButton(
            label: SharpsellStringConstants.privateShareText,
            hierarchy: ButtonHierarchy.filled,
            leftIcon: Icon(Icons.share_outlined),
            onPressed: () => onTapShare(false),
          ),
        )
      ];
    } else {
      buttons = [
        if (showCopyUrlButton ||
            !context.isDesktopBrowser)
          if (shouldExpandInWidth)
            Expanded(
              child: SharpsellButton(
                label: (showCopyUrlButton ? copyUrlText : shareViaAppsButtonText) ?? '',
                hierarchy: ButtonHierarchy.filled,
                leftIcon: Icon(showCopyUrlButton
                    ? Icons.copy_outlined
                    : Icons.share_outlined),
                onPressed: () => onTapShare(false),
              ),
            )
          else
            SharpsellButton(
              label: (showCopyUrlButton ? copyUrlText : shareViaAppsButtonText) ?? '',
              hierarchy: ButtonHierarchy.filled,
              leftIcon: Icon(showCopyUrlButton
                  ? Icons.copy_outlined
                  : Icons.share_outlined),
              onPressed: () => onTapShare(false),
            ),
        if (!showOnlyCopyButton && !context.isMobileOrTabletBrowser)
          SizedBox(
            height: SmartsellSpacingConstants.spacing8,
            width: SmartsellSpacingConstants.spacing8,
          ),
        if (!showOnlyCopyButton && !context.isMobileOrTabletBrowser)
          if (shouldExpandInWidth)
            Expanded(
              child: SharpsellButton(
                label: context.isBrowser
                    ? SharpsellStringConstants.downloadButtonText
                    : whatsappShareButtonText,
                hierarchy: context.isBrowser && !showCopyUrlButton
                    ? ButtonHierarchy.filled
                    : ButtonHierarchy.deprecatedFilled,
                leftIcon: Icon(context.isBrowser
                    ? Icons.download_outlined
                    : AppIcons.whatsApp),
                onPressed: () => onTapShare(true),
              ),
            )
          else
            SharpsellButton(
              label: context.isBrowser
                  ? SharpsellStringConstants.downloadButtonText
                  : whatsappShareButtonText,
              hierarchy: context.isBrowser && !showCopyUrlButton
                  ? ButtonHierarchy.filled
                  : ButtonHierarchy.deprecatedFilled,
              leftIcon: Icon(context.isBrowser
                  ? Icons.download_outlined
                  : AppIcons.whatsApp),
              onPressed: () => onTapShare(true),
            ),
      ];
    }
    final bool isStackingRequired = buttons.length > 2;
    return isHorizontalStack
        ? Row(
            children: [
              ...buttons.reversed,
            ],
          )
        : SizedBox(
            height: isStackingRequired ? 92 : 48,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...buttons,
              ],
            ),
          );
  }
}
