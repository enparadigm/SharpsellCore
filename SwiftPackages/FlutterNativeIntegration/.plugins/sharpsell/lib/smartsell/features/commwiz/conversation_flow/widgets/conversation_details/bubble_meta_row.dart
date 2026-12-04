import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Time + delivery ticks / failed affordance.
///
/// Delivery icons match list-row ticks in message_type_preview (16px).
class BubbleMetaRow extends StatelessWidget {
  const BubbleMetaRow({
    required this.timeLabel,
    required this.direction,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.overlayOnDark = false,
    super.key,
  });

  final String timeLabel;
  final CommwizDirection direction;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final bool overlayOnDark;

  @override
  Widget build(BuildContext context) {
    // Figma `color/neutrals/grey-600` (#656565) = darkGrey. grey3 (#A6A6A6) is
    // a step lighter and fails contrast against the bubble fill.
    final Color metaColor =
        overlayOnDark ? BrandColors.white : BrandColors.grey600;

    if (showFailedLabel || status == CommwizMessageStatus.failed) {
      // Figma: single row — time + "Failed to send" + failed icon.
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            timeLabel,
            style: BrandTypography.p5Mob.copyWith(color: metaColor),
          ),
          SizedBox(width: AppSpacing.spacing2),
          Text(
            'Failed to send',
            style: BrandTypography.p5Mob.copyWith(
              color: BrandColors.error,
            ),
          ),
          SizedBox(width: AppSpacing.spacing4),
          const Icon(
            Icons.error_outline,
            size: _DeliveryTick.size,
            color: BrandColors.error,
          ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          timeLabel,
          style: BrandTypography.p5Mob.copyWith(color: metaColor),
        ),
        if (direction.isOutbound && status.hasTick) ...[
          SizedBox(width: AppSpacing.spacing2),
          _DeliveryTick(status: status),
        ],
      ],
    );
  }
}

class _DeliveryTick extends StatelessWidget {
  const _DeliveryTick({
    required this.status,
  });

  static const double size = 16;

  final CommwizMessageStatus status;

  @override
  Widget build(BuildContext context) {
    late final IconData icon;
    late final Color color;

    switch (status) {
      case CommwizMessageStatus.queued:
      case CommwizMessageStatus.metaAccepted:
        icon = Icons.schedule;
        color = BrandColors.grey600;
      case CommwizMessageStatus.sent:
        icon = Icons.done;
        color = BrandColors.grey600;
      case CommwizMessageStatus.delivered:
        icon = Icons.done_all;
        color = BrandColors.grey600;
      case CommwizMessageStatus.read:
        icon = Icons.done_all;
        color = BrandColors.brandSecondaryLight;
      case CommwizMessageStatus.failed:
        icon = Icons.error_outline;
        color = BrandColors.error;
      case CommwizMessageStatus.none:
      case CommwizMessageStatus.received:
        return const SizedBox.shrink();
    }

    return Icon(icon, size: size, color: color);
  }
}
