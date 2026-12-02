import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_composer_state.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Figma `Alerts` card — grey info or red error, optional inline link.
///
/// Used by the blocked composer ([ComposerStatusNotice]) and by Recipient
/// Detail for [CommwizPreviousConversationNotice]. The composer wraps this in
/// its own bar; the sheet renders the card alone.
class CommwizAlertCard extends StatelessWidget {
  const CommwizAlertCard({
    super.key,
    this.severity = CommwizNoticeSeverity.info,
    this.title,
    this.body,
    this.linkLabel,
    this.onLinkTap,
  });

  final CommwizNoticeSeverity severity;
  final String? title;
  final String? body;
  final String? linkLabel;
  final VoidCallback? onLinkTap;

  /// The design's card radius. Not a spacing token — deliberately a literal so
  /// it isn't confused with `AppSpacing.spacing8`.
  static const double _radius = 8;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    if (title == null && body == null) return const SizedBox.shrink();

    final bool isError = severity == CommwizNoticeSeverity.error;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isError ? BrandColors.errorLight : BrandColors.grey100,
        border: Border.all(
          color: isError ? BrandColors.error : BrandColors.grey200,
        ),
        borderRadius: BorderRadius.circular(_radius),
      ),
      padding: EdgeInsets.all(AppSpacing.spacing8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isError ? Icons.warning_amber_rounded : Icons.info_outline,
            size: _iconSize,
            color: BrandColors.black,
          ),
          SizedBox(width: AppSpacing.spacing8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: BrandTypography.p2Mob.copyWith(
                      color: BrandColors.black,
                    ),
                  ),
                if (title != null && body != null)
                  SizedBox(height: AppSpacing.spacing2),
                if (body != null)
                  _NoticeBody(
                    body: body!,
                    linkLabel: linkLabel,
                    onLinkTap: onLinkTap,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Notice body, with the optional "View Conversation" run appended inline.
///
/// A [WidgetSpan] rather than a `TextSpan` with a recognizer, so there is no
/// gesture recognizer to dispose and this can stay stateless.
class _NoticeBody extends StatelessWidget {
  const _NoticeBody({
    required this.body,
    required this.linkLabel,
    required this.onLinkTap,
  });

  final String body;
  final String? linkLabel;
  final VoidCallback? onLinkTap;

  @override
  Widget build(BuildContext context) {
    // Black, not darkGrey — the design uses #1D1D1D for both lines.
    final TextStyle base = BrandTypography.p3Mob.copyWith(color: BrandColors.black);

    if (linkLabel == null) return Text(body, style: base);

    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: body),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: onLinkTap,
              child: Text(
                linkLabel!,
                style: base.copyWith(
                  color: BrandColors.error,
                  decoration: TextDecoration.underline,
                  decorationColor: BrandColors.error,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
